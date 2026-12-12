import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十五条（节选）　市、县（区）人民政府可以开发设置社会工作公益性岗位、购买社会工作服务，吸引社会工作专业人才从事居家养老服务工作。
许可条件与完整事项
-/
def check_3d1a6aedcaf1_25 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "开发设置社会工作公益性岗位、购买社会工作服务，吸引社会工作专业人才从事居家养老服务工作"⟩
theorem rule_3d1a6aedcaf1_25 (e : Evidence) :
    review check_3d1a6aedcaf1_25 e = .allowed ↔ established check_3d1a6aedcaf1_25 e :=
  established_iff check_3d1a6aedcaf1_25 e
example : tests check_3d1a6aedcaf1_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第十条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_7c2358d84109_10 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_7c2358d84109_10 (e : Evidence) :
    review check_7c2358d84109_10 e = .allowed ↔ established check_7c2358d84109_10 e :=
  established_iff check_7c2358d84109_10 e
example : tests check_7c2358d84109_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十八条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_7c2358d84109_28 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_7c2358d84109_28 (e : Evidence) :
    review check_7c2358d84109_28 e = .allowed ↔ established check_7c2358d84109_28 e :=
  established_iff check_7c2358d84109_28 e
example : tests check_7c2358d84109_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十三条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各区县人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_7c2358d84109_43 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各区县人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_7c2358d84109_43 (e : Evidence) :
    review check_7c2358d84109_43 e = .allowed ↔ established check_7c2358d84109_43 e :=
  established_iff check_7c2358d84109_43 e
example : tests check_7c2358d84109_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十九条（节选）　保护管理责任人可以聘请文物保护员，开展文物保护工作。
许可条件与完整事项
-/
def check_02008b6a3c1d_19 : Rule := ⟨.may, none, some "保护管理责任人", .none, "聘请文物保护员，开展文物保护工作"⟩
theorem rule_02008b6a3c1d_19 (e : Evidence) :
    review check_02008b6a3c1d_19 e = .allowed ↔ established check_02008b6a3c1d_19 e :=
  established_iff check_02008b6a3c1d_19 e
example : tests check_02008b6a3c1d_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十一条（节选）　保护管理责任人修缮非国有不可移动文物时，市、县（区）人民政府可以给予适当补助，补助申请由保护管理责任人根据文物级别向文物所在地的市、县（区）人民政府文物行政部门提出。
许可条件与完整事项
-/
def check_02008b6a3c1d_21 : Rule := ⟨.may, some "保护管理责任人修缮非国有不可移动文物时", some "市、县（区）人民政府", .none, "给予适当补助，补助申请由保护管理责任人根据文物级别向文物所在地的市、县（区）人民政府文物行政部门提出"⟩
theorem rule_02008b6a3c1d_21 (e : Evidence) :
    review check_02008b6a3c1d_21 e = .allowed ↔ established check_02008b6a3c1d_21 e :=
  established_iff check_02008b6a3c1d_21 e
example : tests check_02008b6a3c1d_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十二条（节选）　东港区人民政府、山海天管委会可以根据生态承载能力和安全条件合理划定露营区域。
许可条件与完整事项
-/
def check_1fb9812f3fb9_32 : Rule := ⟨.may, none, some "东港区人民政府、山海天管委会", .none, "根据生态承载能力和安全条件合理划定露营区域"⟩
theorem rule_1fb9812f3fb9_32 (e : Evidence) :
    review check_1fb9812f3fb9_32 e = .allowed ↔ established check_1fb9812f3fb9_32 e :=
  established_iff check_1fb9812f3fb9_32 e
example : tests check_1fb9812f3fb9_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十三条（节选）　市人民政府可以根据阳光海岸区域生态承载能力、生态保护以及应急管理需要，对日照海滨国家森林公园等重点区域采取限制管理措施，并提前向社会公布。
许可条件与依据
-/
def check_1fb9812f3fb9_33 : Rule := ⟨.may, none, some "市人民政府", .basis "根据阳光海岸区域生态承载能力、生态保护以及应急管理需要", "对日照海滨国家森林公园等重点区域采取限制管理措施，并提前向社会公布"⟩
theorem rule_1fb9812f3fb9_33 (e : Evidence) :
    review check_1fb9812f3fb9_33 e = .allowed ↔ established check_1fb9812f3fb9_33 e :=
  established_iff check_1fb9812f3fb9_33 e
example : tests check_1fb9812f3fb9_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
