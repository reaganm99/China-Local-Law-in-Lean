import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十三条（节选）　养犬应当遵守有关规定，不得在居住区公共空间养犬；
同案履行及禁止核对
-/
def check_54cd20e80166_33 : Rule :=
  ⟨"养犬应当", "遵守有关规定", "不得", "在居住区公共空间养犬", .mustNot⟩
theorem rule_54cd20e80166_33 (e : Evidence) :
    review check_54cd20e80166_33 e = .met ↔ complete check_54cd20e80166_33 e :=
  met_iff check_54cd20e80166_33 e
example : tests check_54cd20e80166_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第二十二条（节选）　历史城区内餐饮业经营主体应当设置隔油设施或者其他油污废水处理设施，并按规定收集、处置油污废水。
同案两步履行核对
-/
def check_f75aaeb10db0_22 : Rule :=
  ⟨"历史城区内餐饮业经营主体应当", "设置隔油设施或者其他油污废水处理设施", "并", "按规定收集、处置油污废水", .must⟩
theorem rule_f75aaeb10db0_22 (e : Evidence) :
    review check_f75aaeb10db0_22 e = .met ↔ complete check_f75aaeb10db0_22 e :=
  met_iff check_f75aaeb10db0_22 e
example : tests check_f75aaeb10db0_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
