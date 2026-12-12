import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_9138bc4f11fe_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_9138bc4f11fe_4 (e : Evidence) :
    review check_9138bc4f11fe_4 e = .missing ↔ gap check_9138bc4f11fe_4 e :=
  gap_iff check_9138bc4f11fe_4 e
example : tests check_9138bc4f11fe_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定；
决定审批主体
-/
def check_9138bc4f11fe_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_9138bc4f11fe_14 (e : Evidence) :
    review check_9138bc4f11fe_14 e = .missing ↔ gap check_9138bc4f11fe_14 e :=
  gap_iff check_9138bc4f11fe_14 e
example : tests check_9138bc4f11fe_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第二十七条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_9138bc4f11fe_27 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_9138bc4f11fe_27 (e : Evidence) :
    review check_9138bc4f11fe_27 e = .missing ↔ gap check_9138bc4f11fe_27 e :=
  gap_iff check_9138bc4f11fe_27 e
example : tests check_9138bc4f11fe_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第九条（节选）　饮用水水源保护区的调整，由市、县、区人民政府提出方案，
制定编制主体
-/
def check_ce9b5e1b2b82_9 : Rule := ⟨"饮用水水源保护区的调整，", "市、县、区人民政府", .prepare, "提出方案", false, false⟩
theorem rule_ce9b5e1b2b82_9 (e : Evidence) :
    review check_ce9b5e1b2b82_9 e = .missing ↔ gap check_ce9b5e1b2b82_9 e :=
  gap_iff check_ce9b5e1b2b82_9 e
example : tests check_ce9b5e1b2b82_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
