import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十条（节选）　新建、改建、扩建的公共建筑、商业街区、居民住宅区、大（中）型建筑等，应当按照停车设施规划和建设项目停车设施配建标准配建、增建停车设施，并与主体工程同步设计、同步建设、同步验收、同步使用。
同案两步履行核对
-/
def check_5464e99e9e12_10 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居民住宅区、大（中）型建筑等，应当", "按照停车设施规划和建设项目停车设施配建标准配建、增建停车设施", "并", "与主体工程同步设计、同步建设、同步验收、同步使用", .must⟩
theorem rule_5464e99e9e12_10 (e : Evidence) :
    review check_5464e99e9e12_10 e = .met ↔ complete check_5464e99e9e12_10 e :=
  met_iff check_5464e99e9e12_10 e
example : tests check_5464e99e9e12_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十九条（节选）　对当地人民政府、有关部门采取的气象灾害应急处置措施，任何单位和个人应当配合实施，不得妨碍气象灾害救助活动。
同案履行及禁止核对
-/
def check_5f9258328499_29 : Rule :=
  ⟨"对当地人民政府、有关部门采取的气象灾害应急处置措施，任何单位和个人应当", "配合实施", "不得", "妨碍气象灾害救助活动", .mustNot⟩
theorem rule_5f9258328499_29 (e : Evidence) :
    review check_5f9258328499_29 e = .met ↔ complete check_5f9258328499_29 e :=
  met_iff check_5f9258328499_29 e
example : tests check_5f9258328499_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
