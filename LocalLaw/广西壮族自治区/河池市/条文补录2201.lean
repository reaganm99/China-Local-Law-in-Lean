import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十一条（节选）　待建地块由业主单位负责；
办理管理主体
-/
def check_95c5dd905a4d_11 : Rule := ⟨"待建地块", "业主单位", .administer, "负责", false, false⟩
theorem rule_95c5dd905a4d_11 (e : Evidence) :
    review check_95c5dd905a4d_11 e = .missing ↔ gap check_95c5dd905a4d_11 e :=
  gap_iff check_95c5dd905a4d_11 e
example : tests check_95c5dd905a4d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十条（节选）　普查、认定的标准和办法，由市人民政府文化行政部门制定。
制定编制主体
-/
def check_f16056c8603f_10 : Rule := ⟨"普查、认定的标准和办法，", "市人民政府文化行政部门", .prepare, "制定", false, false⟩
theorem rule_f16056c8603f_10 (e : Evidence) :
    review check_f16056c8603f_10 e = .missing ↔ gap check_f16056c8603f_10 e :=
  gap_iff check_f16056c8603f_10 e
example : tests check_f16056c8603f_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十八条（节选）　法制和监察司法委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_905f717b5231_48 : Rule := ⟨"法制和监察司法委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_905f717b5231_48 (e : Evidence) :
    review check_905f717b5231_48 e = .missing ↔ gap check_905f717b5231_48 e :=
  gap_iff check_905f717b5231_48 e
example : tests check_905f717b5231_48 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第三十条（节选）　暂缓拆除的具体条件和分类处置办法由市人民政府另行制定并向社会公布。
制定编制主体
-/
def check_1160d2022599_30 : Rule := ⟨"暂缓拆除的具体条件和分类处置办法", "市人民政府", .prepare, "制定并向社会公布", false, true⟩
theorem rule_1160d2022599_30 (e : Evidence) :
    review check_1160d2022599_30 e = .missing ↔ gap check_1160d2022599_30 e :=
  gap_iff check_1160d2022599_30 e
example : tests check_1160d2022599_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十四条（节选）　民族民间文化生态保护区、民间文化艺术之乡、民俗文化村等文化生态保护区，由市、县（区）文化主管部门组织申报，
组织实施主体
-/
def check_7554250bfca3_14 : Rule := ⟨"民族民间文化生态保护区、民间文化艺术之乡、民俗文化村等文化生态保护区，", "市、县（区）文化主管部门", .organize, "组织申报", false, false⟩
theorem rule_7554250bfca3_14 (e : Evidence) :
    review check_7554250bfca3_14 e = .missing ↔ gap check_7554250bfca3_14 e :=
  gap_iff check_7554250bfca3_14 e
example : tests check_7554250bfca3_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
