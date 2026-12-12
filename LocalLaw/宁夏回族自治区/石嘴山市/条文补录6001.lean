import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第四十二条（节选）　公告、法规文本以及草案的说明、审议结果报告等，应当在常务委员会公报及石嘴山日报、石嘴山人大网等媒体刊载，并录入宁夏法规规章规范性文件数据库。
同案两步履行核对
-/
def check_0230585ca992_42 : Rule :=
  ⟨"公告、法规文本以及草案的说明、审议结果报告等，应当", "在常务委员会公报及石嘴山日报、石嘴山人大网等媒体刊载", "并", "录入宁夏法规规章规范性文件数据库", .must⟩
theorem rule_0230585ca992_42 (e : Evidence) :
    review check_0230585ca992_42 e = .met ↔ complete check_0230585ca992_42 e :=
  met_iff check_0230585ca992_42 e
example : tests check_0230585ca992_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十二条（节选）　进入城市公园的车辆，应当按照限定的速度和路线行驶并在指定的地点有序停放，不得影响通行和安全。
同案履行及禁止核对
-/
def check_216f9cbd1eb5_22 : Rule :=
  ⟨"进入城市公园的车辆，应当", "按照限定的速度和路线行驶并在指定的地点有序停放", "不得", "影响通行和安全", .mustNot⟩
theorem rule_216f9cbd1eb5_22 (e : Evidence) :
    review check_216f9cbd1eb5_22 e = .met ↔ complete check_216f9cbd1eb5_22 e :=
  met_iff check_216f9cbd1eb5_22 e
example : tests check_216f9cbd1eb5_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十条（节选）　物业服务人、业主委员会、业主应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作。
并列行动分别核对
-/
def check_e18d872fbe8c_10 : Rule :=
  ⟨"物业服务人、业主委员会、业主应当", "执行政府依法实施的应急处置措施和其他管理措施", "", "积极配合开展相关工作", .must⟩
theorem rule_e18d872fbe8c_10 (e : Evidence) :
    review check_e18d872fbe8c_10 e = .met ↔ complete check_e18d872fbe8c_10 e :=
  met_iff check_e18d872fbe8c_10 e
example : tests check_e18d872fbe8c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
