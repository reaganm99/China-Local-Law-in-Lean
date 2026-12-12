import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第七条（节选）　主席团应当配备一至二名专职工作人员，协助主席、副主席开展工作。
并列行动分别核对
-/
def check_69dc0f3d9009_7 : Rule :=
  ⟨"主席团应当", "配备一至二名专职工作人员", "", "协助主席、副主席开展工作", .must⟩
theorem rule_69dc0f3d9009_7 (e : Evidence) :
    review check_69dc0f3d9009_7 e = .met ↔ complete check_69dc0f3d9009_7 e :=
  met_iff check_69dc0f3d9009_7 e
example : tests check_69dc0f3d9009_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十七条（节选）　承办单位对代表联名提出的建议、批评和意见，应当答复每位代表，并抄送省人大常委会代表工作机构和有关设区的市人大常委会、平潭综合实验区人大工委或者省军区。
同案两步履行核对
-/
def check_99fcf72dac5d_27 : Rule :=
  ⟨"承办单位对代表联名提出的建议、批评和意见，应当", "答复每位代表", "并", "抄送省人大常委会代表工作机构和有关设区的市人大常委会、平潭综合实验区人大工委或者省军区", .must⟩
theorem rule_99fcf72dac5d_27 (e : Evidence) :
    review check_99fcf72dac5d_27 e = .met ↔ complete check_99fcf72dac5d_27 e :=
  met_iff check_99fcf72dac5d_27 e
example : tests check_99fcf72dac5d_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十七条（节选）　为了公共利益的需要，依法征收、征用华侨投资企业和华侨投资开发用地，征收、征用人应当与华侨投资者充分协商，并依法补偿安置。
同案两步履行核对
-/
def check_adcfa1acd905_27 : Rule :=
  ⟨"为了公共利益的需要，依法征收、征用华侨投资企业和华侨投资开发用地，征收、征用人应当", "与华侨投资者充分协商", "并", "依法补偿安置", .must⟩
theorem rule_adcfa1acd905_27 (e : Evidence) :
    review check_adcfa1acd905_27 e = .met ↔ complete check_adcfa1acd905_27 e :=
  met_iff check_adcfa1acd905_27 e
example : tests check_adcfa1acd905_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十一条（节选）　个人和组织应当支持、协助国家安全机关依法开展反间谍工作，如实提供与反间谍工作相关的文件、数据、资料、物品；
并列行动分别核对
-/
def check_d97fede34703_41 : Rule :=
  ⟨"个人和组织应当", "支持、协助国家安全机关依法开展反间谍工作", "", "如实提供与反间谍工作相关的文件、数据、资料、物品", .must⟩
theorem rule_d97fede34703_41 (e : Evidence) :
    review check_d97fede34703_41 e = .met ↔ complete check_d97fede34703_41 e :=
  met_iff check_d97fede34703_41 e
example : tests check_d97fede34703_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十条（节选）　制定机关对修改或者部分撤销后的规范性文件，应当重新公布，并按照本条例规定重新报送备案。
同案两步履行核对
-/
def check_74d45ed4ac3e_30 : Rule :=
  ⟨"制定机关对修改或者部分撤销后的规范性文件，应当", "重新公布", "并", "按照本条例规定重新报送备案", .must⟩
theorem rule_74d45ed4ac3e_30 (e : Evidence) :
    review check_74d45ed4ac3e_30 e = .met ↔ complete check_74d45ed4ac3e_30 e :=
  met_iff check_74d45ed4ac3e_30 e
example : tests check_74d45ed4ac3e_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第二十二条（节选）　对属性不明、无法判定危害特征或者因原料、工艺改变可能导致属性发生变化的工业固体废物，固体废物产生单位应当委托有关技术鉴定机构进行鉴别，并根据鉴别结论实施分类管理。
同案两步履行核对
-/
def check_6ab292aad60d_22 : Rule :=
  ⟨"对属性不明、无法判定危害特征或者因原料、工艺改变可能导致属性发生变化的工业固体废物，固体废物产生单位应当", "委托有关技术鉴定机构进行鉴别", "并", "根据鉴别结论实施分类管理", .must⟩
