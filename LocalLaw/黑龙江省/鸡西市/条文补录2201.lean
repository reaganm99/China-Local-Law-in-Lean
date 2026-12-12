import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会审议，
决定审批主体
-/
def check_e95efa563557_27 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，", "有关专门委员会", .decide, "审议", false, false⟩
theorem rule_e95efa563557_27 (e : Evidence) :
    review check_e95efa563557_27 e = .missing ↔ gap check_e95efa563557_27 e :=
  gap_iff check_e95efa563557_27 e
example : tests check_e95efa563557_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三十四条（节选）　市人民代表大会专门委员会提出的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e95efa563557_34 : Rule := ⟨"市人民代表大会专门委员会提出的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e95efa563557_34 (e : Evidence) :
    review check_e95efa563557_34 e = .missing ↔ gap check_e95efa563557_34 e :=
  gap_iff check_e95efa563557_34 e
example : tests check_e95efa563557_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六十二条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e95efa563557_62 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e95efa563557_62 (e : Evidence) :
    review check_e95efa563557_62 e = .missing ↔ gap check_e95efa563557_62 e :=
  gap_iff check_e95efa563557_62 e
example : tests check_e95efa563557_62 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第三条（节选）　公园的具体名录由市、县（市）人民政府公布。
公告发布主体
-/
def check_88088082a1b0_3 : Rule := ⟨"公园的具体名录", "市、县（市）人民政府", .publish, "公布", false, false⟩
theorem rule_88088082a1b0_3 (e : Evidence) :
    review check_88088082a1b0_3 e = .missing ↔ gap check_88088082a1b0_3 e :=
  gap_iff check_88088082a1b0_3 e
example : tests check_88088082a1b0_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
