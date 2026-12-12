import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十一条（节选）　具体的生态保护补偿办法由市人民政府另行规定。
制定编制主体
-/
def check_6c24c17b7428_21 : Rule := ⟨"具体的生态保护补偿办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_6c24c17b7428_21 (e : Evidence) :
    review check_6c24c17b7428_21 e = .missing ↔ gap check_6c24c17b7428_21 e :=
  gap_iff check_6c24c17b7428_21 e
example : tests check_6c24c17b7428_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0cdb35d78054_20 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0cdb35d78054_20 (e : Evidence) :
    review check_0cdb35d78054_20 e = .missing ↔ gap check_0cdb35d78054_20 e :=
  gap_iff check_0cdb35d78054_20 e
example : tests check_0cdb35d78054_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第三十八条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0cdb35d78054_38 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0cdb35d78054_38 (e : Evidence) :
    review check_0cdb35d78054_38 e = .missing ↔ gap check_0cdb35d78054_38 e :=
  gap_iff check_0cdb35d78054_38 e
example : tests check_0cdb35d78054_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十七条（节选）　具体收费办法由市、县（市、区）价格主管部门制定。
制定编制主体
-/
def check_32942594e3c1_27 : Rule := ⟨"具体收费办法", "市、县（市、区）价格主管部门", .prepare, "制定", false, false⟩
theorem rule_32942594e3c1_27 (e : Evidence) :
    review check_32942594e3c1_27 e = .missing ↔ gap check_32942594e3c1_27 e :=
  gap_iff check_32942594e3c1_27 e
example : tests check_32942594e3c1_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十二条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_32942594e3c1_32 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_32942594e3c1_32 (e : Evidence) :
    review check_32942594e3c1_32 e = .missing ↔ gap check_32942594e3c1_32 e :=
  gap_iff check_32942594e3c1_32 e
example : tests check_32942594e3c1_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
