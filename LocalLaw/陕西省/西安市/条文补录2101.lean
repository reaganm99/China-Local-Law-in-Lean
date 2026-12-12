import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十一条（节选）　区县文物行政部门和开发区管理委员会可以成立由文物、文化旅游、资源规划、住建、民政、民族宗教、地方志等部门，以及专家和公众代表组成的文物审查委员会，对一般不可移动文物的价值进行研究，提出保护措施建议。
许可条件与完整事项
-/
def check_01dfc3440344_21 : Rule := ⟨.may, none, some "区县文物行政部门和开发区管理委员会", .none, "成立由文物、文化旅游、资源规划、住建、民政、民族宗教、地方志等部门，以及专家和公众代表组成的文物审查委员会，对一般不可移动文物的价值进行研究，提出保护措施建议"⟩
theorem rule_01dfc3440344_21 (e : Evidence) :
    review check_01dfc3440344_21 e = .allowed ↔ established check_01dfc3440344_21 e :=
  established_iff check_01dfc3440344_21 e
example : tests check_01dfc3440344_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十七条（节选）　区县文物行政部门、开发区管理委员会及各级文物保护机构可以根据不可移动文物保护工作的需要，聘请文物保护员，协助开展不可移动文物保护工作。
许可条件与依据
-/
def check_01dfc3440344_47 : Rule := ⟨.may, none, some "区县文物行政部门、开发区管理委员会及各级文物保护机构", .basis "根据不可移动文物保护工作的需要", "聘请文物保护员，协助开展不可移动文物保护工作"⟩
theorem rule_01dfc3440344_47 (e : Evidence) :
    review check_01dfc3440344_47 e = .allowed ↔ established check_01dfc3440344_47 e :=
  established_iff check_01dfc3440344_47 e
example : tests check_01dfc3440344_47 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十七条（节选）　学校无过错的，可以根据实际情况，本着自愿和可能的原则，对受伤害学生给予适当帮助。
许可条件与依据
-/
def check_143a44566586_27 : Rule := ⟨.may, some "学校无过错的", none, .basis "根据实际情况", "本着自愿和可能的原则，对受伤害学生给予适当帮助"⟩
theorem rule_143a44566586_27 (e : Evidence) :
    review check_143a44566586_27 e = .allowed ↔ established check_143a44566586_27 e :=
  established_iff check_143a44566586_27 e
example : tests check_143a44566586_27 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十九条（节选）　政府按照规定举办会展活动的，可以向社会购买服务，推行市场化运作。
许可条件与完整事项
-/
def check_e3e6db7db8c6_29 : Rule := ⟨.may, some "政府按照规定举办会展活动的", none, .none, "向社会购买服务，推行市场化运作"⟩
theorem rule_e3e6db7db8c6_29 (e : Evidence) :
    review check_e3e6db7db8c6_29 e = .allowed ↔ established check_e3e6db7db8c6_29 e :=
  established_iff check_e3e6db7db8c6_29 e
example : tests check_e3e6db7db8c6_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十九条（节选）　市、区县消费者协会可以在镇、村、街道、社区、市场、企业、大专院校、商业网点等建立基层组织，采取措施，方便消费者投诉。
许可条件与完整事项
-/
def check_7193f0a2cdcc_29 : Rule := ⟨.may, none, some "市、区县消费者协会", .none, "在镇、村、街道、社区、市场、企业、大专院校、商业网点等建立基层组织，采取措施，方便消费者投诉"⟩
theorem rule_7193f0a2cdcc_29 (e : Evidence) :
    review check_7193f0a2cdcc_29 e = .allowed ↔ established check_7193f0a2cdcc_29 e :=
  established_iff check_7193f0a2cdcc_29 e
example : tests check_7193f0a2cdcc_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第三十四条（节选）　市、区县人民政府可以制定乘坐公共汽车的票价优惠政策，明确优惠乘车的条件、范围、优惠时段、标准和办理程序等事项。
许可条件与完整事项
-/
def check_deb1de553f84_34 : Rule := ⟨.may, none, some "市、区县人民政府", .none, "制定乘坐公共汽车的票价优惠政策，明确优惠乘车的条件、范围、优惠时段、标准和办理程序等事项"⟩
theorem rule_deb1de553f84_34 (e : Evidence) :
    review check_deb1de553f84_34 e = .allowed ↔ established check_deb1de553f84_34 e :=
  established_iff check_deb1de553f84_34 e
example : tests check_deb1de553f84_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，开展市际间协同立法。
许可条件与依据
-/
def check_3c64ec771c33_6 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .basis "根据区域协调发展的需要", "与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，开展市际间协同立法"⟩
theorem rule_3c64ec771c33_6 (e : Evidence) :
    review check_3c64ec771c33_6 e = .allowed ↔ established check_3c64ec771c33_6 e :=
  established_iff check_3c64ec771c33_6 e
