import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第二十三条（节选）　在现有厂区内改建、翻建、扩建、新建厂房或者建设地下厂房的，按照规定享受省、市人民政府城市基础设施配套费减免政策。
明列依据与办理记录核对
-/
def check_0d83127593f6_23 : Rule :=
  ⟨"在现有厂区内改建、翻建、扩建、新建厂房或者建设地下厂房的，", .record, .rule, "按照规定", "享受省、市人民政府城市基础设施配套费减免政策"⟩
theorem rule_0d83127593f6_23 (e : Evidence) :
    review check_0d83127593f6_23 e = .matched ↔ confirmed check_0d83127593f6_23 e :=
  matched_iff check_0d83127593f6_23 e
example : tests check_0d83127593f6_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第六条（节选）　对在优化营商环境工作中作出显著成绩的单位和个人，按照有关规定给予表扬和奖励。
明列依据与办理记录核对
-/
def check_41a42e14d482_6 : Rule :=
  ⟨"对在优化营商环境工作中作出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "给予表扬和奖励"⟩
theorem rule_41a42e14d482_6 (e : Evidence) :
    review check_41a42e14d482_6 e = .matched ↔ confirmed check_41a42e14d482_6 e :=
  matched_iff check_41a42e14d482_6 e
example : tests check_41a42e14d482_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
