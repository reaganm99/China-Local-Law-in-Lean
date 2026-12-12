import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十九条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，提案人应当于常务委员会会议举行十五日前报送市人民代表大会常务委员会，并附地方性法规草案文本和说明及有关资料。
同案两步履行核对
-/
def check_463c8cd5aa99_49 : Rule :=
  ⟨"提请市人民代表大会常务委员会审议的地方性法规案，提案人应当", "于常务委员会会议举行十五日前报送市人民代表大会常务委员会", "并", "附地方性法规草案文本和说明及有关资料", .must⟩
theorem rule_463c8cd5aa99_49 (e : Evidence) :
    review check_463c8cd5aa99_49 e = .met ↔ complete check_463c8cd5aa99_49 e :=
  met_iff check_463c8cd5aa99_49 e
example : tests check_463c8cd5aa99_49 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十二条（节选）　机动车船、非道路移动机械应当达标排放，不得排放黑烟或者其他明显可视污染物。
同案履行及禁止核对
-/
def check_575e05332953_22 : Rule :=
  ⟨"机动车船、非道路移动机械应当", "达标排放", "不得", "排放黑烟或者其他明显可视污染物", .mustNot⟩
theorem rule_575e05332953_22 (e : Evidence) :
    review check_575e05332953_22 e = .met ↔ complete check_575e05332953_22 e :=
  met_iff check_575e05332953_22 e
example : tests check_575e05332953_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第二十二条（节选）　乡、镇人民政府或者街道办事处应当将村级河湖长姓名、职务、管护范围、联系方式等信息向社会公开，并实行动态管理。
同案两步履行核对
-/
def check_5ac08cec1af6_22 : Rule :=
  ⟨"乡、镇人民政府或者街道办事处应当", "将村级河湖长姓名、职务、管护范围、联系方式等信息向社会公开", "并", "实行动态管理", .must⟩
theorem rule_5ac08cec1af6_22 (e : Evidence) :
    review check_5ac08cec1af6_22 e = .met ↔ complete check_5ac08cec1af6_22 e :=
  met_iff check_5ac08cec1af6_22 e
example : tests check_5ac08cec1af6_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
