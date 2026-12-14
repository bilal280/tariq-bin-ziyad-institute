import { useNavigate } from "react-router-dom";
import { Button } from "@/components/ui/button";
import { ClipboardCheck, LogOut, User } from "lucide-react";
import { useToast } from "@/hooks/use-toast";

const ExaminerNavbar = () => {
  const navigate = useNavigate();
  const { toast } = useToast();

  const handleLogout = () => {
    localStorage.removeItem("examiner");
    toast({
      title: "تم تسجيل الخروج",
      description: "نراك قريباً",
    });
    navigate("/examiner-login");
  };

  const examinerData = localStorage.getItem("examiner");
  const examiner = examinerData ? JSON.parse(examinerData) : null;

  return (
    <nav className="bg-gradient-to-r from-blue-600 to-indigo-600 py-4 shadow-lg" dir="rtl">
      <div className="container mx-auto px-4">
        <div className="flex items-center justify-between">
          {/* Logo & Title */}
          <div className="flex items-center gap-4">
            <div className="w-12 h-12 bg-white/20 rounded-full flex items-center justify-center border-2 border-white/40 shadow-md">
              <ClipboardCheck className="w-6 h-6 text-white" />
            </div>
            <div>
              <h1 className="text-2xl font-bold text-white">لوحة المختبر</h1>
              {examiner && (
                <div className="flex items-center gap-2 mt-1">
                  <User className="w-4 h-4 text-white/80" />
                  <p className="text-sm text-white/90 font-semibold">{examiner.name}</p>
                </div>
              )}
            </div>
          </div>

          {/* Logout Button */}
          <Button
            onClick={handleLogout}
            variant="outline"
            className="flex items-center gap-2 border-white/40 bg-white/10 text-white hover:bg-red-600 hover:text-white hover:border-red-600 transition-all duration-300 font-bold"
          >
            <LogOut className="w-4 h-4" />
            تسجيل الخروج
          </Button>
        </div>
      </div>
    </nav>
  );
};

export default ExaminerNavbar;
