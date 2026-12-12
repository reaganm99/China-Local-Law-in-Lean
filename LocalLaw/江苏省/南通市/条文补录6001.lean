import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十九条（节选）　知识产权权利人和利害关系人维护自身合法权益，应当遵守诚实信用原则，不得滥用权利。
同案履行及禁止核对
-/
def check_6d630212b1b1_39 : Rule :=
  ⟨"知识产权权利人和利害关系人维护自身合法权益，应当", "遵守诚实信用原则", "不得", "滥用权利", .mustNot⟩
theorem rule_6d630212b1b1_39 (e : Evidence) :
    review check_6d630212b1b1_39 e = .met ↔ complete check_6d630212b1b1_39 e :=
  met_iff check_6d630212b1b1_39 e
example : tests check_6d630212b1b1_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十一条（节选）　轨道交通规划涉及公共安全方面的设施设备和场地、用房等，应当与轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理。
同案两步履行核对
-/
def check_512384e65fdf_11 : Rule :=
  ⟨"轨道交通规划涉及公共安全方面的设施设备和场地、用房等，应当", "与轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用", "并", "加强运行维护管理", .must⟩
theorem rule_512384e65fdf_11 (e : Evidence) :
    review check_512384e65fdf_11 e = .met ↔ complete check_512384e65fdf_11 e :=
  met_iff check_512384e65fdf_11 e
example : tests check_512384e65fdf_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