theorem rule_6ab292aad60d_22 (e : Evidence) :
    review check_6ab292aad60d_22 e = .met ↔ complete check_6ab292aad60d_22 e :=
  met_iff check_6ab292aad60d_22 e
example : tests check_6ab292aad60d_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十八条（节选）　村（居）民委员会负责协助开展巡查，发现违法用地行为，应当予以劝阻，并立即报告所在地乡（镇）人民政府、街道办事处。
同案两步履行核对
-/
def check_a6764ba02342_48 : Rule :=
  ⟨"村（居）民委员会负责协助开展巡查，发现违法用地行为，应当", "予以劝阻", "并", "立即报告所在地乡（镇）人民政府、街道办事处", .must⟩
theorem rule_a6764ba02342_48 (e : Evidence) :
    review check_a6764ba02342_48 e = .met ↔ complete check_a6764ba02342_48 e :=
  met_iff check_a6764ba02342_48 e
example : tests check_a6764ba02342_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十四条（节选）　广告经营者和广告发布者应当依法查验有关单位或者个人提供的相关金融业务资质证明材料，不得发布与业务资质范围不一致的金融营销宣传内容。
同案履行及禁止核对
-/
def check_1559be5bd051_24 : Rule :=
  ⟨"广告经营者和广告发布者应当", "依法查验有关单位或者个人提供的相关金融业务资质证明材料", "不得", "发布与业务资质范围不一致的金融营销宣传内容", .mustNot⟩
theorem rule_1559be5bd051_24 (e : Evidence) :
    review check_1559be5bd051_24 e = .met ↔ complete check_1559be5bd051_24 e :=
  met_iff check_1559be5bd051_24 e
example : tests check_1559be5bd051_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十七条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理，不得直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾。
同案履行及禁止核对
-/
def check_d29a035b8004_27 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，应当", "将厨余垃圾交由具备相应资质条件的单位进行无害化处理", "不得", "直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾", .mustNot⟩
theorem rule_d29a035b8004_27 (e : Evidence) :
    review check_d29a035b8004_27 e = .met ↔ complete check_d29a035b8004_27 e :=
  met_iff check_d29a035b8004_27 e
example : tests check_d29a035b8004_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第四条（节选）　划定基本农田应当根据土地利用总体规划，并与城市总体规划、村庄和集镇规划相衔接。
同案两步履行核对
-/
def check_bd5961d96c6d_4 : Rule :=
  ⟨"划定基本农田应当", "根据土地利用总体规划", "并", "与城市总体规划、村庄和集镇规划相衔接", .must⟩
theorem rule_bd5961d96c6d_4 (e : Evidence) :
    review check_bd5961d96c6d_4 e = .met ↔ complete check_bd5961d96c6d_4 e :=
  met_iff check_bd5961d96c6d_4 e
example : tests check_bd5961d96c6d_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十三条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_6b6067f62677_43 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_6b6067f62677_43 (e : Evidence) :
    review check_6b6067f62677_43 e = .met ↔ complete check_6b6067f62677_43 e :=
  met_iff check_6b6067f62677_43 e
example : tests check_6b6067f62677_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四条（节选）　国家机关、企业事业单位、社会组织、村（居）民委员会、家庭以及其他单位和个人，应当支持、协助学校安全管理工作，依法维护学校安全。
并列行动分别核对
-/
def check_b5496b09eb24_4 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织、村（居）民委员会、家庭以及其他单位和个人，应当", "支持、协助学校安全管理工作", "", "依法维护学校安全", .must⟩
theorem rule_b5496b09eb24_4 (e : Evidence) :
    review check_b5496b09eb24_4 e = .met ↔ complete check_b5496b09eb24_4 e :=
  met_iff check_b5496b09eb24_4 e
