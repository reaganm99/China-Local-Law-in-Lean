import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十五条（节选）　村民委员会可以采用公开竞聘等方式聘用保洁员，并明确职责，向其支付报酬。
许可条件与完整事项
-/
def check_cf4c0f4f1741_15 : Rule := ⟨.may, none, some "村民委员会", .none, "采用公开竞聘等方式聘用保洁员，并明确职责，向其支付报酬"⟩
theorem rule_cf4c0f4f1741_15 (e : Evidence) :
    review check_cf4c0f4f1741_15 e = .allowed ↔ established check_cf4c0f4f1741_15 e :=
  established_iff check_cf4c0f4f1741_15 e
example : tests check_cf4c0f4f1741_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十五条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_91a94061c1d1_25 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_91a94061c1d1_25 (e : Evidence) :
    review check_91a94061c1d1_25 e = .allowed ↔ established check_91a94061c1d1_25 e :=
  established_iff check_91a94061c1d1_25 e
example : tests check_91a94061c1d1_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规的解释要求。
许可条件与完整事项
-/
def check_91a94061c1d1_67 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规的解释要求"⟩
theorem rule_91a94061c1d1_67 (e : Evidence) :
    review check_91a94061c1d1_67 e = .allowed ↔ established check_91a94061c1d1_67 e :=
  established_iff check_91a94061c1d1_67 e
example : tests check_91a94061c1d1_67 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十六条（节选）　市人民政府市容和环境卫生行政主管部门可以会同自然资源、住房城乡建设、生态环境、市场监督管理等主管部门，编制本行政区域的城市容貌标准，报市人民政府批准并向社会公布后实施。
许可条件与完整事项
-/
def check_e4f9fb83b21e_16 : Rule := ⟨.may, none, some "市人民政府市容和环境卫生行政主管部门", .none, "会同自然资源、住房城乡建设、生态环境、市场监督管理等主管部门，编制本行政区域的城市容貌标准，报市人民政府批准并向社会公布后实施"⟩
theorem rule_e4f9fb83b21e_16 (e : Evidence) :
    review check_e4f9fb83b21e_16 e = .allowed ↔ established check_e4f9fb83b21e_16 e :=
  established_iff check_e4f9fb83b21e_16 e
example : tests check_e4f9fb83b21e_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十五条（节选）　经市、县级人民政府批准，市容和环境卫生行政主管部门可以根据工作需要配置市容和环境卫生管理执法协管员，配合执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作。
许可条件与完整事项
-/
def check_e4f9fb83b21e_55 : Rule := ⟨.may, some "经市、县级人民政府批准", some "市容和环境卫生行政主管部门", .none, "根据工作需要配置市容和环境卫生管理执法协管员，配合执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作"⟩
theorem rule_e4f9fb83b21e_55 (e : Evidence) :
    review check_e4f9fb83b21e_55 e = .allowed ↔ established check_e4f9fb83b21e_55 e :=
  established_iff check_e4f9fb83b21e_55 e
example : tests check_e4f9fb83b21e_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十八条（节选）　市、县（市、区）人民代表大会常务委员会可以与周边市、县（市、区）人民代表大会常务委员会建立监督协同机制，协同开展执法检查，加强对暴雨灾害预警与响应工作的监督。
许可条件与完整事项
-/
def check_4ea2c4fcaf04_38 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .none, "与周边市、县（市、区）人民代表大会常务委员会建立监督协同机制，协同开展执法检查，加强对暴雨灾害预警与响应工作的监督"⟩
theorem rule_4ea2c4fcaf04_38 (e : Evidence) :
    review check_4ea2c4fcaf04_38 e = .allowed ↔ established check_4ea2c4fcaf04_38 e :=
  established_iff check_4ea2c4fcaf04_38 e
example : tests check_4ea2c4fcaf04_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十七条（节选）　住房城乡建设主管部门可以会同有关部门为海绵城市设施运营维护主体提供技术指导，定期对海绵城市设施运营维护情况进行评估。
许可条件与完整事项
-/
def check_28e0f18d3994_27 : Rule := ⟨.may, none, some "住房城乡建设主管部门", .none, "会同有关部门为海绵城市设施运营维护主体提供技术指导，定期对海绵城市设施运营维护情况进行评估"⟩
theorem rule_28e0f18d3994_27 (e : Evidence) :
    review check_28e0f18d3994_27 e = .allowed ↔ established check_28e0f18d3994_27 e :=
  established_iff check_28e0f18d3994_27 e
example : tests check_28e0f18d3994_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十一条（节选）　校园足球特色学校以及其他有条件的学校可以通过各级足球协会的注册系统成立校园足球俱乐部，推动本校优秀青少年球员前往国内外职业足球俱乐部梯队发展。
许可条件与完整事项
-/
def check_3a98f472df22_21 : Rule := ⟨.may, none, some "校园足球特色学校以及其他有条件的学校", .none, "通过各级足球协会的注册系统成立校园足球俱乐部，推动本校优秀青少年球员前往国内外职业足球俱乐部梯队发展"⟩
theorem rule_3a98f472df22_21 (e : Evidence) :
    review check_3a98f472df22_21 e = .allowed ↔ established check_3a98f472df22_21 e :=
  established_iff check_3a98f472df22_21 e
example : tests check_3a98f472df22_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
