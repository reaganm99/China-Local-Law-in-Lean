import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十九条（节选）　公园、居住小区、商住楼等建设项目附属绿化工程竣工后三个月内，建设单位应当在项目所在地或者自然资源主管部门指定网站公示绿地平面图，并标注绿化用地面积、绿地率、建设单位、施工单位、管护责任人等内容。
同案两步履行核对
-/
def check_27b322dc3cb1_19 : Rule :=
  ⟨"公园、居住小区、商住楼等建设项目附属绿化工程竣工后三个月内，建设单位应当", "在项目所在地或者自然资源主管部门指定网站公示绿地平面图", "并", "标注绿化用地面积、绿地率、建设单位、施工单位、管护责任人等内容", .must⟩
theorem rule_27b322dc3cb1_19 (e : Evidence) :
    review check_27b322dc3cb1_19 e = .met ↔ complete check_27b322dc3cb1_19 e :=
  met_iff check_27b322dc3cb1_19 e
example : tests check_27b322dc3cb1_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十四条（节选）　从事石材、建材等易产生扬尘污染的加工作业，应当设置封闭车间或者封闭罩棚，并采取洒水、喷淋等防尘措施。
同案两步履行核对
-/
def check_87d2ab12bcb9_24 : Rule :=
  ⟨"从事石材、建材等易产生扬尘污染的加工作业，应当", "设置封闭车间或者封闭罩棚", "并", "采取洒水、喷淋等防尘措施", .must⟩
theorem rule_87d2ab12bcb9_24 (e : Evidence) :
    review check_87d2ab12bcb9_24 e = .met ↔ complete check_87d2ab12bcb9_24 e :=
  met_iff check_87d2ab12bcb9_24 e
example : tests check_87d2ab12bcb9_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
