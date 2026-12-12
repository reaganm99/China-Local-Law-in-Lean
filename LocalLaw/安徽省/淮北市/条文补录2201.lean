import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第三十一条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_fd452a2f425b_31 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_fd452a2f425b_31 (e : Evidence) :
    review check_fd452a2f425b_31 e = .missing ↔ gap check_fd452a2f425b_31 e :=
  gap_iff check_fd452a2f425b_31 e
example : tests check_fd452a2f425b_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十六条（节选）　在本市开发区和其他有条件的区域实行区域评估，由市人民政府组织对一定区域内压覆矿产资源、地质灾害危险性、地震安全性等事项进行统一评估。
组织实施主体
-/
def check_10063d1d9c6d_26 : Rule := ⟨"在本市开发区和其他有条件的区域实行区域评估，", "市人民政府", .organize, "组织对一定区域内压覆矿产资源、地质灾害危险性、地震安全性等事项进行统一评估", false, false⟩
theorem rule_10063d1d9c6d_26 (e : Evidence) :
    review check_10063d1d9c6d_26 e = .missing ↔ gap check_10063d1d9c6d_26 e :=
  gap_iff check_10063d1d9c6d_26 e
example : tests check_10063d1d9c6d_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十六条（节选）　开发区控制性详细规划由开发区管委会组织编制，
制定编制主体
-/
def check_8f1c9dab5d9a_16 : Rule := ⟨"开发区控制性详细规划", "开发区管委会组织", .prepare, "编制", false, false⟩
theorem rule_8f1c9dab5d9a_16 (e : Evidence) :
    review check_8f1c9dab5d9a_16 e = .missing ↔ gap check_8f1c9dab5d9a_16 e :=
  gap_iff check_8f1c9dab5d9a_16 e
example : tests check_8f1c9dab5d9a_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
