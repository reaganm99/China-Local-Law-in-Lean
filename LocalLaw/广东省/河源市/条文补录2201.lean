import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十七条（节选）　具体实施办法由市人民政府制定。
制定编制主体
-/
def check_f33efc3ecf96_37 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f33efc3ecf96_37 (e : Evidence) :
    review check_f33efc3ecf96_37 e = .missing ↔ gap check_f33efc3ecf96_37 e :=
  gap_iff check_f33efc3ecf96_37 e
example : tests check_f33efc3ecf96_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十七条（节选）　村收集的生活垃圾由乡镇人民政府负责从村收集点运输到乡镇转运站，
办理管理主体
-/
def check_c1ef0ed3419a_17 : Rule := ⟨"村收集的生活垃圾", "乡镇人民政府", .administer, "负责从村收集点运输到乡镇转运站", false, false⟩
theorem rule_c1ef0ed3419a_17 (e : Evidence) :
    review check_c1ef0ed3419a_17 e = .missing ↔ gap check_c1ef0ed3419a_17 e :=
  gap_iff check_c1ef0ed3419a_17 e
example : tests check_c1ef0ed3419a_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十一条（节选）　立法项目库是市人民代表大会常务委员会为了储备年度立法计划项目而建立的法规项目总汇，由常务委员会法制工作机构负责项目的征集、汇总，
办理管理主体
-/
def check_e7f25b64f67b_11 : Rule := ⟨"立法项目库是市人民代表大会常务委员会为了储备年度立法计划项目而建立的法规项目总汇，", "常务委员会法制工作机构", .administer, "负责项目的征集、汇总", false, false⟩
theorem rule_e7f25b64f67b_11 (e : Evidence) :
    review check_e7f25b64f67b_11 e = .missing ↔ gap check_e7f25b64f67b_11 e :=
  gap_iff check_e7f25b64f67b_11 e
example : tests check_e7f25b64f67b_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十八条（节选）　年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_e7f25b64f67b_18 : Rule := ⟨"年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_e7f25b64f67b_18 (e : Evidence) :
    review check_e7f25b64f67b_18 e = .missing ↔ gap check_e7f25b64f67b_18 e :=
  gap_iff check_e7f25b64f67b_18 e
example : tests check_e7f25b64f67b_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二条（节选）　集水区域具体范围由市人民政府向社会公布。
公告发布主体
-/
def check_55b6f8f85cc9_2 : Rule := ⟨"集水区域具体范围", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_55b6f8f85cc9_2 (e : Evidence) :
    review check_55b6f8f85cc9_2 e = .missing ↔ gap check_55b6f8f85cc9_2 e :=
  gap_iff check_55b6f8f85cc9_2 e
example : tests check_55b6f8f85cc9_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
