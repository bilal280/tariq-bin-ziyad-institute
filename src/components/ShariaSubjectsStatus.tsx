import { useEffect, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { BookMarked, CheckCircle2, XCircle, Clock } from "lucide-react";
import { getStudentGroupStatus, type SubjectStatus } from "@/lib/shariaChecks";
import { SHARIA_GROUPS, SHARIA_PASS_MARK } from "@/lib/shariaConstants";

interface ShariaSubjectsStatusProps {
  studentId: string;
  studentLevel: string;
  compact?: boolean;
}

const ShariaSubjectsStatus = ({ studentId, studentLevel, compact = false }: ShariaSubjectsStatusProps) => {
  const [groupStatuses, setGroupStatuses] = useState<Map<number, SubjectStatus[]>>(new Map());
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (studentLevel !== 'تلاوة') {
      setLoading(false);
      return;
    }

    fetchAllGroupStatuses();
  }, [studentId, studentLevel]);

  const fetchAllGroupStatuses = async () => {
    setLoading(true);
    const statusMap = new Map<number, SubjectStatus[]>();

    for (const group of SHARIA_GROUPS) {
      const statuses = await getStudentGroupStatus(studentId, group.id);
      statusMap.set(group.id, statuses);
    }

    setGroupStatuses(statusMap);
    setLoading(false);
  };

  if (studentLevel !== 'تلاوة') {
    return null;
  }

  if (loading) {
    return (
      <Card>
        <CardContent className="p-4 text-center text-muted-foreground">
          جارٍ تحميل حالة المواد الشرعية...
        </CardContent>
      </Card>
    );
  }

  if (compact) {
    return (
      <div className="space-y-2">
        {SHARIA_GROUPS.map(group => {
          const statuses = groupStatuses.get(group.id) || [];
          const passedCount = statuses.filter(s => s.status === 'passed').length;
          const totalCount = statuses.length;
          const isComplete = passedCount === totalCount;

          return (
            <div key={group.id} className="flex items-center justify-between gap-2 text-sm">
              <span className="text-muted-foreground">{group.name}</span>
              <Badge variant={isComplete ? "default" : "secondary"} className="gap-1">
                {isComplete ? <CheckCircle2 className="h-3 w-3" /> : <Clock className="h-3 w-3" />}
                {passedCount}/{totalCount}
              </Badge>
            </div>
          );
        })}
      </div>
    );
  }

  return (
    <Card>
      <CardHeader className="bg-blue-600 text-white pb-4">
        <CardTitle className="text-lg flex items-center gap-2">
          <BookMarked className="h-5 w-5" />
          حالة المواد الشرعية
        </CardTitle>
      </CardHeader>
      <CardContent className="p-4 space-y-4">
        <div className="bg-blue-50 border border-blue-200 rounded-lg p-3 text-sm">
          <p className="font-semibold text-blue-900">📚 علامة النجاح: {SHARIA_PASS_MARK}</p>
          <p className="text-xs text-blue-700 mt-1">
            يجب أن ينجح الطالب في جميع مواد المجموعة قبل التقدم لمرحلة القرآن المقابلة
          </p>
        </div>

        {SHARIA_GROUPS.map(group => {
          const statuses = groupStatuses.get(group.id) || [];

          return (
            <div key={group.id} className="border rounded-lg p-3 space-y-2">
              <div className="flex items-center justify-between">
                <h4 className="font-semibold text-sm">{group.name}</h4>
                <Badge variant="outline" className="text-xs">
                  مطلوبة قبل: {group.requiredBeforeStage}
                </Badge>
              </div>

              <div className="space-y-2">
                {statuses.map(({ subject, status, latestScore, attemptCount }) => (
                  <div
                    key={subject.id}
                    className="flex items-center justify-between gap-2 p-2 rounded bg-muted/50"
                  >
                    <div className="flex-1 min-w-0">
                      <p className="text-sm font-medium truncate">{subject.name}</p>
                      <p className="text-xs text-muted-foreground truncate">
                        {subject.curriculum}
                      </p>
                    </div>

                    <div className="flex items-center gap-2">
                      {status === 'passed' && (
                        <Badge className="bg-green-100 text-green-800 gap-1">
                          <CheckCircle2 className="h-3 w-3" />
                          ناجح ({latestScore})
                        </Badge>
                      )}
                      {status === 'failed' && (
                        <Badge className="bg-red-100 text-red-800 gap-1">
                          <XCircle className="h-3 w-3" />
                          راسب ({latestScore})
                        </Badge>
                      )}
                      {status === 'not_taken' && (
                        <Badge variant="secondary" className="gap-1">
                          <Clock className="h-3 w-3" />
                          لم يختبر
                        </Badge>
                      )}
                      {attemptCount > 0 && (
                        <span className="text-xs text-muted-foreground">
                          ({attemptCount} محاولة)
                        </span>
                      )}
                    </div>
                  </div>
                ))}
              </div>
            </div>
          );
        })}
      </CardContent>
    </Card>
  );
};

export default ShariaSubjectsStatus;
