import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三条（节选）　基本养老保险应当遵循权利与义务相对应以及保障水平与本市经济发展水平和社会承受能力相适应的原则，实行社会统筹与个人账户相结合的基金管理模式。
并列行动分别核对
-/
def check_4f0a86bc985c_3 : Rule :=
  ⟨"基本养老保险应当", "遵循权利与义务相对应以及保障水平与本市经济发展水平和社会承受能力相适应的原则", "", "实行社会统筹与个人账户相结合的基金管理模式", .must⟩
theorem rule_4f0a86bc985c_3 (e : Evidence) :
    review check_4f0a86bc985c_3 e = .met ↔ complete check_4f0a86bc985c_3 e :=
  met_iff check_4f0a86bc985c_3 e
example : tests check_4f0a86bc985c_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二十五条（节选）　利用建筑退让红线范围设置临时停车场的，停车管理设施应当设置在项目用地红线范围内，不得在道路红线范围内设置。
同案履行及禁止核对
-/
def check_35b11c7e1a24_25 : Rule :=
  ⟨"利用建筑退让红线范围设置临时停车场的，停车管理设施应当", "设置在项目用地红线范围内", "不得", "在道路红线范围内设置", .mustNot⟩
theorem rule_35b11c7e1a24_25 (e : Evidence) :
    review check_35b11c7e1a24_25 e = .met ↔ complete check_35b11c7e1a24_25 e :=
  met_iff check_35b11c7e1a24_25 e
example : tests check_35b11c7e1a24_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三十五条（节选）　停放非机动车应当整齐有序，不得影响道路通行和市容环境秩序。
同案履行及禁止核对
-/
def check_35b11c7e1a24_35 : Rule :=
  ⟨"停放非机动车应当", "整齐有序", "不得", "影响道路通行和市容环境秩序", .mustNot⟩
theorem rule_35b11c7e1a24_35 (e : Evidence) :
    review check_35b11c7e1a24_35 e = .met ↔ complete check_35b11c7e1a24_35 e :=
  met_iff check_35b11c7e1a24_35 e
example : tests check_35b11c7e1a24_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十一条（节选）　工会应当把职工群众反映的涉及职工利益的问题转告企业、事业行政方面或有关方面，并要求及时解决和答复。
同案两步履行核对
-/
def check_f4fa7755f77a_21 : Rule :=
  ⟨"工会应当", "把职工群众反映的涉及职工利益的问题转告企业、事业行政方面或有关方面", "并", "要求及时解决和答复", .must⟩
theorem rule_f4fa7755f77a_21 (e : Evidence) :
    review check_f4fa7755f77a_21 e = .met ↔ complete check_f4fa7755f77a_21 e :=
  met_iff check_f4fa7755f77a_21 e
example : tests check_f4fa7755f77a_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十九条（节选）　因特殊情况需要占用、挖掘河道、堤岸的，应当报经市市政工程管理机构同意，并按有关规定办理手续。
同案两步履行核对
-/
def check_dacd27a390c5_39 : Rule :=
  ⟨"因特殊情况需要占用、挖掘河道、堤岸的，应当", "报经市市政工程管理机构同意", "并", "按有关规定办理手续", .must⟩
theorem rule_dacd27a390c5_39 (e : Evidence) :
    review check_dacd27a390c5_39 e = .met ↔ complete check_dacd27a390c5_39 e :=
  met_iff check_dacd27a390c5_39 e
example : tests check_dacd27a390c5_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第九条（节选）　编制户外广告专项规划应当向社会公示，并采取听证会、论证会或者其他方式征求行业组织、专家和社会公众的意见和建议。
同案两步履行核对
-/
def check_f317c6cba3f7_9 : Rule :=
  ⟨"编制户外广告专项规划应当", "向社会公示", "并", "采取听证会、论证会或者其他方式征求行业组织、专家和社会公众的意见和建议", .must⟩
theorem rule_f317c6cba3f7_9 (e : Evidence) :
    review check_f317c6cba3f7_9 e = .met ↔ complete check_f317c6cba3f7_9 e :=
  met_iff check_f317c6cba3f7_9 e
