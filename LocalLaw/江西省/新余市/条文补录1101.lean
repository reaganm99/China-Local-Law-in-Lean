import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第八条（节选）　市、县（区）人民政府应当加强城镇的雨污分流管网、污水集中处理等配套设施的规划、建设与管理，提高本行政区域城镇污水的收集率和处理率，加强对城镇污水集中处理设施运营的监督管理。
并列三项任务
-/
def check_44f06a5d86ea_8 : Rule := ⟨"市、县（区）人民政府", "加强城镇的雨污分流管网、污水集中处理等配套设施的规划、建设与管理", "提高本行政区域城镇污水的收集率和处理率", ["加强对城镇污水集中处理设施运营的监督管理"]⟩
theorem rule_44f06a5d86ea_8 (x : Record) :
    review check_44f06a5d86ea_8 x = .missing ↔ gap check_44f06a5d86ea_8 x :=
  missing_iff check_44f06a5d86ea_8 x
example : tests check_44f06a5d86ea_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第九条（节选）　市、县（区）人民政府应当加强孔目江流域排污口的排查整治，明确责任主体，实施分类管理。
并列三项任务
-/
def check_44f06a5d86ea_9 : Rule := ⟨"市、县（区）人民政府", "加强孔目江流域排污口的排查整治", "明确责任主体", ["实施分类管理"]⟩
theorem rule_44f06a5d86ea_9 (x : Record) :
    review check_44f06a5d86ea_9 x = .missing ↔ gap check_44f06a5d86ea_9 x :=
  missing_iff check_44f06a5d86ea_9 x
example : tests check_44f06a5d86ea_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第十条（节选）　市、县（区）人民政府应当采取消除地质灾害隐患、土地复垦、植被恢复、防治污染等措施，加快矿山生态环境修复工作，加强矿山监督管理，督促采矿权人切实履行矿山污染防治和生态环境修复主体责任。
并列四项任务
-/
def check_44f06a5d86ea_10 : Rule := ⟨"市、县（区）人民政府", "采取消除地质灾害隐患、土地复垦、植被恢复、防治污染等措施", "加快矿山生态环境修复工作", ["加强矿山监督管理", "督促采矿权人切实履行矿山污染防治和生态环境修复主体责任"]⟩
theorem rule_44f06a5d86ea_10 (x : Record) :
    review check_44f06a5d86ea_10 x = .missing ↔ gap check_44f06a5d86ea_10 x :=
  missing_iff check_44f06a5d86ea_10 x
example : tests check_44f06a5d86ea_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十条（节选）　机关、团体、企业事业单位和其他组织应当建立健全爱国卫生相关管理制度，充实工作力量，组织开展本系统、本单位的爱国卫生工作。
并列三项任务
-/
def check_433548f44201_10 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "建立健全爱国卫生相关管理制度", "充实工作力量", ["组织开展本系统、本单位的爱国卫生工作"]⟩
theorem rule_433548f44201_10 (x : Record) :
    review check_433548f44201_10 x = .missing ↔ gap check_433548f44201_10 x :=
  missing_iff check_433548f44201_10 x
example : tests check_433548f44201_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第二十四条（节选）　市、县（区）人民政府应当加强爱国卫生管理工作信息化建设，提高爱国卫生工作科学决策和精细化管理能力。
并列两项任务
-/
def check_433548f44201_24 : Rule := ⟨"市、县（区）人民政府", "加强爱国卫生管理工作信息化建设", "提高爱国卫生工作科学决策和精细化管理能力", []⟩
theorem rule_433548f44201_24 (x : Record) :
    review check_433548f44201_24 x = .missing ↔ gap check_433548f44201_24 x :=
  missing_iff check_433548f44201_24 x
example : tests check_433548f44201_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第十九条（节选）　为入家老年人提供餐饮服务的食堂、企业应当遵守有关法律法规和食品安全标准，执行原料控制、餐具饮具清洗消毒、食品留样等制度。
并列两项任务
-/
def check_0ea7872f2569_19 : Rule := ⟨"为入家老年人提供餐饮服务的食堂、企业", "遵守有关法律法规和食品安全标准", "执行原料控制、餐具饮具清洗消毒、食品留样等制度", []⟩
theorem rule_0ea7872f2569_19 (x : Record) :
    review check_0ea7872f2569_19 x = .missing ↔ gap check_0ea7872f2569_19 x :=
  missing_iff check_0ea7872f2569_19 x
example : tests check_0ea7872f2569_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