example : tests check_3c64ec771c33_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3c64ec771c33_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3c64ec771c33_19 (e : Evidence) :
    review check_3c64ec771c33_19 e = .allowed ↔ established check_3c64ec771c33_19 e :=
  established_iff check_3c64ec771c33_19 e
example : tests check_3c64ec771c33_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十一条（节选）　法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_3c64ec771c33_61 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_3c64ec771c33_61 (e : Evidence) :
    review check_3c64ec771c33_61 e = .allowed ↔ established check_3c64ec771c33_61 e :=
  established_iff check_3c64ec771c33_61 e
example : tests check_3c64ec771c33_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十四条（节选）　市、县人民政府根据城乡统筹发展的需要，可以组织编制城乡一体化建设规划，统筹城乡基础设施和公共服务设施建设。
许可条件与完整事项
-/
def check_c9ea1e6622f2_14 : Rule := ⟨.may, some "市、县人民政府根据城乡统筹发展的需要", none, .none, "组织编制城乡一体化建设规划，统筹城乡基础设施和公共服务设施建设"⟩
theorem rule_c9ea1e6622f2_14 (e : Evidence) :
    review check_c9ea1e6622f2_14 e = .allowed ↔ established check_c9ea1e6622f2_14 e :=
  established_iff check_c9ea1e6622f2_14 e
example : tests check_c9ea1e6622f2_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十四条（节选）　经市人民政府批准，城市轨道交通建设、经营单位可以利用附着于城市轨道交通设施建设用地的地下、地表、地上空间从事综合开发活动。
许可条件与完整事项
-/
def check_8b2372de0ece_24 : Rule := ⟨.may, some "经市人民政府批准", some "城市轨道交通建设、经营单位", .none, "利用附着于城市轨道交通设施建设用地的地下、地表、地上空间从事综合开发活动"⟩
theorem rule_8b2372de0ece_24 (e : Evidence) :
    review check_8b2372de0ece_24 e = .allowed ↔ established check_8b2372de0ece_24 e :=
  established_iff check_8b2372de0ece_24 e
example : tests check_8b2372de0ece_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第五十一条（节选）　因自然灾害、交通事故等致使树木危及城市照明设施安全运行的，市政工程设施管理部门可以采取紧急措施进行处理，并及时通知园林绿化主管部门。
许可条件与完整事项
-/
def check_138cc67b1861_51 : Rule := ⟨.may, some "因自然灾害、交通事故等致使树木危及城市照明设施安全运行的", some "市政工程设施管理部门", .none, "采取紧急措施进行处理，并及时通知园林绿化主管部门"⟩
theorem rule_138cc67b1861_51 (e : Evidence) :
    review check_138cc67b1861_51 e = .allowed ↔ established check_138cc67b1861_51 e :=
  established_iff check_138cc67b1861_51 e
example : tests check_138cc67b1861_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十四条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，可以由所在地的区县人民政府组织协调设置临时停车场。
许可条件与完整事项
-/
def check_e298ba20766e_24 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地等场所闲置的", none, .none, "由所在地的区县人民政府组织协调设置临时停车场"⟩
theorem rule_e298ba20766e_24 (e : Evidence) :
    review check_e298ba20766e_24 e = .allowed ↔ established check_e298ba20766e_24 e :=
  established_iff check_e298ba20766e_24 e
example : tests check_e298ba20766e_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十二条（节选）　市人民政府可以根据大气污染防治需要和机动车排放污染状况，划定机动车限行区域、时段，并向社会公告。
许可条件与依据
-/
def check_ae33cec9d551_32 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气污染防治需要和机动车排放污染状况", "划定机动车限行区域、时段，并向社会公告"⟩
theorem rule_ae33cec9d551_32 (e : Evidence) :
    review check_ae33cec9d551_32 e = .allowed ↔ established check_ae33cec9d551_32 e :=
  established_iff check_ae33cec9d551_32 e
example : tests check_ae33cec9d551_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九条（节选）　物业管理区域内的业主可以成立业主大会，选举业主委员会，进行业主自治。
许可条件与完整事项
-/
def check_299bd6a0a564_9 : Rule := ⟨.may, none, some "物业管理区域内的业主", .none, "成立业主大会，选举业主委员会，进行业主自治"⟩
theorem rule_299bd6a0a564_9 (e : Evidence) :
    review check_299bd6a0a564_9 e = .allowed ↔ established check_299bd6a0a564_9 e :=
  established_iff check_299bd6a0a564_9 e
