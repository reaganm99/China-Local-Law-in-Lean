import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十二条（节选）　经营产生的垃圾应当及时清运，不得堆积或者随意倾倒。
同案履行及禁止核对
-/
def check_7241e41a0088_32 : Rule :=
  ⟨"经营产生的垃圾应当", "及时清运", "不得", "堆积或者随意倾倒", .mustNot⟩
theorem rule_7241e41a0088_32 (e : Evidence) :
    review check_7241e41a0088_32 e = .met ↔ complete check_7241e41a0088_32 e :=
  met_iff check_7241e41a0088_32 e
example : tests check_7241e41a0088_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十四条（节选）　装饰、装修房屋产生的垃圾应当在指定的地点堆放，不得随意倾倒。
同案履行及禁止核对
-/
def check_7241e41a0088_34 : Rule :=
  ⟨"装饰、装修房屋产生的垃圾应当", "在指定的地点堆放", "不得", "随意倾倒", .mustNot⟩
theorem rule_7241e41a0088_34 (e : Evidence) :
    review check_7241e41a0088_34 e = .met ↔ complete check_7241e41a0088_34 e :=
  met_iff check_7241e41a0088_34 e
example : tests check_7241e41a0088_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