example : tests check_b5496b09eb24_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第五十一条（节选）　对安全生产监督检查人员依法履行监督检查职责，生产经营单位应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_9fd29a9da5cc_51 : Rule :=
  ⟨"对安全生产监督检查人员依法履行监督检查职责，生产经营单位应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_9fd29a9da5cc_51 (e : Evidence) :
    review check_9fd29a9da5cc_51 e = .met ↔ complete check_9fd29a9da5cc_51 e :=
  met_iff check_9fd29a9da5cc_51 e
example : tests check_9fd29a9da5cc_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第五十二条（节选）　生产经营单位对工会提出的意见和建议，应当研究处理，并及时作出书面答复。
同案两步履行核对
-/
def check_9fd29a9da5cc_52 : Rule :=
  ⟨"生产经营单位对工会提出的意见和建议，应当", "研究处理", "并", "及时作出书面答复", .must⟩
theorem rule_9fd29a9da5cc_52 (e : Evidence) :
    review check_9fd29a9da5cc_52 e = .met ↔ complete check_9fd29a9da5cc_52 e :=
  met_iff check_9fd29a9da5cc_52 e
example : tests check_9fd29a9da5cc_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十七条（节选）　宗教团体、宗教院校、宗教活动场所举办或者合作开展研讨会、论坛、讲坛以及由信教公民参加的各类宗教教育培训班等活动，应当符合其宗旨和章程规定，并报县级以上地方人民政府宗教事务部门备案。
同案两步履行核对
-/
def check_ac423f2b220e_47 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所举办或者合作开展研讨会、论坛、讲坛以及由信教公民参加的各类宗教教育培训班等活动，应当", "符合其宗旨和章程规定", "并", "报县级以上地方人民政府宗教事务部门备案", .must⟩
theorem rule_ac423f2b220e_47 (e : Evidence) :
    review check_ac423f2b220e_47 e = .met ↔ complete check_ac423f2b220e_47 e :=
  met_iff check_ac423f2b220e_47 e
example : tests check_ac423f2b220e_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十二条（节选）　代表小组应当制定必要的制度，组织代表开展活动。
并列行动分别核对
-/
def check_79188b42c64e_22 : Rule :=
  ⟨"代表小组应当", "制定必要的制度", "", "组织代表开展活动", .must⟩
theorem rule_79188b42c64e_22 (e : Evidence) :
    review check_79188b42c64e_22 e = .met ↔ complete check_79188b42c64e_22 e :=
  met_iff check_79188b42c64e_22 e
example : tests check_79188b42c64e_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十条（节选）　一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
并列行动分别核对
-/
def check_79188b42c64e_40 : Rule :=
  ⟨"一切组织和个人都必须", "尊重代表的权利", "", "支持代表执行代表职务", .must⟩
theorem rule_79188b42c64e_40 (e : Evidence) :
    review check_79188b42c64e_40 e = .met ↔ complete check_79188b42c64e_40 e :=
  met_iff check_79188b42c64e_40 e
example : tests check_79188b42c64e_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第五条（节选）　农村土地承包方分户或者离婚需要对原承包地进行分割承包的，分户各方或者离婚双方应当分别与发包方重新签订书面承包合同，并换发相应的权属证书。
同案两步履行核对
-/
def check_7391ba17d580_5 : Rule :=
  ⟨"农村土地承包方分户或者离婚需要对原承包地进行分割承包的，分户各方或者离婚双方应当", "分别与发包方重新签订书面承包合同", "并", "换发相应的权属证书", .must⟩
theorem rule_7391ba17d580_5 (e : Evidence) :
    review check_7391ba17d580_5 e = .met ↔ complete check_7391ba17d580_5 e :=
  met_iff check_7391ba17d580_5 e
example : tests check_7391ba17d580_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十二条（节选）　台湾同胞投资企业应当支持职工依法成立工会，切实保障职工的合法权益不受侵犯。
并列行动分别核对
-/
def check_c72ec35c080a_22 : Rule :=
  ⟨"台湾同胞投资企业应当", "支持职工依法成立工会", "", "切实保障职工的合法权益不受侵犯", .must⟩
