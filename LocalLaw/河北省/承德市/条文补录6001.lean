import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十二条（节选）　物业服务人应当履行生活垃圾分类管理责任人责任，指导、监督业主和物业使用人进行生活垃圾分类;制止乱扔垃圾、随意排放污水和损坏垃圾设施设备行为。
并列行动分别核对
-/
def check_cde8c0d8a177_22 : Rule :=
  ⟨"物业服务人应当", "履行生活垃圾分类管理责任人责任", "", "指导、监督业主和物业使用人进行生活垃圾分类;制止乱扔垃圾、随意排放污水和损坏垃圾设施设备行为", .must⟩
theorem rule_cde8c0d8a177_22 (e : Evidence) :
    review check_cde8c0d8a177_22 e = .met ↔ complete check_cde8c0d8a177_22 e :=
  met_iff check_cde8c0d8a177_22 e
example : tests check_cde8c0d8a177_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十四条（节选）　尚未售出的闲置车位、车库，应当提供给业主租用，不得只售不租。
同案履行及禁止核对
-/
def check_cde8c0d8a177_34 : Rule :=
  ⟨"尚未售出的闲置车位、车库，应当", "提供给业主租用", "不得", "只售不租", .mustNot⟩
theorem rule_cde8c0d8a177_34 (e : Evidence) :
    review check_cde8c0d8a177_34 e = .met ↔ complete check_cde8c0d8a177_34 e :=
  met_iff check_cde8c0d8a177_34 e
example : tests check_cde8c0d8a177_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第二十三条（节选）　运输渣土、砂石、垃圾等易产生扬尘污染、洒落物料的车辆应当密闭并按照规定路线行驶，不得沿途散落或者飞扬。
同案履行及禁止核对
-/
def check_6aecc2db863b_23 : Rule :=
  ⟨"运输渣土、砂石、垃圾等易产生扬尘污染、洒落物料的车辆应当", "密闭并按照规定路线行驶", "不得", "沿途散落或者飞扬", .mustNot⟩
theorem rule_6aecc2db863b_23 (e : Evidence) :
    review check_6aecc2db863b_23 e = .met ↔ complete check_6aecc2db863b_23 e :=
  met_iff check_6aecc2db863b_23 e
example : tests check_6aecc2db863b_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第十九条（节选）　乡村旅游经营者和旅游者应当尊重当地居民的风俗习惯，不得破坏生态环境、自然风貌、古建筑和历史文化遗迹。
同案履行及禁止核对
-/
def check_6c421be4ed2c_19 : Rule :=
  ⟨"乡村旅游经营者和旅游者应当", "尊重当地居民的风俗习惯", "不得", "破坏生态环境、自然风貌、古建筑和历史文化遗迹", .mustNot⟩
theorem rule_6c421be4ed2c_19 (e : Evidence) :
    review check_6c421be4ed2c_19 e = .met ↔ complete check_6c421be4ed2c_19 e :=
  met_iff check_6c421be4ed2c_19 e
example : tests check_6c421be4ed2c_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
