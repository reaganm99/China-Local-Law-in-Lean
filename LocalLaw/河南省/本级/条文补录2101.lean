import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十三条（节选）　各片区管委会可以委托专业机构承担决策咨询、风险评估、公共服务等事务，提高自贸试验区行政决策和公共服务水平质量。
许可条件与完整事项
-/
def check_47349151b751_13 : Rule := ⟨.may, none, some "各片区管委会", .none, "委托专业机构承担决策咨询、风险评估、公共服务等事务，提高自贸试验区行政决策和公共服务水平质量"⟩
theorem rule_47349151b751_13 (e : Evidence) :
    review check_47349151b751_13 e = .allowed ↔ established check_47349151b751_13 e :=
  established_iff check_47349151b751_13 e
example : tests check_47349151b751_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第二十二条（节选）　县级以上人民政府可以通过建设标准化厂房、购买通用设备等方式，支持中小微企业发展。
许可条件与方式
-/
def check_5c94361fb9ef_22 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过建设标准化厂房、购买通用设备等方式", "支持中小微企业发展"⟩
theorem rule_5c94361fb9ef_22 (e : Evidence) :
    review check_5c94361fb9ef_22 e = .allowed ↔ established check_5c94361fb9ef_22 e :=
  established_iff check_5c94361fb9ef_22 e
example : tests check_5c94361fb9ef_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二十七条（节选）　专门委员会举行会议时，省人民代表大会常务委员会主任会议组成人员可以出席会议，指导专门委员会工作。
许可条件与完整事项
-/
def check_5030e1fb82bc_27 : Rule := ⟨.may, some "专门委员会举行会议时", some "省人民代表大会常务委员会主任会议组成人员", .none, "出席会议，指导专门委员会工作"⟩
theorem rule_5030e1fb82bc_27 (e : Evidence) :
    review check_5030e1fb82bc_27 e = .allowed ↔ established check_5030e1fb82bc_27 e :=
  established_iff check_5030e1fb82bc_27 e
example : tests check_5030e1fb82bc_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第六条（节选）　省人大常委会可以组织评选优秀代表建议、批评和意见，对承办代表建议、批评和意见工作成绩显著的单位、个人予以表彰。
许可条件与完整事项
-/
def check_399f28a2a29b_6 : Rule := ⟨.may, none, some "省人大常委会", .none, "组织评选优秀代表建议、批评和意见，对承办代表建议、批评和意见工作成绩显著的单位、个人予以表彰"⟩
theorem rule_399f28a2a29b_6 (e : Evidence) :
    review check_399f28a2a29b_6 e = .allowed ↔ established check_399f28a2a29b_6 e :=
  established_iff check_399f28a2a29b_6 e
example : tests check_399f28a2a29b_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十八条（节选）　省人大常委会主任会议可以确定部分承办单位向省人大常委会报告本年度办理代表建议、批评和意见的情况。
许可条件与完整事项
-/
def check_399f28a2a29b_28 : Rule := ⟨.may, none, some "省人大常委会主任会议", .none, "确定部分承办单位向省人大常委会报告本年度办理代表建议、批评和意见的情况"⟩
theorem rule_399f28a2a29b_28 (e : Evidence) :
    review check_399f28a2a29b_28 e = .allowed ↔ established check_399f28a2a29b_28 e :=
  established_iff check_399f28a2a29b_28 e
example : tests check_399f28a2a29b_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十四条（节选）　主任会议可以根据专项工作报告中的建议、常委会组成人员的审议意见，提出有关重大问题决定的议案，提请省人大常委会审议。
许可条件与依据
-/
def check_eeb93629a5ec_34 : Rule := ⟨.may, none, some "主任会议", .basis "根据专项工作报告中的建议、常委会组成人员的审议意见", "提出有关重大问题决定的议案，提请省人大常委会审议"⟩
theorem rule_eeb93629a5ec_34 (e : Evidence) :
    review check_eeb93629a5ec_34 e = .allowed ↔ established check_eeb93629a5ec_34 e :=
  established_iff check_eeb93629a5ec_34 e
example : tests check_eeb93629a5ec_34 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十六条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_f58f26040028_26 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_f58f26040028_26 (e : Evidence) :
    review check_f58f26040028_26 e = .allowed ↔ established check_f58f26040028_26 e :=
  established_iff check_f58f26040028_26 e
example : tests check_f58f26040028_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十一条（节选）　联席会议可以根据会议内容邀请企业负责人或其他有关人员参加。
许可条件与完整事项
-/
def check_f0fc8ef0cdff_21 : Rule := ⟨.may, none, some "联席会议", .none, "根据会议内容邀请企业负责人或其他有关人员参加"⟩
theorem rule_f0fc8ef0cdff_21 (e : Evidence) :
    review check_f0fc8ef0cdff_21 e = .allowed ↔ established check_f0fc8ef0cdff_21 e :=
  established_iff check_f0fc8ef0cdff_21 e
