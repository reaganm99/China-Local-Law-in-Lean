import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第十条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_9610556b394a_10 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_9610556b394a_10 (x : Request) :
    basis check_9610556b394a_10 x = .allowed ↔ established check_9610556b394a_10 x :=
  basis_iff check_9610556b394a_10 x
example : tests check_9610556b394a_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第五十三条（节选）　有关委员会可以组织对法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_9610556b394a_53 : Rule := ⟨.may, none, some "有关委员会", "组织对法规或者法规中有关规定进行立法后评估"⟩
theorem rule_9610556b394a_53 (x : Request) :
    basis check_9610556b394a_53 x = .allowed ↔ established check_9610556b394a_53 x :=
  basis_iff check_9610556b394a_53 x
example : tests check_9610556b394a_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