theorem rule_c72ec35c080a_22 (e : Evidence) :
    review check_c72ec35c080a_22 e = .met ↔ complete check_c72ec35c080a_22 e :=
  met_iff check_c72ec35c080a_22 e
example : tests check_c72ec35c080a_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三条（节选）　对消费者合法权益的保护应当方便消费者行使权利，并与社会经济发展的水平相适应。
同案两步履行核对
-/
def check_daa5c4dc28a9_3 : Rule :=
  ⟨"对消费者合法权益的保护应当", "方便消费者行使权利", "并", "与社会经济发展的水平相适应", .must⟩
theorem rule_daa5c4dc28a9_3 (e : Evidence) :
    review check_daa5c4dc28a9_3 e = .met ↔ complete check_daa5c4dc28a9_3 e :=
  met_iff check_daa5c4dc28a9_3 e
example : tests check_daa5c4dc28a9_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十四条（节选）　志愿服务经费的筹集、使用和管理应当公开，并接受民政等有关部门和捐赠者、资助者、志愿者以及社会的监督。
同案两步履行核对
-/
def check_6a930fcade2b_24 : Rule :=
  ⟨"志愿服务经费的筹集、使用和管理应当", "公开", "并", "接受民政等有关部门和捐赠者、资助者、志愿者以及社会的监督", .must⟩
theorem rule_6a930fcade2b_24 (e : Evidence) :
    review check_6a930fcade2b_24 e = .met ↔ complete check_6a930fcade2b_24 e :=
  met_iff check_6a930fcade2b_24 e
example : tests check_6a930fcade2b_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第三条（节选）　台湾学生应当遵守国家法律、法规，尊重社会公德。
并列行动分别核对
-/
def check_51b8f05c8d4d_3 : Rule :=
  ⟨"台湾学生应当", "遵守国家法律、法规", "", "尊重社会公德", .must⟩
theorem rule_51b8f05c8d4d_3 (e : Evidence) :
    review check_51b8f05c8d4d_3 e = .met ↔ complete check_51b8f05c8d4d_3 e :=
  met_iff check_51b8f05c8d4d_3 e
example : tests check_51b8f05c8d4d_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十九条（节选）　开标应当公开进行，并予以记录。
同案两步履行核对
-/
def check_e6718b0a6d5c_39 : Rule :=
  ⟨"开标应当", "公开进行", "并", "予以记录", .must⟩
theorem rule_e6718b0a6d5c_39 (e : Evidence) :
    review check_e6718b0a6d5c_39 e = .met ↔ complete check_e6718b0a6d5c_39 e :=
  met_iff check_e6718b0a6d5c_39 e
example : tests check_e6718b0a6d5c_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十三条（节选）　经批准作为宗教活动场所的不可移动文物，有关宗教组织或者人员应当制定专项保护规章制度，并接受所在地县级以上地方人民政府文物行政主管部门的指导和监督。
同案两步履行核对
-/
def check_a0463a945a8f_13 : Rule :=
  ⟨"经批准作为宗教活动场所的不可移动文物，有关宗教组织或者人员应当", "制定专项保护规章制度", "并", "接受所在地县级以上地方人民政府文物行政主管部门的指导和监督", .must⟩
theorem rule_a0463a945a8f_13 (e : Evidence) :
    review check_a0463a945a8f_13 e = .met ↔ complete check_a0463a945a8f_13 e :=
  met_iff check_a0463a945a8f_13 e
example : tests check_a0463a945a8f_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当加强对未成年人的陪伴关爱，培养良好的亲子关系；
并列行动分别核对
-/
def check_db4030f7699c_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "加强对未成年人的陪伴关爱", "", "培养良好的亲子关系", .must⟩
theorem rule_db4030f7699c_11 (e : Evidence) :
    review check_db4030f7699c_11 e = .met ↔ complete check_db4030f7699c_11 e :=
  met_iff check_db4030f7699c_11 e