example : tests check_f317c6cba3f7_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二十四条（节选）　户外广告和招牌内容应当合法、健康、诚信，不得违背公序良俗。
同案履行及禁止核对
-/
def check_f317c6cba3f7_24 : Rule :=
  ⟨"户外广告和招牌内容应当", "合法、健康、诚信", "不得", "违背公序良俗", .mustNot⟩
theorem rule_f317c6cba3f7_24 (e : Evidence) :
    review check_f317c6cba3f7_24 e = .met ↔ complete check_f317c6cba3f7_24 e :=
  met_iff check_f317c6cba3f7_24 e
example : tests check_f317c6cba3f7_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十四条（节选）　外围保护地带的建设项目及相关活动应当符合湿地保护规划，不得影响或者破坏郑州黄河湿地自然保护区的湿地生态系统。
同案履行及禁止核对
-/
def check_2f7b9219ebfa_24 : Rule :=
  ⟨"外围保护地带的建设项目及相关活动应当", "符合湿地保护规划", "不得", "影响或者破坏郑州黄河湿地自然保护区的湿地生态系统", .mustNot⟩
theorem rule_2f7b9219ebfa_24 (e : Evidence) :
    review check_2f7b9219ebfa_24 e = .met ↔ complete check_2f7b9219ebfa_24 e :=
  met_iff check_2f7b9219ebfa_24 e
example : tests check_2f7b9219ebfa_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第三十六条（节选）　在本市销售使用的燃气器具，必须是取得国家燃气器具产品生产许可证、安全质量认证的企业生产的产品，并附有产品合格证和使用说明书。
同案两步履行核对
-/
def check_c436ee3d9097_36 : Rule :=
  ⟨"在本市销售使用的燃气器具，必须", "是取得国家燃气器具产品生产许可证、安全质量认证的企业生产的产品", "并", "附有产品合格证和使用说明书", .must⟩
theorem rule_c436ee3d9097_36 (e : Evidence) :
    review check_c436ee3d9097_36 e = .met ↔ complete check_c436ee3d9097_36 e :=
  met_iff check_c436ee3d9097_36 e
example : tests check_c436ee3d9097_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十五条（节选）　合作造林的，承包方之间应当签订合同，明确合作期限、林权归属、双方的权利和义务及违约责任等内容。
并列行动分别核对
-/
def check_ffd240a1b87f_15 : Rule :=
  ⟨"合作造林的，承包方之间应当", "签订合同", "", "明确合作期限、林权归属、双方的权利和义务及违约责任等内容", .must⟩
theorem rule_ffd240a1b87f_15 (e : Evidence) :
    review check_ffd240a1b87f_15 e = .met ↔ complete check_ffd240a1b87f_15 e :=
  met_iff check_ffd240a1b87f_15 e
example : tests check_ffd240a1b87f_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第五条（节选）　集会、游行、示威应当和平进行，不得使用暴力或者煽动使用暴力。
同案履行及禁止核对
-/
def check_7acf1d803c0b_5 : Rule :=
  ⟨"集会、游行、示威应当", "和平进行", "不得", "使用暴力或者煽动使用暴力", .mustNot⟩
theorem rule_7acf1d803c0b_5 (e : Evidence) :
    review check_7acf1d803c0b_5 e = .met ↔ complete check_7acf1d803c0b_5 e :=
  met_iff check_7acf1d803c0b_5 e
example : tests check_7acf1d803c0b_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第七条（节选）　预防职务犯罪工作，应当遵守法律、法规，保障国家机关、人民团体、国有企事业单位的正常工作和生产经营秩序。
并列行动分别核对
-/
def check_16219c7d61df_7 : Rule :=
  ⟨"预防职务犯罪工作，应当", "遵守法律、法规", "", "保障国家机关、人民团体、国有企事业单位的正常工作和生产经营秩序", .must⟩
theorem rule_16219c7d61df_7 (e : Evidence) :
    review check_16219c7d61df_7 e = .met ↔ complete check_16219c7d61df_7 e :=
  met_iff check_16219c7d61df_7 e
example : tests check_16219c7d61df_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
