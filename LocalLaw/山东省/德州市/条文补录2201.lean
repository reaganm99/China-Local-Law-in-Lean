import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十二条（节选）　推进分户计量供热的具体办法由市、县（市、区）人民政府制定并组织实施。
制定编制主体
-/
def check_43aa2e61ea56_12 : Rule := ⟨"推进分户计量供热的具体办法", "市、县（市、区）人民政府", .prepare, "制定并组织实施", false, false⟩
theorem rule_43aa2e61ea56_12 (e : Evidence) :
    review check_43aa2e61ea56_12 e = .missing ↔ gap check_43aa2e61ea56_12 e :=
  gap_iff check_43aa2e61ea56_12 e
example : tests check_43aa2e61ea56_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十三条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_43aa2e61ea56_23 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_43aa2e61ea56_23 (e : Evidence) :
    review check_43aa2e61ea56_23 e = .missing ↔ gap check_43aa2e61ea56_23 e :=
  gap_iff check_43aa2e61ea56_23 e
example : tests check_43aa2e61ea56_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三十一条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_43aa2e61ea56_31 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_43aa2e61ea56_31 (e : Evidence) :
    review check_43aa2e61ea56_31 e = .missing ↔ gap check_43aa2e61ea56_31 e :=
  gap_iff check_43aa2e61ea56_31 e
example : tests check_43aa2e61ea56_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第五十二条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_43aa2e61ea56_52 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_43aa2e61ea56_52 (e : Evidence) :
    review check_43aa2e61ea56_52 e = .missing ↔ gap check_43aa2e61ea56_52 e :=
  gap_iff check_43aa2e61ea56_52 e
example : tests check_43aa2e61ea56_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十四条（节选）　年度立法计划在执行过程中需要对个别立法项目进行调整的，由市人民代表大会常务委员会法制工作机构提出意见，
制定编制主体
-/
def check_36473c9b213a_14 : Rule := ⟨"年度立法计划在执行过程中需要对个别立法项目进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出意见", false, false⟩
theorem rule_36473c9b213a_14 (e : Evidence) :
    review check_36473c9b213a_14 e = .missing ↔ gap check_36473c9b213a_14 e :=
  gap_iff check_36473c9b213a_14 e
example : tests check_36473c9b213a_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十九条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_36473c9b213a_69 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_36473c9b213a_69 (e : Evidence) :
    review check_36473c9b213a_69 e = .missing ↔ gap check_36473c9b213a_69 e :=
  gap_iff check_36473c9b213a_69 e
example : tests check_36473c9b213a_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_493a620375db_9 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_493a620375db_9 (e : Evidence) :
    review check_493a620375db_9 e = .missing ↔ gap check_493a620375db_9 e :=
  gap_iff check_493a620375db_9 e
example : tests check_493a620375db_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
