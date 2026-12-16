; ModuleID = 'typedefs_of_typedefs.c'
source_filename = "typedefs_of_typedefs.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [11 x i8] c"a=[%d %d]\0A\00", align 1
@.str.1 = private unnamed_addr constant [29 x i8] c"array=[%lld %lld %lld %lld]\0A\00", align 1
@array = internal global [4 x i64] zeroinitializer, align 16

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca <2 x i64>, align 16
  %3 = alloca <2 x i64>, align 16
  %4 = alloca <2 x i64>, align 16
  %5 = alloca <2 x i64>, align 16
  %6 = alloca <2 x i64>, align 16
  %7 = alloca <2 x i64>, align 16
  %8 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
  store <2 x i64> <i64 1, i64 2>, ptr %5, align 16
  %9 = load <2 x i64>, ptr %5, align 16
  store <2 x i64> %9, ptr %2, align 16
  store <2 x i64> zeroinitializer, ptr %6, align 16
  %10 = load <2 x i64>, ptr %6, align 16
  store <2 x i64> %10, ptr %3, align 16
  store <2 x i64> <i64 4, i64 3>, ptr %7, align 16
  %11 = load <2 x i64>, ptr %7, align 16
  store <2 x i64> %11, ptr %4, align 16
  %12 = load <2 x i64>, ptr %2, align 16
  %13 = load <2 x i64>, ptr %3, align 16
  %14 = mul <2 x i64> %12, %13
  %15 = load <2 x i64>, ptr %4, align 16
  %16 = add <2 x i64> %14, %15
  store <2 x i64> %16, ptr %2, align 16
  store ptr %2, ptr %8, align 8
  %17 = load ptr, ptr %8, align 8
  %18 = getelementptr inbounds i32, ptr %17, i64 0
  %19 = load i32, ptr %18, align 4
  %20 = load ptr, ptr %8, align 8
  %21 = getelementptr inbounds i32, ptr %20, i64 1
  %22 = load i32, ptr %21, align 4
  %23 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %19, i32 noundef %22)
  %24 = load i64, ptr @array, align 16
  %25 = load i64, ptr getelementptr inbounds ([4 x i64], ptr @array, i64 0, i64 1), align 8
  %26 = load i64, ptr getelementptr inbounds ([4 x i64], ptr @array, i64 0, i64 2), align 16
  %27 = load i64, ptr getelementptr inbounds ([4 x i64], ptr @array, i64 0, i64 3), align 8
  %28 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i64 noundef %24, i64 noundef %25, i64 noundef %26, i64 noundef %27)
  ret i32 0
}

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
