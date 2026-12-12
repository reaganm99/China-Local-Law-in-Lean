import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十一条（节选）　市、县级人民政府自然资源行政主管部门应当会同水利、林业和园林、生态环境等有关行政主管部门对本行政区内喀斯特景观资源定期开展水文、地质地貌、岩溶资源、生物多样性等方面的调查监测、登记建档。
会同办理
-/
def check_1b515a7a18f3_11 : Rule := ⟨.joint, "市、县级人民政府自然资源行政主管部门", "会同水利、林业和园林、生态环境等有关行政主管部门", "对本行政区内喀斯特景观资源定期开展水文、地质地貌、岩溶资源、生物多样性等方面的调查监测、登记建档"⟩
theorem rule_1b515a7a18f3_11 (e : Evidence) :
    review check_1b515a7a18f3_11 e = .complete ↔ fulfilled check_1b515a7a18f3_11 e :=
  complete_iff check_1b515a7a18f3_11 e
example : tests check_1b515a7a18f3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六条（节选）　国家制定的法律或者行政法规、自治区制定的地方性法规生效后，本市制定的地方性法规与之相抵触的规定无效，应当及时予以修改或者废止。
及时办理
-/
def check_fdd75db03942_6 : Rule := ⟨.time, "国家制定的法律或者行政法规、自治区制定的地方性法规生效后，本市制定的地方性法规与之相抵触的规定无效，", "及时", "予以修改或者废止"⟩
theorem rule_fdd75db03942_6 (e : Evidence) :
    review check_fdd75db03942_6 e = .complete ↔ fulfilled check_fdd75db03942_6 e :=
  complete_iff check_fdd75db03942_6 e
example : tests check_fdd75db03942_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，主任会议应当及时向常务委员会会议报告或者向提案人说明。
及时办理
-/
def check_fdd75db03942_31 : Rule := ⟨.time, "不列入常务委员会会议议程的，主任会议", "及时", "向常务委员会会议报告或者向提案人说明"⟩
theorem rule_fdd75db03942_31 (e : Evidence) :
    review check_fdd75db03942_31 e = .complete ↔ fulfilled check_fdd75db03942_31 e :=
  complete_iff check_fdd75db03942_31 e
example : tests check_fdd75db03942_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十八条（节选）　本市制定的地方性法规，所依据的上位法已经修改或者废止、或者规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_fdd75db03942_58 : Rule := ⟨.time, "本市制定的地方性法规，所依据的上位法已经修改或者废止、或者规范的社会实际情况发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_fdd75db03942_58 (e : Evidence) :
    review check_fdd75db03942_58 e = .complete ↔ fulfilled check_fdd75db03942_58 e :=
  complete_iff check_fdd75db03942_58 e
example : tests check_fdd75db03942_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第六条（节选）　对投诉、举报应当及时调查处理，
及时办理
-/
def check_ce749d8b58c7_6 : Rule := ⟨.time, "对投诉、举报", "及时", "调查处理"⟩
theorem rule_ce749d8b58c7_6 (e : Evidence) :
    review check_ce749d8b58c7_6 e = .complete ↔ fulfilled check_ce749d8b58c7_6 e :=
  complete_iff check_ce749d8b58c7_6 e
example : tests check_ce749d8b58c7_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第五条（节选）　各单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_745aa61d92a0_5 : Rule := ⟨.basis, "各单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_745aa61d92a0_5 (e : Evidence) :
    review check_745aa61d92a0_5 e = .complete ↔ fulfilled check_745aa61d92a0_5 e :=
  complete_iff check_745aa61d92a0_5 e
example : tests check_745aa61d92a0_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第六条（节选）　对投诉、举报应当及时调查处理，
及时办理
-/
def check_745aa61d92a0_6 : Rule := ⟨.time, "对投诉、举报", "及时", "调查处理"⟩
theorem rule_745aa61d92a0_6 (e : Evidence) :
    review check_745aa61d92a0_6 e = .complete ↔ fulfilled check_745aa61d92a0_6 e :=
  complete_iff check_745aa61d92a0_6 e
