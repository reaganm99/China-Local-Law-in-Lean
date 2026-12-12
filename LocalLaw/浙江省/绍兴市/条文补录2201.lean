import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第六条（节选）　市历史文化名城保护委员会在古城保护利用中的具体工作由越城区人民政府承担。
办理管理主体
-/
def check_d94837381a7b_6 : Rule := ⟨"市历史文化名城保护委员会在古城保护利用中的具体工作", "越城区人民政府", .administer, "承担", false, false⟩
theorem rule_d94837381a7b_6 (e : Evidence) :
    review check_d94837381a7b_6 e = .missing ↔ gap check_d94837381a7b_6 e :=
  gap_iff check_d94837381a7b_6 e
example : tests check_d94837381a7b_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十四条（节选）　传统民居的具体认定标准由市人民政府制定。
制定编制主体
-/
def check_d94837381a7b_24 : Rule := ⟨"传统民居的具体认定标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d94837381a7b_24 (e : Evidence) :
    review check_d94837381a7b_24 e = .missing ↔ gap check_d94837381a7b_24 e :=
  gap_iff check_d94837381a7b_24 e
example : tests check_d94837381a7b_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十六条（节选）　市人民代表大会法制委员会研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1d643f0b43b8_56 : Rule := ⟨"市人民代表大会法制委员会研究拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1d643f0b43b8_56 (e : Evidence) :
    review check_1d643f0b43b8_56 e = .missing ↔ gap check_1d643f0b43b8_56 e :=
  gap_iff check_1d643f0b43b8_56 e
example : tests check_1d643f0b43b8_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第九条（节选）　名人文化资源的调查认定办法由市人民政府制定并公布。
制定编制主体
-/
def check_2a953d9968cd_9 : Rule := ⟨"名人文化资源的调查认定办法", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_2a953d9968cd_9 (e : Evidence) :
    review check_2a953d9968cd_9 e = .missing ↔ gap check_2a953d9968cd_9 e :=
  gap_iff check_2a953d9968cd_9 e
example : tests check_2a953d9968cd_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_1cd8e404c84f_5 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1cd8e404c84f_5 (e : Evidence) :
    review check_1cd8e404c84f_5 e = .missing ↔ gap check_1cd8e404c84f_5 e :=
  gap_iff check_1cd8e404c84f_5 e
example : tests check_1cd8e404c84f_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
