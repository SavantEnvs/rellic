; ModuleID = 'bigstruct.cpp'
source_filename = "bigstruct.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.big_foo_t = type { [4294967296 x i32] }

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z4test9big_foo_t(ptr noundef byval(%struct.big_foo_t) align 8 %0) #0 !dbg !10 {
  call void @llvm.dbg.declare(metadata ptr %0, metadata !21, metadata !DIExpression()), !dbg !22
  ret void, !dbg !23
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "bigstruct.cpp", directory: "/mayhem/tests/tools/headergen", checksumkind: CSK_MD5, checksum: "2dcac8518f101ae06a53bbb56a3392af")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!10 = distinct !DISubprogram(name: "test", linkageName: "_Z4test9big_foo_t", scope: !1, file: !1, line: 5, type: !11, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13}
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "big_foo_t", file: !1, line: 1, size: 137438953472, flags: DIFlagTypePassByValue, elements: !14, identifier: "_ZTS9big_foo_t")
!14 = !{!15}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !13, file: !1, line: 2, baseType: !16, size: 137438953472)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 137438953472, elements: !18)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !{!19}
!19 = !DISubrange(count: 4294967296)
!20 = !{}
!21 = !DILocalVariable(name: "o", arg: 1, scope: !10, file: !1, line: 5, type: !13)
!22 = !DILocation(line: 5, column: 21, scope: !10)
!23 = !DILocation(line: 5, column: 25, scope: !10)
