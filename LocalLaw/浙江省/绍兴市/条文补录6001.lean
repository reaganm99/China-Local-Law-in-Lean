import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第七条（节选）　编制国民经济和社会发展规划、国土空间规划以及布局重大建设项目，应当开展水资源论证，落实流域、区域水资源保护规划的要求。
并列行动分别核对
-/
def check_28af1bb4ab61_7 : Rule :=
  ⟨"编制国民经济和社会发展规划、国土空间规划以及布局重大建设项目，应当", "开展水资源论证", "", "落实流域、区域水资源保护规划的要求", .must⟩
theorem rule_28af1bb4ab61_7 (e : Evidence) :
    review check_28af1bb4ab61_7 e = .met ↔ complete check_28af1bb4ab61_7 e :=
  met_iff check_28af1bb4ab61_7 e
example : tests check_28af1bb4ab61_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十九条（节选）　工业废水应当按照规定进行预处理后排入污水管网，不得直排水域。
同案履行及禁止核对
-/
def check_28af1bb4ab61_19 : Rule :=
  ⟨"工业废水应当", "按照规定进行预处理后排入污水管网", "不得", "直排水域", .mustNot⟩
theorem rule_28af1bb4ab61_19 (e : Evidence) :
    review check_28af1bb4ab61_19 e = .met ↔ complete check_28af1bb4ab61_19 e :=
  met_iff check_28af1bb4ab61_19 e
example : tests check_28af1bb4ab61_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第十一条（节选）　新安装的乘客电梯，建设单位应当配备具有运行参数采集、视频监控、网络远程传输、自动报警等功能的智能化装置，并按要求接入电梯安全管理信息化系统。
同案两步履行核对
-/
def check_34aa106691ef_11 : Rule :=
  ⟨"新安装的乘客电梯，建设单位应当", "配备具有运行参数采集、视频监控、网络远程传输、自动报警等功能的智能化装置", "并", "按要求接入电梯安全管理信息化系统", .must⟩
theorem rule_34aa106691ef_11 (e : Evidence) :
    review check_34aa106691ef_11 e = .met ↔ complete check_34aa106691ef_11 e :=
  met_iff check_34aa106691ef_11 e
example : tests check_34aa106691ef_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