example : tests check_745aa61d92a0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十二条（节选）　政务服务部门应当及时回应和推动解决申请人的问题，
及时办理
-/
def check_52a04dfa5f88_12 : Rule := ⟨.time, "政务服务部门", "及时", "回应和推动解决申请人的问题"⟩
theorem rule_52a04dfa5f88_12 (e : Evidence) :
    review check_52a04dfa5f88_12 e = .complete ↔ fulfilled check_52a04dfa5f88_12 e :=
  complete_iff check_52a04dfa5f88_12 e
example : tests check_52a04dfa5f88_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十四条（节选）　鼓励新闻媒体对政务服务进行舆论监督，市、县（市、区）人民政府和政务服务监督管理部门、政务服务部门对舆论监督发现的问题，应当及时调查核实并依法处理。
及时办理
-/
def check_52a04dfa5f88_24 : Rule := ⟨.time, "鼓励新闻媒体对政务服务进行舆论监督，市、县（市、区）人民政府和政务服务监督管理部门、政务服务部门对舆论监督发现的问题，", "及时", "调查核实并依法处理"⟩
theorem rule_52a04dfa5f88_24 (e : Evidence) :
    review check_52a04dfa5f88_24 e = .complete ↔ fulfilled check_52a04dfa5f88_24 e :=
  complete_iff check_52a04dfa5f88_24 e
example : tests check_52a04dfa5f88_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十一条（节选）　旅游主管部门应当及时通过旅游信息平台向旅游者、旅行社、导游、旅游客运经营者及其车辆驾驶人员、景区景点提供旅游电子行程单以及变动信息。
及时办理
-/
def check_21f5f5333ce7_11 : Rule := ⟨.time, "旅游主管部门", "及时", "通过旅游信息平台向旅游者、旅行社、导游、旅游客运经营者及其车辆驾驶人员、景区景点提供旅游电子行程单以及变动信息"⟩
theorem rule_21f5f5333ce7_11 (e : Evidence) :
    review check_21f5f5333ce7_11 e = .complete ↔ fulfilled check_21f5f5333ce7_11 e :=
  complete_iff check_21f5f5333ce7_11 e
example : tests check_21f5f5333ce7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十二条（节选）　旅行社在旅游行程中变更包价旅游合同内容或者安排购物活动、增加另行付费旅游项目的，应当及时通过旅游信息平台补充填报旅游电子行程单，
及时办理
-/
def check_21f5f5333ce7_12 : Rule := ⟨.time, "旅行社在旅游行程中变更包价旅游合同内容或者安排购物活动、增加另行付费旅游项目的，", "及时", "通过旅游信息平台补充填报旅游电子行程单"⟩
theorem rule_21f5f5333ce7_12 (e : Evidence) :
    review check_21f5f5333ce7_12 e = .complete ↔ fulfilled check_21f5f5333ce7_12 e :=
  complete_iff check_21f5f5333ce7_12 e
example : tests check_21f5f5333ce7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十六条（节选）　导游应当按照国家有关规定参加旅游主管部门组织的培训，
依指定依据办理
-/
def check_21f5f5333ce7_16 : Rule := ⟨.basis, "导游", "按照国家有关规定", "参加旅游主管部门组织的培训"⟩
theorem rule_21f5f5333ce7_16 (e : Evidence) :
    review check_21f5f5333ce7_16 e = .complete ↔ fulfilled check_21f5f5333ce7_16 e :=
  complete_iff check_21f5f5333ce7_16 e
example : tests check_21f5f5333ce7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十二条（节选）　组织、接待研学旅游的旅行社和提供研学旅游产品和服务的旅游经营者，应当按照国家有关规定制定安全管理制度，
依指定依据办理
-/
def check_21f5f5333ce7_32 : Rule := ⟨.basis, "组织、接待研学旅游的旅行社和提供研学旅游产品和服务的旅游经营者，", "按照国家有关规定", "制定安全管理制度"⟩
theorem rule_21f5f5333ce7_32 (e : Evidence) :
    review check_21f5f5333ce7_32 e = .complete ↔ fulfilled check_21f5f5333ce7_32 e :=
  complete_iff check_21f5f5333ce7_32 e
example : tests check_21f5f5333ce7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第七条（节选）　在用机动车船和非道路移动机械所有人或者使用人应当及时对机动车船和非道路移动机械进行维修保养，
及时办理
-/
def check_8c644459e7ab_7 : Rule := ⟨.time, "在用机动车船和非道路移动机械所有人或者使用人", "及时", "对机动车船和非道路移动机械进行维修保养"⟩
theorem rule_8c644459e7ab_7 (e : Evidence) :
    review check_8c644459e7ab_7 e = .complete ↔ fulfilled check_8c644459e7ab_7 e :=
  complete_iff check_8c644459e7ab_7 e
