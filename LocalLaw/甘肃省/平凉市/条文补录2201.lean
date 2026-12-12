import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十条（节选）　常务委员会法制工作机构拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3b295c1678ae_40 : Rule := ⟨"常务委员会法制工作机构拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3b295c1678ae_40 (e : Evidence) :
    review check_3b295c1678ae_40 e = .missing ↔ gap check_3b295c1678ae_40 e :=
  gap_iff check_3b295c1678ae_40 e
example : tests check_3b295c1678ae_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十三条（节选）　准备和报送工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_3b295c1678ae_53 : Rule := ⟨"准备和报送工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_3b295c1678ae_53 (e : Evidence) :
    review check_3b295c1678ae_53 e = .missing ↔ gap check_3b295c1678ae_53 e :=
  gap_iff check_3b295c1678ae_53 e
example : tests check_3b295c1678ae_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第十条（节选）　首次业主大会工作经费由建设单位或原产权单位承担。
办理管理主体
-/
def check_a9ee6ca36ba4_10 : Rule := ⟨"首次业主大会工作经费", "建设单位或原产权单位", .administer, "承担", false, false⟩
theorem rule_a9ee6ca36ba4_10 (e : Evidence) :
    review check_a9ee6ca36ba4_10 e = .missing ↔ gap check_a9ee6ca36ba4_10 e :=
  gap_iff check_a9ee6ca36ba4_10 e
example : tests check_a9ee6ca36ba4_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十一条（节选）　县级及以上集中式饮用水水源保护区的划定，由市人民政府提出划定方案，
制定编制主体
-/
def check_a55d12502045_11 : Rule := ⟨"县级及以上集中式饮用水水源保护区的划定，", "市人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_a55d12502045_11 (e : Evidence) :
    review check_a55d12502045_11 e = .missing ↔ gap check_a55d12502045_11 e :=
  gap_iff check_a55d12502045_11 e
example : tests check_a55d12502045_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
