import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_0929beb286f5_45 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_0929beb286f5_45 (x : Request) :
    basis check_0929beb286f5_45 x = .allowed ↔ established check_0929beb286f5_45 x :=
  basis_iff check_0929beb286f5_45 x
example : tests check_0929beb286f5_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_93f65d7999e0_22 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_93f65d7999e0_22 (x : Request) :
    basis check_93f65d7999e0_22 x = .allowed ↔ established check_93f65d7999e0_22 x :=
  basis_iff check_93f65d7999e0_22 x
example : tests check_93f65d7999e0_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
