import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十六条（节选）　建设单位或者个人擅自改变经审定的建设工程设计方案中建筑物、构筑物外观、色彩、材质等的，由城市管理行政执法部门责令限期改正，
限期指令核对
-/
def check_19c1c03c1a7a_36 : Rule := ⟨"建设单位或者个人擅自改变经审定的建设工程设计方案中建筑物、构筑物外观、色彩、材质等的", "城市管理行政执法部门", "", .deadline, "改正"⟩
theorem rule_19c1c03c1a7a_36 (e : Evidence) :
    review check_19c1c03c1a7a_36 e = .matched ↔ matched check_19c1c03c1a7a_36 e :=
  matched_iff check_19c1c03c1a7a_36 e
example : tests check_19c1c03c1a7a_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十八条（节选）　违反本条例第二十三条第二款规定的，由住房和城乡建设部门责令改正。
责令事项核对
-/
def check_d3d6930a6fa9_28 : Rule := ⟨"违反本条例第二十三条第二款规定的", "住房和城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_d3d6930a6fa9_28 (e : Evidence) :
    review check_d3d6930a6fa9_28 e = .matched ↔ matched check_d3d6930a6fa9_28 e :=
  matched_iff check_d3d6930a6fa9_28 e
example : tests check_d3d6930a6fa9_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