example : tests check_f0fc8ef0cdff_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第八十五条（节选）　县级以上人民代表大会常务委员会可以采取听取和审议行政机关、监察机关、审判机关、检察机关专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、专题调研、特定问题调查等法律监督方式，加强对优化营商环境工作的监督。
许可条件与完整事项
-/
def check_691b26ad3739_85 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .none, "采取听取和审议行政机关、监察机关、审判机关、检察机关专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、专题调研、特定问题调查等法律监督方式，加强对优化营商环境工作的监督"⟩
theorem rule_691b26ad3739_85 (e : Evidence) :
    review check_691b26ad3739_85 e = .allowed ↔ established check_691b26ad3739_85 e :=
  established_iff check_691b26ad3739_85 e
example : tests check_691b26ad3739_85 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十条（节选）　县级以上人民政府科学技术行政部门可以采取向科技型中小企业发放科技创新券等补助方式，支持科技创新和科技成果转化。
许可条件与方式
-/
def check_42ea0b1b1720_30 : Rule := ⟨.may, none, some "县级以上人民政府科学技术行政部门", .method "采取向科技型中小企业发放科技创新券等补助方式", "支持科技创新和科技成果转化"⟩
theorem rule_42ea0b1b1720_30 (e : Evidence) :
    review check_42ea0b1b1720_30 e = .allowed ↔ established check_42ea0b1b1720_30 e :=
  established_iff check_42ea0b1b1720_30 e
example : tests check_42ea0b1b1720_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十六条（节选）　高等院校、科研机构以及企事业单位的科技人员可以依法采取创办、联办高新技术企业等方式，转化高新技术成果。
许可条件与完整事项
-/
def check_5e5278600723_36 : Rule := ⟨.may, none, some "高等院校、科研机构以及企事业单位的科技人员", .none, "依法采取创办、联办高新技术企业等方式，转化高新技术成果"⟩
theorem rule_5e5278600723_36 (e : Evidence) :
    review check_5e5278600723_36 e = .allowed ↔ established check_5e5278600723_36 e :=
  established_iff check_5e5278600723_36 e
example : tests check_5e5278600723_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十八条（节选）　县级以上人民政府可以依法组织符合条件的高新技术企业发行中小企业集合债券和集合票据，探索发行符合战略性新兴产业领域的高新技术企业高收益债券。
许可条件与完整事项
-/
def check_5e5278600723_48 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "依法组织符合条件的高新技术企业发行中小企业集合债券和集合票据，探索发行符合战略性新兴产业领域的高新技术企业高收益债券"⟩
theorem rule_5e5278600723_48 (e : Evidence) :
    review check_5e5278600723_48 e = .allowed ↔ established check_5e5278600723_48 e :=
  established_iff check_5e5278600723_48 e
example : tests check_5e5278600723_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五十七条（节选）　省、设区的市人民政府可以设立养老服务产业基金，引导国有资本、社会资本广泛参与养老服务发展。
许可条件与完整事项
-/
def check_6c7ad6bbc85f_57 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "设立养老服务产业基金，引导国有资本、社会资本广泛参与养老服务发展"⟩
theorem rule_6c7ad6bbc85f_57 (e : Evidence) :
    review check_6c7ad6bbc85f_57 e = .allowed ↔ established check_6c7ad6bbc85f_57 e :=
  established_iff check_6c7ad6bbc85f_57 e
example : tests check_6c7ad6bbc85f_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第八条（节选）　县级以上人民政府根据实际情况，可以在不同的农业区域建立农业机械化示范基地，引导农民和农业生产服务组织使用先进、适用的农业机械。
许可条件与完整事项
-/
def check_479d8f8e07ee_8 : Rule := ⟨.may, some "县级以上人民政府根据实际情况", none, .none, "在不同的农业区域建立农业机械化示范基地，引导农民和农业生产服务组织使用先进、适用的农业机械"⟩
theorem rule_479d8f8e07ee_8 (e : Evidence) :
    review check_479d8f8e07ee_8 e = .allowed ↔ established check_479d8f8e07ee_8 e :=
  established_iff check_479d8f8e07ee_8 e
example : tests check_479d8f8e07ee_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第四十九条（节选）　经省人民政府批准，县级以上交通运输主管部门可以在县道和乡道上设置超限车辆检测站（点）。
许可条件与完整事项
-/
def check_9104310cc12f_49 : Rule := ⟨.may, some "经省人民政府批准", some "县级以上交通运输主管部门", .none, "在县道和乡道上设置超限车辆检测站（点）"⟩
theorem rule_9104310cc12f_49 (e : Evidence) :
    review check_9104310cc12f_49 e = .allowed ↔ established check_9104310cc12f_49 e :=
  established_iff check_9104310cc12f_49 e
