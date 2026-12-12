import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_6a4070e826e5_50 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_6a4070e826e5_50 (e : Evidence) :
    review check_6a4070e826e5_50 e = .missing ↔ gap check_6a4070e826e5_50 e :=
  gap_iff check_6a4070e826e5_50 e
example : tests check_6a4070e826e5_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第八条（节选）　常务委员会会议召开的日期和日程由主任会议决定。
决定审批主体
-/
def check_10f051256158_8 : Rule := ⟨"常务委员会会议召开的日期和日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_10f051256158_8 (e : Evidence) :
    review check_10f051256158_8 e = .missing ↔ gap check_10f051256158_8 e :=
  gap_iff check_10f051256158_8 e
example : tests check_10f051256158_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五条（节选）　会议召开的日期由市人民代表大会常务委员会决定，
决定审批主体
-/
def check_4644d65bf309_5 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_4644d65bf309_5 (e : Evidence) :
    review check_4644d65bf309_5 e = .missing ↔ gap check_4644d65bf309_5 e :=
  gap_iff check_4644d65bf309_5 e
example : tests check_4644d65bf309_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十六条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_4644d65bf309_16 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_4644d65bf309_16 (e : Evidence) :
    review check_4644d65bf309_16 e = .missing ↔ gap check_4644d65bf309_16 e :=
  gap_iff check_4644d65bf309_16 e
example : tests check_4644d65bf309_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十三条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_4644d65bf309_23 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_4644d65bf309_23 (e : Evidence) :
    review check_4644d65bf309_23 e = .missing ↔ gap check_4644d65bf309_23 e :=
  gap_iff check_4644d65bf309_23 e
example : tests check_4644d65bf309_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十六条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_4644d65bf309_46 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_4644d65bf309_46 (e : Evidence) :
    review check_4644d65bf309_46 e = .missing ↔ gap check_4644d65bf309_46 e :=
  gap_iff check_4644d65bf309_46 e
example : tests check_4644d65bf309_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十八条（节选）　县（市）住宅规模较小的具体标准由各县（市）人民政府确定。
决定审批主体
-/
def check_e0f78c6b535f_18 : Rule := ⟨"县（市）住宅规模较小的具体标准", "各县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_e0f78c6b535f_18 (e : Evidence) :
    review check_e0f78c6b535f_18 e = .missing ↔ gap check_e0f78c6b535f_18 e :=
  gap_iff check_e0f78c6b535f_18 e
example : tests check_e0f78c6b535f_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十九条（节选）　养护管理责任存在争议的，由市人民政府确定。
决定审批主体
-/
def check_cbc12a4c2d66_19 : Rule := ⟨"养护管理责任存在争议的，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_cbc12a4c2d66_19 (e : Evidence) :
    review check_cbc12a4c2d66_19 e = .missing ↔ gap check_cbc12a4c2d66_19 e :=
  gap_iff check_cbc12a4c2d66_19 e
example : tests check_cbc12a4c2d66_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第四条（节选）　实行单独投放、统一收运、集中处置的具体区域由市人民政府确定，
决定审批主体
-/
def check_124fd57301a6_4 : Rule := ⟨"实行单独投放、统一收运、集中处置的具体区域", "市人民政府", .decide, "确定", false, false⟩
theorem rule_124fd57301a6_4 (e : Evidence) :
    review check_124fd57301a6_4 e = .missing ↔ gap check_124fd57301a6_4 e :=
  gap_iff check_124fd57301a6_4 e
example : tests check_124fd57301a6_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
