import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第三十一条（节选）　古树名木按照国家规定实行分级管理，
明列依据与办理记录核对
-/
def check_f5f96acfdd47_31 : Rule :=
  ⟨"古树名木", .record, .rule, "按照国家规定", "实行分级管理"⟩
theorem rule_f5f96acfdd47_31 (e : Evidence) :
    review check_f5f96acfdd47_31 e = .matched ↔ confirmed check_f5f96acfdd47_31 e :=
  matched_iff check_f5f96acfdd47_31 e
example : tests check_f5f96acfdd47_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十九条（节选）　县级以上人民政府应当按照全国文明城市和国家卫生城市的标准，科学规划、合理布局，
明列依据与办理记录核对
-/
def check_edc6d03ca419_29 : Rule :=
  ⟨"县级以上人民政府", .duty, .standard, "按照全国文明城市和国家卫生城市的标准", "科学规划、合理布局"⟩
theorem rule_edc6d03ca419_29 (e : Evidence) :
    review check_edc6d03ca419_29 e = .matched ↔ confirmed check_edc6d03ca419_29 e :=
  matched_iff check_edc6d03ca419_29 e
example : tests check_edc6d03ca419_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第十四条（节选）　黄果树旅游景区建设活动，应当依照风景名胜区管理有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_e8b59fe22a8a_14 : Rule :=
  ⟨"黄果树旅游景区建设活动，", .duty, .rule, "依照风景名胜区管理有关法律、法规的规定", "执行"⟩
theorem rule_e8b59fe22a8a_14 (e : Evidence) :
    review check_e8b59fe22a8a_14 e = .matched ↔ confirmed check_e8b59fe22a8a_14 e :=
  matched_iff check_e8b59fe22a8a_14 e
example : tests check_e8b59fe22a8a_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
