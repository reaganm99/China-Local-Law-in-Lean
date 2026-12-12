import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d80fd827f5dc_7 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d80fd827f5dc_7 (e : Evidence) :
    review check_d80fd827f5dc_7 e = .allowed ↔ established check_d80fd827f5dc_7 e :=
  established_iff check_d80fd827f5dc_7 e
example : tests check_d80fd827f5dc_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十二条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d80fd827f5dc_22 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_d80fd827f5dc_22 (e : Evidence) :
    review check_d80fd827f5dc_22 e = .allowed ↔ established check_d80fd827f5dc_22 e :=
  established_iff check_d80fd827f5dc_22 e
example : tests check_d80fd827f5dc_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十三条（节选）　法制委员会审议地方性法规案时，可以邀请有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d80fd827f5dc_23 : Rule := ⟨.may, some "法制委员会审议地方性法规案时", none, .none, "邀请有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_d80fd827f5dc_23 (e : Evidence) :
    review check_d80fd827f5dc_23 e = .allowed ↔ established check_d80fd827f5dc_23 e :=
  established_iff check_d80fd827f5dc_23 e
example : tests check_d80fd827f5dc_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十九条（节选）　法律规定的机关和有关组织可以对污染环境、破坏资源等损害社会公共利益的行为提起诉讼，要求有关责任主体承担停止侵害、排除妨碍、消除危险、恢复原状和赔偿损失等责任。
许可条件与完整事项
-/
def check_bc8565d3c73d_59 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "对污染环境、破坏资源等损害社会公共利益的行为提起诉讼，要求有关责任主体承担停止侵害、排除妨碍、消除危险、恢复原状和赔偿损失等责任"⟩
theorem rule_bc8565d3c73d_59 (e : Evidence) :
    review check_bc8565d3c73d_59 e = .allowed ↔ established check_bc8565d3c73d_59 e :=
  established_iff check_bc8565d3c73d_59 e
example : tests check_bc8565d3c73d_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三十一条（节选）　市、县（区）住房和城乡建设部门可以建立生活垃圾分类管理监督评价制度，聘请社会监督员，对生活垃圾分类管理责任人和从事生活垃圾分类收集、运输、处置服务的单位进行监督、测评，并及时向社会公布监督情况和测评结果。
许可条件与完整事项
-/
def check_b347e2929cd9_31 : Rule := ⟨.may, none, some "市、县（区）住房和城乡建设部门", .none, "建立生活垃圾分类管理监督评价制度，聘请社会监督员，对生活垃圾分类管理责任人和从事生活垃圾分类收集、运输、处置服务的单位进行监督、测评，并及时向社会公布监督情况和测评结果"⟩
theorem rule_b347e2929cd9_31 (e : Evidence) :
    review check_b347e2929cd9_31 e = .allowed ↔ established check_b347e2929cd9_31 e :=
  established_iff check_b347e2929cd9_31 e
example : tests check_b347e2929cd9_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十二条（节选）　有条件的企业可以设立企业科学技术开发基金，该项基金由企业税后留利的生产发展基金中提取的资金、企业技术贸易收入、新产品减免税金、按销售收入一定比例提取的资金组成。
许可条件与完整事项
-/
def check_01507dc4aa16_32 : Rule := ⟨.may, none, some "有条件的企业", .none, "设立企业科学技术开发基金，该项基金由企业税后留利的生产发展基金中提取的资金、企业技术贸易收入、新产品减免税金、按销售收入一定比例提取的资金组成"⟩
theorem rule_01507dc4aa16_32 (e : Evidence) :
    review check_01507dc4aa16_32 e = .allowed ↔ established check_01507dc4aa16_32 e :=
  established_iff check_01507dc4aa16_32 e
example : tests check_01507dc4aa16_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十八条（节选）　有关部门和企事业单位可以聘用退（离）休科学技术人员参与专业技术工作，并给予合理报酬。
许可条件与完整事项
-/
def check_01507dc4aa16_38 : Rule := ⟨.may, none, some "有关部门和企事业单位", .none, "聘用退（离）休科学技术人员参与专业技术工作，并给予合理报酬"⟩
theorem rule_01507dc4aa16_38 (e : Evidence) :
    review check_01507dc4aa16_38 e = .allowed ↔ established check_01507dc4aa16_38 e :=
  established_iff check_01507dc4aa16_38 e
example : tests check_01507dc4aa16_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