example : tests check_299bd6a0a564_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十二条（节选）　市城市管理部门可以根据生活垃圾分类投放和收集、运输、处理设施的规划布局和建设方案，结合各区县厨余垃圾产生量，对厨余垃圾实行统一收运、集中定点处理。
许可条件与依据
-/
def check_bd90f033091b_42 : Rule := ⟨.may, none, some "市城市管理部门", .basis "根据生活垃圾分类投放和收集、运输、处理设施的规划布局和建设方案", "结合各区县厨余垃圾产生量，对厨余垃圾实行统一收运、集中定点处理"⟩
theorem rule_bd90f033091b_42 (e : Evidence) :
    review check_bd90f033091b_42 e = .allowed ↔ established check_bd90f033091b_42 e :=
  established_iff check_bd90f033091b_42 e
example : tests check_bd90f033091b_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五十四条（节选）　市、区县人民政府可以通过政府和社会资本合作、投资补助、政府购买服务、特许经营等方式，引导社会资本参与分类投放、收集、运输、处理以及回收利用等。
许可条件与方式
-/
def check_bd90f033091b_54 : Rule := ⟨.may, none, some "市、区县人民政府", .method "通过政府和社会资本合作、投资补助、政府购买服务、特许经营等方式", "引导社会资本参与分类投放、收集、运输、处理以及回收利用等"⟩
theorem rule_bd90f033091b_54 (e : Evidence) :
    review check_bd90f033091b_54 e = .allowed ↔ established check_bd90f033091b_54 e :=
  established_iff check_bd90f033091b_54 e
example : tests check_bd90f033091b_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十条（节选）　新型研发机构按照有关规定，可以在项目申报、职称评审、人才培养等方面适用科研事业单位有关政策。
许可条件与完整事项
-/
def check_545fe7bb1520_20 : Rule := ⟨.may, some "新型研发机构按照有关规定", none, .none, "在项目申报、职称评审、人才培养等方面适用科研事业单位有关政策"⟩
theorem rule_545fe7bb1520_20 (e : Evidence) :
    review check_545fe7bb1520_20 e = .allowed ↔ established check_545fe7bb1520_20 e :=
  established_iff check_545fe7bb1520_20 e
example : tests check_545fe7bb1520_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十二条（节选）　市、区县人民政府可以根据科技企业实际需求依法确定土地出让方式和出让年限，采取长期租赁、弹性年期出让、先租后让等方式供应产业用地，合理控制高科技产业用地成本。
许可条件与完整事项
-/
def check_545fe7bb1520_52 : Rule := ⟨.may, none, some "市、区县人民政府", .none, "根据科技企业实际需求依法确定土地出让方式和出让年限，采取长期租赁、弹性年期出让、先租后让等方式供应产业用地，合理控制高科技产业用地成本"⟩
theorem rule_545fe7bb1520_52 (e : Evidence) :
    review check_545fe7bb1520_52 e = .allowed ↔ established check_545fe7bb1520_52 e :=
  established_iff check_545fe7bb1520_52 e
example : tests check_545fe7bb1520_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十三条（节选）　市、区县人民政府有关部门依照法律法规和国家政策规定，可以通过配套建设、合作开发、回购等方式筹集创新型产业用房，保障科技创新类产业、科研机构、科技公共服务平台、孵化载体以及技术先进型服务企业的用房需求。
许可条件与完整事项
-/
def check_545fe7bb1520_53 : Rule := ⟨.may, some "市、区县人民政府有关部门依照法律法规和国家政策规定", none, .none, "通过配套建设、合作开发、回购等方式筹集创新型产业用房，保障科技创新类产业、科研机构、科技公共服务平台、孵化载体以及技术先进型服务企业的用房需求"⟩
theorem rule_545fe7bb1520_53 (e : Evidence) :
    review check_545fe7bb1520_53 e = .allowed ↔ established check_545fe7bb1520_53 e :=
  established_iff check_545fe7bb1520_53 e
example : tests check_545fe7bb1520_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第七条（节选）　中介服务机构有权平等获取中介服务采购信息，公平参与市场竞争。
行使条件与完整事项
-/
def check_9e51e4e5653c_7 : Rule := ⟨.right, none, some "中介服务机构", .none, "平等获取中介服务采购信息，公平参与市场竞争"⟩
theorem rule_9e51e4e5653c_7 (e : Evidence) :
    review check_9e51e4e5653c_7 e = .entitled ↔ established check_9e51e4e5653c_7 e :=
  established_iff check_9e51e4e5653c_7 e
example : tests check_9e51e4e5653c_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十九条（节选）　市人民政府可以根据气象状况等因素对集中供热的起止日期进行调整，并向社会公布。
许可条件与完整事项
-/
def check_e4c0864c3966_29 : Rule := ⟨.may, none, some "市人民政府", .none, "根据气象状况等因素对集中供热的起止日期进行调整，并向社会公布"⟩
theorem rule_e4c0864c3966_29 (e : Evidence) :
    review check_e4c0864c3966_29 e = .allowed ↔ established check_e4c0864c3966_29 e :=
  established_iff check_e4c0864c3966_29 e
example : tests check_e4c0864c3966_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
