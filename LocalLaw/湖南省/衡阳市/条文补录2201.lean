import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第十八条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1085f4ddfce7_18 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1085f4ddfce7_18 (e : Evidence) :
    review check_1085f4ddfce7_18 e = .missing ↔ gap check_1085f4ddfce7_18 e :=
  gap_iff check_1085f4ddfce7_18 e
example : tests check_1085f4ddfce7_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第三十七条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1085f4ddfce7_37 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1085f4ddfce7_37 (e : Evidence) :
    review check_1085f4ddfce7_37 e = .missing ↔ gap check_1085f4ddfce7_37 e :=
  gap_iff check_1085f4ddfce7_37 e
example : tests check_1085f4ddfce7_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十条（节选）　政策优惠和资金补贴的具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_d9b303518fd9_20 : Rule := ⟨"政策优惠和资金补贴的具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_d9b303518fd9_20 (e : Evidence) :
    review check_d9b303518fd9_20 e = .missing ↔ gap check_d9b303518fd9_20 e :=
  gap_iff check_d9b303518fd9_20 e
example : tests check_d9b303518fd9_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第二十一条（节选）　实施其他措施，由市、县（市、区）森林防火指挥机构决定。
决定审批主体
-/
def check_87b13c36a89b_21 : Rule := ⟨"实施其他措施，", "市、县（市、区）森林防火指挥机构", .decide, "决定", false, false⟩
theorem rule_87b13c36a89b_21 (e : Evidence) :
    review check_87b13c36a89b_21 e = .missing ↔ gap check_87b13c36a89b_21 e :=
  gap_iff check_87b13c36a89b_21 e
example : tests check_87b13c36a89b_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
