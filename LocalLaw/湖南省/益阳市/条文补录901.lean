import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十一条（节选）　参与旁听的公民可以向常务委员会法制工作委员会提出修改地方性法规案的意见和建议。
主体许可行为
-/
def check_239aa8b2b51d_31 : Rule := ⟨.may, none, some "参与旁听的公民", "向常务委员会法制工作委员会提出修改地方性法规案的意见和建议"⟩
theorem rule_239aa8b2b51d_31 (x : Request) :
    basis check_239aa8b2b51d_31 x = .allowed ↔ established check_239aa8b2b51d_31 x :=
  basis_iff check_239aa8b2b51d_31 x
example : tests check_239aa8b2b51d_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十四条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_239aa8b2b51d_54 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_239aa8b2b51d_54 (x : Request) :
    basis check_239aa8b2b51d_54 x = .allowed ↔ established check_239aa8b2b51d_54 x :=
  basis_iff check_239aa8b2b51d_54 x
example : tests check_239aa8b2b51d_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二十一条（节选）　生活垃圾焚烧发电厂不能正常运行时，可以通过符合国家标准的填埋等其他方式进行处置。
条件许可行为
-/
def check_6b431ce82e03_21 : Rule := ⟨.may, some "生活垃圾焚烧发电厂不能正常运行时", none, "通过符合国家标准的填埋等其他方式进行处置"⟩
theorem rule_6b431ce82e03_21 (x : Request) :
    basis check_6b431ce82e03_21 x = .allowed ↔ established check_6b431ce82e03_21 x :=
  basis_iff check_6b431ce82e03_21 x
example : tests check_6b431ce82e03_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