example : tests check_db4030f7699c_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十七条（节选）　按照环境影响评价文件和审批意见的要求，需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，应当将初期雨水收集处理，不得直接向外环境排放。
同案履行及禁止核对
-/
def check_b68f96ee18c7_27 : Rule :=
  ⟨"按照环境影响评价文件和审批意见的要求，需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，应当", "将初期雨水收集处理", "不得", "直接向外环境排放", .mustNot⟩
theorem rule_b68f96ee18c7_27 (e : Evidence) :
    review check_b68f96ee18c7_27 e = .met ↔ complete check_b68f96ee18c7_27 e :=
  met_iff check_b68f96ee18c7_27 e
example : tests check_b68f96ee18c7_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十条（节选）　港口、码头、船舶修造（拆）厂、海滨旅游点等使用海域或者海岸线的单位应当防止污染物、废弃物进入海域，并负责清除本单位使用的海域范围内的生活垃圾和固体漂浮物。
同案两步履行核对
-/
def check_827a225daf50_20 : Rule :=
  ⟨"港口、码头、船舶修造（拆）厂、海滨旅游点等使用海域或者海岸线的单位应当", "防止污染物、废弃物进入海域", "并", "负责清除本单位使用的海域范围内的生活垃圾和固体漂浮物", .must⟩
theorem rule_827a225daf50_20 (e : Evidence) :
    review check_827a225daf50_20 e = .met ↔ complete check_827a225daf50_20 e :=
  met_iff check_827a225daf50_20 e
example : tests check_827a225daf50_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十二条（节选）　大型建设项目、开发区、居住区或者成片区域改造的建设单位，应当按照城乡规划要求在建设用地范围内预留电力设施用地、架空电力线路走廊、地下电缆通道，不得擅自变更其用途和位置。
同案履行及禁止核对
-/
def check_e3195043a382_12 : Rule :=
  ⟨"大型建设项目、开发区、居住区或者成片区域改造的建设单位，应当", "按照城乡规划要求在建设用地范围内预留电力设施用地、架空电力线路走廊、地下电缆通道", "不得", "擅自变更其用途和位置", .mustNot⟩
theorem rule_e3195043a382_12 (e : Evidence) :
    review check_e3195043a382_12 e = .met ↔ complete check_e3195043a382_12 e :=
  met_iff check_e3195043a382_12 e
example : tests check_e3195043a382_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十一条（节选）　县级以上社会科学界联合会应当建设信息化、网络化社会科学普及平台，推动社会科学普及资源的利用和共享。
并列行动分别核对
-/
def check_aa9f8bfcad5f_21 : Rule :=
  ⟨"县级以上社会科学界联合会应当", "建设信息化、网络化社会科学普及平台", "", "推动社会科学普及资源的利用和共享", .must⟩
theorem rule_aa9f8bfcad5f_21 (e : Evidence) :
    review check_aa9f8bfcad5f_21 e = .met ↔ complete check_aa9f8bfcad5f_21 e :=
  met_iff check_aa9f8bfcad5f_21 e
example : tests check_aa9f8bfcad5f_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十一条（节选）　尚未登记公布为文物的不可移动红色文化遗存，因重大公共利益需要进行异地保护的，建设单位应当制定迁移异地保护方案，并征求相关部门意见。
同案两步履行核对
-/
def check_3e274fecfd86_21 : Rule :=
  ⟨"尚未登记公布为文物的不可移动红色文化遗存，因重大公共利益需要进行异地保护的，建设单位应当", "制定迁移异地保护方案", "并", "征求相关部门意见", .must⟩
theorem rule_3e274fecfd86_21 (e : Evidence) :
    review check_3e274fecfd86_21 e = .met ↔ complete check_3e274fecfd86_21 e :=
  met_iff check_3e274fecfd86_21 e
