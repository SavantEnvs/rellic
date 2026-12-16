; ModuleID = 'byval_struct.c'
source_filename = "byval_struct.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.foo = type { i64, i64, i64, i64 }

@.str = private unnamed_addr constant [2 x i8] c"1\00", align 1
@.str.1 = private unnamed_addr constant [2 x i8] c"2\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"3\00", align 1
@.str.3 = private unnamed_addr constant [2 x i8] c"4\00", align 1
@.str.4 = private unnamed_addr constant [11 x i8] c"%lld %lld\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i64 @get_3x(ptr noundef byval(%struct.foo) align 8 %0) #0 {
  %2 = getelementptr inbounds %struct.foo, ptr %0, i32 0, i32 0
  %3 = load i64, ptr %2, align 8
  %4 = mul nsw i64 %3, 3
  %5 = getelementptr inbounds %struct.foo, ptr %0, i32 0, i32 0
  store i64 %4, ptr %5, align 8
  %6 = getelementptr inbounds %struct.foo, ptr %0, i32 0, i32 0
  %7 = load i64, ptr %6, align 8
  ret i64 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca %struct.foo, align 8
  %2 = alloca i64, align 8
  %3 = getelementptr inbounds %struct.foo, ptr %1, i32 0, i32 0
  %4 = call i32 @atoi(ptr noundef @.str)
  %5 = sext i32 %4 to i64
  store i64 %5, ptr %3, align 8
  %6 = getelementptr inbounds %struct.foo, ptr %1, i32 0, i32 1
  %7 = call i32 @atoi(ptr noundef @.str.1)
  %8 = sext i32 %7 to i64
  store i64 %8, ptr %6, align 8
  %9 = getelementptr inbounds %struct.foo, ptr %1, i32 0, i32 2
  %10 = call i32 @atoi(ptr noundef @.str.2)
  %11 = sext i32 %10 to i64
  store i64 %11, ptr %9, align 8
  %12 = getelementptr inbounds %struct.foo, ptr %1, i32 0, i32 3
  %13 = call i32 @atoi(ptr noundef @.str.3)
  %14 = sext i32 %13 to i64
  store i64 %14, ptr %12, align 8
  %15 = call i64 @get_3x(ptr noundef byval(%struct.foo) align 8 %1)
  store i64 %15, ptr %2, align 8
  %16 = getelementptr inbounds %struct.foo, ptr %1, i32 0, i32 0
  %17 = load i64, ptr %16, align 8
  %18 = load i64, ptr %2, align 8
  %19 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i64 noundef %17, i64 noundef %18)
  ret i32 0
}

declare i32 @atoi(ptr noundef) #1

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
