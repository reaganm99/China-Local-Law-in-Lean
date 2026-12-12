import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第十九条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c7b1e84ae1de_19 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c7b1e84ae1de_19 (e : Evidence) :
    review check_c7b1e84ae1de_19 e = .missing ↔ gap check_c7b1e84ae1de_19 e :=
  gap_iff check_c7b1e84ae1de_19 e
example : tests check_c7b1e84ae1de_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第三十七条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c7b1e84ae1de_37 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c7b1e84ae1de_37 (e : Evidence) :
    review check_c7b1e84ae1de_37 e = .missing ↔ gap check_c7b1e84ae1de_37 e :=
  gap_iff check_c7b1e84ae1de_37 e
example : tests check_c7b1e84ae1de_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第七条（节选）　仙女寨区域规划、建设、保护和管理所需经费，由娄星区人民政府承担，
办理管理主体
-/
def check_4f09f67f024d_7 : Rule := ⟨"仙女寨区域规划、建设、保护和管理所需经费，", "娄星区人民政府", .administer, "承担", false, false⟩
theorem rule_4f09f67f024d_7 (e : Evidence) :
    review check_4f09f67f024d_7 e = .missing ↔ gap check_4f09f67f024d_7 e :=
  gap_iff check_4f09f67f024d_7 e
example : tests check_4f09f67f024d_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第八条（节选）　具体补偿办法由娄星区人民政府制定。
制定编制主体
-/
def check_4f09f67f024d_8 : Rule := ⟨"具体补偿办法", "娄星区人民政府", .prepare, "制定", false, false⟩
theorem rule_4f09f67f024d_8 (e : Evidence) :
    review check_4f09f67f024d_8 e = .missing ↔ gap check_4f09f67f024d_8 e :=
  gap_iff check_4f09f67f024d_8 e
example : tests check_4f09f67f024d_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二十九条（节选）　具体奖励、补助办法由县（市、区）人民政府制定。
制定编制主体
-/
def check_a48e59a5e5f7_29 : Rule := ⟨"具体奖励、补助办法", "县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_a48e59a5e5f7_29 (e : Evidence) :
    review check_a48e59a5e5f7_29 e = .missing ↔ gap check_a48e59a5e5f7_29 e :=
  gap_iff check_a48e59a5e5f7_29 e
example : tests check_a48e59a5e5f7_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第七条（节选）　具体补偿办法由新化县人民政府制定。
制定编制主体
-/
def check_61a10b6a14ea_7 : Rule := ⟨"具体补偿办法", "新化县人民政府", .prepare, "制定", false, false⟩
theorem rule_61a10b6a14ea_7 (e : Evidence) :
    review check_61a10b6a14ea_7 e = .missing ↔ gap check_61a10b6a14ea_7 e :=
  gap_iff check_61a10b6a14ea_7 e
example : tests check_61a10b6a14ea_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
