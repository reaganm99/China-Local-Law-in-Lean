import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第五条（节选）　对在基本农田保护、开发、利用、管理等方面做出突出贡献的单位和个人，由县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_057d1334abd3_5 : Rule :=
  ⟨"对", "在基本农田保护、开发、利用、管理等方面做出突出贡献的", true, true, "，由县级以上人民政府给予", .both⟩
theorem rule_057d1334abd3_5 (e : Evidence) :
    review check_057d1334abd3_5 e = .both ↔ ready check_057d1334abd3_5 e :=
  ready_iff check_057d1334abd3_5 e
example : tests check_057d1334abd3_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门对保障妇女合法权益做出突出成绩和贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b5fa0ed35a9c_6 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门对", "保障妇女合法权益做出突出成绩和贡献的", true, true, "，应当给予", .both⟩
theorem rule_b5fa0ed35a9c_6 (e : Evidence) :
    review check_b5fa0ed35a9c_6 e = .both ↔ ready check_b5fa0ed35a9c_6 e :=
  ready_iff check_b5fa0ed35a9c_6 e
example : tests check_b5fa0ed35a9c_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第八条（节选）　对在滏阳河管理工作中做出突出贡献的单位和个人，由市和县（区）人民政府或者有关部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f146e5a771be_8 : Rule :=
  ⟨"对", "在滏阳河管理工作中做出突出贡献的", true, true, "，由市和县（区）人民政府或者有关部门给予", .listed⟩
theorem rule_f146e5a771be_8 (e : Evidence) :
    review check_f146e5a771be_8 e = .listed ↔ ready check_f146e5a771be_8 e :=
  ready_iff check_f146e5a771be_8 e
example : tests check_f146e5a771be_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
