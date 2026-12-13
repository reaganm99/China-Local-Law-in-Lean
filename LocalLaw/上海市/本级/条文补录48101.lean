import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.Discretion
import LocalLaw.DutyEvidence
import LocalLaw.EnumeratedTests
import LocalLaw.EventClauses
import LocalLaw.FallbackRoutes
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.LocalRegimes
import LocalLaw.MandateChecks
import LocalLaw.Mandates
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，积极应对人口老龄化，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》和其他法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b18b5a4a8898_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["积极应对人口老龄化", "弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》和其他法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b18b5a4a8898_1 (e : Evidence) :
    review check_b18b5a4a8898_1 e = .allSupported ↔ aligned check_b18b5a4a8898_1 e :=
  allSupported_iff check_b18b5a4a8898_1 e
example : tests check_b18b5a4a8898_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文
第二条　本市行政区域内老年人权益保障以及相关工作，适用本条例。
地域和事项 · 「本市行政区域内老年人权益保障以及相关工作，适用本条例。」
-/
def domain_b18b5a4a8898_2 : Domain := ⟨"上海市", "", "老年人权益保障以及相关工作", false⟩
def check_b18b5a4a8898_2 := route domain_b18b5a4a8898_2
theorem rule_b18b5a4a8898_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b18b5a4a8898_2 p c fact other = .included ↔ territory domain_b18b5a4a8898_2 p c ∧
    fact domain_b18b5a4a8898_2.subject = .yes ∧ (domain_b18b5a4a8898_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b18b5a4a8898_2 p c fact other
example : check_b18b5a4a8898_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_b18b5a4a8898_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b18b5a4a8898_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三条（节选）　老年人应当遵纪守法，履行法律规定的各项义务。
主语或事项与履行记录
-/
def check_b18b5a4a8898_3 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，履行法律规定的各项义务"⟩
theorem rule_b18b5a4a8898_3 (e : Evidence) :
    review check_b18b5a4a8898_3 e = .supports ↔ e.scope check_b18b5a4a8898_3.lead = .yes ∧
      e.subject check_b18b5a4a8898_3.lead = .yes ∧ frameMatches check_b18b5a4a8898_3 e = .yes ∧ e.excepted = .no ∧
      found check_b18b5a4a8898_3 e true = true ∧ found check_b18b5a4a8898_3 e false = false :=
  support_iff check_b18b5a4a8898_3 e
example : tests check_b18b5a4a8898_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四条（节选）　全社会应当重视、珍惜老年人的知识、技能、经验和优良品德，发挥老年人的专长和作用，保障老年人参与经济、政治、文化和社会生活。
主语或事项与履行记录
-/
def check_b18b5a4a8898_4 : Rule :=
  ⟨"全社会", .subject, "应当重视、珍惜老年人的知识、技能、经验和优良品德，发挥老年人的专长和作用，保障老年人参与经济、政治、文化和社会生活"⟩
theorem rule_b18b5a4a8898_4 (e : Evidence) :
    review check_b18b5a4a8898_4 e = .supports ↔ e.scope check_b18b5a4a8898_4.lead = .yes ∧
      e.subject check_b18b5a4a8898_4.lead = .yes ∧ frameMatches check_b18b5a4a8898_4 e = .yes ∧ e.excepted = .no ∧
      found check_b18b5a4a8898_4 e true = true ∧ found check_b18b5a4a8898_4 e false = false :=
  support_iff check_b18b5a4a8898_4 e
example : tests check_b18b5a4a8898_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五条（节选）　本市实施积极应对人口老龄化国家战略，把积极老龄观、健康老龄化理念融入经济社会发展全过程，建立健全保障老年人权益的各项制度，逐步改善保障老年人生活、健康、安全以及参与社会发展的条件，关心老年人的精神文化需求，实现老有所养、老有所医、老有所为、老有所学、老有所乐。
地方行动与政策成效分开记录
-/
def check_b18b5a4a8898_5 : Rule :=
  ⟨"本市", ["实施"], "积极应对人口老龄化国家战略，把积极老龄观、健康老龄化理念融入经济社会发展全过程，建立健全保障老年人权益的各项制度，逐步改善保障老年人生活、健康、安全以及参与社会发展的条件，关心老年人的精神文化需求，实现老有所养、老有所医、老有所为、老有所学、老有所乐"⟩
theorem rule_b18b5a4a8898_5 (e : Evidence) (f : String → Fact) :
    ((review check_b18b5a4a8898_5 e).1 = .recorded ↔
      check_b18b5a4a8898_5.verbs ≠ [] ∧ e.scope check_b18b5a4a8898_5.context = .yes ∧
      e.sameSubject check_b18b5a4a8898_5.subject = .yes ∧
      ∀ v ∈ check_b18b5a4a8898_5.verbs, e.measure v check_b18b5a4a8898_5.subject = .yes) ∧
    review check_b18b5a4a8898_5 {e with outcome := f} = ((review check_b18b5a4a8898_5 e).1, f check_b18b5a4a8898_5.subject) :=
  ⟨recorded_iff check_b18b5a4a8898_5 e, outcome_independent check_b18b5a4a8898_5 e f⟩
example : tests check_b18b5a4a8898_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十二条（节选）　本市支持开展应对人口老龄化战略研究和老龄科学研究，支持老年医学研究。
地方行动与政策成效分开记录
-/
def check_b18b5a4a8898_12 : Rule :=
  ⟨"本市", ["支持"], "开展应对人口老龄化战略研究和老龄科学研究，支持老年医学研究"⟩
theorem rule_b18b5a4a8898_12 (e : Evidence) (f : String → Fact) :
    ((review check_b18b5a4a8898_12 e).1 = .recorded ↔
      check_b18b5a4a8898_12.verbs ≠ [] ∧ e.scope check_b18b5a4a8898_12.context = .yes ∧
      e.sameSubject check_b18b5a4a8898_12.subject = .yes ∧
      ∀ v ∈ check_b18b5a4a8898_12.verbs, e.measure v check_b18b5a4a8898_12.subject = .yes) ∧
    review check_b18b5a4a8898_12 {e with outcome := f} = ((review check_b18b5a4a8898_12 e).1, f check_b18b5a4a8898_12.subject) :=
  ⟨recorded_iff check_b18b5a4a8898_12 e, outcome_independent check_b18b5a4a8898_12 e f⟩
example : tests check_b18b5a4a8898_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十一条（节选）　本市发展养老金融，支持金融机构开发满足多样化养老需求的金融产品，提高老年人获得金融服务的便利性、适当性与安全性。
地方行动与政策成效分开记录
-/
def check_b18b5a4a8898_41 : Rule :=
  ⟨"本市", ["发展"], "养老金融，支持金融机构开发满足多样化养老需求的金融产品，提高老年人获得金融服务的便利性、适当性与安全性"⟩
theorem rule_b18b5a4a8898_41 (e : Evidence) (f : String → Fact) :
    ((review check_b18b5a4a8898_41 e).1 = .recorded ↔
      check_b18b5a4a8898_41.verbs ≠ [] ∧ e.scope check_b18b5a4a8898_41.context = .yes ∧
      e.sameSubject check_b18b5a4a8898_41.subject = .yes ∧
      ∀ v ∈ check_b18b5a4a8898_41.verbs, e.measure v check_b18b5a4a8898_41.subject = .yes) ∧
    review check_b18b5a4a8898_41 {e with outcome := f} = ((review check_b18b5a4a8898_41 e).1, f check_b18b5a4a8898_41.subject) :=
  ⟨recorded_iff check_b18b5a4a8898_41 e, outcome_independent check_b18b5a4a8898_41 e f⟩
example : tests check_b18b5a4a8898_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第六条（节选）　各级人民政府应当将老龄事业纳入国民经济和社会发展规划，将老龄事业经费列入财政预算，建立与经济社会发展水平和老龄化程度相适应的稳定的经费保障机制，并鼓励社会各方面投入，使老龄事业与经济社会协调发展。
各级职责
-/
def check_b18b5a4a8898_6 : Rule := ⟨.localLevels, "各级人民政府", "将老龄事业纳入国民经济和社会发展规划，将老龄事业经费列入财政预算，建立与经济社会发展水平和老龄化程度相适应的稳定的经费保障机制，并鼓励社会各方面投入，使老龄事业与经济社会协调发展", false⟩
theorem rule_b18b5a4a8898_6 (xs : List Entry) :
    review check_b18b5a4a8898_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b5a4a8898_6 x :=
  witness _ _
example : tests check_b18b5a4a8898_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十条（节选）　各级人民政府、住房城乡建设管理等部门应当按照国家无障碍设施工程建设标准，优先推进与老年人日常生活密切相关的公共服务设施的改造。
各级职责
-/
def check_b18b5a4a8898_50 : Rule := ⟨.localLevels, "各级人民政府、住房城乡建设管理等部门", "按照国家无障碍设施工程建设标准，优先推进与老年人日常生活密切相关的公共服务设施的改造", false⟩
theorem rule_b18b5a4a8898_50 (xs : List Entry) :
    review check_b18b5a4a8898_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b5a4a8898_50 x :=
  witness _ _
example : tests check_b18b5a4a8898_50 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十六条（节选）　各级人民政府应当加大对老年教育的投入，发展老年教育。
各级职责
-/
def check_b18b5a4a8898_56 : Rule := ⟨.localLevels, "各级人民政府", "加大对老年教育的投入，发展老年教育", false⟩
theorem rule_b18b5a4a8898_56 (xs : List Entry) :
    review check_b18b5a4a8898_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b5a4a8898_56 x :=
  witness _ _
example : tests check_b18b5a4a8898_56 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第七条（节选）　市和区老龄工作委员会负责组织、协调、指导、督促有关部门做好本行政区域内的老年人权益保障工作。
直接负责事项
-/
def check_b18b5a4a8898_7 : Rule := ⟨.direct, "市和区老龄工作委员会", "组织、协调、指导、督促有关部门做好本行政区域内的老年人权益保障工作"⟩
theorem rule_b18b5a4a8898_7 (x : Record) :
    assess check_b18b5a4a8898_7 x = .missing ↔
      x.inScope check_b18b5a4a8898_7.office check_b18b5a4a8898_7.matter = .yes ∧
      allocation check_b18b5a4a8898_7 x = .yes ∧ x.performed check_b18b5a4a8898_7.office check_b18b5a4a8898_7.matter = .no :=
  missing_iff _ _
example : tests check_b18b5a4a8898_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第八条（节选）　民政、发展改革、财政、人力资源社会保障、卫生健康、医疗保障、规划资源、住房城乡建设管理、房屋管理、经济信息化、交通、商务、绿化市容、公安、司法行政、教育、文化旅游、广播电视、电影、新闻出版、体育、科技、农业农村、数据、地方金融、市场监管等部门应当按照各自职责，共同做好老年人权益保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18b5a4a8898_8 : Rule :=
  ⟨"民政、发展改革、财政、人力资源社会保障、卫生健康、医疗保障、规划资源、住房城乡建设管理、房屋管理、经济信息化、交通、商务、绿化市容、公安、司法行政、教育、文化旅游、广播电视、电影、新闻出版、体育、科技、农业农村、数据、地方金融、市场监管等部门", "民政、发展改革、财政、人力资源社会保障、卫生健康、医疗保障、规划资源、住房城乡建设管理、房屋管理、经济信息化、交通、商务、绿化市容、公安、司法行政、教育、文化旅游、广播电视、电影、新闻出版、体育、科技、农业农村、数据、地方金融、市场监管等部门", "", "按照各自职责，共同做好老年人权益保障工作", .duty⟩
theorem rule_b18b5a4a8898_8 (e : Evidence) :
    review check_b18b5a4a8898_8 e = outcome check_b18b5a4a8898_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b5a4a8898_8.context = .yes ∧ e.party check_b18b5a4a8898_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b5a4a8898_8.action = .yes ∧ qualification check_b18b5a4a8898_8 e = .yes :=
  review_iff check_b18b5a4a8898_8 e
example : tests check_b18b5a4a8898_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第九条（节选）　老年人的子女以及其他依法负有赡养义务的人（以下简称赡养人）、扶养人应当依法履行赡养和扶养义务。
行动合法性核对
-/
def check_b18b5a4a8898_9 : Rule := ⟨"老年人的子女以及其他依法负有赡养义务的人（以下简称赡养人）、扶养人", .lawful, "依法", "履行赡养和扶养义务"⟩
theorem rule_b18b5a4a8898_9 (e : Evidence) :
    review check_b18b5a4a8898_9 e = .met ↔ fulfilled check_b18b5a4a8898_9 e :=
  met_iff check_b18b5a4a8898_9 e
example : tests check_b18b5a4a8898_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十九条（节选）　征收老年人享有份额的住房，应当依法保障老年人的权利。
行动合法性核对
-/
def check_b18b5a4a8898_19 : Rule := ⟨"征收老年人享有份额的住房，", .lawful, "依法", "保障老年人的权利"⟩
theorem rule_b18b5a4a8898_19 (e : Evidence) :
    review check_b18b5a4a8898_19 e = .met ↔ fulfilled check_b18b5a4a8898_19 e :=
  met_iff check_b18b5a4a8898_19 e
example : tests check_b18b5a4a8898_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_b18b5a4a8898_10 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_b18b5a4a8898_10 (e : Evidence) :
    review check_b18b5a4a8898_10 e = .conflict ↔ conflictFacts check_b18b5a4a8898_10 e :=
  conflict_iff check_b18b5a4a8898_10 e
example : tests check_b18b5a4a8898_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十三条（节选）　赡养人不得要求老年人承担力不能及的劳动。
直接禁止行为
-/
def check_b18b5a4a8898_13 : Rule := ⟨.direct, "赡养人", "", "要求老年人承担力不能及的劳动"⟩
theorem rule_b18b5a4a8898_13 (e : Evidence) :
    review check_b18b5a4a8898_13 e = .conflict ↔ conflictFacts check_b18b5a4a8898_13 e :=
  conflict_iff check_b18b5a4a8898_13 e
example : tests check_b18b5a4a8898_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十四条（节选）　赡养协议的内容不得违反法律的规定和老年人的意愿。
直接禁止行为
-/
def check_b18b5a4a8898_14 : Rule := ⟨.direct, "赡养协议的内容", "", "违反法律的规定和老年人的意愿"⟩
theorem rule_b18b5a4a8898_14 (e : Evidence) :
    review check_b18b5a4a8898_14 e = .conflict ↔ conflictFacts check_b18b5a4a8898_14 e :=
  conflict_iff check_b18b5a4a8898_14 e
example : tests check_b18b5a4a8898_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十七条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚以及婚后的生活。
直接禁止行为
-/
def check_b18b5a4a8898_17 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚以及婚后的生活"⟩
theorem rule_b18b5a4a8898_17 (e : Evidence) :
    review check_b18b5a4a8898_17 e = .conflict ↔ conflictFacts check_b18b5a4a8898_17 e :=
  conflict_iff check_b18b5a4a8898_17 e
example : tests check_b18b5a4a8898_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十九条（节选）　鼓励经营主体为老年人提供与其健康状况相适应的产品和服务，不得设置不合理的年龄限制。
直接禁止行为
-/
def check_b18b5a4a8898_39 : Rule := ⟨.direct, "鼓励经营主体为老年人提供与其健康状况相适应的产品和服务，", "", "设置不合理的年龄限制"⟩
theorem rule_b18b5a4a8898_39 (e : Evidence) :
    review check_b18b5a4a8898_39 e = .conflict ↔ conflictFacts check_b18b5a4a8898_39 e :=
  conflict_iff check_b18b5a4a8898_39 e
example : tests check_b18b5a4a8898_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十一条（节选）　广播、电影、电视、报刊、网络等应当开展维护老年人合法权益的宣传，
同一记录办理事项核对
-/
def check_b18b5a4a8898_11 : Rule :=
  ⟨"广播、电影、电视、报刊、网络等应当", false, .actCarryOut, "维护老年人合法权益的宣传"⟩
theorem rule_b18b5a4a8898_11 (e : Evidence) :
    review check_b18b5a4a8898_11 e = .matched ↔ backed check_b18b5a4a8898_11 e :=
  matched_iff check_b18b5a4a8898_11 e
example : tests check_b18b5a4a8898_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十五条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_b18b5a4a8898_15 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_b18b5a4a8898_15 (x : Request) :
    basis check_b18b5a4a8898_15 x = .allowed ↔ established check_b18b5a4a8898_15 x :=
  basis_iff check_b18b5a4a8898_15 x
example : tests check_b18b5a4a8898_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十六条（节选）　对较长时间未探望老年人的家庭成员，养老机构可以提出建议，
可选申请及提议
-/
def check_b18b5a4a8898_16 : Rule := ⟨"对较长时间未探望老年人的家庭成员，养老机构", none, none, .request, "提出", "建议"⟩
theorem rule_b18b5a4a8898_16 (e : Evidence) (c : Claim) :
    review check_b18b5a4a8898_16 e c = .supported ↔ supported check_b18b5a4a8898_16 e c :=
  supported_iff check_b18b5a4a8898_16 e c
example : tests check_b18b5a4a8898_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第十八条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_b18b5a4a8898_18 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_b18b5a4a8898_18 (e : Evidence) :
    (review check_b18b5a4a8898_18 e = .missing ∨ review check_b18b5a4a8898_18 e = .prohibited) ↔
    conflict check_b18b5a4a8898_18 e := conflict_iff check_b18b5a4a8898_18 e
example : tests check_b18b5a4a8898_18 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十条（节选）　民政部门应当制定见证活动工作指引，并对相关组织开展见证活动进行指导、培训。
并列义务
-/
def check_b18b5a4a8898_20 : Clause := .both "民政部门" "制定见证活动工作指引" "对相关组织开展见证活动进行指导、培训"
theorem rule_b18b5a4a8898_20 (f : Key → Fact) :
    evaluate check_b18b5a4a8898_20 f = .opposed ↔ Opposed check_b18b5a4a8898_20 f :=
  opposed_iff _ _
example : probes check_b18b5a4a8898_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十一条（节选）　具有撤销监护人资格的法定情形的，有关个人或者组织应当依法向人民法院申请撤销监护人资格。
条件义务
-/
def check_b18b5a4a8898_21 : Clause := .duty "具有撤销监护人资格的法定情形的" "有关个人或者组织" "依法向人民法院申请撤销监护人资格"
theorem rule_b18b5a4a8898_21 (f : Key → Fact) :
    evaluate check_b18b5a4a8898_21 f = .opposed ↔ Opposed check_b18b5a4a8898_21 f :=
  opposed_iff _ _
example : probes check_b18b5a4a8898_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十五条（节选）　赡养人、扶养人不履行赡养、扶养义务的，基层群众性自治组织、老年人组织或者赡养人、扶养人所在单位应当督促其履行。
条件义务
-/
def check_b18b5a4a8898_25 : Clause := .duty "赡养人、扶养人不履行赡养、扶养义务的" "基层群众性自治组织、老年人组织或者赡养人、扶养人所在单位" "督促其履行"
theorem rule_b18b5a4a8898_25 (f : Key → Fact) :
    evaluate check_b18b5a4a8898_25 f = .opposed ↔ Opposed check_b18b5a4a8898_25 f :=
  opposed_iff _ _
example : probes check_b18b5a4a8898_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十五条（节选）　本市制定法规、规章和公共政策涉及老年人权益重大问题的，应当听取老年人和老年人组织的意见。
条件义务
-/
def check_b18b5a4a8898_55 : Clause := .duty "本市制定法规、规章和公共政策涉及老年人权益重大问题的" "" "听取老年人和老年人组织的意见"
theorem rule_b18b5a4a8898_55 (f : Key → Fact) :
    evaluate check_b18b5a4a8898_55 f = .opposed ↔ Opposed check_b18b5a4a8898_55 f :=
  opposed_iff _ _
example : probes check_b18b5a4a8898_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十二条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_b18b5a4a8898_22 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_b18b5a4a8898_22 (e : Evidence) :
    review check_b18b5a4a8898_22 e = outcome check_b18b5a4a8898_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b5a4a8898_22.context = .yes ∧ e.party check_b18b5a4a8898_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b5a4a8898_22.action = .yes ∧ qualification check_b18b5a4a8898_22 e = .yes :=
  review_iff check_b18b5a4a8898_22 e
example : tests check_b18b5a4a8898_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十三条（节选）　本市弘扬孝亲敬老传统美德，制定完善家庭养老支持政策，为家庭成员照料老年人提供帮助，鼓励家庭成员与老年人共同生活或者就近居住。
工作措施与目标分列核对
-/
def check_b18b5a4a8898_23 : Rule :=
  ⟨"本市", ["弘扬"], "孝亲敬老传统美德，制定完善家庭养老支持政策，为家庭成员照料老年人提供帮助，鼓励家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_b18b5a4a8898_23 (e : Evidence) (f : String → Fact) :
    ((review check_b18b5a4a8898_23 e).1 = .recorded ↔
      check_b18b5a4a8898_23.verbs ≠ [] ∧ e.scope check_b18b5a4a8898_23.context = .yes ∧
      e.sameSubject check_b18b5a4a8898_23.subject = .yes ∧
      ∀ v ∈ check_b18b5a4a8898_23.verbs, e.measure v check_b18b5a4a8898_23.subject = .yes) ∧
    review check_b18b5a4a8898_23 {e with outcome := f} = ((review check_b18b5a4a8898_23 e).1, f check_b18b5a4a8898_23.subject) :=
  ⟨recorded_iff check_b18b5a4a8898_23 e, outcome_independent check_b18b5a4a8898_23 e f⟩
example : tests check_b18b5a4a8898_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十三条（节选）　本市加强老年人才资源开发，为老年人发挥专业知识技能创造条件。
工作措施与目标分列核对
-/
def check_b18b5a4a8898_53 : Rule :=
  ⟨"本市", ["加强"], "老年人才资源开发，为老年人发挥专业知识技能创造条件"⟩
theorem rule_b18b5a4a8898_53 (e : Evidence) (f : String → Fact) :
    ((review check_b18b5a4a8898_53 e).1 = .recorded ↔
      check_b18b5a4a8898_53.verbs ≠ [] ∧ e.scope check_b18b5a4a8898_53.context = .yes ∧
      e.sameSubject check_b18b5a4a8898_53.subject = .yes ∧
      ∀ v ∈ check_b18b5a4a8898_53.verbs, e.measure v check_b18b5a4a8898_53.subject = .yes) ∧
    review check_b18b5a4a8898_53 {e with outcome := f} = ((review check_b18b5a4a8898_53 e).1, f check_b18b5a4a8898_53.subject) :=
  ⟨recorded_iff check_b18b5a4a8898_53 e, outcome_independent check_b18b5a4a8898_53 e f⟩
example : tests check_b18b5a4a8898_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文
第二十四条　用人单位应当按照国家有关规定保障赡养人探亲休假的权利。
老年人因患病需要赡养人进行照料护理的，鼓励赡养人所在的用人单位通过调整工作安排等方式予以支持。
老年人患病住院治疗期间，其赡养人可以享受每年累计不超过五个工作日的陪护假。赡养人为在国家提倡一对夫妻生育一个子女期间所生的独生子女的，可以享受每年累计不超过七个工作日的陪护假。陪护假期间的工资，按照本人正常出勤应得的工资发给。
数量上限 · 「不超过五个工作日」
-/
def check_b18b5a4a8898_24 := ceilingMet 5
theorem rule_b18b5a4a8898_24 (actual : Nat) : check_b18b5a4a8898_24 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_b18b5a4a8898_24 4, check_b18b5a4a8898_24 5, check_b18b5a4a8898_24 6) = (true, true, false) := by decide

end LocalLaw.Supplement

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十六条（节选）　本市建立基本养老金正常调整机制。
制度建设动作核对
-/
def check_b18b5a4a8898_26 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "基本养老金正常调整机制"⟩
theorem rule_b18b5a4a8898_26 (e : Evidence) :
    review check_b18b5a4a8898_26 e = .matched ↔ confirmed check_b18b5a4a8898_26 e :=
  matched_iff check_b18b5a4a8898_26 e
example : tests check_b18b5a4a8898_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十四条（节选）　本市健全分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系，
制度建设动作核对
-/
def check_b18b5a4a8898_34 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系"⟩
theorem rule_b18b5a4a8898_34 (e : Evidence) :
    review check_b18b5a4a8898_34 e = .matched ↔ confirmed check_b18b5a4a8898_34 e :=
  matched_iff check_b18b5a4a8898_34 e
example : tests check_b18b5a4a8898_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十七条（节选）　医疗保障、卫生健康部门应当按照国家和本市有关规定，逐步扩大老年人常用药品和医疗康复项目的基本医疗保险支付范围，
依明示要求办理
-/
def check_b18b5a4a8898_27 : Rule := ⟨"医疗保障、卫生健康部门", .instruction, "按照国家和本市有关规定", "逐步扩大老年人常用药品和医疗康复项目的基本医疗保险支付范围"⟩
theorem rule_b18b5a4a8898_27 (e : Evidence) :
    review check_b18b5a4a8898_27 e = .missing ↔ gap check_b18b5a4a8898_27 e :=
  gap_iff check_b18b5a4a8898_27 e
example : tests check_b18b5a4a8898_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十六条（节选）　商业银行应当按照国家有关规定，减免养老金异地取现手续费。
依明示要求办理
-/
def check_b18b5a4a8898_46 : Rule := ⟨"商业银行", .instruction, "按照国家有关规定", "减免养老金异地取现手续费"⟩
theorem rule_b18b5a4a8898_46 (e : Evidence) :
    review check_b18b5a4a8898_46 e = .missing ↔ gap check_b18b5a4a8898_46 e :=
  gap_iff check_b18b5a4a8898_46 e
example : tests check_b18b5a4a8898_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十八条（节选）　发展改革、医疗保障、卫生健康、民政、人力资源社会保障、财政、金融等部门应当完善长期护理筹资、评估、支付、服务、监管等体系，实施长期护理保险制度，保障老年人的长期照料护理需求。
并列三项任务
-/
def check_b18b5a4a8898_28 : Rule := ⟨"发展改革、医疗保障、卫生健康、民政、人力资源社会保障、财政、金融等部门", "完善长期护理筹资、评估、支付、服务、监管等体系", "实施长期护理保险制度", ["保障老年人的长期照料护理需求"]⟩
theorem rule_b18b5a4a8898_28 (x : Record) :
    review check_b18b5a4a8898_28 x = .missing ↔ gap check_b18b5a4a8898_28 x :=
  missing_iff check_b18b5a4a8898_28 x
example : tests check_b18b5a4a8898_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第二十九条（节选）　本市建立与经济社会发展水平相适应的统一的老年综合津贴制度，对符合条件的老年人，按照不同年龄段提供涵盖高龄营养、交通出行等方面需求的津贴，逐步提高老年人的社会福利水平。
分项核对（综合津贴）
-/
-- 限符合条件的老年人，核对是否欠缺分年龄段提供津贴的要求。具体资格与标准另核。
def appliesTo_b18b5a4a8898_29 (senior eligible ageBandUsed : Bool) : Bool :=
  senior && (eligible && !ageBandUsed)
theorem rule_b18b5a4a8898_29 (senior eligible ageBandUsed : Bool) :
    appliesTo_b18b5a4a8898_29 senior eligible ageBandUsed = true ↔ senior = true ∧ (eligible = true ∧ ageBandUsed = false) := by
  simp [appliesTo_b18b5a4a8898_29]
example : appliesTo_b18b5a4a8898_29 true true false = true := by decide
example : appliesTo_b18b5a4a8898_29 true true true = false := by decide
example : appliesTo_b18b5a4a8898_29 true false true = false := by decide
example : appliesTo_b18b5a4a8898_29 true false false = false := by decide
example : appliesTo_b18b5a4a8898_29 false true true = false := by decide
example : appliesTo_b18b5a4a8898_29 false true false = false := by decide

end LocalLaw.Supplement

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十条（节选）　对最低生活保障家庭中的老年人，由民政部门给予生活救助。
办理事项与权限核对
-/
def check_b18b5a4a8898_30 : Rule :=
  ⟨"对最低生活保障家庭中的老年人，", "民政部门", none, "给予生活救助", false⟩
theorem rule_b18b5a4a8898_30 (e : Evidence) :
    review check_b18b5a4a8898_30 e = seen check_b18b5a4a8898_30 ↔
    e.scope check_b18b5a4a8898_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b18b5a4a8898_30.principal = .yes ∧ e.competent check_b18b5a4a8898_30.principal check_b18b5a4a8898_30.act = .yes ∧
    partnerStatus check_b18b5a4a8898_30 e = .yes ∧ e.recorded check_b18b5a4a8898_30.act = .yes :=
  seen_iff check_b18b5a4a8898_30 e
example : tests check_b18b5a4a8898_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十一条（节选）　对下列老年人，按照国家和本市有关规定给予医疗救助，保障其获得基本医疗卫生服务：（一）特困人员；（二）最低生活保障家庭成员；（三）最低生活保障边缘家庭成员；（四）刚性支出困难家庭成员；（五）民政定期定量补助对象等国家和本市明确的其他特殊困难人员。
连续编号分项核对·列举事项的分项归属
-/
def check_b18b5a4a8898_31 : Rule :=
  ⟨"对下列老年人，按照国家和本市有关规定给予医疗救助，保障其获得基本医疗卫生服务：", .candidate, ["特困人员", "最低生活保障家庭成员", "最低生活保障边缘家庭成员", "刚性支出困难家庭成员", "民政定期定量补助对象等国家和本市明确的其他特殊困难人员"]⟩
theorem rule_b18b5a4a8898_31 (e : Evidence) :
    confirmed check_b18b5a4a8898_31 e = true ↔ e.sameCase = true ∧ e.common check_b18b5a4a8898_31.head = .yes ∧
      (∃ s ∈ check_b18b5a4a8898_31.items, matched check_b18b5a4a8898_31 e s = true) ∧
      (requiresAll check_b18b5a4a8898_31.mode = true → ∀ s ∈ check_b18b5a4a8898_31.items, accounted check_b18b5a4a8898_31 e s = true) :=
  confirmed_iff check_b18b5a4a8898_31 e
set_option maxRecDepth 4096 in
example : tests check_b18b5a4a8898_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十二条（节选）　区以及乡镇人民政府在实施农村危旧房屋改造时，应当优先帮助符合条件的老年人家庭进行改造。
阶段义务
-/
def check_b18b5a4a8898_32 : Clause := .duty "区以及乡镇人民政府在实施农村危旧房屋改造时" "" "优先帮助符合条件的老年人家庭进行改造"
theorem rule_b18b5a4a8898_32 (f : Key → Fact) :
    evaluate check_b18b5a4a8898_32 f = .opposed ↔ Opposed check_b18b5a4a8898_32 f :=
  opposed_iff _ _
example : probes check_b18b5a4a8898_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十三条（节选）　卫生健康、医疗保障、民政、财政、人力资源社会保障、房屋管理等部门应当按照国家和本市有关规定，在生活保障、养老服务、医疗服务、住房保障、精神慰藉等方面，对符合条件的独生子女伤残死亡且未再生育或者收养子女的老年人给予特别扶助。
明示主体的整句履行义务
-/
def check_b18b5a4a8898_33 : Rule :=
  ⟨"卫生健康、医疗保障、民政、财政、人力资源社会保障、房屋管理等部门", "卫生健康、医疗保障、民政、财政、人力资源社会保障、房屋管理等部门", "", "按照国家和本市有关规定，在生活保障、养老服务、医疗服务、住房保障、精神慰藉等方面，对符合条件的独生子女伤残死亡且未再生育或者收养子女的老年人给予特别扶助", .duty⟩
theorem rule_b18b5a4a8898_33 (e : Evidence) :
    review check_b18b5a4a8898_33 e = outcome check_b18b5a4a8898_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b5a4a8898_33.context = .yes ∧ e.party check_b18b5a4a8898_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b5a4a8898_33.action = .yes ∧ qualification check_b18b5a4a8898_33 e = .yes :=
  review_iff check_b18b5a4a8898_33 e
example : tests check_b18b5a4a8898_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十五条（节选）　市发展改革、民政、财政、规划资源、住房城乡建设管理等部门应当建立促进普惠养老服务发展机制，培育发展普惠养老服务机构，支持闲置、存量资产统筹利用，健全普惠养老服务价格形成机制，优化综合监管与服务。
并列五项任务
-/
def check_b18b5a4a8898_35 : Rule := ⟨"市发展改革、民政、财政、规划资源、住房城乡建设管理等部门", "建立促进普惠养老服务发展机制", "培育发展普惠养老服务机构", ["支持闲置、存量资产统筹利用", "健全普惠养老服务价格形成机制", "优化综合监管与服务"]⟩
theorem rule_b18b5a4a8898_35 (x : Record) :
    review check_b18b5a4a8898_35 x = .missing ↔ gap check_b18b5a4a8898_35 x :=
  missing_iff check_b18b5a4a8898_35 x
example : tests check_b18b5a4a8898_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十六条（节选）　乡镇人民政府和街道办事处应当依托综合为老服务中心、家门口养老服务站等设施，发展老年助餐、日间照料、专业照护、康复护理等嵌入式社区养老服务。
乡镇和街道职责
-/
def check_b18b5a4a8898_36 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "依托综合为老服务中心、家门口养老服务站等设施，发展老年助餐、日间照料、专业照护、康复护理等嵌入式社区养老服务", false⟩
theorem rule_b18b5a4a8898_36 (xs : List Entry) :
    review check_b18b5a4a8898_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b5a4a8898_36 x :=
  witness _ _
example : tests check_b18b5a4a8898_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十四条（节选）　乡镇人民政府和街道办事处应当培育和扶持基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展。
乡镇和街道职责
-/
def check_b18b5a4a8898_54 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "培育和扶持基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展", false⟩
theorem rule_b18b5a4a8898_54 (xs : List Entry) :
    review check_b18b5a4a8898_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b5a4a8898_54 x :=
  witness _ _
example : tests check_b18b5a4a8898_54 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十七条（节选）　市、相关区人民政府以及乡镇人民政府应当推动农村养老事业发展，
推动职责核对
-/
def check_b18b5a4a8898_37 : Rule := ⟨"市、相关区人民政府以及乡镇人民政府", .promotion, "推动", "农村养老事业发展"⟩
theorem rule_b18b5a4a8898_37 (e : Evidence) :
    review check_b18b5a4a8898_37 e = .met ↔ fulfilled check_b18b5a4a8898_37 e :=
  met_iff check_b18b5a4a8898_37 e
example : tests check_b18b5a4a8898_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十条（节选）　本市鼓励养老科技创新发展，市科技、民政等部门应当推动养老科技产品和服务研发，
推动职责核对
-/
def check_b18b5a4a8898_40 : Rule := ⟨"本市鼓励养老科技创新发展，市科技、民政等部门", .promotion, "推动", "养老科技产品和服务研发"⟩
theorem rule_b18b5a4a8898_40 (e : Evidence) :
    review check_b18b5a4a8898_40 e = .met ↔ fulfilled check_b18b5a4a8898_40 e :=
  met_iff check_b18b5a4a8898_40 e
example : tests check_b18b5a4a8898_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处和民政部门应当采取相应的激励措施，支持社区低龄老年志愿者开展与高龄老年人的结对关爱活动。
条款中的公民权益与法定事项
-/
-- 仅核对三类主体支持社区结对关爱活动所需的激励职责。第一项取「乡镇人民政府」这类主体或条件，第二项取「采取相应的激励措施」这类对应事项。
def listedPair_b18b5a4a8898_38 (scope item : String) : Bool :=
  (["乡镇人民政府", "街道办事处", "民政部门"] : List String).contains scope && (["采取相应的激励措施"] : List String).contains item
theorem rule_b18b5a4a8898_38 (s i : String) :
    listedPair_b18b5a4a8898_38 s i = true ↔ s ∈ (["乡镇人民政府", "街道办事处", "民政部门"] : List String) ∧ i ∈ (["采取相应的激励措施"] : List String) := by
  simp only [listedPair_b18b5a4a8898_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b18b5a4a8898_38 "乡镇人民政府" "采取相应的激励措施" = true := by decide
example : listedPair_b18b5a4a8898_38 "民政部门" "采取相应的激励措施" = true := by decide
example : listedPair_b18b5a4a8898_38 "乡镇人民政府" "未列事项" = false := by decide
example : listedPair_b18b5a4a8898_38 "未列对象" "采取相应的激励措施" = false := by decide

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十二条（节选）　市和区人民政府应当根据本地区经济社会发展状况和老年人的特殊需求，不断完善优待政策，
遵照依据核对
-/
def check_b18b5a4a8898_42 : Rule := ⟨"市和区人民政府", .source, "根据", "本地区经济社会发展状况和老年人的特殊需求", "不断完善优待政策"⟩
theorem rule_b18b5a4a8898_42 (e : Evidence) :
    review check_b18b5a4a8898_42 e = .met ↔ fulfilled check_b18b5a4a8898_42 e :=
  met_iff check_b18b5a4a8898_42 e
example : tests check_b18b5a4a8898_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十四条（节选）　鼓励医疗机构减免老年人普通门诊挂号费和经济困难老年人的诊疗费。
鼓励事项
-/
def check_b18b5a4a8898_44 : Rule := ⟨.encourage, "", none, "医疗机构减免老年人普通门诊挂号费和经济困难老年人的诊疗费"⟩
theorem rule_b18b5a4a8898_44 (e : Evidence) (c : Claim) :
    review check_b18b5a4a8898_44 e c = .matchesText ↔ applies check_b18b5a4a8898_44 e c :=
  matches_iff check_b18b5a4a8898_44 e c
example : tests check_b18b5a4a8898_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十八条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为经济困难的老年人提供免费或者优惠服务。
鼓励事项
-/
def check_b18b5a4a8898_48 : Rule := ⟨.encourage, "", none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为经济困难的老年人提供免费或者优惠服务"⟩
theorem rule_b18b5a4a8898_48 (e : Evidence) (c : Claim) :
    review check_b18b5a4a8898_48 e c = .matchesText ↔ applies check_b18b5a4a8898_48 e c :=
  matches_iff check_b18b5a4a8898_48 e c
example : tests check_b18b5a4a8898_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十五条（节选）　公共交通运营单位应当为老年人乘坐公共交通工具提供便利服务，
为字限定与同案行为核对
-/
def check_b18b5a4a8898_45 : Rule :=
  ⟨"公共交通运营单位", false, .forParty, "老年人乘坐公共交通工具", "提供", "便利服务"⟩
theorem rule_b18b5a4a8898_45 (e : Evidence) :
    review check_b18b5a4a8898_45 e = .matched ↔ confirmed check_b18b5a4a8898_45 e :=
  matched_iff check_b18b5a4a8898_45 e
example : tests check_b18b5a4a8898_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第四十九条（节选）　本市在城市规划、建设和管理中，应当适应老龄化社会的需求，
正向行为及其限定核对
-/
def check_b18b5a4a8898_49 : Rule :=
  ⟨"本市在城市规划、建设和管理中，", .duty, none, "适应", "老龄化社会的需求"⟩
theorem rule_b18b5a4a8898_49 (e : Evidence) :
    review check_b18b5a4a8898_49 e = .fulfilled ∨ review check_b18b5a4a8898_49 e = .exercised ∨
      review check_b18b5a4a8898_49 e = .prohibited ↔ occurred check_b18b5a4a8898_49 e :=
  event_iff check_b18b5a4a8898_49 e
example : tests check_b18b5a4a8898_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十一条（节选）　老年公寓等专门为老年人设计的居住建筑，应当符合老年人居住建筑设计标准，
标准规范核对
-/
def check_b18b5a4a8898_51 : Rule := ⟨.technical, "老年公寓等专门为老年人设计的居住建筑，", "符合", "老年人居住建筑设计标准", []⟩
theorem rule_b18b5a4a8898_51 (e : Evidence) :
    review check_b18b5a4a8898_51 e = .unmet ↔ gap check_b18b5a4a8898_51 e :=
  gap_iff check_b18b5a4a8898_51 e
example : tests check_b18b5a4a8898_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十二条（节选）　支持各类教育机构以及其他社会主体通过多种形式开展培训、提供课程，帮助老年人提高运用智能技术的能力。
政策表述与事项
-/
def check_b18b5a4a8898_52 : Rule := ⟨"", [.support], .none, "各类教育机构以及其他社会主体通过多种形式开展培训、提供课程，帮助老年人提高运用智能技术的能力"⟩
theorem rule_b18b5a4a8898_52 (e : Evidence) (cs : List Claim) :
    review check_b18b5a4a8898_52 e cs = .matchesText ↔ applies check_b18b5a4a8898_52 e cs :=
  matches_iff check_b18b5a4a8898_52 e cs
example : tests check_b18b5a4a8898_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十七条（节选）　绿化市容等部门应当加强公园绿地的建设和管理，
加强工作
-/
def check_b18b5a4a8898_57 : Rule := ⟨"绿化市容等部门", .strengthen, "公园绿地的建设和管理"⟩
theorem rule_b18b5a4a8898_57 (e : Evidence) :
    review check_b18b5a4a8898_57 e = .missing ↔ gap check_b18b5a4a8898_57 e :=
  gap_iff check_b18b5a4a8898_57 e
example : tests check_b18b5a4a8898_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十八条（节选）　违反本条例规定的行为，《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_b18b5a4a8898_58 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规", "已有处理规定的", "从其规定", none⟩
theorem rule_b18b5a4a8898_58 (e : Evidence) (action : String) :
    (review check_b18b5a4a8898_58 e = .refer check_b18b5a4a8898_58.referral ↔
      ready check_b18b5a4a8898_58 e ∧ e.provision check_b18b5a4a8898_58.sources check_b18b5a4a8898_58.criterion = .yes) ∧
    (review check_b18b5a4a8898_58 e = .applyLocal action ↔ ready check_b18b5a4a8898_58 e ∧
      e.provision check_b18b5a4a8898_58.sources check_b18b5a4a8898_58.criterion = .no ∧
      ∃ c, check_b18b5a4a8898_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b18b5a4a8898_58 e action
example : tests check_b18b5a4a8898_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b18b5a4a8898_59 : Rule := ⟨"b18b5a4a8898_59", .criminal, "构成犯罪的"⟩
theorem rule_b18b5a4a8898_59 (x : Evidence) :
    review check_b18b5a4a8898_59 x = .criminal ↔ supported check_b18b5a4a8898_59 x :=
  supported_iff check_b18b5a4a8898_59 x
example : tests check_b18b5a4a8898_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b18b5a4a8898_60 : Rule := ⟨"b18b5a4a8898_60", .criminal, "构成犯罪的"⟩
theorem rule_b18b5a4a8898_60 (x : Evidence) :
    review check_b18b5a4a8898_60 x = .criminal ↔ supported check_b18b5a4a8898_60 x :=
  supported_iff check_b18b5a4a8898_60 x
example : tests check_b18b5a4a8898_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《上海市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9b311581750
原文节选
第六十一条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b18b5a4a8898_61 := reached 20160501
theorem rule_b18b5a4a8898_61 (d : Nat) (h : check_b18b5a4a8898_61 d) (later : Nat) (le : d ≤ later) :
    check_b18b5a4a8898_61 later := reached_later h le
example : ¬ check_b18b5a4a8898_61 20160430 ∧ check_b18b5a4a8898_61 20160501 := by
  unfold check_b18b5a4a8898_61 reached
  decide

end LocalLaw.Supplement
