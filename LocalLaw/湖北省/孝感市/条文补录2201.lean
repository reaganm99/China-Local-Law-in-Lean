import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十九条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_94b268257578_49 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_94b268257578_49 (e : Evidence) :
    review check_94b268257578_49 e = .missing ↔ gap check_94b268257578_49 e :=
  gap_iff check_94b268257578_49 e
example : tests check_94b268257578_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十四条（节选）　物业保修期内发生的维修费用，由建设单位承担。
办理管理主体
-/
def check_da7643d3e17b_44 : Rule := ⟨"物业保修期内发生的维修费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_da7643d3e17b_44 (e : Evidence) :
    review check_da7643d3e17b_44 e = .missing ↔ gap check_da7643d3e17b_44 e :=
  gap_iff check_da7643d3e17b_44 e
example : tests check_da7643d3e17b_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十一条（节选）　县道的养护由县（市、区）交通运输部门组织实施。
组织实施主体
-/
def check_755d4a1cd18f_11 : Rule := ⟨"县道的养护", "县（市、区）交通运输部门", .organize, "组织实施", false, false⟩
theorem rule_755d4a1cd18f_11 (e : Evidence) :
    review check_755d4a1cd18f_11 e = .missing ↔ gap check_755d4a1cd18f_11 e :=
  gap_iff check_755d4a1cd18f_11 e
example : tests check_755d4a1cd18f_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十一条（节选）　地下空间开发和利用的具体管理办法由市人民政府制定。
制定编制主体
-/
def check_1e8de67a4b4a_41 : Rule := ⟨"地下空间开发和利用的具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1e8de67a4b4a_41 (e : Evidence) :
    review check_1e8de67a4b4a_41 e = .missing ↔ gap check_1e8de67a4b4a_41 e :=
  gap_iff check_1e8de67a4b4a_41 e
example : tests check_1e8de67a4b4a_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二条（节选）　具体范围由市人民政府组织划定并向社会公布。
组织实施主体
-/
def check_8876d6ab3c17_2 : Rule := ⟨"具体范围", "市人民政府", .organize, "组织划定并向社会公布", false, false⟩
theorem rule_8876d6ab3c17_2 (e : Evidence) :
    review check_8876d6ab3c17_2 e = .missing ↔ gap check_8876d6ab3c17_2 e :=
  gap_iff check_8876d6ab3c17_2 e
example : tests check_8876d6ab3c17_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十四条（节选）　未实行物业管理的，由村民委员会、居民委员会确定电动自行车停放、充电安全管理人员，
决定审批主体
-/
def check_7637e0731276_24 : Rule := ⟨"未实行物业管理的，", "村民委员会、居民委员会", .decide, "确定电动自行车停放、充电安全管理人员", false, false⟩
theorem rule_7637e0731276_24 (e : Evidence) :
    review check_7637e0731276_24 e = .missing ↔ gap check_7637e0731276_24 e :=
  gap_iff check_7637e0731276_24 e
example : tests check_7637e0731276_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
