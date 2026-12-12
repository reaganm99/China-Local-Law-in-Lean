import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十条（节选）　捐资、认养古树名木的单位和个人可以享有一定期限的署名、义务植树尽责认证等权利。
主体许可行为
-/
def check_a498fa4a2b5b_10 : Rule := ⟨.may, none, some "捐资、认养古树名木的单位和个人", "享有一定期限的署名、义务植树尽责认证等权利"⟩
theorem rule_a498fa4a2b5b_10 (x : Request) :
    basis check_a498fa4a2b5b_10 x = .allowed ↔ established check_a498fa4a2b5b_10 x :=
  basis_iff check_a498fa4a2b5b_10 x
example : tests check_a498fa4a2b5b_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六十六条（节选）　有关的专门委员会和常务委员会工作机构可以对报送备案的规范性文件进行主动审查。
主体许可行为
-/
def check_3b295c1678ae_66 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作机构", "对报送备案的规范性文件进行主动审查"⟩
theorem rule_3b295c1678ae_66 (x : Request) :
    basis check_3b295c1678ae_66 x = .allowed ↔ established check_3b295c1678ae_66 x :=
  basis_iff check_3b295c1678ae_66 x
example : tests check_3b295c1678ae_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十条（节选）　县（市、区）人民政府可以利用政府储备用地、零星用地、空闲厂区、边角空地等闲置场地设置临时停车场。
主体许可行为
-/
def check_32af51031136_20 : Rule := ⟨.may, none, some "县（市、区）人民政府", "利用政府储备用地、零星用地、空闲厂区、边角空地等闲置场地设置临时停车场"⟩
theorem rule_32af51031136_20 (x : Request) :
    basis check_32af51031136_20 x = .allowed ↔ established check_32af51031136_20 x :=
  basis_iff check_32af51031136_20 x
example : tests check_32af51031136_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