example : tests check_3e274fecfd86_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第二十条（节选）　县级以上地方人民政府组织统计机构和有关部门开展重大国情国力普查，应当配备相应数量并具有专业能力的普查指导员和普查员，做好本行政区域的普查工作。
并列行动分别核对
-/
def check_94ec5413429e_20 : Rule :=
  ⟨"县级以上地方人民政府组织统计机构和有关部门开展重大国情国力普查，应当", "配备相应数量并具有专业能力的普查指导员和普查员", "", "做好本行政区域的普查工作", .must⟩
theorem rule_94ec5413429e_20 (e : Evidence) :
    review check_94ec5413429e_20 e = .met ↔ complete check_94ec5413429e_20 e :=
  met_iff check_94ec5413429e_20 e
example : tests check_94ec5413429e_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十七条（节选）　房地产开发企业销售商品房，应当在售楼现场明示项目绿色建筑等级以及节能、节水工程和设施设备的保修期限、保护要求等内容，并在商品房买卖合同、住宅质量保证书、住宅使用说明书中予以载明。
同案两步履行核对
-/
def check_86fe564a3c5e_17 : Rule :=
  ⟨"房地产开发企业销售商品房，应当", "在售楼现场明示项目绿色建筑等级以及节能、节水工程和设施设备的保修期限、保护要求等内容", "并", "在商品房买卖合同、住宅质量保证书、住宅使用说明书中予以载明", .must⟩
theorem rule_86fe564a3c5e_17 (e : Evidence) :
    review check_86fe564a3c5e_17 e = .met ↔ complete check_86fe564a3c5e_17 e :=
  met_iff check_86fe564a3c5e_17 e
example : tests check_86fe564a3c5e_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十二条（节选）　赡养人应当确保老年人居住安全，不得强迫老年人居住或者迁居条件低劣的房屋。
同案履行及禁止核对
-/
def check_852b3b54a213_12 : Rule :=
  ⟨"赡养人应当", "确保老年人居住安全", "不得", "强迫老年人居住或者迁居条件低劣的房屋", .mustNot⟩
theorem rule_852b3b54a213_12 (e : Evidence) :
    review check_852b3b54a213_12 e = .met ↔ complete check_852b3b54a213_12 e :=
  met_iff check_852b3b54a213_12 e
example : tests check_852b3b54a213_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十五条（节选）　因自然灾害或者突发性事件致使航道通航条件恶化或者航道设施毁坏，航道主管部门应当依照职责及时发布航道通告，并组织疏通、修复。
同案两步履行核对
-/
def check_8279be21f511_15 : Rule :=
  ⟨"因自然灾害或者突发性事件致使航道通航条件恶化或者航道设施毁坏，航道主管部门应当", "依照职责及时发布航道通告", "并", "组织疏通、修复", .must⟩
theorem rule_8279be21f511_15 (e : Evidence) :
    review check_8279be21f511_15 e = .met ↔ complete check_8279be21f511_15 e :=
  met_iff check_8279be21f511_15 e
example : tests check_8279be21f511_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十七条（节选）　航道上在建和已建桥梁的建设单位或者管理单位应当按照有关规定和技术要求设置桥涵标、桥区水上航标和相应的辅助设施，并承担建设和维护费用。
同案两步履行核对
-/
def check_8279be21f511_27 : Rule :=
  ⟨"航道上在建和已建桥梁的建设单位或者管理单位应当", "按照有关规定和技术要求设置桥涵标、桥区水上航标和相应的辅助设施", "并", "承担建设和维护费用", .must⟩
theorem rule_8279be21f511_27 (e : Evidence) :
    review check_8279be21f511_27 e = .met ↔ complete check_8279be21f511_27 e :=
  met_iff check_8279be21f511_27 e
example : tests check_8279be21f511_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第十二条（节选）　财政资金征收部门、国库和有财政收入上缴任务的部门和单位，应当依法组织收入，不得截留、占用或者挪用财政资金。
同案履行及禁止核对
-/
def check_69957600e75c_12 : Rule :=
  ⟨"财政资金征收部门、国库和有财政收入上缴任务的部门和单位，应当", "依法组织收入", "不得", "截留、占用或者挪用财政资金", .mustNot⟩
