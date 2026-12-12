import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十条（节选）　年度报告涉及政府有关部门已有的信息，有关部门应当共享，不得要求市场主体重复提交。
同案履行及禁止核对
-/
def check_41a42e14d482_10 : Rule :=
  ⟨"年度报告涉及政府有关部门已有的信息，有关部门应当", "共享", "不得", "要求市场主体重复提交", .mustNot⟩
theorem rule_41a42e14d482_10 (e : Evidence) :
    review check_41a42e14d482_10 e = .met ↔ complete check_41a42e14d482_10 e :=
  met_iff check_41a42e14d482_10 e
example : tests check_41a42e14d482_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三条（节选）　农村公路发展应当遵循统筹规划、因地制宜、生态环保、建管养运并重的原则，实行政府主导、部门协同、社会参与、分级负责、分类管理。
并列行动分别核对
-/
def check_896bd4a8338d_3 : Rule :=
  ⟨"农村公路发展应当", "遵循统筹规划、因地制宜、生态环保、建管养运并重的原则", "", "实行政府主导、部门协同、社会参与、分级负责、分类管理", .must⟩
theorem rule_896bd4a8338d_3 (e : Evidence) :
    review check_896bd4a8338d_3 e = .met ↔ complete check_896bd4a8338d_3 e :=
  met_iff check_896bd4a8338d_3 e
example : tests check_896bd4a8338d_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第六条（节选）　山体权属单位、管理单位、承包人、使用人等相关权利主体应当履行看护山体免遭侵占、破坏的义务，接受当地政府以及相关部门的监督管理。
并列行动分别核对
-/
def check_0970d1bafc92_6 : Rule :=
  ⟨"山体权属单位、管理单位、承包人、使用人等相关权利主体应当", "履行看护山体免遭侵占、破坏的义务", "", "接受当地政府以及相关部门的监督管理", .must⟩
theorem rule_0970d1bafc92_6 (e : Evidence) :
    review check_0970d1bafc92_6 e = .met ↔ complete check_0970d1bafc92_6 e :=
  met_iff check_0970d1bafc92_6 e
example : tests check_0970d1bafc92_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第十四条（节选）　从事燃气经营活动的企业应当按照国家和省有关规定取得燃气经营许可，并在许可事项规定的范围内经营。
同案两步履行核对
-/
def check_82a418a2be96_14 : Rule :=
  ⟨"从事燃气经营活动的企业应当", "按照国家和省有关规定取得燃气经营许可", "并", "在许可事项规定的范围内经营", .must⟩
theorem rule_82a418a2be96_14 (e : Evidence) :
    review check_82a418a2be96_14 e = .met ↔ complete check_82a418a2be96_14 e :=
  met_iff check_82a418a2be96_14 e
example : tests check_82a418a2be96_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
