import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十二条（节选）　垃圾清运员应当将生活垃圾运送至垃圾集中存放点、中转站或者相应的回收网点、处置场所，不得将已分类投放的生活垃圾混合收集或者混合运输。
同案履行及禁止核对
-/
def check_e2921eecb814_12 : Rule :=
  ⟨"垃圾清运员应当", "将生活垃圾运送至垃圾集中存放点、中转站或者相应的回收网点、处置场所", "不得", "将已分类投放的生活垃圾混合收集或者混合运输", .mustNot⟩
theorem rule_e2921eecb814_12 (e : Evidence) :
    review check_e2921eecb814_12 e = .met ↔ complete check_e2921eecb814_12 e :=
  met_iff check_e2921eecb814_12 e
example : tests check_e2921eecb814_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十四条（节选）　村级河（湖）长应当监督维护河道岸线环境卫生，协助打捞河道垃圾和协助按规定处理畜禽尸体。
并列行动分别核对
-/
def check_8ed7f38ad01a_14 : Rule :=
  ⟨"村级河（湖）长应当", "监督维护河道岸线环境卫生", "", "协助打捞河道垃圾和协助按规定处理畜禽尸体", .must⟩
theorem rule_8ed7f38ad01a_14 (e : Evidence) :
    review check_8ed7f38ad01a_14 e = .met ↔ complete check_8ed7f38ad01a_14 e :=
  met_iff check_8ed7f38ad01a_14 e
example : tests check_8ed7f38ad01a_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十七条（节选）　县（区）人民政府相关主管部门、乡（镇）人民政府或者街道办事处应当记录并及时处理乡级河长制办公室报告的事项，处理结果反馈乡级河长制办公室。
并列行动分别核对
-/
def check_8ed7f38ad01a_17 : Rule :=
  ⟨"县（区）人民政府相关主管部门、乡（镇）人民政府或者街道办事处应当", "记录并及时处理乡级河长制办公室报告的事项", "", "处理结果反馈乡级河长制办公室", .must⟩
theorem rule_8ed7f38ad01a_17 (e : Evidence) :
    review check_8ed7f38ad01a_17 e = .met ↔ complete check_8ed7f38ad01a_17 e :=
  met_iff check_8ed7f38ad01a_17 e
example : tests check_8ed7f38ad01a_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十一条（节选）　河道采砂作业结束后，从事河道采砂的单位或者个人应当对作业现场进行清理、平整，并报水行政主管部门组织验收。
同案两步履行核对
-/
def check_8eb83104e554_21 : Rule :=
  ⟨"河道采砂作业结束后，从事河道采砂的单位或者个人应当", "对作业现场进行清理、平整", "并", "报水行政主管部门组织验收", .must⟩
theorem rule_8eb83104e554_21 (e : Evidence) :
    review check_8eb83104e554_21 e = .met ↔ complete check_8eb83104e554_21 e :=
  met_iff check_8eb83104e554_21 e
example : tests check_8eb83104e554_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