theorem rule_69957600e75c_12 (e : Evidence) :
    review check_69957600e75c_12 e = .met ↔ complete check_69957600e75c_12 e :=
  met_iff check_69957600e75c_12 e
example : tests check_69957600e75c_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第十四条（节选）　客运车辆无法继续行驶或者因班线客运、包车客运和旅游客运经营者及其驾驶人员的过错造成旅客漏乘、误乘的，经营者应当安排改乘或者退票，不得加收费用。
同案履行及禁止核对
-/
def check_5a4237eca946_14 : Rule :=
  ⟨"客运车辆无法继续行驶或者因班线客运、包车客运和旅游客运经营者及其驾驶人员的过错造成旅客漏乘、误乘的，经营者应当", "安排改乘或者退票", "不得", "加收费用", .mustNot⟩
theorem rule_5a4237eca946_14 (e : Evidence) :
    review check_5a4237eca946_14 e = .met ↔ complete check_5a4237eca946_14 e :=
  met_iff check_5a4237eca946_14 e
example : tests check_5a4237eca946_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第四条（节选）　捐献人的近亲属应当尊重捐献人的捐献意愿，支持捐献人的捐献行为。
并列行动分别核对
-/
def check_4c08378a8bc7_4 : Rule :=
  ⟨"捐献人的近亲属应当", "尊重捐献人的捐献意愿", "", "支持捐献人的捐献行为", .must⟩
theorem rule_4c08378a8bc7_4 (e : Evidence) :
    review check_4c08378a8bc7_4 e = .met ↔ complete check_4c08378a8bc7_4 e :=
  met_iff check_4c08378a8bc7_4 e
example : tests check_4c08378a8bc7_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十六条（节选）　县级以上地方人民政府及其负责管理地震工作的部门或者机构应当配备地震应急通讯设备，建立健全地震应急指挥技术保障系统。
并列行动分别核对
-/
def check_184ed64d7549_36 : Rule :=
  ⟨"县级以上地方人民政府及其负责管理地震工作的部门或者机构应当", "配备地震应急通讯设备", "", "建立健全地震应急指挥技术保障系统", .must⟩
theorem rule_184ed64d7549_36 (e : Evidence) :
    review check_184ed64d7549_36 e = .met ↔ complete check_184ed64d7549_36 e :=
  met_iff check_184ed64d7549_36 e
example : tests check_184ed64d7549_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二条（节选）　开展预防未成年人犯罪工作，应当尊重未成年人人格尊严，保护未成年人的名誉权、隐私权和个人信息等合法权益。
并列行动分别核对
-/
def check_9e5c80193a1b_2 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", "尊重未成年人人格尊严", "", "保护未成年人的名誉权、隐私权和个人信息等合法权益", .must⟩
theorem rule_9e5c80193a1b_2 (e : Evidence) :
    review check_9e5c80193a1b_2 e = .met ↔ complete check_9e5c80193a1b_2 e :=
  met_iff check_9e5c80193a1b_2 e
example : tests check_9e5c80193a1b_2 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十七条（节选）　食品生产经营者采购食品、食品添加剂、食品相关产品，应当查验供货者的许可证和产品合格证明，不得采购未依法取得相关许可证或者相关许可证超过有效期限、超出许可范围生产经营的食品、食品添加剂、食品相关产品用于生产经营。
同案履行及禁止核对
-/
def check_13c31f72871c_17 : Rule :=
  ⟨"食品生产经营者采购食品、食品添加剂、食品相关产品，应当", "查验供货者的许可证和产品合格证明", "不得", "采购未依法取得相关许可证或者相关许可证超过有效期限、超出许可范围生产经营的食品、食品添加剂、食品相关产品用于生产经营", .mustNot⟩
theorem rule_13c31f72871c_17 (e : Evidence) :
    review check_13c31f72871c_17 e = .met ↔ complete check_13c31f72871c_17 e :=
  met_iff check_13c31f72871c_17 e
example : tests check_13c31f72871c_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
