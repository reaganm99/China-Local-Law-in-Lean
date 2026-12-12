import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十三条（节选）　市、县（市、区）人民政府可以对促进乡村旅游业发展作出贡献的集体和个人，按照国家和省有关规定依法给予表彰和奖励。
许可条件与完整事项
-/
def check_6aea984817b4_23 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "对促进乡村旅游业发展作出贡献的集体和个人，按照国家和省有关规定依法给予表彰和奖励"⟩
theorem rule_6aea984817b4_23 (e : Evidence) :
    review check_6aea984817b4_23 e = .allowed ↔ established check_6aea984817b4_23 e :=
  established_iff check_6aea984817b4_23 e
example : tests check_6aea984817b4_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十七条（节选）　市、县（市、区）人民代表大会常务委员会可以通过听取和审议营商环境专项工作报告、执法检查等方式，对优化营商环境工作进行监督，并探索区域联合协同工作监督和法律监督。
许可条件与方式
-/
def check_3a4a2cfe2c46_47 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .method "通过听取和审议营商环境专项工作报告、执法检查等方式", "对优化营商环境工作进行监督，并探索区域联合协同工作监督和法律监督"⟩
theorem rule_3a4a2cfe2c46_47 (e : Evidence) :
    review check_3a4a2cfe2c46_47 e = .allowed ↔ established check_3a4a2cfe2c46_47 e :=
  established_iff check_3a4a2cfe2c46_47 e
example : tests check_3a4a2cfe2c46_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十二条（节选）　市、县（市、区）人民政府及其文化主管部门可以根据需要，提供传承、传播场所，培养后继人才，扶持传习基地。
许可条件与完整事项
-/
def check_a13211c19c37_12 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其文化主管部门", .none, "根据需要，提供传承、传播场所，培养后继人才，扶持传习基地"⟩
theorem rule_a13211c19c37_12 (e : Evidence) :
    review check_a13211c19c37_12 e = .allowed ↔ established check_a13211c19c37_12 e :=
  established_iff check_a13211c19c37_12 e
example : tests check_a13211c19c37_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
