import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第九条（节选）　保护区管理机构可以依法接受公民、法人和其他组织的捐赠、资助，用于江西阳际峰保护区的保护和管理。
许可条件与完整事项
-/
def check_af16bb8c4a13_9 : Rule := ⟨.may, none, some "保护区管理机构", .none, "依法接受公民、法人和其他组织的捐赠、资助，用于江西阳际峰保护区的保护和管理"⟩
theorem rule_af16bb8c4a13_9 (e : Evidence) :
    review check_af16bb8c4a13_9 e = .allowed ↔ established check_af16bb8c4a13_9 e :=
  established_iff check_af16bb8c4a13_9 e
example : tests check_af16bb8c4a13_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第十六条（节选）　市人民政府可以根据文明行为促进工作需要，确定对其他不文明行为进行重点治理。
许可条件与依据
-/
def check_5847a1d72e0f_16 : Rule := ⟨.may, none, some "市人民政府", .basis "根据文明行为促进工作需要", "确定对其他不文明行为进行重点治理"⟩
theorem rule_5847a1d72e0f_16 (e : Evidence) :
    review check_5847a1d72e0f_16 e = .allowed ↔ established check_5847a1d72e0f_16 e :=
  established_iff check_5847a1d72e0f_16 e
example : tests check_5847a1d72e0f_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十四条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释的要求。
许可条件与完整事项
-/
def check_ac889c8e4b5b_54 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释的要求"⟩
theorem rule_ac889c8e4b5b_54 (e : Evidence) :
    review check_ac889c8e4b5b_54 e = .allowed ↔ established check_ac889c8e4b5b_54 e :=
  established_iff check_ac889c8e4b5b_54 e
example : tests check_ac889c8e4b5b_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
