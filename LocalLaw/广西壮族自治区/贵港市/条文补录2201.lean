import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第十八条（节选）　具体实施办法由市、县（市）人民政府制定。
制定编制主体
-/
def check_7701f799edc0_18 : Rule := ⟨"具体实施办法", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_7701f799edc0_18 (e : Evidence) :
    review check_7701f799edc0_18 e = .missing ↔ gap check_7701f799edc0_18 e :=
  gap_iff check_7701f799edc0_18 e
example : tests check_7701f799edc0_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第十三条（节选）　待建地块由业主单位负责；
办理管理主体
-/
def check_cb7414ef6d48_13 : Rule := ⟨"待建地块", "业主单位", .administer, "负责", false, false⟩
theorem rule_cb7414ef6d48_13 (e : Evidence) :
    review check_cb7414ef6d48_13 e = .missing ↔ gap check_cb7414ef6d48_13 e :=
  gap_iff check_cb7414ef6d48_13 e
example : tests check_cb7414ef6d48_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第六条（节选）　对在生态园保护、建设和管理中作出重要贡献的单位和个人,由市、县人民政府给予奖励。
办理管理主体
-/
def check_75bb43cd6416_6 : Rule := ⟨"对在生态园保护、建设和管理中作出重要贡献的单位和个人,", "市、县人民政府", .administer, "给予奖励", false, false⟩
theorem rule_75bb43cd6416_6 (e : Evidence) :
    review check_75bb43cd6416_6 e = .missing ↔ gap check_75bb43cd6416_6 e :=
  gap_iff check_75bb43cd6416_6 e
example : tests check_75bb43cd6416_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_220289818c48_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_220289818c48_28 (e : Evidence) :
    review check_220289818c48_28 e = .missing ↔ gap check_220289818c48_28 e :=
  gap_iff check_220289818c48_28 e
example : tests check_220289818c48_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第三十九条（节选）　法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，由主任会议决定提请常务委员会会议表决。
决定审批主体
-/
def check_220289818c48_39 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会会议表决", false, false⟩
theorem rule_220289818c48_39 (e : Evidence) :
    review check_220289818c48_39 e = .missing ↔ gap check_220289818c48_39 e :=
  gap_iff check_220289818c48_39 e
example : tests check_220289818c48_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
