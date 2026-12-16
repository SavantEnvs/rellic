; ModuleID = 'fcmp.c'
source_filename = "fcmp.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"3\00", align 1
@.str.1 = private unnamed_addr constant [2 x i8] c"2\00", align 1
@.str.2 = private unnamed_addr constant [19 x i8] c"%d %d %d %d %d %d\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca float, align 4
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  %4 = alloca float, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store float 0x7FF8000000000000, ptr %1, align 4
  %11 = call float @atof(ptr noundef @.str)
  store float %11, ptr %2, align 4
  %12 = call float @atof(ptr noundef @.str.1)
  store float %12, ptr %3, align 4
  %13 = load float, ptr %2, align 4
  %14 = fneg float %13
  store float %14, ptr %4, align 4
  %15 = load float, ptr %4, align 4
  %16 = load float, ptr %1, align 4
  %17 = fcmp ogt float %15, %16
  %18 = zext i1 %17 to i32
  store i32 %18, ptr %5, align 4
  %19 = load float, ptr %4, align 4
  %20 = load float, ptr %1, align 4
  %21 = fcmp oge float %19, %20
  %22 = zext i1 %21 to i32
  store i32 %22, ptr %6, align 4
  %23 = load float, ptr %2, align 4
  %24 = load float, ptr %3, align 4
  %25 = fcmp ogt float %23, %24
  %26 = zext i1 %25 to i32
  store i32 %26, ptr %7, align 4
  %27 = load float, ptr %2, align 4
  %28 = load float, ptr %3, align 4
  %29 = fcmp oge float %27, %28
  %30 = zext i1 %29 to i32
  store i32 %30, ptr %8, align 4
  %31 = load float, ptr %2, align 4
  %32 = load float, ptr %1, align 4
  %33 = fcmp uno float %31, %32
  %34 = zext i1 %33 to i32
  store i32 %34, ptr %9, align 4
  %35 = load float, ptr %2, align 4
  %36 = load float, ptr %3, align 4
  %37 = fcmp uno float %35, %36
  %38 = zext i1 %37 to i32
  store i32 %38, ptr %10, align 4
  %39 = load i32, ptr %5, align 4
  %40 = load i32, ptr %6, align 4
  %41 = load i32, ptr %7, align 4
  %42 = load i32, ptr %8, align 4
  %43 = load i32, ptr %9, align 4
  %44 = load i32, ptr %10, align 4
  %45 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %39, i32 noundef %40, i32 noundef %41, i32 noundef %42, i32 noundef %43, i32 noundef %44)
  ret i32 0
}

declare float @atof(ptr noundef) #1

declare i32 @printf(ptr noundef, ...) #1

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
