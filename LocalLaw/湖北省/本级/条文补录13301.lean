import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻落实党的基本理论、基本路线、基本方略，为推进中国式现代化的湖北实践、加快建设全国构建新发展格局先行区提供法治保障。
同一义务下的连续要求记录
-/
def check_52bf21deac90_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "贯彻落实党的基本理论、基本路线、基本方略", "为推进中国式现代化的湖北实践、加快建设全国构建新发展格局先行区提供法治保障"]⟩
theorem rule_52bf21deac90_3 (e : Evidence) :
    complete check_52bf21deac90_3 e = true ↔ e.sameCase = true ∧ e.context check_52bf21deac90_3.subject = .yes ∧
      (∃ a ∈ check_52bf21deac90_3.actions, documented check_52bf21deac90_3 e a = true) ∧
      ∀ a ∈ check_52bf21deac90_3.actions, e.applicable a = .no ∨ documented check_52bf21deac90_3 e a = true :=
  complete_iff check_52bf21deac90_3 e
set_option maxRecDepth 4096 in
example : tests check_52bf21deac90_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十八条（节选）　石家河遗址的利用应当坚持不改变文物原状和最小干预的原则，符合遗址保护规划及文物保护方案，防止对文物本体以及遗址历史风貌和自然环境造成破坏。
同一义务下的连续要求记录
-/
def check_a11a0060db5d_28 : Rule :=
  ⟨"石家河遗址的利用", ["坚持不改变文物原状和最小干预的原则", "符合遗址保护规划及文物保护方案", "防止对文物本体以及遗址历史风貌和自然环境造成破坏"]⟩
theorem rule_a11a0060db5d_28 (e : Evidence) :
    complete check_a11a0060db5d_28 e = true ↔ e.sameCase = true ∧ e.context check_a11a0060db5d_28.subject = .yes ∧
      (∃ a ∈ check_a11a0060db5d_28.actions, documented check_a11a0060db5d_28 e a = true) ∧
      ∀ a ∈ check_a11a0060db5d_28.actions, e.applicable a = .no ∨ documented check_a11a0060db5d_28 e a = true :=
  complete_iff check_a11a0060db5d_28 e
set_option maxRecDepth 4096 in
example : tests check_a11a0060db5d_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
