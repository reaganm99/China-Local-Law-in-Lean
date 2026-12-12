import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第八条（节选）　机关、团体、企事业单位及广播、电视、报刊、互联网等媒体应当做好城市市容管理宣传、教育工作，引导单位和个人共同维护城市市容环境。
并列行动分别核对
-/
def check_61f000019b6e_8 : Rule :=
  ⟨"机关、团体、企事业单位及广播、电视、报刊、互联网等媒体应当", "做好城市市容管理宣传、教育工作", "", "引导单位和个人共同维护城市市容环境", .must⟩
theorem rule_61f000019b6e_8 (e : Evidence) :
    review check_61f000019b6e_8 e = .met ↔ complete check_61f000019b6e_8 e :=
  met_iff check_61f000019b6e_8 e
example : tests check_61f000019b6e_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十一条（节选）　临街建筑物的阳台应当统一规范设置，不得在阳台外安装支架或者晾晒、悬挂物品。
同案履行及禁止核对
-/
def check_61f000019b6e_11 : Rule :=
  ⟨"临街建筑物的阳台应当", "统一规范设置", "不得", "在阳台外安装支架或者晾晒、悬挂物品", .mustNot⟩
theorem rule_61f000019b6e_11 (e : Evidence) :
    review check_61f000019b6e_11 e = .met ↔ complete check_61f000019b6e_11 e :=
  met_iff check_61f000019b6e_11 e
example : tests check_61f000019b6e_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
