import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第五十条（节选）　当事人对行政处罚决定或行政强制措施不服的，可以在接到处罚决定书之日起15日内依法申请复议或提起诉讼。
条件许可行为
-/
def check_5395ba9b949f_50 : Rule := ⟨.may, some "当事人对行政处罚决定或行政强制措施不服的", none, "在接到处罚决定书之日起15日内依法申请复议或提起诉讼"⟩
theorem rule_5395ba9b949f_50 (x : Request) :
    basis check_5395ba9b949f_50 x = .allowed ↔ established check_5395ba9b949f_50 x :=
  basis_iff check_5395ba9b949f_50 x
example : tests check_5395ba9b949f_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
