import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十二条（节选）　政府采购的专利产品尚待研究开发的，采购人应当运用招标方式确定专利技术研发机构、高等院校或者企业进行研究开发，并予以订购。
同案两步履行核对
-/
def check_511dfeb2afa4_12 : Rule :=
  ⟨"政府采购的专利产品尚待研究开发的，采购人应当", "运用招标方式确定专利技术研发机构、高等院校或者企业进行研究开发", "并", "予以订购", .must⟩
theorem rule_511dfeb2afa4_12 (e : Evidence) :
    review check_511dfeb2afa4_12 e = .met ↔ complete check_511dfeb2afa4_12 e :=
  met_iff check_511dfeb2afa4_12 e
example : tests check_511dfeb2afa4_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十二条（节选）　处置国有资产涉及专利权的，评估报告中应当有专门的专利评估内容，并将结果及时报送同级国有资产管理机构备案。
同案两步履行核对
-/
def check_511dfeb2afa4_32 : Rule :=
  ⟨"处置国有资产涉及专利权的，评估报告中应当", "有专门的专利评估内容", "并", "将结果及时报送同级国有资产管理机构备案", .must⟩
theorem rule_511dfeb2afa4_32 (e : Evidence) :
    review check_511dfeb2afa4_32 e = .met ↔ complete check_511dfeb2afa4_32 e :=
  met_iff check_511dfeb2afa4_32 e
example : tests check_511dfeb2afa4_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第八条（节选）　工资应当以货币形式支付，不得以实物等非货币形式支付。
同案履行及禁止核对
-/
def check_14d503fd401a_8 : Rule :=
  ⟨"工资应当", "以货币形式支付", "不得", "以实物等非货币形式支付", .mustNot⟩
theorem rule_14d503fd401a_8 (e : Evidence) :
    review check_14d503fd401a_8 e = .met ↔ complete check_14d503fd401a_8 e :=
  met_iff check_14d503fd401a_8 e
example : tests check_14d503fd401a_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十五条（节选）　绿化工程的勘察、监理应当委托具有相应资质等级的单位承担，并严格执行国家和自治区的相关技术规范和标准。
同案两步履行核对
-/
def check_fb6ea4ccd338_15 : Rule :=
  ⟨"绿化工程的勘察、监理应当", "委托具有相应资质等级的单位承担", "并", "严格执行国家和自治区的相关技术规范和标准", .must⟩
theorem rule_fb6ea4ccd338_15 (e : Evidence) :
    review check_fb6ea4ccd338_15 e = .met ↔ complete check_fb6ea4ccd338_15 e :=
  met_iff check_fb6ea4ccd338_15 e
example : tests check_fb6ea4ccd338_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十条（节选）　在各级人民代表大会代表、政治协商会议委员中，应当有适当数量的妇女代表、委员，并逐步提高妇女代表、委员的比例。
同案两步履行核对
-/
def check_a0e9d924ed5c_10 : Rule :=
  ⟨"在各级人民代表大会代表、政治协商会议委员中，应当", "有适当数量的妇女代表、委员", "并", "逐步提高妇女代表、委员的比例", .must⟩
theorem rule_a0e9d924ed5c_10 (e : Evidence) :
    review check_a0e9d924ed5c_10 e = .met ↔ complete check_a0e9d924ed5c_10 e :=
  met_iff check_a0e9d924ed5c_10 e
example : tests check_a0e9d924ed5c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十五条（节选）　对各级人民政府及其有关部门组织实施的气象灾害应急处置措施，单位和个人都应当予以配合，不得妨碍气象灾害救助工作。
同案履行及禁止核对
-/
def check_fbcaefad7311_35 : Rule :=
  ⟨"对各级人民政府及其有关部门组织实施的气象灾害应急处置措施，单位和个人都应当", "予以配合", "不得", "妨碍气象灾害救助工作", .mustNot⟩
theorem rule_fbcaefad7311_35 (e : Evidence) :
    review check_fbcaefad7311_35 e = .met ↔ complete check_fbcaefad7311_35 e :=
  met_iff check_fbcaefad7311_35 e
example : tests check_fbcaefad7311_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十三条（节选）　在本市行政区域内从事燃气经营活动的企业，应当依法取得燃气经营许可证，并依照许可的经营范围、类别、期限和规模等从事燃气经营活动。
同案两步履行核对
-/
def check_7ab5320e6888_13 : Rule :=
  ⟨"在本市行政区域内从事燃气经营活动的企业，应当", "依法取得燃气经营许可证", "并", "依照许可的经营范围、类别、期限和规模等从事燃气经营活动", .must⟩
theorem rule_7ab5320e6888_13 (e : Evidence) :
    review check_7ab5320e6888_13 e = .met ↔ complete check_7ab5320e6888_13 e :=
  met_iff check_7ab5320e6888_13 e
example : tests check_7ab5320e6888_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十三条（节选）　赡养人应当妥善安排老年人的住房，不得强迫老年人居住或者迁居条件低劣的房屋。
同案履行及禁止核对
-/
def check_a54a85d9a01c_13 : Rule :=
  ⟨"赡养人应当", "妥善安排老年人的住房", "不得", "强迫老年人居住或者迁居条件低劣的房屋", .mustNot⟩
theorem rule_a54a85d9a01c_13 (e : Evidence) :
    review check_a54a85d9a01c_13 e = .met ↔ complete check_a54a85d9a01c_13 e :=
  met_iff check_a54a85d9a01c_13 e
example : tests check_a54a85d9a01c_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十五条（节选）　耕地毗邻长城的，耕种作业应当符合长城保护要求，不得危及长城安全。
同案履行及禁止核对
-/
def check_ba4ec63e8bdc_15 : Rule :=
  ⟨"耕地毗邻长城的，耕种作业应当", "符合长城保护要求", "不得", "危及长城安全", .mustNot⟩
theorem rule_ba4ec63e8bdc_15 (e : Evidence) :
    review check_ba4ec63e8bdc_15 e = .met ↔ complete check_ba4ec63e8bdc_15 e :=
  met_iff check_ba4ec63e8bdc_15 e
example : tests check_ba4ec63e8bdc_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
