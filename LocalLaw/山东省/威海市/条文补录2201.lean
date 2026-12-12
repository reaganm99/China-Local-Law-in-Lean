import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十五条（节选）　对没有列入年度制定计划的地方性法规项目建议，急需当年审议制定且条件成熟的，由市人民代表大会常务委员会主任会议决定补充列入年度地方性法规制定计划。
决定审批主体
-/
def check_8dabf71afec6_15 : Rule := ⟨"对没有列入年度制定计划的地方性法规项目建议，急需当年审议制定且条件成熟的，", "市人民代表大会常务委员会主任会议", .decide, "决定补充列入年度地方性法规制定计划", false, false⟩
theorem rule_8dabf71afec6_15 (e : Evidence) :
    review check_8dabf71afec6_15 e = .missing ↔ gap check_8dabf71afec6_15 e :=
  gap_iff check_8dabf71afec6_15 e
example : tests check_8dabf71afec6_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十二条（节选）　常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_8dabf71afec6_72 : Rule := ⟨"常务委员会法制工作委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_8dabf71afec6_72 (e : Evidence) :
    review check_8dabf71afec6_72 e = .missing ↔ gap check_8dabf71afec6_72 e :=
  gap_iff check_8dabf71afec6_72 e
example : tests check_8dabf71afec6_72 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第七条（节选）　具体工作规则由市人民政府制定。
制定编制主体
-/
def check_aa6d0d64f364_7 : Rule := ⟨"具体工作规则", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_aa6d0d64f364_7 (e : Evidence) :
    review check_aa6d0d64f364_7 e = .missing ↔ gap check_aa6d0d64f364_7 e :=
  gap_iff check_aa6d0d64f364_7 e
example : tests check_aa6d0d64f364_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第六十条（节选）　接受政府补助的养老机构开展养老服务经营的期限不足五年的，由县级以上人民政府民政部门责令改正；
责令改正主体
-/
def check_f9d788f9021c_60 : Rule := ⟨"接受政府补助的养老机构开展养老服务经营的期限不足五年的，", "县级以上人民政府民政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_f9d788f9021c_60 (e : Evidence) :
    review check_f9d788f9021c_60 e = .missing ↔ gap check_f9d788f9021c_60 e :=
  gap_iff check_f9d788f9021c_60 e
example : tests check_f9d788f9021c_60 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十八条（节选）　交通影响评价的具体实施办法由市、县级市人民政府制定。
制定编制主体
-/
def check_a351da003a05_38 : Rule := ⟨"交通影响评价的具体实施办法", "市、县级市人民政府", .prepare, "制定", false, false⟩
theorem rule_a351da003a05_38 (e : Evidence) :
    review check_a351da003a05_38 e = .missing ↔ gap check_a351da003a05_38 e :=
  gap_iff check_a351da003a05_38 e
example : tests check_a351da003a05_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
