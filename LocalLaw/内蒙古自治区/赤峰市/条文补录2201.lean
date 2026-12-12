import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第八条（节选）　常务委员会每届任期的最后一年，由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_68191288a642_8 : Rule := ⟨"常务委员会每届任期的最后一年，", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_68191288a642_8 (e : Evidence) :
    review check_68191288a642_8 e = .missing ↔ gap check_68191288a642_8 e :=
  gap_iff check_68191288a642_8 e
example : tests check_68191288a642_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十五条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议审议。
决定审批主体
-/
def check_68191288a642_25 : Rule := ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，", "分组会议", .decide, "审议", false, false⟩
theorem rule_68191288a642_25 (e : Evidence) :
    review check_68191288a642_25 e = .missing ↔ gap check_68191288a642_25 e :=
  gap_iff check_68191288a642_25 e
example : tests check_68191288a642_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十六条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_68191288a642_46 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_68191288a642_46 (e : Evidence) :
    review check_68191288a642_46 e = .missing ↔ gap check_68191288a642_46 e :=
  gap_iff check_68191288a642_46 e
example : tests check_68191288a642_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十八条（节选）　对于跨旗县区的地下水超采治理，按照地下水超采区综合治理方案，由旗县区人民政府组织实施。
组织实施主体
-/
def check_793c0398bb33_18 : Rule := ⟨"对于跨旗县区的地下水超采治理，按照地下水超采区综合治理方案，", "旗县区人民政府", .organize, "组织实施", false, false⟩
theorem rule_793c0398bb33_18 (e : Evidence) :
    review check_793c0398bb33_18 e = .missing ↔ gap check_793c0398bb33_18 e :=
  gap_iff check_793c0398bb33_18 e
example : tests check_793c0398bb33_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十五条（节选）　未实行分户控制的，户外的供热设施由供热企业负责，
办理管理主体
-/
def check_8cfeb20a30c7_15 : Rule := ⟨"未实行分户控制的，户外的供热设施", "供热企业", .administer, "负责", false, false⟩
theorem rule_8cfeb20a30c7_15 (e : Evidence) :
    review check_8cfeb20a30c7_15 e = .missing ↔ gap check_8cfeb20a30c7_15 e :=
  gap_iff check_8cfeb20a30c7_15 e
example : tests check_8cfeb20a30c7_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十三条（节选）　新建房屋未交付的，热费由建设单位承担；
办理管理主体
-/
def check_8cfeb20a30c7_23 : Rule := ⟨"新建房屋未交付的，热费", "建设单位", .administer, "承担", false, false⟩
theorem rule_8cfeb20a30c7_23 (e : Evidence) :
    review check_8cfeb20a30c7_23 e = .missing ↔ gap check_8cfeb20a30c7_23 e :=
  gap_iff check_8cfeb20a30c7_23 e
example : tests check_8cfeb20a30c7_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
