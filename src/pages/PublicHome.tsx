import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { BookOpen, Facebook, MessageCircle, Phone, Search, Send, ShieldCheck, Users, X, Images, User, ClipboardCheck, Shield } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import PublicLayout from "@/components/PublicLayout";

const palette = {
  primary: "#1d604a",        // أخضر داكن إسلامي
  primaryDark: "#103b2f",    // أخضر أغمق
  secondary: "#2d725b",      // أخضر متوسط
  gold: "#d4af37",           // ذهبي
  goldLight: "#f4e4c1",      // ذهبي فاتح
  tealLight: "#e8f5f1",      // أخضر فاتح جداً
  bg: "#f5faf6",             // خلفية بيضاء مخضرة
  text: "#1a2e25",           // نص أخضر داكن
  textMuted: "#5a7a6d",      // نص رمادي مخضر
};

const PublicHome = () => {
  const navigate = useNavigate();
  const [showStudentDialog, setShowStudentDialog] = useState(false);
  const [studentNumber, setStudentNumber] = useState("");

  const handleStudentSearch = (event: React.FormEvent) => {
    event.preventDefault();
    if (!studentNumber.trim()) return;
    navigate(`/student/${studentNumber.trim()}`);
    setShowStudentDialog(false);
    setStudentNumber("");
  };

  const features = [
    { icon: BookOpen, title: "متابعة الحفظ", text: "سجل واضح لمسيرة الطالب في حفظ القرآن الكريم والأحاديث." },
    { icon: Users, title: "إدارة الحلقات", text: "تنظيم الطلاب والحلقات ومتابعة الأعمال اليومية بسهولة." },
    { icon: ShieldCheck, title: "تواصل موثوق", text: "متابعة تربوية مستمرة بين المعهد والأسرة." },
  ];

  const contactLinks = [
    { icon: Facebook, label: "فيسبوك", href: "https://facebook.com/your-institute" },
    { icon: Send, label: "تلغرام", href: "https://t.me/your-channel" },
    { icon: MessageCircle, label: "واتساب", href: "https://wa.me/9647XXXXXXXXX" },
    { icon: Phone, label: "+964 7XX XXX XXXX", href: "tel:+9647XXXXXXXXX" },
  ];

  return (
    <PublicLayout>
      <div dir="rtl" className="min-h-screen" style={{ backgroundColor: palette.bg, color: palette.text, fontFamily: "'Tajawal', 'Cairo', sans-serif" }}>
        {/* Hero Section with Green Dome Background */}
        <section className="relative overflow-hidden px-5 pb-20 pt-8 text-white sm:pb-32 sm:pt-12">
          {/* Background Image with Overlay */}
          <div className="absolute inset-0 z-0">
            <img 
              src="https://images.unsplash.com/photo-1591604129939-f1efa4d9f7fa?w=1920&q=85" 
              alt="المسجد النبوي" 
              className="h-full w-full object-cover"
            />
            {/* Lighter Overlay with Gradient */}
            <div className="absolute inset-0" style={{ 
              background: `linear-gradient(135deg, ${palette.primaryDark}c0 0%, ${palette.primary}b0 40%, ${palette.secondary}a0 100%)`
            }} />
          </div>

          {/* Content */}
          <div className="relative z-10 mx-auto max-w-6xl">
            <div className="grid items-center gap-12 py-16 lg:grid-cols-[1.2fr_0.8fr] lg:py-24">
              {/* Text Content */}
              <div className="max-w-3xl text-right">
                {/* Main Title */}
                <h1 className="max-w-2xl text-5xl font-black leading-[1.15] sm:text-7xl">
                  معهد جامع<br />
                  <span className="inline-block bg-gradient-to-l from-white to-white/80 bg-clip-text text-transparent">
                    طارق بن زياد
                  </span>
                </h1>

                {/* Decorative Line */}
                <div className="mt-8 flex items-center gap-3">
                  <div className="h-1 w-20 rounded-full" style={{ backgroundColor: palette.gold }} />
                  <div className="h-1 w-10 rounded-full bg-white/50" />
                  <div className="h-1 w-5 rounded-full bg-white/30" />
                </div>

                {/* Description */}
                <p className="mt-8 max-w-xl text-lg leading-relaxed text-white/95 sm:text-xl">
                  بيئة تربوية هادئة تعين أبناءنا على <span className="font-bold" style={{ color: palette.goldLight }}>حفظ كتاب الله</span>، 
                  وتنمية السلوك، ومتابعة التقدم بثقة ووضوح.
                </p>

                {/* CTA Buttons */}
                <div className="mt-10 flex flex-wrap items-center gap-4">
                  <Button 
                    onClick={() => setShowStudentDialog(true)}
                    className="h-14 rounded-2xl px-8 text-base font-bold shadow-xl transition-all hover:scale-105 hover:shadow-2xl"
                    style={{ backgroundColor: palette.gold, color: palette.primaryDark }}
                  >
                    <Search className="ml-2 h-5 w-5" />
                    عرض تقرير طالب
                  </Button>
                  
                  {/* أزرار تسجيل الدخول */}
                  <div className="flex flex-wrap items-center gap-3">
                    <Button
                      onClick={() => navigate("/login")}
                      variant="outline"
                      className="h-12 rounded-xl px-6 font-bold border-2 border-white/40 bg-white/10 text-white backdrop-blur-sm hover:bg-white/20 hover:scale-105 transition-all"
                    >
                      <User className="ml-2 h-5 w-5" />
                      دخول الأستاذ
                    </Button>
                    <Button
                      onClick={() => navigate("/examiner-login")}
                      variant="outline"
                      className="h-12 rounded-xl px-6 font-bold border-2 border-white/40 bg-white/10 text-white backdrop-blur-sm hover:bg-white/20 hover:scale-105 transition-all"
                    >
                      <ClipboardCheck className="ml-2 h-5 w-5" />
                      دخول المختبر
                    </Button>
                    <Button
                      onClick={() => navigate("/admin/login")}
                      variant="outline"
                      className="h-12 rounded-xl px-6 font-bold border-2 border-white/40 bg-white/10 text-white backdrop-blur-sm hover:bg-white/20 hover:scale-105 transition-all"
                    >
                      <Shield className="ml-2 h-5 w-5" />
                      دخول الإدارة
                    </Button>
                  </div>
                </div>

                {/* Quick Stats */}
                <div className="mt-12 flex flex-wrap gap-8">
                  <div className="flex items-center gap-3">
                    <div className="flex h-12 w-12 items-center justify-center rounded-xl bg-white/15 backdrop-blur-sm">
                      <BookOpen className="h-6 w-6" style={{ color: palette.goldLight }} />
                    </div>
                    <div>
                      <p className="text-2xl font-black" style={{ color: palette.goldLight }}>+500</p>
                      <p className="text-sm text-white/70">طالب نشط</p>
                    </div>
                  </div>
                  <div className="flex items-center gap-3">
                    <div className="flex h-12 w-12 items-center justify-center rounded-xl bg-white/15 backdrop-blur-sm">
                      <Users className="h-6 w-6" style={{ color: palette.goldLight }} />
                    </div>
                    <div>
                      <p className="text-2xl font-black" style={{ color: palette.goldLight }}>+20</p>
                      <p className="text-sm text-white/70">أستاذ متميز</p>
                    </div>
                  </div>
                </div>
              </div>

              {/* Info Card */}
              <div className="relative mx-auto w-full max-w-sm">
                <div className="absolute -inset-1 rounded-3xl bg-gradient-to-br from-white/20 to-transparent blur-xl" />
                <div className="relative rounded-3xl border border-white/20 bg-white/10 p-6 shadow-2xl backdrop-blur-md">
                  {/* Badge */}
                  <div className="absolute -top-4 right-6 rounded-full px-5 py-2 text-sm font-bold text-white shadow-lg" 
                    style={{ backgroundColor: palette.gold }}>
                    ✨ منذ جيلٍ إلى جيل
                  </div>

                  {/* Logo Section */}
                  <div className="mt-4 flex items-center gap-4 border-b border-white/20 pb-6">
                    <div className="flex h-20 w-20 items-center justify-center rounded-2xl bg-white p-2 shadow-lg">
                      <img src="/institute-logo.jpg" alt="شعار المعهد" className="h-full w-full rounded-xl object-cover" />
                    </div>
                    <div>
                      <p className="text-sm text-white/80">رسالتنا</p>
                      <p className="mt-1 text-xl font-bold">حفظٌ، تربيةٌ، متابعة</p>
                    </div>
                  </div>

                  {/* Stats Grid */}
                  <div className="mt-6 grid grid-cols-3 gap-4">
                    <div className="rounded-xl bg-white/5 p-4 text-center backdrop-blur-sm">
                      <p className="text-3xl font-black" style={{ color: palette.goldLight }}>+100</p>
                      <p className="mt-1 text-xs text-white/70">طالب</p>
                    </div>
                    <div className="rounded-xl bg-white/5 p-4 text-center backdrop-blur-sm">
                      <p className="text-3xl font-black" style={{ color: palette.goldLight }}>+8</p>
                      <p className="mt-1 text-xs text-white/70">أستاذ</p>
                    </div>
                    <div className="rounded-xl bg-white/5 p-4 text-center backdrop-blur-sm">
                      <p className="text-3xl font-black" style={{ color: palette.goldLight }}>+6</p>
                      <p className="mt-1 text-xs text-white/70">حلقة</p>
                    </div>
                  </div>

                  {/* Additional Info */}
                  <div className="mt-6 rounded-xl bg-white/5 p-4 backdrop-blur-sm">
                    <p className="text-center text-sm leading-relaxed text-white/80">
                      🕌 <span className="font-bold">مساجد مباركة</span> • تعليم متميز • متابعة دقيقة
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {/* Decorative Elements */}
          <div className="absolute bottom-0 left-0 right-0 h-32 bg-gradient-to-t from-white to-transparent opacity-10" />
        </section>

        <main className="mx-auto max-w-6xl px-5">
          {/* About Section with Image */}
          <section id="about" className="grid gap-12 py-20 sm:py-28 lg:grid-cols-2 lg:items-center">
            <div className="order-2 lg:order-1">
              <span className="text-sm font-bold" style={{ color: palette.gold }}>01 / عن المعهد</span>
              <h2 className="mt-3 text-3xl font-black sm:text-4xl" style={{ color: palette.primary }}>رحلة تحفظ المعنى قبل الحروف</h2>
              <p className="mt-6 max-w-3xl text-base leading-9 sm:text-lg" style={{ color: palette.textMuted }}>
                معهد القرآن الكريم مؤسسة تعليمية إسلامية متخصصة في تحفيظ القرآن الكريم والأحاديث النبوية الشريفة. 
                نعمل بمنهج يجمع بين جودة التعليم والعناية بالتربية، مع متابعة دقيقة لمسيرة كل طالب وتواصل مستمر مع الأسرة.
              </p>
              <div className="mt-8 flex flex-wrap gap-4">
                <div className="flex items-center gap-2">
                  <div className="h-3 w-3 rounded-full" style={{ backgroundColor: palette.gold }} />
                  <span className="text-sm font-semibold" style={{ color: palette.primary }}>تحفيظ متقن</span>
                </div>
                <div className="flex items-center gap-2">
                  <div className="h-3 w-3 rounded-full" style={{ backgroundColor: palette.gold }} />
                  <span className="text-sm font-semibold" style={{ color: palette.primary }}>تربية إيمانية</span>
                </div>
                <div className="flex items-center gap-2">
                  <div className="h-3 w-3 rounded-full" style={{ backgroundColor: palette.gold }} />
                  <span className="text-sm font-semibold" style={{ color: palette.primary }}>متابعة مستمرة</span>
                </div>
              </div>
            </div>
            <div className="order-1 lg:order-2">
              <div className="relative overflow-hidden rounded-3xl shadow-2xl">
                <img 
                  src="https://images.unsplash.com/photo-1542816417-0983c9c9ad53?w=800&q=80" 
                  alt="قراءة القرآن الكريم" 
                  className="h-full w-full object-cover"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/40 to-transparent" />
                <div className="absolute bottom-6 right-6 rounded-2xl border border-white/30 bg-white/10 p-4 backdrop-blur-md">
                  <p className="text-sm font-bold text-white">🕌 بيئة تعليمية مباركة</p>
                </div>
              </div>
            </div>
          </section>

          {/* Gallery Section - Institute Images */}
          <section className="border-t py-20 sm:py-28" style={{ borderColor: `${palette.goldLight}66` }}>
            <div className="mb-12 text-center">
              <span className="text-sm font-bold" style={{ color: palette.gold }}>معرض المعهد</span>
              <h2 className="mt-3 text-3xl font-black sm:text-4xl" style={{ color: palette.primary }}>لحظات من رحلة الحفظ</h2>
              <p className="mt-4 text-base text-muted-foreground">صور من حلقاتنا وأنشطتنا اليومية</p>
            </div>
            <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
              <div className="group relative overflow-hidden rounded-2xl shadow-lg transition-all hover:-translate-y-2 hover:shadow-2xl">
                <img 
                  src="https://images.unsplash.com/photo-1587693355927-7d55e895bf28?w=600&q=80" 
                  alt="حلقات تحفيظ القرآن" 
                  className="h-72 w-full object-cover transition-transform group-hover:scale-110"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent" />
                <div className="absolute bottom-0 p-6">
                  <p className="text-lg font-bold text-white">حلقات التحفيظ</p>
                  <p className="mt-1 text-sm text-white/80">طلابنا في رحلة الحفظ</p>
                </div>
              </div>
              
              <div className="group relative overflow-hidden rounded-2xl shadow-lg transition-all hover:-translate-y-2 hover:shadow-2xl">
                <img 
                  src="https://images.unsplash.com/photo-1542816417-0983c9c9ad53?w=600&q=80" 
                  alt="قراءة القرآن الكريم" 
                  className="h-72 w-full object-cover transition-transform group-hover:scale-110"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent" />
                <div className="absolute bottom-0 p-6">
                  <p className="text-lg font-bold text-white">التلاوة والتجويد</p>
                  <p className="mt-1 text-sm text-white/80">تعلم أحكام التلاوة</p>
                </div>
              </div>
              
              <div className="group relative overflow-hidden rounded-2xl shadow-lg transition-all hover:-translate-y-2 hover:shadow-2xl sm:col-span-2 lg:col-span-1">
                <img 
                  src="https://images.unsplash.com/photo-1609599006353-e629aaabfeae?w=600&q=80" 
                  alt="أنشطة وفعاليات المعهد" 
                  className="h-72 w-full object-cover transition-transform group-hover:scale-110"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent" />
                <div className="absolute bottom-0 p-6">
                  <p className="text-lg font-bold text-white">الفعاليات والأنشطة</p>
                  <p className="mt-1 text-sm text-white/80">لحظات مميزة من رحلتنا</p>
                </div>
              </div>
            </div>
            
            {/* View All Button */}
            <div className="mt-10 text-center">
              <Button
                onClick={() => navigate('/gallery')}
                className="h-12 rounded-xl px-8 text-base font-bold shadow-lg transition-all hover:scale-105 hover:shadow-xl"
                style={{ backgroundColor: palette.primary, color: 'white' }}
              >
                <Images className="ml-2 h-5 w-5" />
                عرض جميع الصور
              </Button>
            </div>
          </section>

          {/* Services Section */}
          <section className="border-t py-20 sm:py-28" style={{ borderColor: `${palette.goldLight}66` }}>
            <div className="mb-12 text-center">
              <span className="text-sm font-bold" style={{ color: palette.gold }}>02 / خدماتنا</span>
              <h2 className="mt-3 text-3xl font-black sm:text-4xl" style={{ color: palette.primary }}>نظام يرافق الطالب في رحلته</h2>
            </div>
            <div className="grid gap-6 md:grid-cols-3">
              {features.map(({ icon: Icon, title, text }) => (
                <article key={title} className="group rounded-2xl border border-transparent bg-white p-8 shadow-lg transition-all hover:-translate-y-2 hover:border-t-4 hover:shadow-2xl" style={{ borderTopColor: palette.gold }}>
                  <div className="mb-6 flex h-16 w-16 items-center justify-center rounded-2xl transition-all group-hover:scale-110" style={{ backgroundColor: palette.tealLight }}>
                    <Icon className="h-8 w-8" style={{ color: palette.secondary }} />
                  </div>
                  <h3 className="text-xl font-bold" style={{ color: palette.primary }}>{title}</h3>
                  <p className="mt-4 text-sm leading-7" style={{ color: palette.textMuted }}>{text}</p>
                </article>
              ))}
            </div>
          </section>

          <section id="contact" className="border-t py-20 sm:py-28" style={{ borderColor: `${palette.goldLight}66` }}>
            <div className="grid gap-10 sm:grid-cols-[1fr_auto] sm:items-end">
              <div><span className="text-sm font-bold" style={{ color: palette.gold }}>03 / تواصل معنا</span><h2 className="mt-3 text-3xl font-black sm:text-4xl" style={{ color: palette.primary }}>نبقى قريبين منكم</h2><p className="mt-4 max-w-xl leading-8" style={{ color: palette.textMuted }}>للاستفسار أو متابعة أخبار المعهد، يسعدنا تواصلكم عبر القنوات التالية.</p></div>
              <Button variant="outline" onClick={() => setShowStudentDialog(true)} className="h-11 rounded-xl border-2 px-5 font-bold" style={{ borderColor: palette.primary, color: palette.primary }}><Search className="ml-2 h-4 w-4" />عرض تقرير طالب</Button>
            </div>
            <div className="mt-10 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
              {contactLinks.map(({ icon: Icon, label, href }) => <a key={label} href={href} target="_blank" rel="noopener noreferrer" className="flex items-center gap-3 rounded-xl bg-white p-4 shadow-sm transition hover:shadow-md"><span className="flex h-10 w-10 items-center justify-center rounded-full" style={{ backgroundColor: palette.tealLight }}><Icon className="h-5 w-5" style={{ color: palette.secondary }} /></span><span className="font-bold" style={{ color: palette.primary }}>{label}</span></a>)}
            </div>
          </section>
        </main>

        <Dialog open={showStudentDialog} onOpenChange={setShowStudentDialog}>
          <DialogContent className="sm:max-w-md" dir="rtl">
            <DialogHeader><DialogTitle style={{ color: palette.primary }}>عرض تقرير الطالب</DialogTitle><DialogDescription>أدخل رقم الطالب للوصول إلى تقريره الشامل</DialogDescription></DialogHeader>
            <form onSubmit={handleStudentSearch} className="mt-4 space-y-4">
              <Label htmlFor="studentNumber">رقم الطالب</Label>
              <div className="relative"><Search className="absolute right-3 top-1/2 h-5 w-5 -translate-y-1/2" style={{ color: palette.textMuted }} /><Input id="studentNumber" value={studentNumber} onChange={(event) => setStudentNumber(event.target.value)} placeholder="أدخل رقم الطالب" className="h-11 pr-10" autoFocus /></div>
              <Button type="submit" className="h-11 w-full rounded-xl font-bold text-white" style={{ backgroundColor: palette.primary }}>عرض التقرير</Button>
            </form>
            <button type="button" aria-label="إغلاق" onClick={() => setShowStudentDialog(false)} className="absolute left-4 top-4 opacity-60 hover:opacity-100"><X className="h-4 w-4" /></button>
          </DialogContent>
        </Dialog>
      </div>
    </PublicLayout>
  );
};

export default PublicHome;
