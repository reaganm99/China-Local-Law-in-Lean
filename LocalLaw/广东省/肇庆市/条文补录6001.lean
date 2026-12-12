import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十八条（节选）　城市道路两侧和广场周围的店铺应当在室内经营，不得超门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动。
同案履行及禁止核对
-/
def check_6d9a4a2ff15a_18 : Rule :=
  ⟨"城市道路两侧和广场周围的店铺应当", "在室内经营", "不得", "超门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动", .mustNot⟩
theorem rule_6d9a4a2ff15a_18 (e : Evidence) :
    review check_6d9a4a2ff15a_18 e = .met ↔ complete check_6d9a4a2ff15a_18 e :=
  met_iff check_6d9a4a2ff15a_18 e
example : tests check_6d9a4a2ff15a_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十八条（节选）　城市道路、建筑和其他建设项目配套绿化工程，应当与主体工程同时规划、设计、施工，并在不迟于主体工程建成后第一个绿化季节完成。
同案两步履行核对
-/
def check_7915c59f7f4d_28 : Rule :=
  ⟨"城市道路、建筑和其他建设项目配套绿化工程，应当", "与主体工程同时规划、设计、施工", "并", "在不迟于主体工程建成后第一个绿化季节完成", .must⟩
theorem rule_7915c59f7f4d_28 (e : Evidence) :
    review check_7915c59f7f4d_28 e = .met ↔ complete check_7915c59f7f4d_28 e :=
  met_iff check_7915c59f7f4d_28 e
example : tests check_7915c59f7f4d_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