example : tests check_9104310cc12f_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第七条（节选）　设区的市、县（市、区）人民政府以及济源产城融合示范区、郑州航空港经济综合实验区管理机构可以根据经济社会发展需要，探索与省医学科学院融合发展的新型合作模式，形成共建共享、优势互补、互利共赢的发展格局。
许可条件与依据
-/
def check_724feb0f9d73_7 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府以及济源产城融合示范区、郑州航空港经济综合实验区管理机构", .basis "根据经济社会发展需要", "探索与省医学科学院融合发展的新型合作模式，形成共建共享、优势互补、互利共赢的发展格局"⟩
theorem rule_724feb0f9d73_7 (e : Evidence) :
    review check_724feb0f9d73_7 e = .allowed ↔ established check_724feb0f9d73_7 e :=
  established_iff check_724feb0f9d73_7 e
example : tests check_724feb0f9d73_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府可以结合当地经济发展水平和财力状况，对享受就餐服务的老年人给予适当就餐补贴，对享受送餐上门的老年人给予适当送餐补贴。
许可条件与依据
-/
def check_29f7a5152ef7_12 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .basis "结合当地经济发展水平和财力状况", "对享受就餐服务的老年人给予适当就餐补贴，对享受送餐上门的老年人给予适当送餐补贴"⟩
theorem rule_29f7a5152ef7_12 (e : Evidence) :
    review check_29f7a5152ef7_12 e = .allowed ↔ established check_29f7a5152ef7_12 e :=
  established_iff check_29f7a5152ef7_12 e
example : tests check_29f7a5152ef7_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十一条（节选）　各级人民代表大会常务委员会主任会议可以委托本级人民代表大会常务委员会的办事机构组织代表进行专题视察。
许可条件与完整事项
-/
def check_79487aff9e8d_11 : Rule := ⟨.may, none, some "各级人民代表大会常务委员会主任会议", .none, "委托本级人民代表大会常务委员会的办事机构组织代表进行专题视察"⟩
theorem rule_79487aff9e8d_11 (e : Evidence) :
    review check_79487aff9e8d_11 e = .allowed ↔ established check_79487aff9e8d_11 e :=
  established_iff check_79487aff9e8d_11 e
example : tests check_79487aff9e8d_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二十一条（节选）　县级以上人民政府可以根据本行政区域行业特点和固体废物减量化要求，确定工业固体废物分行业减量措施。
许可条件与依据
-/
def check_044d9136fc0b_21 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据本行政区域行业特点和固体废物减量化要求", "确定工业固体废物分行业减量措施"⟩
theorem rule_044d9136fc0b_21 (e : Evidence) :
    review check_044d9136fc0b_21 e = .allowed ↔ established check_044d9136fc0b_21 e :=
  established_iff check_044d9136fc0b_21 e
example : tests check_044d9136fc0b_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十一条（节选）　土地管理部门可以按照有关规定，聘请土地监察专员。
许可条件与依据
-/
def check_da4667a964d0_11 : Rule := ⟨.may, none, some "土地管理部门", .basis "按照有关规定", "聘请土地监察专员"⟩
theorem rule_da4667a964d0_11 (e : Evidence) :
    review check_da4667a964d0_11 e = .allowed ↔ established check_da4667a964d0_11 e :=
  established_iff check_da4667a964d0_11 e
example : tests check_da4667a964d0_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十五条（节选）　省、设区的市人民政府可以根据国土空间规划、区域土壤污染状况等，划定土壤污染防治重点区域，制定并实施重点区域土壤污染综合治理方案。
许可条件与完整事项
-/
def check_e299141fd178_15 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "根据国土空间规划、区域土壤污染状况等，划定土壤污染防治重点区域，制定并实施重点区域土壤污染综合治理方案"⟩
theorem rule_e299141fd178_15 (e : Evidence) :
    review check_e299141fd178_15 e = .allowed ↔ established check_e299141fd178_15 e :=
  established_iff check_e299141fd178_15 e
example : tests check_e299141fd178_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十三条（节选）　实施风险管控、修复活动前，县级以上人民政府有关部门有权根据实际情况，要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散等措施。
行使条件与依据
-/
def check_e299141fd178_33 : Rule := ⟨.right, some "实施风险管控、修复活动前", some "县级以上人民政府有关部门", .basis "根据实际情况", "要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散等措施"⟩
theorem rule_e299141fd178_33 (e : Evidence) :
    review check_e299141fd178_33 e = .entitled ↔ established check_e299141fd178_33 e :=
  established_iff check_e299141fd178_33 e
