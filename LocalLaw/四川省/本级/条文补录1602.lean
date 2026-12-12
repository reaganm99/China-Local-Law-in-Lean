import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十五条（节选）　东部新区管委会应当完善规划管理和决策机制，
健全或完善事项
-/
def check_422eb1c415b2_15 : Rule := ⟨.improve, "东部新区管委会", "规划管理和决策机制"⟩
theorem rule_422eb1c415b2_15 (e : Evidence) :
    review check_422eb1c415b2_15 e = .missing ↔ gap check_422eb1c415b2_15 e :=
  gap_iff check_422eb1c415b2_15 e
example : tests check_422eb1c415b2_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十六条（节选）　省人民政府、成都市人民政府应当建立健全东部新区重大项目用地保障机制，
建立与健全事项
-/
def check_422eb1c415b2_16 : Rule := ⟨.both, "省人民政府、成都市人民政府", "东部新区重大项目用地保障机制"⟩
theorem rule_422eb1c415b2_16 (e : Evidence) :
    review check_422eb1c415b2_16 e = .missing ↔ gap check_422eb1c415b2_16 e :=
  gap_iff check_422eb1c415b2_16 e
example : tests check_422eb1c415b2_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十七条（节选）　东部新区应当健全协同创新机制，
健全或完善事项
-/
def check_422eb1c415b2_27 : Rule := ⟨.improve, "东部新区", "协同创新机制"⟩
theorem rule_422eb1c415b2_27 (e : Evidence) :
    review check_422eb1c415b2_27 e = .missing ↔ gap check_422eb1c415b2_27 e :=
  gap_iff check_422eb1c415b2_27 e
example : tests check_422eb1c415b2_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十二条（节选）　东部新区应当建立项目落地保障机制，
建立或设立事项
-/
def check_422eb1c415b2_52 : Rule := ⟨.establish, "东部新区", "项目落地保障机制"⟩
theorem rule_422eb1c415b2_52 (e : Evidence) :
    review check_422eb1c415b2_52 e = .missing ↔ gap check_422eb1c415b2_52 e :=
  gap_iff check_422eb1c415b2_52 e
example : tests check_422eb1c415b2_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十三条（节选）　东部新区应当建立健全应急管理体制机制，
建立与健全事项
-/
def check_422eb1c415b2_63 : Rule := ⟨.both, "东部新区", "应急管理体制机制"⟩
theorem rule_422eb1c415b2_63 (e : Evidence) :
    review check_422eb1c415b2_63 e = .missing ↔ gap check_422eb1c415b2_63 e :=
  gap_iff check_422eb1c415b2_63 e
example : tests check_422eb1c415b2_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十六条（节选）　管委会应当制定创新创业型人才发展规划，
制定文件
-/
def check_98d30541d00d_36 : Rule := ⟨.formulate, "管委会", "创新创业型人才发展规划"⟩
theorem rule_98d30541d00d_36 (e : Evidence) :
    review check_98d30541d00d_36 e = .missing ↔ gap check_98d30541d00d_36 e :=
  gap_iff check_98d30541d00d_36 e
example : tests check_98d30541d00d_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
