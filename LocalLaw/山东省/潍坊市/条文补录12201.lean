import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第一条（节选）　为了促进城市绿化事业发展，提高城市绿化水平，保护和改善城市生态环境，增进人民身心健康，根据国务院《城市绿化条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4dd4e4997210_1 : Rule :=
  ⟨["促进城市绿化事业发展", "提高城市绿化水平", "保护和改善城市生态环境", "增进人民身心健康"], some "根据国务院《城市绿化条例》和有关法律法规", some "结合本市实际"⟩
theorem rule_4dd4e4997210_1 (e : Review) :
    linked check_4dd4e4997210_1 e = true ↔ e.sameVersion = true ∧ check_4dd4e4997210_1.goals ≠ [] ∧
      (∀ g ∈ check_4dd4e4997210_1.goals, e.supported g = true) ∧
      (∀ s, check_4dd4e4997210_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4dd4e4997210_1.background = some s → e.identified s = true) :=
  linked_iff check_4dd4e4997210_1 e
set_option maxRecDepth 4096 in
example : tests check_4dd4e4997210_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第一条（节选）　为了规范快递业经营服务行为，保护快递用户、快递从业人员和经营快递业务的企业等各方主体合法权益，促进快递业高质量发展,根据《中华人民共和国邮政法》《快递暂行条例》等相关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3b5399f23622_1 : Rule :=
  ⟨["规范快递业经营服务行为", "保护快递用户、快递从业人员和经营快递业务的企业等各方主体合法权益", "促进快递业高质量发展"], some "根据《中华人民共和国邮政法》《快递暂行条例》等相关法律法规", some "结合本市实际"⟩
theorem rule_3b5399f23622_1 (e : Review) :
    linked check_3b5399f23622_1 e = true ↔ e.sameVersion = true ∧ check_3b5399f23622_1.goals ≠ [] ∧
      (∀ g ∈ check_3b5399f23622_1.goals, e.supported g = true) ∧
      (∀ s, check_3b5399f23622_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b5399f23622_1.background = some s → e.identified s = true) :=
  linked_iff check_3b5399f23622_1 e
set_option maxRecDepth 4096 in
example : tests check_3b5399f23622_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第一条（节选）　为了传承和弘扬风筝文化，提升“世界风筝都”品牌价值，推动潍坊风筝文化产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_167b85096c28_1 : Rule :=
  ⟨["传承和弘扬风筝文化", "提升“世界风筝都”品牌价值", "推动潍坊风筝文化产业高质量发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_167b85096c28_1 (e : Review) :
    linked check_167b85096c28_1 e = true ↔ e.sameVersion = true ∧ check_167b85096c28_1.goals ≠ [] ∧
      (∀ g ∈ check_167b85096c28_1.goals, e.supported g = true) ∧
      (∀ s, check_167b85096c28_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_167b85096c28_1.background = some s → e.identified s = true) :=
  linked_iff check_167b85096c28_1 e
set_option maxRecDepth 4096 in
example : tests check_167b85096c28_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
