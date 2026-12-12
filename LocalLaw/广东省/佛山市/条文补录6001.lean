import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十一条（节选）　工业集聚区建设单位或者管理人应当协助有关主管部门，督促工业集聚区内产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者做好工业固体废物污染环境防治工作。
并列行动分别核对
-/
def check_db5909ecc6ec_11 : Rule :=
  ⟨"工业集聚区建设单位或者管理人应当", "协助有关主管部门", "", "督促工业集聚区内产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者做好工业固体废物污染环境防治工作", .must⟩
theorem rule_db5909ecc6ec_11 (e : Evidence) :
    review check_db5909ecc6ec_11 e = .met ↔ complete check_db5909ecc6ec_11 e :=
  met_iff check_db5909ecc6ec_11 e
example : tests check_db5909ecc6ec_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十五条（节选）　建设项目的排水设施应当依法设计、施工、监理，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_a285240b510d_15 : Rule :=
  ⟨"建设项目的排水设施应当", "依法设计、施工、监理", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_a285240b510d_15 (e : Evidence) :
    review check_a285240b510d_15 e = .met ↔ complete check_a285240b510d_15 e :=
  met_iff check_a285240b510d_15 e
example : tests check_a285240b510d_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十八条（节选）　公共排水设施覆盖范围内以及自建排水设施的排水单位和个人，应当将污水排入排水设施，不得直接排放。
同案履行及禁止核对
-/
def check_a285240b510d_18 : Rule :=
  ⟨"公共排水设施覆盖范围内以及自建排水设施的排水单位和个人，应当", "将污水排入排水设施", "不得", "直接排放", .mustNot⟩
theorem rule_a285240b510d_18 (e : Evidence) :
    review check_a285240b510d_18 e = .met ↔ complete check_a285240b510d_18 e :=
  met_iff check_a285240b510d_18 e
example : tests check_a285240b510d_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十四条（节选）　非机动车应当规范有序停放，不得占用机动车车位。
同案履行及禁止核对
-/
def check_8449a2a20fc1_14 : Rule :=
  ⟨"非机动车应当", "规范有序停放", "不得", "占用机动车车位", .mustNot⟩
theorem rule_8449a2a20fc1_14 (e : Evidence) :
    review check_8449a2a20fc1_14 e = .met ↔ complete check_8449a2a20fc1_14 e :=
  met_iff check_8449a2a20fc1_14 e
example : tests check_8449a2a20fc1_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十一条（节选）　普惠性幼儿园应当接收能够适应幼儿园生活的残疾儿童入园，并为其提供帮助和便利。
同案两步履行核对
-/
def check_ad368ed28607_21 : Rule :=
  ⟨"普惠性幼儿园应当", "接收能够适应幼儿园生活的残疾儿童入园", "并", "为其提供帮助和便利", .must⟩
theorem rule_ad368ed28607_21 (e : Evidence) :
    review check_ad368ed28607_21 e = .met ↔ complete check_ad368ed28607_21 e :=
  met_iff check_ad368ed28607_21 e
example : tests check_ad368ed28607_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第七条（节选）　海绵城市专项规划应当落实国土空间总体规划以及海绵城市建设管控指标要求，并与综合交通、绿地系统、排水防涝、城市防洪、生态环境保护、湿地保护、林地保护等专项规划充分衔接。
同案两步履行核对
-/
def check_8bd2d2edc5cc_7 : Rule :=
  ⟨"海绵城市专项规划应当", "落实国土空间总体规划以及海绵城市建设管控指标要求", "并", "与综合交通、绿地系统、排水防涝、城市防洪、生态环境保护、湿地保护、林地保护等专项规划充分衔接", .must⟩
theorem rule_8bd2d2edc5cc_7 (e : Evidence) :
    review check_8bd2d2edc5cc_7 e = .met ↔ complete check_8bd2d2edc5cc_7 e :=
  met_iff check_8bd2d2edc5cc_7 e
example : tests check_8bd2d2edc5cc_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十一条（节选）　建设单位在建设项目立项阶段，应当在可行性研究报告或者项目申请报告中提出海绵城市建设的目标、措施、主要建设内容、投资估算、社会效益等内容，并对海绵城市设施建设的技术和经济可行性进行全面分析。
同案两步履行核对
-/
def check_8bd2d2edc5cc_11 : Rule :=
  ⟨"建设单位在建设项目立项阶段，应当", "在可行性研究报告或者项目申请报告中提出海绵城市建设的目标、措施、主要建设内容、投资估算、社会效益等内容", "并", "对海绵城市设施建设的技术和经济可行性进行全面分析", .must⟩
theorem rule_8bd2d2edc5cc_11 (e : Evidence) :
    review check_8bd2d2edc5cc_11 e = .met ↔ complete check_8bd2d2edc5cc_11 e :=
  met_iff check_8bd2d2edc5cc_11 e
example : tests check_8bd2d2edc5cc_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第七条（节选）　非本市户籍人口应当向居所报送人出示有效身份证件，并按照本条例第九条第一项的规定提供个人信息。
同案两步履行核对
-/
def check_3f45855cd70b_7 : Rule :=
  ⟨"非本市户籍人口应当", "向居所报送人出示有效身份证件", "并", "按照本条例第九条第一项的规定提供个人信息", .must⟩
theorem rule_3f45855cd70b_7 (e : Evidence) :
    review check_3f45855cd70b_7 e = .met ↔ complete check_3f45855cd70b_7 e :=
  met_iff check_3f45855cd70b_7 e
example : tests check_3f45855cd70b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
