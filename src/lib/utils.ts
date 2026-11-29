import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

export const getEffectiveDate = () => {
  // إرجاع تاريخ اليوم الحالي مباشرة بدون أي شروط
  const now = new Date();
  return now.toISOString().split('T')[0];
};
