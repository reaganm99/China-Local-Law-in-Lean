import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十五条（节选）　自治州人民政府及其部门起草或者组织起草地方性法规草案和单行条例草案，应当加强与自治州人民代表大会有关专门委员会、常务委员会有关工作机构的联系沟通，共同开展相关方面的法规调研、座谈等工作。
并列行动分别核对
-/
def check_73c48b1aaf1b_15 : Rule :=
  ⟨"自治州人民政府及其部门起草或者组织起草地方性法规草案和单行条例草案，应当", "加强与自治州人民代表大会有关专门委员会、常务委员会有关工作机构的联系沟通", "", "共同开展相关方面的法规调研、座谈等工作", .must⟩
theorem rule_73c48b1aaf1b_15 (e : Evidence) :
    review check_73c48b1aaf1b_15 e = .met ↔ complete check_73c48b1aaf1b_15 e :=
  met_iff check_73c48b1aaf1b_15 e
example : tests check_73c48b1aaf1b_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十六条（节选）　自治州人民政府收到审查意见书后，应当在三十日内研究提出是否修改或者废止规章的书面处理意见，并向常务委员会法制工作机构反馈。
同案两步履行核对
-/
def check_73c48b1aaf1b_56 : Rule :=
  ⟨"自治州人民政府收到审查意见书后，应当", "在三十日内研究提出是否修改或者废止规章的书面处理意见", "并", "向常务委员会法制工作机构反馈", .must⟩
theorem rule_73c48b1aaf1b_56 (e : Evidence) :
    review check_73c48b1aaf1b_56 e = .met ↔ complete check_73c48b1aaf1b_56 e :=
  met_iff check_73c48b1aaf1b_56 e
example : tests check_73c48b1aaf1b_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
