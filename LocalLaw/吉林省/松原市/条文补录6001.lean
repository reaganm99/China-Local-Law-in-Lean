import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十五条（节选）　有条件的村棚圈应当与生活区区分设置，不得临街临路搭建缺少有效遮挡的棚圈。
同案履行及禁止核对
-/
def check_9ba7285563b9_35 : Rule :=
  ⟨"有条件的村棚圈应当", "与生活区区分设置", "不得", "临街临路搭建缺少有效遮挡的棚圈", .mustNot⟩
theorem rule_9ba7285563b9_35 (e : Evidence) :
    review check_9ba7285563b9_35 e = .met ↔ complete check_9ba7285563b9_35 e :=
  met_iff check_9ba7285563b9_35 e
example : tests check_9ba7285563b9_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十一条（节选）　报请批准法规，常务委员会应当向省人民代表大会常务委员会提交报请批准的书面报告、地方性法规文本及其合法性说明，并附立法依据对照表等参阅资料。
同案两步履行核对
-/
def check_d308f6e77b95_41 : Rule :=
  ⟨"报请批准法规，常务委员会应当", "向省人民代表大会常务委员会提交报请批准的书面报告、地方性法规文本及其合法性说明", "并", "附立法依据对照表等参阅资料", .must⟩
theorem rule_d308f6e77b95_41 (e : Evidence) :
    review check_d308f6e77b95_41 e = .met ↔ complete check_d308f6e77b95_41 e :=
  met_iff check_d308f6e77b95_41 e
example : tests check_d308f6e77b95_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十五条（节选）　建设、维修、清疏、更换各类公共设施所产生的废弃物，作业单位应当及时清除，不得乱堆乱放。
同案履行及禁止核对
-/
def check_aa906319a45d_25 : Rule :=
  ⟨"建设、维修、清疏、更换各类公共设施所产生的废弃物，作业单位应当", "及时清除", "不得", "乱堆乱放", .mustNot⟩
theorem rule_aa906319a45d_25 (e : Evidence) :
    review check_aa906319a45d_25 e = .met ↔ complete check_aa906319a45d_25 e :=
  met_iff check_aa906319a45d_25 e
example : tests check_aa906319a45d_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十六条（节选）　城市建设项目中的绿化工程，应当和城市建设工程的主体工程同时规划和设计，并在主体工程投入使用后一年内完成。
同案两步履行核对
-/
def check_30543a89d603_16 : Rule :=
  ⟨"城市建设项目中的绿化工程，应当", "和城市建设工程的主体工程同时规划和设计", "并", "在主体工程投入使用后一年内完成", .must⟩
theorem rule_30543a89d603_16 (e : Evidence) :
    review check_30543a89d603_16 e = .met ↔ complete check_30543a89d603_16 e :=
  met_iff check_30543a89d603_16 e
example : tests check_30543a89d603_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