example : tests check_8c644459e7ab_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十四条（节选）　生态环境主管部门应当向社会公布本市行政区域内机动车排放检验机构名称、地址、咨询电话等相关信息，
社会公开
-/
def check_8c644459e7ab_14 : Rule := ⟨.publicNotice, "生态环境主管部门", "向社会", "公布本市行政区域内机动车排放检验机构名称、地址、咨询电话等相关信息"⟩
theorem rule_8c644459e7ab_14 (e : Evidence) :
    review check_8c644459e7ab_14 e = .complete ↔ fulfilled check_8c644459e7ab_14 e :=
  complete_iff check_8c644459e7ab_14 e
example : tests check_8c644459e7ab_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十条（节选）　商务、市场监督管理、农业农村等主管部门应当向社会公布投诉和举报方式，
社会公开
-/
def check_5b2b4ccb410b_20 : Rule := ⟨.publicNotice, "商务、市场监督管理、农业农村等主管部门", "向社会", "公布投诉和举报方式"⟩
theorem rule_5b2b4ccb410b_20 (e : Evidence) :
    review check_5b2b4ccb410b_20 e = .complete ↔ fulfilled check_5b2b4ccb410b_20 e :=
  complete_iff check_5b2b4ccb410b_20 e
example : tests check_5b2b4ccb410b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十九条（节选）　灵渠保护管理机构发现危害灵渠安全或者破坏灵渠历史风貌的建筑物、构筑物，应当及时报告文物行政主管部门。
及时办理
-/
def check_7d08e748f54f_19 : Rule := ⟨.time, "灵渠保护管理机构发现危害灵渠安全或者破坏灵渠历史风貌的建筑物、构筑物，", "及时", "报告文物行政主管部门"⟩
theorem rule_7d08e748f54f_19 (e : Evidence) :
    review check_7d08e748f54f_19 e = .complete ↔ fulfilled check_7d08e748f54f_19 e :=
  complete_iff check_7d08e748f54f_19 e
example : tests check_7d08e748f54f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十五条（节选）　市、县级人民政府文物行政主管部门应当会同国土、环保、气象、林业、水利、地震等部门对经公布为文物保护单位的石刻的保护范围内和建设控制地带内的大气、林木、植被、水系等生态系统信息进行收集，
会同办理
-/
def check_3054a57c1cae_15 : Rule := ⟨.joint, "市、县级人民政府文物行政主管部门", "会同国土、环保、气象、林业、水利、地震等部门", "对经公布为文物保护单位的石刻的保护范围内和建设控制地带内的大气、林木、植被、水系等生态系统信息进行收集"⟩
theorem rule_3054a57c1cae_15 (e : Evidence) :
    review check_3054a57c1cae_15 e = .complete ↔ fulfilled check_3054a57c1cae_15 e :=
  complete_iff check_3054a57c1cae_15 e
example : tests check_3054a57c1cae_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第四条（节选）　红军长征湘江战役红色资源应当免费向社会开放，
免费办理
-/
def check_dc4a1faa0598_4 : Rule := ⟨.free, "红军长征湘江战役红色资源", "免费", "向社会开放"⟩
theorem rule_dc4a1faa0598_4 (e : Evidence) :
    review check_dc4a1faa0598_4 e = .complete ↔ fulfilled check_dc4a1faa0598_4 e :=
  complete_iff check_dc4a1faa0598_4 e
example : tests check_dc4a1faa0598_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第十五条（节选）　有关单位应当及时处理并将处理情况反馈库区管理机构。
及时办理
-/
def check_d6a1c16629ae_15 : Rule := ⟨.time, "有关单位", "及时", "处理并将处理情况反馈库区管理机构"⟩
theorem rule_d6a1c16629ae_15 (e : Evidence) :
    review check_d6a1c16629ae_15 e = .complete ↔ fulfilled check_d6a1c16629ae_15 e :=
  complete_iff check_d6a1c16629ae_15 e
example : tests check_d6a1c16629ae_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
