import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三条（节选）　平安建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民为中心的发展思想，坚持总体国家安全观，坚持与法治建设一体推进，建设人人有责、人人尽责、人人享有的社会治理共同体。
同一义务下的连续要求记录
-/
def check_3d709e33ad1e_3 : Rule :=
  ⟨"平安建设", ["坚持中国共产党的领导", "以铸牢中华民族共同体意识为工作主线", "坚持以人民为中心的发展思想", "坚持总体国家安全观", "坚持与法治建设一体推进", "建设人人有责、人人尽责、人人享有的社会治理共同体"]⟩
theorem rule_3d709e33ad1e_3 (e : Evidence) :
    complete check_3d709e33ad1e_3 e = true ↔ e.sameCase = true ∧ e.context check_3d709e33ad1e_3.subject = .yes ∧
      (∃ a ∈ check_3d709e33ad1e_3.actions, documented check_3d709e33ad1e_3 e a = true) ∧
      ∀ a ∈ check_3d709e33ad1e_3.actions, e.applicable a = .no ∨ documented check_3d709e33ad1e_3 e a = true :=
  complete_iff check_3d709e33ad1e_3 e
set_option maxRecDepth 4096 in
example : tests check_3d709e33ad1e_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