example : tests check_e299141fd178_33 =
    [.entitled, .outside, .outside, .outside, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十三条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8f72b9c1c125_23 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8f72b9c1c125_23 (e : Evidence) :
    review check_8f72b9c1c125_23 e = .allowed ↔ established check_8f72b9c1c125_23 e :=
  established_iff check_8f72b9c1c125_23 e
example : tests check_8f72b9c1c125_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十五条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_8f72b9c1c125_45 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_8f72b9c1c125_45 (e : Evidence) :
    review check_8f72b9c1c125_45 e = .allowed ↔ established check_8f72b9c1c125_45 e :=
  established_iff check_8f72b9c1c125_45 e
example : tests check_8f72b9c1c125_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十六条（节选）　省人民代表大会常务委员会法制工作委员会可以对有关地方性法规具体问题的书面请示、询问进行研究，予以答复。
许可条件与完整事项
-/
def check_8f72b9c1c125_86 : Rule := ⟨.may, none, some "省人民代表大会常务委员会法制工作委员会", .none, "对有关地方性法规具体问题的书面请示、询问进行研究，予以答复"⟩
theorem rule_8f72b9c1c125_86 (e : Evidence) :
    review check_8f72b9c1c125_86 e = .allowed ↔ established check_8f72b9c1c125_86 e :=
  established_iff check_8f72b9c1c125_86 e
example : tests check_8f72b9c1c125_86 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四十三条（节选）　省和设区的市人民政府负有安全生产监督管理职责的部门可以在法定职权范围内依法将有关安全生产的行政许可事项委托下一级人民政府负有安全生产监督管理职责的部门实施，并对委托行为的后果承担法律责任。
许可条件与完整事项
-/
def check_7112b0c8b543_43 : Rule := ⟨.may, none, some "省和设区的市人民政府负有安全生产监督管理职责的部门", .none, "在法定职权范围内依法将有关安全生产的行政许可事项委托下一级人民政府负有安全生产监督管理职责的部门实施，并对委托行为的后果承担法律责任"⟩
theorem rule_7112b0c8b543_43 (e : Evidence) :
    review check_7112b0c8b543_43 e = .allowed ↔ established check_7112b0c8b543_43 e :=
  established_iff check_7112b0c8b543_43 e
example : tests check_7112b0c8b543_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十八条（节选）　县级以上人民政府可以依法制定优惠政策，鼓励房地产开发企业按照政府制定的规划，配套建设中小学校。
许可条件与完整事项
-/
def check_4f5560a58513_18 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "依法制定优惠政策，鼓励房地产开发企业按照政府制定的规划，配套建设中小学校"⟩
theorem rule_4f5560a58513_18 (e : Evidence) :
    review check_4f5560a58513_18 e = .allowed ↔ established check_4f5560a58513_18 e :=
  established_iff check_4f5560a58513_18 e
example : tests check_4f5560a58513_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十二条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_f1c7849e8b92_12 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_f1c7849e8b92_12 (e : Evidence) :
    review check_f1c7849e8b92_12 e = .allowed ↔ established check_f1c7849e8b92_12 e :=
  established_iff check_f1c7849e8b92_12 e
example : tests check_f1c7849e8b92_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十五条（节选）　主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见，并加强对重点督促办理工作的统筹协调。
许可条件与完整事项
-/
def check_f1c7849e8b92_45 : Rule := ⟨.may, none, some "主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见，并加强对重点督促办理工作的统筹协调"⟩
theorem rule_f1c7849e8b92_45 (e : Evidence) :
    review check_f1c7849e8b92_45 e = .allowed ↔ established check_f1c7849e8b92_45 e :=
  established_iff check_f1c7849e8b92_45 e
example : tests check_f1c7849e8b92_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十五条（节选）　县级以上的地方各级人民代表大会闭会期间，可以由本级人民代表大会常务委员会补选上一级人民代表大会代表。
许可条件与完整事项
-/
def check_e172c3ca7463_55 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会闭会期间", none, .none, "由本级人民代表大会常务委员会补选上一级人民代表大会代表"⟩
theorem rule_e172c3ca7463_55 (e : Evidence) :
    review check_e172c3ca7463_55 e = .allowed ↔ established check_e172c3ca7463_55 e :=
  established_iff check_e172c3ca7463_55 e
example : tests check_e172c3ca7463_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二十一条（节选）　农业技术推广机构、农业科研单位和有关学校根据农村经济发展的需要，可以围绕农业技术推广开展服务，兴办经营实体，增强自身的实力和活力。
许可条件与完整事项
-/
def check_961dcc051eac_21 : Rule := ⟨.may, some "农业技术推广机构、农业科研单位和有关学校根据农村经济发展的需要", none, .none, "围绕农业技术推广开展服务，兴办经营实体，增强自身的实力和活力"⟩
theorem rule_961dcc051eac_21 (e : Evidence) :
    review check_961dcc051eac_21 e = .allowed ↔ established check_961dcc051eac_21 e :=
  established_iff check_961dcc051eac_21 e
example : tests check_961dcc051eac_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二十三条（节选）　农民技术人员经考核符合条件的，可以按照有关规定授予相应的技术职称，并发给证书。
许可条件与完整事项
-/
def check_961dcc051eac_23 : Rule := ⟨.may, some "农民技术人员经考核符合条件的", none, .none, "按照有关规定授予相应的技术职称，并发给证书"⟩
theorem rule_961dcc051eac_23 (e : Evidence) :
    review check_961dcc051eac_23 e = .allowed ↔ established check_961dcc051eac_23 e :=
  established_iff check_961dcc051eac_23 e
example : tests check_961dcc051eac_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第七条（节选）　本省各级人民代表大会常务委员会可以通过人大代表联络站、全过程人民民主基层示范点等载体，开展代表活动，扩大代表对监督工作的参与，充分发挥代表作用。
许可条件与完整事项
-/
def check_139da42093eb_7 : Rule := ⟨.may, none, some "本省各级人民代表大会常务委员会", .none, "通过人大代表联络站、全过程人民民主基层示范点等载体，开展代表活动，扩大代表对监督工作的参与，充分发挥代表作用"⟩
theorem rule_139da42093eb_7 (e : Evidence) :
    review check_139da42093eb_7 e = .allowed ↔ established check_139da42093eb_7 e :=
  established_iff check_139da42093eb_7 e
example : tests check_139da42093eb_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十条（节选）　本省各级人民代表大会常务委员会根据需要，可以建立监督工作协调机制，通过召开会议等方式，动态掌握监督工作计划执行情况，统筹推进监督工作。
许可条件与完整事项
-/
def check_139da42093eb_10 : Rule := ⟨.may, some "本省各级人民代表大会常务委员会根据需要", none, .none, "建立监督工作协调机制，通过召开会议等方式，动态掌握监督工作计划执行情况，统筹推进监督工作"⟩
theorem rule_139da42093eb_10 (e : Evidence) :
    review check_139da42093eb_10 e = .allowed ↔ established check_139da42093eb_10 e :=
  established_iff check_139da42093eb_10 e
example : tests check_139da42093eb_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十二条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_139da42093eb_22 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_139da42093eb_22 (e : Evidence) :
    review check_139da42093eb_22 e = .allowed ↔ established check_139da42093eb_22 e :=
  established_iff check_139da42093eb_22 e
example : tests check_139da42093eb_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十五条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_139da42093eb_45 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_139da42093eb_45 (e : Evidence) :
    review check_139da42093eb_45 e = .allowed ↔ established check_139da42093eb_45 e :=
  established_iff check_139da42093eb_45 e
example : tests check_139da42093eb_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十六条（节选）　执法检查组根据工作需要，可以邀请有关专家学者提供专业咨询意见，协助执法检查工作。
许可条件与完整事项
-/
def check_139da42093eb_46 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请有关专家学者提供专业咨询意见，协助执法检查工作"⟩
theorem rule_139da42093eb_46 (e : Evidence) :
    review check_139da42093eb_46 e = .allowed ↔ established check_139da42093eb_46 e :=
  established_iff check_139da42093eb_46 e
example : tests check_139da42093eb_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十一条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_139da42093eb_61 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_139da42093eb_61 (e : Evidence) :
    review check_139da42093eb_61 e = .entitled ↔ established check_139da42093eb_61 e :=
  established_iff check_139da42093eb_61 e
example : tests check_139da42093eb_61 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十五条（节选）　主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_139da42093eb_65 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_139da42093eb_65 (e : Evidence) :
    review check_139da42093eb_65 e = .allowed ↔ established check_139da42093eb_65 e :=
  established_iff check_139da42093eb_65 e
example : tests check_139da42093eb_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第六条（节选）　县级以上人民政府有关行政监督部门在监督招标投标活动过程中发生管辖争议的，可以由同级人民政府发展计划部门协调解决；
许可条件与完整事项
-/
def check_25a91bd07b24_6 : Rule := ⟨.may, some "县级以上人民政府有关行政监督部门在监督招标投标活动过程中发生管辖争议的", none, .none, "由同级人民政府发展计划部门协调解决"⟩
theorem rule_25a91bd07b24_6 (e : Evidence) :
    review check_25a91bd07b24_6 e = .allowed ↔ established check_25a91bd07b24_6 e :=
  established_iff check_25a91bd07b24_6 e
example : tests check_25a91bd07b24_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十条（节选）　未设立农村集体经济组织的，村民委员会、村民小组可以依法代行农村集体经济组织的职能；
许可条件与完整事项
-/
def check_d0c5150030bb_10 : Rule := ⟨.may, some "未设立农村集体经济组织的", some "村民委员会、村民小组", .none, "依法代行农村集体经济组织的职能"⟩
theorem rule_d0c5150030bb_10 (e : Evidence) :
    review check_d0c5150030bb_10 e = .allowed ↔ established check_d0c5150030bb_10 e :=
  established_iff check_d0c5150030bb_10 e
example : tests check_d0c5150030bb_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第六条（节选）　省、省辖市人民政府水行政主管部门可以委托其所属的水工程管理机构，在所管辖的范围内行使水资源管理和监督职责。
许可条件与完整事项
-/
def check_3241d34b8d9a_6 : Rule := ⟨.may, none, some "省、省辖市人民政府水行政主管部门", .none, "委托其所属的水工程管理机构，在所管辖的范围内行使水资源管理和监督职责"⟩
theorem rule_3241d34b8d9a_6 (e : Evidence) :
    review check_3241d34b8d9a_6 e = .allowed ↔ established check_3241d34b8d9a_6 e :=
  established_iff check_3241d34b8d9a_6 e
example : tests check_3241d34b8d9a_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十条（节选）　矿山较多的乡、镇人民政府可以设立矿山安全监督人员，负责监督乡镇集体矿山企业和个体采矿的安全生产。
许可条件与完整事项
-/
def check_6ecc53321c72_30 : Rule := ⟨.may, none, some "矿山较多的乡、镇人民政府", .none, "设立矿山安全监督人员，负责监督乡镇集体矿山企业和个体采矿的安全生产"⟩
theorem rule_6ecc53321c72_30 (e : Evidence) :
    review check_6ecc53321c72_30 e = .allowed ↔ established check_6ecc53321c72_30 e :=
  established_iff check_6ecc53321c72_30 e
example : tests check_6ecc53321c72_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十八条（节选）　省地质矿产主管部门根据需要，可以向重点矿山企业或矿山企业集中的地区派出矿产督察员，对矿山企业和个体采矿开发利用矿产资源的情况进行监督检查。
许可条件与完整事项
-/
def check_82a48a07c49f_48 : Rule := ⟨.may, some "省地质矿产主管部门根据需要", none, .none, "向重点矿山企业或矿山企业集中的地区派出矿产督察员，对矿山企业和个体采矿开发利用矿产资源的情况进行监督检查"⟩
theorem rule_82a48a07c49f_48 (e : Evidence) :
    review check_82a48a07c49f_48 e = .allowed ↔ established check_82a48a07c49f_48 e :=
  established_iff check_82a48a07c49f_48 e
example : tests check_82a48a07c49f_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十五条（节选）　村民委员会通过村民会议可以制定民族团结公约。
许可条件与完整事项
-/
def check_07f843d22685_15 : Rule := ⟨.may, none, some "村民委员会通过村民会议", .none, "制定民族团结公约"⟩
theorem rule_07f843d22685_15 (e : Evidence) :
    review check_07f843d22685_15 e = .allowed ↔ established check_07f843d22685_15 e :=
  established_iff check_07f843d22685_15 e
example : tests check_07f843d22685_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十七条（节选）　开发区管理机构可以依法实施综合执法，提高执法效率和水平。
许可条件与完整事项
-/
def check_1674a4dea68b_17 : Rule := ⟨.may, none, some "开发区管理机构", .none, "依法实施综合执法，提高执法效率和水平"⟩
theorem rule_1674a4dea68b_17 (e : Evidence) :
    review check_1674a4dea68b_17 e = .allowed ↔ established check_1674a4dea68b_17 e :=
  established_iff check_1674a4dea68b_17 e
example : tests check_1674a4dea68b_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十五条（节选）　志愿服务组织可以依法成立行业组织，反映行业诉求，加强行业自律，推动行业交流。
许可条件与完整事项
-/
def check_e57ef731a3a7_15 : Rule := ⟨.may, none, some "志愿服务组织", .none, "依法成立行业组织，反映行业诉求，加强行业自律，推动行业交流"⟩
theorem rule_e57ef731a3a7_15 (e : Evidence) :
    review check_e57ef731a3a7_15 e = .allowed ↔ established check_e57ef731a3a7_15 e :=
  established_iff check_e57ef731a3a7_15 e
example : tests check_e57ef731a3a7_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十三条（节选）　各级人民政府及有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_e57ef731a3a7_33 : Rule := ⟨.may, none, some "各级人民政府及有关部门", .none, "依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_e57ef731a3a7_33 (e : Evidence) :
    review check_e57ef731a3a7_33 e = .allowed ↔ established check_e57ef731a3a7_33 e :=
  established_iff check_e57ef731a3a7_33 e
example : tests check_e57ef731a3a7_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十七条（节选）　教育督导机构可以通过政府购买服务等方式，委托第三方专业评估监测机构参与教育督导评估监测工作。
许可条件与方式
-/
def check_7fe741706a5f_27 : Rule := ⟨.may, none, some "教育督导机构", .method "通过政府购买服务等方式", "委托第三方专业评估监测机构参与教育督导评估监测工作"⟩
theorem rule_7fe741706a5f_27 (e : Evidence) :
    review check_7fe741706a5f_27 e = .allowed ↔ established check_7fe741706a5f_27 e :=
  established_iff check_7fe741706a5f_27 e
example : tests check_7fe741706a5f_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十五条（节选）　单位和个人可以持合法身份证明，依法利用已经开放的档案。
许可条件与完整事项
-/
def check_072672fd3846_35 : Rule := ⟨.may, none, some "单位和个人", .none, "持合法身份证明，依法利用已经开放的档案"⟩
theorem rule_072672fd3846_35 (e : Evidence) :
    review check_072672fd3846_35 e = .allowed ↔ established check_072672fd3846_35 e :=
  established_iff check_072672fd3846_35 e
example : tests check_072672fd3846_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十二条（节选）　县级以上人民政府根据依法批准的流域水生态环境保护规划和实际需要，可以组织编制本行政区域的水生态环境保护规划。
许可条件与完整事项
-/
def check_59572cad7cb7_12 : Rule := ⟨.may, some "县级以上人民政府根据依法批准的流域水生态环境保护规划和实际需要", none, .none, "组织编制本行政区域的水生态环境保护规划"⟩
theorem rule_59572cad7cb7_12 (e : Evidence) :
    review check_59572cad7cb7_12 e = .allowed ↔ established check_59572cad7cb7_12 e :=
  established_iff check_59572cad7cb7_12 e
example : tests check_59572cad7cb7_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十九条（节选）　省人民政府可以根据保护饮用水水源的需要，调整饮用水水源保护区的范围，确保饮用水安全。
许可条件与依据
-/
def check_59572cad7cb7_49 : Rule := ⟨.may, none, some "省人民政府", .basis "根据保护饮用水水源的需要", "调整饮用水水源保护区的范围，确保饮用水安全"⟩
theorem rule_59572cad7cb7_49 (e : Evidence) :
    review check_59572cad7cb7_49 e = .allowed ↔ established check_59572cad7cb7_49 e :=
  established_iff check_59572cad7cb7_49 e
example : tests check_59572cad7cb7_49 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十三条（节选）　消费者协会可以根据需要，在乡镇、街道、商场、商品交易市场等消费者集中的地方，设立投诉站，方便消费者投诉。
许可条件与完整事项
-/
def check_c45a9b0f604d_33 : Rule := ⟨.may, none, some "消费者协会", .none, "根据需要，在乡镇、街道、商场、商品交易市场等消费者集中的地方，设立投诉站，方便消费者投诉"⟩
theorem rule_c45a9b0f604d_33 (e : Evidence) :
    review check_c45a9b0f604d_33 e = .allowed ↔ established check_c45a9b0f604d_33 e :=
  established_iff check_c45a9b0f604d_33 e
example : tests check_c45a9b0f604d_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第九条（节选）　省人民政府林业主管部门可以在湿地资源调查的基础上会同发展改革、财政、水利、农业、国土资源、住房和城乡建设、环境保护、卫生和计划生育、旅游等部门编制湿地保护规划，报省人民政府批准后组织实施。
许可条件与完整事项
-/
def check_759913f3cad4_9 : Rule := ⟨.may, none, some "省人民政府林业主管部门", .none, "在湿地资源调查的基础上会同发展改革、财政、水利、农业、国土资源、住房和城乡建设、环境保护、卫生和计划生育、旅游等部门编制湿地保护规划，报省人民政府批准后组织实施"⟩
theorem rule_759913f3cad4_9 (e : Evidence) :
    review check_759913f3cad4_9 e = .allowed ↔ established check_759913f3cad4_9 e :=
  established_iff check_759913f3cad4_9 e
example : tests check_759913f3cad4_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十三条（节选）　经当事人同意，可以邀请相关组织和人员参与，以促成和解。
许可条件与完整事项
-/
def check_2b4ffb3c0643_33 : Rule := ⟨.may, some "经当事人同意", none, .none, "邀请相关组织和人员参与，以促成和解"⟩
theorem rule_2b4ffb3c0643_33 (e : Evidence) :
    review check_2b4ffb3c0643_33 e = .allowed ↔ established check_2b4ffb3c0643_33 e :=
  established_iff check_2b4ffb3c0643_33 e
example : tests check_2b4ffb3c0643_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十五条（节选）　人民法院在处理涉众型矛盾纠纷案件时，可以选取具有代表性的案件先行审理、先行裁判，发挥示范引领作用，推动相关矛盾纠纷的化解。
许可条件与完整事项
-/
def check_2b4ffb3c0643_35 : Rule := ⟨.may, some "人民法院在处理涉众型矛盾纠纷案件时", none, .none, "选取具有代表性的案件先行审理、先行裁判，发挥示范引领作用，推动相关矛盾纠纷的化解"⟩
theorem rule_2b4ffb3c0643_35 (e : Evidence) :
    review check_2b4ffb3c0643_35 e = .allowed ↔ established check_2b4ffb3c0643_35 e :=
  established_iff check_2b4ffb3c0643_35 e
example : tests check_2b4ffb3c0643_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十六条（节选）　戒毒人员可以按照国家和省有关规定参加社会保险，获得社会救助。
许可条件与完整事项
-/
def check_cfdbd5f9f651_36 : Rule := ⟨.may, none, some "戒毒人员", .none, "按照国家和省有关规定参加社会保险，获得社会救助"⟩
theorem rule_cfdbd5f9f651_36 (e : Evidence) :
    review check_cfdbd5f9f651_36 e = .allowed ↔ established check_cfdbd5f9f651_36 e :=
  established_iff check_cfdbd5f9f651_36 e
example : tests check_cfdbd5f9f651_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十八条（节选）　农业科学技术研究机构和示范推广机构有权自主管理和使用试验基地和生产资料，进行新品种、新技术的研究开发、试验和推广。
行使条件与完整事项
-/
def check_5f8c0b41b568_18 : Rule := ⟨.right, none, some "农业科学技术研究机构和示范推广机构", .none, "自主管理和使用试验基地和生产资料，进行新品种、新技术的研究开发、试验和推广"⟩
theorem rule_5f8c0b41b568_18 (e : Evidence) :
    review check_5f8c0b41b568_18 e = .entitled ↔ established check_5f8c0b41b568_18 e :=
  established_iff check_5f8c0b41b568_18 e
example : tests check_5f8c0b41b568_18 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十六条（节选）　科学技术研究开发机构可以依法在境外设立分支机构，开展技术开发和技术工程承包业务。
许可条件与完整事项
-/
def check_5f8c0b41b568_36 : Rule := ⟨.may, none, some "科学技术研究开发机构", .none, "依法在境外设立分支机构，开展技术开发和技术工程承包业务"⟩
theorem rule_5f8c0b41b568_36 (e : Evidence) :
    review check_5f8c0b41b568_36 e = .allowed ↔ established check_5f8c0b41b568_36 e :=
  established_iff check_5f8c0b41b568_36 e
example : tests check_5f8c0b41b568_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十六条（节选）　县级以上人民政府根据行政管理需要，可以组织相关行政执法机关联合执法。
许可条件与完整事项
-/
def check_65b80b004d44_16 : Rule := ⟨.may, some "县级以上人民政府根据行政管理需要", none, .none, "组织相关行政执法机关联合执法"⟩
theorem rule_65b80b004d44_16 (e : Evidence) :
    review check_65b80b004d44_16 e = .allowed ↔ established check_65b80b004d44_16 e :=
  established_iff check_65b80b004d44_16 e
example : tests check_65b80b004d44_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十条（节选）　省辖市、县(市)人民政府地震工作主管部门可以组织召开震情会商会，形成的会商意见向上一级地震工作主管部门报告。
许可条件与完整事项
-/
def check_8ce0bf711ffe_20 : Rule := ⟨.may, none, some "省辖市、县(市)人民政府地震工作主管部门", .none, "组织召开震情会商会，形成的会商意见向上一级地震工作主管部门报告"⟩
theorem rule_8ce0bf711ffe_20 (e : Evidence) :
    review check_8ce0bf711ffe_20 e = .allowed ↔ established check_8ce0bf711ffe_20 e :=
  established_iff check_8ce0bf711ffe_20 e
example : tests check_8ce0bf711ffe_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第七条（节选）　县级以上人民代表大会及其常务委员会可以采取听取和审议人民政府专项工作报告、执法检查、视察、专题调研、专题审议、询问、质询、特定问题调查、规范性文件备案审查和预算联网监督等方式，开展预算审查监督工作。
许可条件与方式
-/
def check_cf2a0aa1c7dd_7 : Rule := ⟨.may, none, some "县级以上人民代表大会及其常务委员会", .method "采取听取和审议人民政府专项工作报告、执法检查、视察、专题调研、专题审议、询问、质询、特定问题调查、规范性文件备案审查和预算联网监督等方式", "开展预算审查监督工作"⟩
theorem rule_cf2a0aa1c7dd_7 (e : Evidence) :
    review check_cf2a0aa1c7dd_7 e = .allowed ↔ established check_cf2a0aa1c7dd_7 e :=
  established_iff check_cf2a0aa1c7dd_7 e
example : tests check_cf2a0aa1c7dd_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十九条（节选）　因抗洪抢险需要取土占地、砍伐林木的，可以先行实施，事后依法补办相关审批手续。
许可条件与完整事项
-/
def check_ae42efeacc0d_39 : Rule := ⟨.may, some "因抗洪抢险需要取土占地、砍伐林木的", none, .none, "先行实施，事后依法补办相关审批手续"⟩
theorem rule_ae42efeacc0d_39 (e : Evidence) :
    review check_ae42efeacc0d_39 e = .allowed ↔ established check_ae42efeacc0d_39 e :=
  established_iff check_ae42efeacc0d_39 e
example : tests check_ae42efeacc0d_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十条（节选）　省人民政府、自主创新示范区所在地省辖市人民政府可以采用设立风险补偿资金等多种形式，引导银行等金融机构开展科技信贷、科技保险、股权质押、知识产权质押等业务。
许可条件与方式
-/
def check_031ee4911312_50 : Rule := ⟨.may, none, some "省人民政府、自主创新示范区所在地省辖市人民政府", .method "采用设立风险补偿资金等多种形式", "引导银行等金融机构开展科技信贷、科技保险、股权质押、知识产权质押等业务"⟩
theorem rule_031ee4911312_50 (e : Evidence) :
    review check_031ee4911312_50 e = .allowed ↔ established check_031ee4911312_50 e :=
  established_iff check_031ee4911312_50 e
example : tests check_031ee4911312_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
