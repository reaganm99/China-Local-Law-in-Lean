import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十七条（节选）　广播、电视、报刊、网络等新闻媒体应当做好生态环境保护法律、法规和知识的宣传教育工作，对生态环境违法行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_64c2593cbcf4_17 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", ["做好生态环境保护法律、法规和知识的宣传教育工作", "对生态环境违法行为进行舆论监督"]⟩
theorem rule_64c2593cbcf4_17 (e : Evidence) :
    complete check_64c2593cbcf4_17 e = true ↔ e.sameCase = true ∧ e.context check_64c2593cbcf4_17.subject = .yes ∧
      (∃ a ∈ check_64c2593cbcf4_17.actions, documented check_64c2593cbcf4_17 e a = true) ∧
      ∀ a ∈ check_64c2593cbcf4_17.actions, e.applicable a = .no ∨ documented check_64c2593cbcf4_17 e a = true :=
  complete_iff check_64c2593cbcf4_17 e
set_option maxRecDepth 4096 in
example : tests check_64c2593cbcf4_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
