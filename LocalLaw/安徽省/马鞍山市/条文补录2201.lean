import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_314279e63fed_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_314279e63fed_4 (e : Evidence) :
    review check_314279e63fed_4 e = .missing ↔ gap check_314279e63fed_4 e :=
  gap_iff check_314279e63fed_4 e
example : tests check_314279e63fed_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第二十七条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_314279e63fed_27 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_314279e63fed_27 (e : Evidence) :
    review check_314279e63fed_27 e = .missing ↔ gap check_314279e63fed_27 e :=
  gap_iff check_314279e63fed_27 e
example : tests check_314279e63fed_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第七条（节选）　市、县（区）人民政府拟出台的重大政策，由本级人民政府卫生健康主管部门组织开展健康影响评估；
组织实施主体
-/
def check_7ec458a6a509_7 : Rule := ⟨"市、县（区）人民政府拟出台的重大政策，", "本级人民政府卫生健康主管部门", .organize, "组织开展健康影响评估", false, false⟩
theorem rule_7ec458a6a509_7 (e : Evidence) :
    review check_7ec458a6a509_7 e = .missing ↔ gap check_7ec458a6a509_7 e :=
  gap_iff check_7ec458a6a509_7 e
example : tests check_7ec458a6a509_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十条（节选）　尚未核定公布为文物保护单位的不可移动文物，由县（区）人民政府文物主管部门登记公布，
办理管理主体
-/
def check_ca0e308ea003_10 : Rule := ⟨"尚未核定公布为文物保护单位的不可移动文物，", "县（区）人民政府文物主管部门", .administer, "登记公布", false, false⟩
theorem rule_ca0e308ea003_10 (e : Evidence) :
    review check_ca0e308ea003_10 e = .missing ↔ gap check_ca0e308ea003_10 e :=
  gap_iff check_ca0e308ea003_10 e
example : tests check_ca0e308ea003_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第五条（节选）　风景区管委会与景区管理处（以下统称风景区管理机构）的职责分工，由市人民政府确定。
决定审批主体
-/
def check_0d0b2a2ed124_5 : Rule := ⟨"风景区管委会与景区管理处（以下统称风景区管理机构）的职责分工，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_0d0b2a2ed124_5 (e : Evidence) :
    review check_0d0b2a2ed124_5 e = .missing ↔ gap check_0d0b2a2ed124_5 e :=
  gap_iff check_0d0b2a2ed124_5 e
example : tests check_0d0b2a2ed124_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
