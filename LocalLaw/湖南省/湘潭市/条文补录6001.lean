import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第五条（节选）　学校、医院、公园、车站、轨道交通站点、公共停车场、商场、宾馆、餐饮娱乐场所、体育馆等公共聚集场所新安装的乘客电梯，使用管理责任人应当配置具有运行参数采集功能的电梯安全运行监控系统，并与日常维护保养单位联网；
同案两步履行核对
-/
def check_8e4e9413bee0_5 : Rule :=
  ⟨"学校、医院、公园、车站、轨道交通站点、公共停车场、商场、宾馆、餐饮娱乐场所、体育馆等公共聚集场所新安装的乘客电梯，使用管理责任人应当", "配置具有运行参数采集功能的电梯安全运行监控系统", "并", "与日常维护保养单位联网", .must⟩
theorem rule_8e4e9413bee0_5 (e : Evidence) :
    review check_8e4e9413bee0_5 e = .met ↔ complete check_8e4e9413bee0_5 e :=
  met_iff check_8e4e9413bee0_5 e
example : tests check_8e4e9413bee0_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
