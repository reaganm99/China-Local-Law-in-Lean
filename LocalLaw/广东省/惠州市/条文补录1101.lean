import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第三条（节选）　市、县（区）人民政府应当加强对本行政区域内供电设施管理和供电服务工作的领导，建立供用电工作协调机制，协调解决工作中的重大问题。
并列三项任务
-/
def check_8f5ab9f310b9_3 : Rule := ⟨"市、县（区）人民政府", "加强对本行政区域内供电设施管理和供电服务工作的领导", "建立供用电工作协调机制", ["协调解决工作中的重大问题"]⟩
theorem rule_8f5ab9f310b9_3 (x : Record) :
    review check_8f5ab9f310b9_3 x = .missing ↔ gap check_8f5ab9f310b9_3 x :=
  missing_iff check_8f5ab9f310b9_3 x
example : tests check_8f5ab9f310b9_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十二条（节选）　供电、通信企业应当完善暴雨致灾高危险区的供电、通信网络建设，提升极端强降水天气下的气象监测和对外通信保障能力。
并列两项任务
-/
def check_827649f3ef20_12 : Rule := ⟨"供电、通信企业", "完善暴雨致灾高危险区的供电、通信网络建设", "提升极端强降水天气下的气象监测和对外通信保障能力", []⟩
theorem rule_827649f3ef20_12 (x : Record) :
    review check_827649f3ef20_12 x = .missing ↔ gap check_827649f3ef20_12 x :=
  missing_iff check_827649f3ef20_12 x
example : tests check_827649f3ef20_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第六条（节选）　罗浮山风景名胜区管理机构和有关的镇人民政府应当指导村民委员会、居民委员会组织制定保护风景名胜区的村规民约和居民公约，鼓励村民、居民积极参与风景名胜区的保护。
并列两项任务
-/
def check_2f0eb137315d_6 : Rule := ⟨"罗浮山风景名胜区管理机构和有关的镇人民政府", "指导村民委员会、居民委员会组织制定保护风景名胜区的村规民约和居民公约", "鼓励村民、居民积极参与风景名胜区的保护", []⟩
theorem rule_2f0eb137315d_6 (x : Record) :
    review check_2f0eb137315d_6 x = .missing ↔ gap check_2f0eb137315d_6 x :=
  missing_iff check_2f0eb137315d_6 x
example : tests check_2f0eb137315d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二十四条（节选）　市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构应当加强对罗浮山百草油制作技艺等非物质文化遗产的保护和利用，鼓励、支持非物质文化遗产的传承和发展。
并列两项任务
-/
def check_2f0eb137315d_24 : Rule := ⟨"市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构", "加强对罗浮山百草油制作技艺等非物质文化遗产的保护和利用", "鼓励、支持非物质文化遗产的传承和发展", []⟩
theorem rule_2f0eb137315d_24 (x : Record) :
    review check_2f0eb137315d_24 x = .missing ↔ gap check_2f0eb137315d_24 x :=
  missing_iff check_2f0eb137315d_24 x
example : tests check_2f0eb137315d_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
