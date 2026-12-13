import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十八条（节选）　造成损坏或者无法归还的，按照国家有关规定给予补偿。
明列依据与办理记录核对
-/
def check_a6530fa5b52f_38 : Rule :=
  ⟨"造成损坏或者无法归还的，", .record, .rule, "按照国家有关规定", "给予补偿"⟩
theorem rule_a6530fa5b52f_38 (e : Evidence) :
    review check_a6530fa5b52f_38 e = .matched ↔ confirmed check_a6530fa5b52f_38 e :=
  matched_iff check_a6530fa5b52f_38 e
example : tests check_a6530fa5b52f_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第十八条（节选）　雷电灾害风险评估按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_f9edccf1ee61_18 : Rule :=
  ⟨"雷电灾害风险评估", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_f9edccf1ee61_18 (e : Evidence) :
    review check_f9edccf1ee61_18 e = .matched ↔ confirmed check_f9edccf1ee61_18 e :=
  matched_iff check_f9edccf1ee61_18 e
example : tests check_f9edccf1ee61_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第五条（节选）　县级以上人民政府民政、财政、人力资源社会保障等有关部门按照职责分工，为法律援助工作提供支持和保障。
明列依据与办理记录核对
-/
def check_88ed7bdd31cf_5 : Rule :=
  ⟨"县级以上人民政府民政、财政、人力资源社会保障等有关部门", .record, .division, "按照职责分工", "为法律援助工作提供支持和保障"⟩
theorem rule_88ed7bdd31cf_5 (e : Evidence) :
    review check_88ed7bdd31cf_5 e = .matched ↔ confirmed check_88ed7bdd31cf_5 e :=
  matched_iff check_88ed7bdd31cf_5 e
example : tests check_88ed7bdd31cf_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
