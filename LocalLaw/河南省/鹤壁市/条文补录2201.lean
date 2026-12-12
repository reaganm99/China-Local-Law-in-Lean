import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十三条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_5839faa4836e_53 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_5839faa4836e_53 (e : Evidence) :
    review check_5839faa4836e_53 e = .missing ↔ gap check_5839faa4836e_53 e :=
  gap_iff check_5839faa4836e_53 e
example : tests check_5839faa4836e_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第八条（节选）　责任区的具体范围，由县（区）市容环境卫生行政主管部门确定并书面告知责任人。
决定审批主体
-/
def check_c9df224107f8_8 : Rule := ⟨"责任区的具体范围，", "县（区）市容环境卫生行政主管部门", .decide, "确定并书面告知责任人", false, false⟩
theorem rule_c9df224107f8_8 (e : Evidence) :
    review check_c9df224107f8_8 e = .missing ↔ gap check_c9df224107f8_8 e :=
  gap_iff check_c9df224107f8_8 e
example : tests check_c9df224107f8_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第二条（节选）　实施城市生活垃圾分类管理的具体区域，由市、县人民政府确定，
决定审批主体
-/
def check_2c08dbbbb647_2 : Rule := ⟨"实施城市生活垃圾分类管理的具体区域，", "市、县人民政府", .decide, "确定", false, false⟩
theorem rule_2c08dbbbb647_2 (e : Evidence) :
    review check_2c08dbbbb647_2 e = .missing ↔ gap check_2c08dbbbb647_2 e :=
  gap_iff check_2c08dbbbb647_2 e
example : tests check_2c08dbbbb647_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
