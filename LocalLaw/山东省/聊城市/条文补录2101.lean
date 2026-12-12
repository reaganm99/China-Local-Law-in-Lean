import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第十条（节选）　乡镇人民政府、街道办事处可以组织开展具有本地特色的全民健身活动。
许可条件与完整事项
-/
def check_b5d95046d618_10 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "组织开展具有本地特色的全民健身活动"⟩
theorem rule_b5d95046d618_10 (e : Evidence) :
    review check_b5d95046d618_10 e = .allowed ↔ established check_b5d95046d618_10 e :=
  established_iff check_b5d95046d618_10 e
example : tests check_b5d95046d618_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十九条（节选）　教育和体育、财政等部门可以通过提供赛事资源、资金支持、宣传推广、设施共享等措施，支持社会力量举办体育赛事，培育体育赛事品牌。
许可条件与方式
-/
def check_b5d95046d618_29 : Rule := ⟨.may, none, some "教育和体育、财政等部门", .method "通过提供赛事资源、资金支持、宣传推广、设施共享等措施", "支持社会力量举办体育赛事，培育体育赛事品牌"⟩
theorem rule_b5d95046d618_29 (e : Evidence) :
    review check_b5d95046d618_29 e = .allowed ↔ established check_b5d95046d618_29 e :=
  established_iff check_b5d95046d618_29 e
example : tests check_b5d95046d618_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十九条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_8cc1596624e5_29 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_8cc1596624e5_29 (e : Evidence) :
    review check_8cc1596624e5_29 e = .allowed ↔ established check_8cc1596624e5_29 e :=
  established_iff check_8cc1596624e5_29 e
example : tests check_8cc1596624e5_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十三条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出地方性法规解释要求。
许可条件与完整事项
-/
def check_8cc1596624e5_43 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出地方性法规解释要求"⟩
theorem rule_8cc1596624e5_43 (e : Evidence) :
    review check_8cc1596624e5_43 e = .allowed ↔ established check_8cc1596624e5_43 e :=
  established_iff check_8cc1596624e5_43 e
example : tests check_8cc1596624e5_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十八条（节选）　连锁经营机构设置招牌的，可以沿用统一的设计风格和色调，并与建（构）筑物外立面造型、街区文化特色、周边景观相协调。
许可条件与完整事项
-/
def check_6686af0e959d_28 : Rule := ⟨.may, some "连锁经营机构设置招牌的", none, .none, "沿用统一的设计风格和色调，并与建（构）筑物外立面造型、街区文化特色、周边景观相协调"⟩
theorem rule_6686af0e959d_28 (e : Evidence) :
    review check_6686af0e959d_28 e = .allowed ↔ established check_6686af0e959d_28 e :=
  established_iff check_6686af0e959d_28 e
example : tests check_6686af0e959d_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十条（节选）　街道办事处、居民委员会、村民委员会可以从热心公益的人员中聘请文明行为义务协管员、监督员，做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。
许可条件与完整事项
-/
def check_fe26c23acc48_40 : Rule := ⟨.may, none, some "街道办事处、居民委员会、村民委员会", .none, "从热心公益的人员中聘请文明行为义务协管员、监督员，做好文明行为宣传和不文明行为劝阻、制止、纠正等工作"⟩
theorem rule_fe26c23acc48_40 (e : Evidence) :
    review check_fe26c23acc48_40 e = .allowed ↔ established check_fe26c23acc48_40 e :=
  established_iff check_fe26c23acc48_40 e
example : tests check_fe26c23acc48_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第六条（节选）　市、县（市、区）人民政府根据国家、省依法批准的流域水生态环境保护规划和本行政区域实际需要，可以组织编制本行政区域的水生态环境保护规划。
许可条件与完整事项
-/
def check_c05b328b2e02_6 : Rule := ⟨.may, some "市、县（市、区）人民政府根据国家、省依法批准的流域水生态环境保护规划和本行政区域实际需要", none, .none, "组织编制本行政区域的水生态环境保护规划"⟩
theorem rule_c05b328b2e02_6 (e : Evidence) :
    review check_c05b328b2e02_6 e = .allowed ↔ established check_c05b328b2e02_6 e :=
  established_iff check_c05b328b2e02_6 e
example : tests check_c05b328b2e02_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十四条（节选）　火灾现场总指挥根据扑救火灾的需要，有权划定警戒区，实行局部交通管制。
行使条件与完整事项
-/
def check_3c46f8904565_34 : Rule := ⟨.right, some "火灾现场总指挥根据扑救火灾的需要", none, .none, "划定警戒区，实行局部交通管制"⟩
theorem rule_3c46f8904565_34 (e : Evidence) :
    review check_3c46f8904565_34 e = .entitled ↔ established check_3c46f8904565_34 e :=
  established_iff check_3c46f8904565_34 e
example : tests check_3c46f8904565_34 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四十一条（节选）　县（市、区）消防救援部门可以根据消防工作需要和乡镇人民政府、街道办事处的承接条件，征求乡镇人民政府、街道办事处意见并报县（市、区）人民政府审核批准，依法委托乡镇人民政府、街道办事处开展现场检查、调查取证、应急处置等消防安全执法活动。
许可条件与依据
-/
def check_3c46f8904565_41 : Rule := ⟨.may, none, some "县（市、区）消防救援部门", .basis "根据消防工作需要和乡镇人民政府、街道办事处的承接条件", "征求乡镇人民政府、街道办事处意见并报县（市、区）人民政府审核批准，依法委托乡镇人民政府、街道办事处开展现场检查、调查取证、应急处置等消防安全执法活动"⟩
theorem rule_3c46f8904565_41 (e : Evidence) :
    review check_3c46f8904565_41 e = .allowed ↔ established check_3c46f8904565_41 e :=
  established_iff check_3c46f8904565_41 e
example : tests check_3c46f8904565_41 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
