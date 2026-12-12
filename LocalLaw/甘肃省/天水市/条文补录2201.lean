import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十四条（节选）　具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_ff11cf0aafc1_14 : Rule := ⟨"具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_ff11cf0aafc1_14 (e : Evidence) :
    review check_ff11cf0aafc1_14 e = .missing ↔ gap check_ff11cf0aafc1_14 e :=
  gap_iff check_ff11cf0aafc1_14 e
example : tests check_ff11cf0aafc1_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议的地方性法规案，由常务委员会办事机构负责在会议举行的三十日前将地方性法规草案文本发送代表。
办理管理主体
-/
def check_ff11cf0aafc1_30 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议的地方性法规案，", "常务委员会办事机构", .administer, "负责在会议举行的三十日前将地方性法规草案文本发送代表", false, false⟩
theorem rule_ff11cf0aafc1_30 (e : Evidence) :
    review check_ff11cf0aafc1_30 e = .missing ↔ gap check_ff11cf0aafc1_30 e :=
  gap_iff check_ff11cf0aafc1_30 e
example : tests check_ff11cf0aafc1_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十五条（节选）　搁置审议的地方性法规案，其重大问题得到解决的，由主任会议决定提请常务委员会会议继续审议。
决定审批主体
-/
def check_ff11cf0aafc1_45 : Rule := ⟨"搁置审议的地方性法规案，其重大问题得到解决的，", "主任会议", .decide, "决定提请常务委员会会议继续审议", false, false⟩
theorem rule_ff11cf0aafc1_45 (e : Evidence) :
    review check_ff11cf0aafc1_45 e = .missing ↔ gap check_ff11cf0aafc1_45 e :=
  gap_iff check_ff11cf0aafc1_45 e
example : tests check_ff11cf0aafc1_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
