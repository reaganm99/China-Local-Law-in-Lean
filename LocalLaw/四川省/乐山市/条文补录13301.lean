import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十六条（节选）　市、县级人民政府应当按照建设世界级休闲旅游胜地和成渝地区“后花园”的要求，依托三江岸线独特的自然和历史文化资源、通达的水陆交通，统筹山、水、路、岸、港、林、产、城等空间关系和功能布局，根据三江岸线保护规划，建设互联互通、功能完善、景观优美、特色鲜明的集生态环境保护、综合立体交通、防灾减灾、休闲旅游、娱乐健身、历史文化保护传承与活化利用等多功能于一体的沿江绿色生态廊道、安全廊道、景观廊道、文旅廊道。
同一义务下的连续要求记录
-/
def check_c5a493458b75_16 : Rule :=
  ⟨"市、县级人民政府", ["按照建设世界级休闲旅游胜地和成渝地区“后花园”的要求", "依托三江岸线独特的自然和历史文化资源、通达的水陆交通", "统筹山、水、路、岸、港、林、产、城等空间关系和功能布局", "根据三江岸线保护规划", "建设互联互通、功能完善、景观优美、特色鲜明的集生态环境保护、综合立体交通、防灾减灾、休闲旅游、娱乐健身、历史文化保护传承与活化利用等多功能于一体的沿江绿色生态廊道、安全廊道、景观廊道、文旅廊道"]⟩
theorem rule_c5a493458b75_16 (e : Evidence) :
    complete check_c5a493458b75_16 e = true ↔ e.sameCase = true ∧ e.context check_c5a493458b75_16.subject = .yes ∧
      (∃ a ∈ check_c5a493458b75_16.actions, documented check_c5a493458b75_16 e a = true) ∧
      ∀ a ∈ check_c5a493458b75_16.actions, e.applicable a = .no ∨ documented check_c5a493458b75_16 e a = true :=
  complete_iff check_c5a493458b75_16 e
set_option maxRecDepth 4096 in
example : tests check_c5a493458b75_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
