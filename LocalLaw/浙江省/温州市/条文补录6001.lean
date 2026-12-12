import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第七条（节选）　可建建筑面积比例提高部分应当主要用于建设宿舍型保障性租赁住房，不得建设成套商品住宅。
同案履行及禁止核对
-/
def check_9fe79acee7f5_7 : Rule :=
  ⟨"可建建筑面积比例提高部分应当", "主要用于建设宿舍型保障性租赁住房", "不得", "建设成套商品住宅", .mustNot⟩
theorem rule_9fe79acee7f5_7 (e : Evidence) :
    review check_9fe79acee7f5_7 e = .met ↔ complete check_9fe79acee7f5_7 e :=
  met_iff check_9fe79acee7f5_7 e
example : tests check_9fe79acee7f5_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十七条（节选）　居家养老服务中心应当提供居家养老服务，协助乡镇人民政府、街道办事处指导居家养老服务照料中心做好居家养老服务工作。
并列行动分别核对
-/
def check_bbae76bc49ab_27 : Rule :=
  ⟨"居家养老服务中心应当", "提供居家养老服务", "", "协助乡镇人民政府、街道办事处指导居家养老服务照料中心做好居家养老服务工作", .must⟩
theorem rule_bbae76bc49ab_27 (e : Evidence) :
    review check_bbae76bc49ab_27 e = .met ↔ complete check_bbae76bc49ab_27 e :=
  met_iff check_bbae76bc49ab_27 e
example : tests check_bbae76bc49ab_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第二十二条（节选）　划分或者调整学区应当纳入重大行政决策事项目录，并征求相关乡镇人民政府、街道办事处、村居（社区）的意见。
同案两步履行核对
-/
def check_3a601538e98a_22 : Rule :=
  ⟨"划分或者调整学区应当", "纳入重大行政决策事项目录", "并", "征求相关乡镇人民政府、街道办事处、村居（社区）的意见", .must⟩
theorem rule_3a601538e98a_22 (e : Evidence) :
    review check_3a601538e98a_22 e = .met ↔ complete check_3a601538e98a_22 e :=
  met_iff check_3a601538e98a_22 e
example : tests check_3a601538e98a_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
