import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十四条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会可以聘任农村人居环境监督员，发挥日常引导和监督作用。
许可条件与完整事项
-/
def check_2d4b794c1475_44 : Rule := ⟨.may, none, some "乡（镇）人民政府、街道办事处和村（居）民委员会", .none, "聘任农村人居环境监督员，发挥日常引导和监督作用"⟩
theorem rule_2d4b794c1475_44 (e : Evidence) :
    review check_2d4b794c1475_44 e = .allowed ↔ established check_2d4b794c1475_44 e :=
  established_iff check_2d4b794c1475_44 e
example : tests check_2d4b794c1475_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第十三条（节选）　市、县（区）人民政府可以根据本行政区域内自然气候条件和火灾发生规律，决定调整森林防火期和森林高火险期，报上一级人民政府森林防火指挥机构备案，并向社会公布。
许可条件与完整事项
-/
def check_0fb1064fbee3_13 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据本行政区域内自然气候条件和火灾发生规律，决定调整森林防火期和森林高火险期，报上一级人民政府森林防火指挥机构备案，并向社会公布"⟩
theorem rule_0fb1064fbee3_13 (e : Evidence) :
    review check_0fb1064fbee3_13 e = .allowed ↔ established check_0fb1064fbee3_13 e :=
  established_iff check_0fb1064fbee3_13 e
example : tests check_0fb1064fbee3_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十六条（节选）　保护责任人有权依法合理使用革命遗址，享有获得指导、帮助、资助、培训等权利。
行使条件与完整事项
-/
def check_5db6512e4cd0_26 : Rule := ⟨.right, none, some "保护责任人", .none, "依法合理使用革命遗址，享有获得指导、帮助、资助、培训等权利"⟩
theorem rule_5db6512e4cd0_26 (e : Evidence) :
    review check_5db6512e4cd0_26 e = .entitled ↔ established check_5db6512e4cd0_26 e :=
  established_iff check_5db6512e4cd0_26 e
example : tests check_5db6512e4cd0_26 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
