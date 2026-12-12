import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十一条（节选）　因特殊原因确需调整立法规划和年度立法计划的，由常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_73c48b1aaf1b_11 : Rule := ⟨"因特殊原因确需调整立法规划和年度立法计划的，", "常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_73c48b1aaf1b_11 (e : Evidence) :
    review check_73c48b1aaf1b_11 e = .missing ↔ gap check_73c48b1aaf1b_11 e :=
  gap_iff check_73c48b1aaf1b_11 e
example : tests check_73c48b1aaf1b_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十三条（节选）　列入自治州人民代表大会会议议程的法规案，由自治州人民代表大会有关专门委员会审议，
决定审批主体
-/
def check_73c48b1aaf1b_23 : Rule := ⟨"列入自治州人民代表大会会议议程的法规案，", "自治州人民代表大会有关专门委员会", .decide, "审议", false, false⟩
theorem rule_73c48b1aaf1b_23 (e : Evidence) :
    review check_73c48b1aaf1b_23 e = .missing ↔ gap check_73c48b1aaf1b_23 e :=
  gap_iff check_73c48b1aaf1b_23 e
example : tests check_73c48b1aaf1b_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十三条（节选）　常务委员会审议后拟提请自治州人民代表大会审议表决的法规案，由常务委员会决定向自治州人民代表大会提出议案。
决定审批主体
-/
def check_73c48b1aaf1b_43 : Rule := ⟨"常务委员会审议后拟提请自治州人民代表大会审议表决的法规案，", "常务委员会", .decide, "决定向自治州人民代表大会提出议案", false, false⟩
theorem rule_73c48b1aaf1b_43 (e : Evidence) :
    review check_73c48b1aaf1b_43 e = .missing ↔ gap check_73c48b1aaf1b_43 e :=
  gap_iff check_73c48b1aaf1b_43 e
example : tests check_73c48b1aaf1b_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十九条（节选）　报请批准地方性法规的书面报告、法规文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_73c48b1aaf1b_59 : Rule := ⟨"报请批准地方性法规的书面报告、法规文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_73c48b1aaf1b_59 (e : Evidence) :
    review check_73c48b1aaf1b_59 e = .missing ↔ gap check_73c48b1aaf1b_59 e :=
  gap_iff check_73c48b1aaf1b_59 e
example : tests check_73c48b1aaf1b_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十七条（节选）　自治州各级地方国家机关工作人员执行职务时，妨碍公民、法人以及其他组织依法使用藏语言文字的，由自治州、县（市）人民政府有关职能部门责令改正；
责令改正主体
-/
def check_13bff76714e9_37 : Rule := ⟨"自治州各级地方国家机关工作人员执行职务时，妨碍公民、法人以及其他组织依法使用藏语言文字的，", "自治州、县（市）人民政府有关职能部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_13bff76714e9_37 (e : Evidence) :
    review check_13bff76714e9_37 e = .missing ↔ gap check_13bff76714e9_37 e :=
  gap_iff check_13bff76714e9_37 e
example : tests check_13bff76714e9_37 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
