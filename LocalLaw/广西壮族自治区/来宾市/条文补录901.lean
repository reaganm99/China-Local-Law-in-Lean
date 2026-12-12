import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十五条（节选）　本市其他国家机关、人民团体、其他组织和公民可以向常务委员会提出制定地方性法规立法项目的意见和建议。
主体许可行为
-/
def check_7e25c278474b_15 : Rule := ⟨.may, none, some "本市其他国家机关、人民团体、其他组织和公民", "向常务委员会提出制定地方性法规立法项目的意见和建议"⟩
theorem rule_7e25c278474b_15 (x : Request) :
    basis check_7e25c278474b_15 x = .allowed ↔ established check_7e25c278474b_15 x :=
  basis_iff check_7e25c278474b_15 x
example : tests check_7e25c278474b_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十九条（节选）　有关的专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_7e25c278474b_69 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_7e25c278474b_69 (x : Request) :
    basis check_7e25c278474b_69 x = .allowed ↔ established check_7e25c278474b_69 x :=
  basis_iff check_7e25c278474b_69 x
example : tests check_7e25c278474b_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十三条（节选）　常务委员会可以建立区域协同立法工作机制。
主体许可行为
-/
def check_7e25c278474b_73 : Rule := ⟨.may, none, some "常务委员会", "建立区域协同立法工作机制"⟩
theorem rule_7e25c278474b_73 (x : Request) :
    basis check_7e25c278474b_73 x = .allowed ↔ established check_7e25c278474b_73 x :=
  basis_iff check_7e25c278474b_73 x
example : tests check_7e25c278474b_73 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
