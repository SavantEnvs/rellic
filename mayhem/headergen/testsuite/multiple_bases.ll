; ModuleID = 'multiple_bases.cpp'
source_filename = "multiple_bases.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.B = type { %struct.A1 }
%struct.A1 = type { i32 }

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z4test1B(i32 %0) #0 !dbg !10 {
  %2 = alloca %struct.B, align 4
  %3 = getelementptr inbounds %struct.B, ptr %2, i32 0, i32 0
  %4 = getelementptr inbounds %struct.A1, ptr %3, i32 0, i32 0
  store i32 %0, ptr %4, align 4
  call void @llvm.dbg.declare(metadata ptr %2, metadata !23, metadata !DIExpression()), !dbg !24
  ret void, !dbg !25
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "multiple_bases.cpp", directory: "/mayhem/tests/tools/headergen", checksumkind: CSK_MD5, checksum: "f41da8690094400ade31bac18fafd839")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!10 = distinct !DISubprogram(name: "test", linkageName: "_Z4test1B", scope: !1, file: !1, line: 9, type: !11, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13}
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "B", file: !1, line: 7, size: 32, flags: DIFlagTypePassByValue, elements: !14, identifier: "_ZTS1B")
!14 = !{!15, !20}
!15 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !13, baseType: !16, extraData: i32 0)
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "A1", file: !1, line: 1, size: 32, flags: DIFlagTypePassByValue, elements: !17, identifier: "_ZTS2A1")
!17 = !{!18}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !16, file: !1, line: 2, baseType: !19, size: 32)
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !13, baseType: !21, extraData: i32 0)
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "A2", file: !1, line: 5, size: 8, flags: DIFlagTypePassByValue, elements: !22, identifier: "_ZTS2A2")
!22 = !{}
!23 = !DILocalVariable(name: "b", arg: 1, scope: !10, file: !1, line: 9, type: !13)
!24 = !DILocation(line: 9, column: 13, scope: !10)
!25 = !DILocation(line: 9, column: 17, scope: !10)
