import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十四条（节选）　建筑垃圾、屠宰垃圾等废弃物，应当按照国家规定单独处置，不得混入生活垃圾。
同案履行及禁止核对
-/
def check_a49dbf7bc2f6_44 : Rule :=
  ⟨"建筑垃圾、屠宰垃圾等废弃物，应当", "按照国家规定单独处置", "不得", "混入生活垃圾", .mustNot⟩
theorem rule_a49dbf7bc2f6_44 (e : Evidence) :
    review check_a49dbf7bc2f6_44 e = .met ↔ complete check_a49dbf7bc2f6_44 e :=
  met_iff check_a49dbf7bc2f6_44 e
example : tests check_a49dbf7bc2f6_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第二十二条（节选）　在旗县级人民政府划定的特定区域内的餐饮摊点，应当推广使用环保餐饮灶具，不得使用煤炭、重油、渣油等高污染燃料。
同案履行及禁止核对
-/
def check_85a8039595e2_22 : Rule :=
  ⟨"在旗县级人民政府划定的特定区域内的餐饮摊点，应当", "推广使用环保餐饮灶具", "不得", "使用煤炭、重油、渣油等高污染燃料", .mustNot⟩
theorem rule_85a8039595e2_22 (e : Evidence) :
    review check_85a8039595e2_22 e = .met ↔ complete check_85a8039595e2_22 e :=
  met_iff check_85a8039595e2_22 e
example : tests check_85a8039595e2_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十二条（节选）　蒙古族音乐类非物质文化遗产项目传播、利用应当尊重其原真形式和文化内涵，不得歪曲、滥用。
同案履行及禁止核对
-/
def check_66e3dd7090ab_12 : Rule :=
  ⟨"蒙古族音乐类非物质文化遗产项目传播、利用应当", "尊重其原真形式和文化内涵", "不得", "歪曲、滥用", .mustNot⟩
theorem rule_66e3dd7090ab_12 (e : Evidence) :
    review check_66e3dd7090ab_12 e = .met ↔ complete check_66e3dd7090ab_12 e :=
  met_iff check_66e3dd7090ab_12 e
example : tests check_66e3dd7090ab_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
