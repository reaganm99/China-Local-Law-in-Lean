import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第三条（节选）　哲学社会科学普及应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持正确的政治方向、舆论导向、价值取向，遵循党委领导、政府推动、社会支持、公众参与、协同推进、开放合作、服务大众的原则。
同一义务下的连续要求记录
-/
def check_1496b6826732_3 : Rule :=
  ⟨"哲学社会科学普及", ["坚持中国共产党的领导", "坚持以习近平新时代中国特色社会主义思想为指导", "坚持正确的政治方向、舆论导向、价值取向", "遵循党委领导、政府推动、社会支持、公众参与、协同推进、开放合作、服务大众的原则"]⟩
theorem rule_1496b6826732_3 (e : Evidence) :
    complete check_1496b6826732_3 e = true ↔ e.sameCase = true ∧ e.context check_1496b6826732_3.subject = .yes ∧
      (∃ a ∈ check_1496b6826732_3.actions, documented check_1496b6826732_3 e a = true) ∧
      ∀ a ∈ check_1496b6826732_3.actions, e.applicable a = .no ∨ documented check_1496b6826732_3 e a = true :=
  complete_iff check_1496b6826732_3 e
set_option maxRecDepth 4096 in
example : tests check_1496b6826732_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
