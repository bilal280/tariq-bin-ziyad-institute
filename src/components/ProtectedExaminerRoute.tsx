import { ReactNode, useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";

interface ProtectedExaminerRouteProps {
  children: ReactNode;
}

const ProtectedExaminerRoute = ({ children }: ProtectedExaminerRouteProps) => {
  const navigate = useNavigate();
  const [isAuthenticated, setIsAuthenticated] = useState(false);

  useEffect(() => {
    const examinerData = localStorage.getItem("examiner");
    
    if (!examinerData) {
      navigate("/examiner-login");
      return;
    }

    try {
      const examiner = JSON.parse(examinerData);
      if (!examiner.id || !examiner.name) {
        localStorage.removeItem("examiner");
        navigate("/examiner-login");
        return;
      }
      setIsAuthenticated(true);
    } catch (error) {
      localStorage.removeItem("examiner");
      navigate("/examiner-login");
    }
  }, [navigate]);

  if (!isAuthenticated) {
    return null;
  }

  return <>{children}</>;
};

export default ProtectedExaminerRoute;
