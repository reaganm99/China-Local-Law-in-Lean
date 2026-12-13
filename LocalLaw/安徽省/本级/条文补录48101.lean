import LocalLaw.ActionBasis
import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.CitedRequirements
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.CorrectionOrders
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.GovernmentLevels
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.OptionRoutes
import LocalLaw.PolicyMeasures
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.ScopedActs
import LocalLaw.SeparateClauses
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，根据《中华人民共和国人口与计划生育法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87e9c4387c73_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益"], (some "根据《中华人民共和国人口与计划生育法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_87e9c4387c73_1 (e : Evidence) :
    review check_87e9c4387c73_1 e = .allSupported ↔ aligned check_87e9c4387c73_1 e :=
  allSupported_iff check_87e9c4387c73_1 e
example : tests check_87e9c4387c73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二条（节选）　居住在本省行政区域内的公民和户籍在本省居住在省外的公民，以及本省行政区域内的法人和其他组织，均应当遵守本条例。
遵守执行核对
-/
def check_87e9c4387c73_2 : Rule := ⟨"居住在本省行政区域内的公民和户籍在本省居住在省外的公民，以及本省行政区域内的法人和其他组织，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_87e9c4387c73_2 (e : Evidence) :
    review check_87e9c4387c73_2 e = .unmet ↔ gap check_87e9c4387c73_2 e :=
  gap_iff check_87e9c4387c73_2 e
example : tests check_87e9c4387c73_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三条（节选）　实行计划生育是国家的基本国策。
地方行动与政策成效分开记录
-/
def check_87e9c4387c73_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是国家的基本国策"⟩
theorem rule_87e9c4387c73_3 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_3 e).1 = .recorded ↔
      check_87e9c4387c73_3.verbs ≠ [] ∧ e.scope check_87e9c4387c73_3.context = .yes ∧
      e.sameSubject check_87e9c4387c73_3.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_3.verbs, e.measure v check_87e9c4387c73_3.subject = .yes) ∧
    review check_87e9c4387c73_3 {e with outcome := f} = ((review check_87e9c4387c73_3 e).1, f check_87e9c4387c73_3.subject) :=
  ⟨recorded_iff check_87e9c4387c73_3 e, outcome_independent check_87e9c4387c73_3 e f⟩
example : tests check_87e9c4387c73_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四条（节选）　开展人口与计划生育工作，应当与增加妇女受教育和就业机会、增进妇女健康、维护妇女合法权益、提高妇女地位相结合。
结合关系核对
-/
def check_87e9c4387c73_4 : Rule := ⟨"开展人口与计划生育工作，", .relation, "与", "增加妇女受教育和就业机会、增进妇女健康、维护妇女合法权益、提高妇女地位", "相结合"⟩
theorem rule_87e9c4387c73_4 (e : Evidence) :
    review check_87e9c4387c73_4 e = .met ↔ fulfilled check_87e9c4387c73_4 e :=
  met_iff check_87e9c4387c73_4 e
example : tests check_87e9c4387c73_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_87e9c4387c73_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_87e9c4387c73_5 (x : Record) :
    assess check_87e9c4387c73_5 x = .missing ↔
      x.inScope check_87e9c4387c73_5.office check_87e9c4387c73_5.matter = .yes ∧
      allocation check_87e9c4387c73_5 x = .yes ∧ x.performed check_87e9c4387c73_5.office check_87e9c4387c73_5.matter = .no :=
  missing_iff _ _
example : tests check_87e9c4387c73_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十条（节选）　县级以上人民政府卫生健康主管部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_87e9c4387c73_10 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_87e9c4387c73_10 (x : Record) :
    assess check_87e9c4387c73_10 x = .missing ↔
      x.inScope check_87e9c4387c73_10.office check_87e9c4387c73_10.matter = .yes ∧
      allocation check_87e9c4387c73_10 x = .yes ∧ x.performed check_87e9c4387c73_10.office check_87e9c4387c73_10.matter = .no :=
  missing_iff _ _
example : tests check_87e9c4387c73_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第六条（节选）　人口与计划生育工作实行行政首长负责制和目标管理责任制。
制度实行的事项与前提
-/
def check_87e9c4387c73_6 : Rule :=
  ⟨"人口与计划生育工作", ["实行"], "行政首长负责制和目标管理责任制"⟩
theorem rule_87e9c4387c73_6 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_6 e).1 = .recorded ↔
      check_87e9c4387c73_6.verbs ≠ [] ∧ e.scope check_87e9c4387c73_6.context = .yes ∧
      e.sameSubject check_87e9c4387c73_6.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_6.verbs, e.measure v check_87e9c4387c73_6.subject = .yes) ∧
    review check_87e9c4387c73_6 {e with outcome := f} = ((review check_87e9c4387c73_6 e).1, f check_87e9c4387c73_6.subject) :=
  ⟨recorded_iff check_87e9c4387c73_6 e, outcome_independent check_87e9c4387c73_6 e f⟩
example : tests check_87e9c4387c73_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第七条（节选）　各级人民政府及其工作人员在推行计划生育工作中应当严格依法行政、文明执法，不得侵犯公民的合法权益。
同案履行及禁止核对
-/
def check_87e9c4387c73_7 : Rule :=
  ⟨"各级人民政府及其工作人员在推行计划生育工作中应当", "严格依法行政、文明执法", "不得", "侵犯公民的合法权益", .mustNot⟩
theorem rule_87e9c4387c73_7 (e : Evidence) :
    review check_87e9c4387c73_7 e = .met ↔ complete check_87e9c4387c73_7 e :=
  met_iff check_87e9c4387c73_7 e
example : tests check_87e9c4387c73_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第八条（节选）　对在人口与计划生育工作中作出显著成绩的组织和个人，应当给予奖励。
应为事项正反记录核对
-/
def check_87e9c4387c73_8 : Rule :=
  ⟨"对在人口与计划生育工作中作出显著成绩的组织和个人，", .duty, "给予奖励"⟩
theorem rule_87e9c4387c73_8 (e : Evidence) :
    (review check_87e9c4387c73_8 e = present check_87e9c4387c73_8.mode ↔ eligible check_87e9c4387c73_8 e ∧
      e.confirms check_87e9c4387c73_8.conduct = .yes ∧ e.refutes check_87e9c4387c73_8.conduct = .no) ∧
    (review check_87e9c4387c73_8 e = absent check_87e9c4387c73_8.mode ↔ eligible check_87e9c4387c73_8 e ∧
      e.confirms check_87e9c4387c73_8.conduct = .no ∧ e.refutes check_87e9c4387c73_8.conduct = .yes) ∧
    (review check_87e9c4387c73_8 e = .conflict ↔ eligible check_87e9c4387c73_8 e ∧
      e.confirms check_87e9c4387c73_8.conduct = .yes ∧ e.refutes check_87e9c4387c73_8.conduct = .yes) :=
  outcomes check_87e9c4387c73_8 e
example : tests check_87e9c4387c73_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第九条（节选）　县级以上人民政府根据国家人口发展规划和上一级人民政府人口发展规划，结合本地实际情况编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划。
明示公共机构与工作事项核对
-/
def check_87e9c4387c73_9 : Rule :=
  ⟨"县级以上人民政府", "根据国家人口发展规划和上一级人民政府人口发展规划，结合本地实际情况编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划", .responsible⟩
theorem rule_87e9c4387c73_9 (e : Evidence) :
    review check_87e9c4387c73_9 e = finding check_87e9c4387c73_9.role true ↔ e.sameCase = true ∧
    e.identity check_87e9c4387c73_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87e9c4387c73_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87e9c4387c73_9.office check_87e9c4387c73_9.remit = .yes :=
  seen_iff check_87e9c4387c73_9 e
example : tests check_87e9c4387c73_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十一条（节选）　城乡社区组织应当将人口与计划生育工作纳入社区管理服务体系。
纳入或列入事项
-/
def check_87e9c4387c73_11 : Rule := ⟨.includeIn "社区管理服务体系", "城乡社区组织", "人口与计划生育工作"⟩
theorem rule_87e9c4387c73_11 (e : Evidence) :
    review check_87e9c4387c73_11 e = .missing ↔ gap check_87e9c4387c73_11 e :=
  gap_iff check_87e9c4387c73_11 e
example : tests check_87e9c4387c73_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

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

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十二条（节选）　村民委员会、居民委员会应当依法做好计划生育工作，协助政府有关部门开展人口与计划生育服务。
村居委员会职责
-/
def check_87e9c4387c73_12 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法做好计划生育工作，协助政府有关部门开展人口与计划生育服务", false⟩
theorem rule_87e9c4387c73_12 (xs : List Entry) :
    review check_87e9c4387c73_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_12 x :=
  witness _ _
example : tests check_87e9c4387c73_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十三条（节选）　机关、社会团体、企业事业组织应当做好本单位的计划生育工作。机关、社会团体、企业事业组织应当确定计划生育管理机构、配备专（兼）职工作人员，具体承担本单位的计划生育工作。
两项义务分句核对
-/
def check_87e9c4387c73_13 : Rule :=
  ⟨⟨"机关、社会团体、企业事业组织", .must, "做好本单位的计划生育工作"⟩, ⟨"机关、社会团体、企业事业组织", .must, "确定计划生育管理机构、配备专（兼）职工作人员，具体承担本单位的计划生育工作"⟩⟩
theorem rule_87e9c4387c73_13 (e : Evidence) :
    review check_87e9c4387c73_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_87e9c4387c73_13.first = .yes ∧ e.happened true check_87e9c4387c73_13.first = desired .must) ∧
      (e.applies false check_87e9c4387c73_13.second = .yes ∧ e.happened false check_87e9c4387c73_13.second = desired .must) :=
  both_iff check_87e9c4387c73_13 e
example : tests check_87e9c4387c73_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十四条（节选）　计划生育协会应当加强基层能力建设，做好宣传教育、生殖健康咨询服务、优生优育指导、计划生育家庭帮扶、权益维护、家庭健康促进等工作。
并列两项任务
-/
def check_87e9c4387c73_14 : Rule := ⟨"计划生育协会", "加强基层能力建设", "做好宣传教育、生殖健康咨询服务、优生优育指导、计划生育家庭帮扶、权益维护、家庭健康促进等工作", []⟩
theorem rule_87e9c4387c73_14 (x : Record) :
    review check_87e9c4387c73_14 x = .missing ↔ gap check_87e9c4387c73_14 x :=
  missing_iff check_87e9c4387c73_14 x
example : tests check_87e9c4387c73_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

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

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十五条（节选）　各级人民政府应当将人口与计划生育经费纳入财政预算，并逐步提高经费投入的总体水平。
并列义务
-/
def check_87e9c4387c73_15 : Clause := .both "各级人民政府" "将人口与计划生育经费纳入财政预算" "逐步提高经费投入的总体水平"
theorem rule_87e9c4387c73_15 (f : Key → Fact) :
    evaluate check_87e9c4387c73_15 f = .opposed ↔ Opposed check_87e9c4387c73_15 f :=
  opposed_iff _ _
example : probes check_87e9c4387c73_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十六条（节选）　学校应当开展有关人口与计划生育的国情教育，
开展活动
-/
def check_87e9c4387c73_16 : Rule := ⟨"学校", .conduct, "有关人口与计划生育的国情教育"⟩
theorem rule_87e9c4387c73_16 (e : Evidence) :
    review check_87e9c4387c73_16 e = .missing ↔ gap check_87e9c4387c73_16 e :=
  gap_iff check_87e9c4387c73_16 e
example : tests check_87e9c4387c73_16 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十七条（节选）　公民有生育的权利，也有依法实行计划生育的义务，夫妻双方在生育、养育、教育子女中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_87e9c4387c73_17 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务，夫妻双方在生育、养育、教育子女中负有共同的责任"⟩
theorem rule_87e9c4387c73_17 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_17 e).1 = .recorded ↔
      check_87e9c4387c73_17.verbs ≠ [] ∧ e.scope check_87e9c4387c73_17.context = .yes ∧
      e.sameSubject check_87e9c4387c73_17.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_17.verbs, e.measure v check_87e9c4387c73_17.subject = .yes) ∧
    review check_87e9c4387c73_17 {e with outcome := f} = ((review check_87e9c4387c73_17 e).1, f check_87e9c4387c73_17.subject) :=
  ⟨recorded_iff check_87e9c4387c73_17 e, outcome_independent check_87e9c4387c73_17 e f⟩
example : tests check_87e9c4387c73_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十八条（节选）　一对夫妻可以生育三个子女。
可选行为记录
-/
def check_87e9c4387c73_18 : Rule :=
  ⟨"一对夫妻", "生育三个子女", .ordinary⟩
theorem rule_87e9c4387c73_18 (e : Evidence) :
    (review check_87e9c4387c73_18 e = success check_87e9c4387c73_18.mode ↔
      e.scope check_87e9c4387c73_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_87e9c4387c73_18 e = .yes ∧ e.actionRecord check_87e9c4387c73_18.action = .yes) ∧
    (review check_87e9c4387c73_18 e = .unused ↔
      e.scope check_87e9c4387c73_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_87e9c4387c73_18 e, unused_iff check_87e9c4387c73_18 e⟩
example : tests check_87e9c4387c73_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第十九条（节选）　县级以上人民政府卫生健康、公安、医疗保障、人力资源和社会保障、数据资源等有关部门在各自职责范围内，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项的联合办理。
职责分工事项
-/
def check_87e9c4387c73_19 : Rule := ⟨.allocated, "县级以上人民政府卫生健康、公安、医疗保障、人力资源和社会保障、数据资源等有关部门", "推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项的联合办理"⟩
theorem rule_87e9c4387c73_19 (x : Record) :
    assess check_87e9c4387c73_19 x = .missing ↔
      x.inScope check_87e9c4387c73_19.office check_87e9c4387c73_19.matter = .yes ∧
      allocation check_87e9c4387c73_19 x = .yes ∧ x.performed check_87e9c4387c73_19.office check_87e9c4387c73_19.matter = .no :=
  missing_iff _ _
example : tests check_87e9c4387c73_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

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

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十条（节选）　各级人民政府应当采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平。
各级职责
-/
def check_87e9c4387c73_20 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平", false⟩
theorem rule_87e9c4387c73_20 (xs : List Entry) :
    review check_87e9c4387c73_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_20 x :=
  witness _ _
example : tests check_87e9c4387c73_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十三条（节选）　各级人民政府应当为因生育影响就业的妇女提供就业服务，保障妇女就业合法权益。
各级职责
-/
def check_87e9c4387c73_33 : Rule := ⟨.localLevels, "各级人民政府", "为因生育影响就业的妇女提供就业服务，保障妇女就业合法权益", false⟩
theorem rule_87e9c4387c73_33 (xs : List Entry) :
    review check_87e9c4387c73_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_33 x :=
  witness _ _
example : tests check_87e9c4387c73_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十一条（节选）　县级以上人民政府应当健全妇幼保健体系，推进各级妇幼保健机构标准化建设和规范化管理，加强人才队伍建设，提高技术服务水平，保障妇女和儿童健康。
县级以上职责
-/
def check_87e9c4387c73_21 : Rule := ⟨.countyUp, "县级以上人民政府", "健全妇幼保健体系，推进各级妇幼保健机构标准化建设和规范化管理，加强人才队伍建设，提高技术服务水平，保障妇女和儿童健康", false⟩
theorem rule_87e9c4387c73_21 (xs : List Entry) :
    review check_87e9c4387c73_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_21 x :=
  witness _ _
example : tests check_87e9c4387c73_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十六条（节选）　县级以上人民政府应当将婴幼儿照护服务纳入经济社会发展规划，通过完善土地、住房、财政、金融、人才等支持政策，引导社会力量参与。
县级以上职责
-/
def check_87e9c4387c73_26 : Rule := ⟨.countyUp, "县级以上人民政府", "将婴幼儿照护服务纳入经济社会发展规划，通过完善土地、住房、财政、金融、人才等支持政策，引导社会力量参与", false⟩
theorem rule_87e9c4387c73_26 (xs : List Entry) :
    review check_87e9c4387c73_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_26 x :=
  witness _ _
example : tests check_87e9c4387c73_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十九条（节选）　县级以上人民政府卫生健康主管部门应当建立托育机构负责人和保育人员岗位培训制度，组织开展培训。
县级以上职责
-/
def check_87e9c4387c73_29 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "建立托育机构负责人和保育人员岗位培训制度，组织开展培训", false⟩
theorem rule_87e9c4387c73_29 (xs : List Entry) :
    review check_87e9c4387c73_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_29 x :=
  witness _ _
example : tests check_87e9c4387c73_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十九条（节选）　县级以上人民政府应当按照规定将计划生育特殊家庭相关扶助资金纳入财政预算。
县级以上职责
-/
def check_87e9c4387c73_39 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定将计划生育特殊家庭相关扶助资金纳入财政预算", false⟩
theorem rule_87e9c4387c73_39 (xs : List Entry) :
    review check_87e9c4387c73_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87e9c4387c73_39 x :=
  witness _ _
example : tests check_87e9c4387c73_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十二条（节选）　依法实施婚前孕前保健、孕产期保健制度，防止或者减少出生缺陷，提高出生婴儿健康水平。
地方治理明确措施的记录
-/
def check_87e9c4387c73_22 : Rule :=
  ⟨"依法", ["实施"], "婚前孕前保健、孕产期保健制度"⟩
theorem rule_87e9c4387c73_22 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_22 e).1 = .recorded ↔
      check_87e9c4387c73_22.verbs ≠ [] ∧ e.scope check_87e9c4387c73_22.context = .yes ∧
      e.sameSubject check_87e9c4387c73_22.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_22.verbs, e.measure v check_87e9c4387c73_22.subject = .yes) ∧
    review check_87e9c4387c73_22 {e with outcome := f} = ((review check_87e9c4387c73_22 e).1, f check_87e9c4387c73_22.subject) :=
  ⟨recorded_iff check_87e9c4387c73_22 e, outcome_independent check_87e9c4387c73_22 e f⟩
example : tests check_87e9c4387c73_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十四条（节选）　依法实施人类辅助生殖技术，建设供需平衡、布局合理的人类辅助生殖技术服务体系，加强人类辅助生殖技术服务监管，规范不孕不育诊治服务。
地方治理明确措施的记录
-/
def check_87e9c4387c73_24 : Rule :=
  ⟨"依法", ["实施"], "人类辅助生殖技术"⟩
theorem rule_87e9c4387c73_24 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_24 e).1 = .recorded ↔
      check_87e9c4387c73_24.verbs ≠ [] ∧ e.scope check_87e9c4387c73_24.context = .yes ∧
      e.sameSubject check_87e9c4387c73_24.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_24.verbs, e.measure v check_87e9c4387c73_24.subject = .yes) ∧
    review check_87e9c4387c73_24 {e with outcome := f} = ((review check_87e9c4387c73_24 e).1, f check_87e9c4387c73_24.subject) :=
  ⟨recorded_iff check_87e9c4387c73_24 e, outcome_independent check_87e9c4387c73_24 e f⟩
example : tests check_87e9c4387c73_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十三条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87e9c4387c73_23 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_87e9c4387c73_23 (e : Evidence) :
    review check_87e9c4387c73_23 e = outcome check_87e9c4387c73_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_87e9c4387c73_23.context = .yes ∧ e.party check_87e9c4387c73_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87e9c4387c73_23.action = .yes ∧ qualification check_87e9c4387c73_23 e = .yes :=
  review_iff check_87e9c4387c73_23 e
example : tests check_87e9c4387c73_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十五条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_87e9c4387c73_25 : List String := ["符合国家有关规定"]
def meets_87e9c4387c73_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_87e9c4387c73_25.all fun key => reviews "执行" key == some true)
theorem rule_87e9c4387c73_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_87e9c4387c73_25 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_87e9c4387c73_25, r "执行" k = some true := by
  simp [meets_87e9c4387c73_25, List.all_eq_true, and_assoc]
example : meets_87e9c4387c73_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_87e9c4387c73_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_87e9c4387c73_25 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_87e9c4387c73_25 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_87e9c4387c73_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十七条（节选）　支持有条件的机关、企业事业单位、社区提供托育服务。
支持事项
-/
def check_87e9c4387c73_27 : Rule := ⟨.support, "", some "有条件的", "机关、企业事业单位、社区提供托育服务"⟩
theorem rule_87e9c4387c73_27 (e : Evidence) (c : Claim) :
    review check_87e9c4387c73_27 e c = .matchesText ↔ applies check_87e9c4387c73_27 e c :=
  matches_iff check_87e9c4387c73_27 e c
example : tests check_87e9c4387c73_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第二十八条（节选）　县级以上人民政府应当对新建和正在建设的居住小区，按照每千人口不少于十个托位规划、建设托育服务设施及配套安全设施；
层级履行核对
-/
def check_87e9c4387c73_28 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "对新建和正在建设的居住小区，按照每千人口不少于十个托位规划、建设托育服务设施及配套安全设施"⟩
theorem rule_87e9c4387c73_28 (e : Evidence) :
    review check_87e9c4387c73_28 e = .differentLevel ↔
    (e check_87e9c4387c73_28).area = .yes ∧ ∃ k, (e check_87e9c4387c73_28).category = some k ∧
      k ∉ check_87e9c4387c73_28.named := other_level_iff check_87e9c4387c73_28 e
example : tests check_87e9c4387c73_28 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十条（节选）　各级人民政府采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
工作措施与目标分列核对
-/
def check_87e9c4387c73_30 : Rule :=
  ⟨"各级人民政府", ["采取"], "财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担"⟩
theorem rule_87e9c4387c73_30 (e : Evidence) (f : String → Fact) :
    ((review check_87e9c4387c73_30 e).1 = .recorded ↔
      check_87e9c4387c73_30.verbs ≠ [] ∧ e.scope check_87e9c4387c73_30.context = .yes ∧
      e.sameSubject check_87e9c4387c73_30.subject = .yes ∧
      ∀ v ∈ check_87e9c4387c73_30.verbs, e.measure v check_87e9c4387c73_30.subject = .yes) ∧
    review check_87e9c4387c73_30 {e with outcome := f} = ((review check_87e9c4387c73_30 e).1, f check_87e9c4387c73_30.subject) :=
  ⟨recorded_iff check_87e9c4387c73_30 e, outcome_independent check_87e9c4387c73_30 e f⟩
example : tests check_87e9c4387c73_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十一条（节选）　符合法律规定
明示规范层次和符合性
-/
def referenceCondition_87e9c4387c73_31 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "法律规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_87e9c4387c73_31 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "法律规定" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_87e9c4387c73_31 w i b r = some true := by simp [referenceCondition_87e9c4387c73_31, h, hr]
example : referenceCondition_87e9c4387c73_31 1 2 (fun i k => if i == 2 && k == "法律规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_87e9c4387c73_31 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_87e9c4387c73_31 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_87e9c4387c73_31 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十四条（节选）　县级以上人民政府根据实际情况，对家庭困难的婴幼儿入托、入园给予一定补助。
实际情况和需要核对
-/
def check_87e9c4387c73_34 : Rule :=
  ⟨"县级以上人民政府", .record, .circumstance, "根据实际情况", "对家庭困难的婴幼儿入托、入园给予一定补助"⟩
theorem rule_87e9c4387c73_34 (e : Evidence) :
    review check_87e9c4387c73_34 e = .matched ↔ confirmed check_87e9c4387c73_34 e :=
  matched_iff check_87e9c4387c73_34 e
example : tests check_87e9c4387c73_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十五条（节选）　对提供托幼服务的企业，按照规定给予资金和政策支持。
明列依据与办理记录核对
-/
def check_87e9c4387c73_35 : Rule :=
  ⟨"对提供托幼服务的企业，", .record, .rule, "按照规定", "给予资金和政策支持"⟩
theorem rule_87e9c4387c73_35 (e : Evidence) :
    review check_87e9c4387c73_35 e = .matched ↔ confirmed check_87e9c4387c73_35 e :=
  matched_iff check_87e9c4387c73_35 e
example : tests check_87e9c4387c73_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十六条（节选）　在国家提倡一对夫妻生育一个子女期间，无子女的夫妻依法收养一个子女，领取独生子女父母光荣证的，按照前款规定执行。
按明文援引核对办理
-/
def check_87e9c4387c73_36 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，无子女的夫妻依法收养一个子女，领取独生子女父母光荣证的，", "按照", "前款规定", "执行", .direct⟩
theorem rule_87e9c4387c73_36 (e : Evidence) :
    review check_87e9c4387c73_36 e = success check_87e9c4387c73_36.mode ↔
    e.scope check_87e9c4387c73_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_87e9c4387c73_36.authority = .yes ∧ e.version check_87e9c4387c73_36.authority = .yes ∧
    route check_87e9c4387c73_36 e = .yes ∧ e.performed check_87e9c4387c73_36.act = .yes ∧
    e.conformity check_87e9c4387c73_36.authority check_87e9c4387c73_36.act = .yes :=
  success_iff check_87e9c4387c73_36 e
example : tests check_87e9c4387c73_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十七条（节选）　农村领取独生子女父母光荣证的家庭，除享受本条例第三十六条规定的奖励和优待外，还享受下列优待：（一）列为家庭经济发展的重点扶持对象，在资金、技术、培训、信息、劳务输出等方面予以支持、优惠；（二）组织劳务输出时优先照顾；（三）对困难家庭，在涉农贷款、以工代赈和社会救济等方面给予优先照顾；（四）参加城乡居民基本医疗保险制度时，政府给予补贴；（五）当地人民政府规定的其他优待。
清单权利适用
-/
def check_87e9c4387c73_37 : Rule := ⟨.right, "农村领取独生子女父母光荣证的家庭，除享受本条例第三十六条规定的奖励和优待外，还享受下列优待：", ["列为家庭经济发展的重点扶持对象，在资金、技术、培训、信息、劳务输出等方面予以支持、优惠", "组织劳务输出时优先照顾", "对困难家庭，在涉农贷款、以工代赈和社会救济等方面给予优先照顾", "参加城乡居民基本医疗保险制度时，政府给予补贴", "当地人民政府规定的其他优待"]⟩
theorem rule_87e9c4387c73_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_87e9c4387c73_37.items[k]? = some s) (a : eligible e s) :
    review check_87e9c4387c73_37 e (k+1) = resolve .right (e.acted s) :=
  applicable check_87e9c4387c73_37 e k s h a
example : tests check_87e9c4387c73_37 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第三十八条（节选）　对国家提倡一对夫妻生育一个子女期间，只有一个子女或者两个女孩的农村计划生育家庭，按照国家和省有关规定发给奖励扶助金。
两类引用要求核对
-/
def check_87e9c4387c73_38 : Rule :=
  ⟨"对国家提倡一对夫妻生育一个子女期间，只有一个子女或者两个女孩的农村计划生育家庭，", "按照国家和省有关规定", .national, (some .provincial), "发给奖励扶助金"⟩
theorem rule_87e9c4387c73_38 (e : Evidence) :
    review check_87e9c4387c73_38 e = .conforms ↔ aligned check_87e9c4387c73_38 e :=
  aligned_iff check_87e9c4387c73_38 e
example : tests check_87e9c4387c73_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四十条（节选）　农民、无用工单位的城市居民因此导致生活困难的，或者治疗后仍不能正常从事劳动的，由当地人民政府给予补助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_87e9c4387c73_40 : Rule :=
  ⟨"农民、无用工单位的城市居民因此导致生活困难的，或者治疗后仍不能正常从事劳动的", "由当地人民政府给予补助", .assignment⟩
theorem rule_87e9c4387c73_40 (e : Evidence) :
    applyRule check_87e9c4387c73_40 e = result check_87e9c4387c73_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87e9c4387c73_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87e9c4387c73_40.response = .yes :=
  triggered_iff check_87e9c4387c73_40 e
example : tests check_87e9c4387c73_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四十一条（节选）　一次性补助标准，由户籍所在地设区的市、县级人民政府确定。
决定审批主体
-/
def check_87e9c4387c73_41 : Rule := ⟨"一次性补助标准，", "户籍所在地设区的市、县级人民政府", .decide, "确定", false, false⟩
theorem rule_87e9c4387c73_41 (e : Evidence) :
    review check_87e9c4387c73_41 e = .missing ↔ gap check_87e9c4387c73_41 e :=
  gap_iff check_87e9c4387c73_41 e
example : tests check_87e9c4387c73_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四十二条（节选）　国家机关工作人员在计划生育工作中，有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得：（一）侵犯公民人身权、财产权和其他合法权益的；（二）滥用职权、玩忽职守、徇私舞弊的；（三）索取、收受贿赂的；（四）截留、克扣、挪用、贪污计划生育经费的；（五）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的。
列举行为择一核对
-/
def check_87e9c4387c73_42 : Rule := ⟨"国家机关工作人员在计划生育工作中，有", "下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得",
    "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的", ["索取、收受贿赂的", "截留、克扣、挪用、贪污计划生育经费的", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的"], none⟩
theorem rule_87e9c4387c73_42 (e : Evidence) :
    review check_87e9c4387c73_42 e = .triggered ↔ hit check_87e9c4387c73_42 e :=
  hit_iff check_87e9c4387c73_42 e
example : tests check_87e9c4387c73_42 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文
第四十三条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_87e9c4387c73_43 := inBand 500000 5000000
theorem rule_87e9c4387c73_43 (fen : Nat) :
    check_87e9c4387c73_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_87e9c4387c73_43 499999, check_87e9c4387c73_43 500000, check_87e9c4387c73_43 5000000, check_87e9c4387c73_43 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四十四条（节选）　违反本条例规定，不履行协助计划生育管理义务的，由有关人民政府责令改正，
责令改正事项核对
-/
def check_87e9c4387c73_44 : Rule :=
  ⟨"违反本条例规定，不履行协助计划生育管理义务的", "有关人民政府", "改正", .unspecified⟩
theorem rule_87e9c4387c73_44 (e : Evidence) :
    review check_87e9c4387c73_44 e = .matched ↔ confirmed check_87e9c4387c73_44 e :=
  matched_iff check_87e9c4387c73_44 e
example : tests check_87e9c4387c73_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《安徽省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc610f0840730
原文节选
第四十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87e9c4387c73_45 := reached 20220101
theorem rule_87e9c4387c73_45 (d : Nat) (h : check_87e9c4387c73_45 d) (later : Nat) (le : d ≤ later) :
    check_87e9c4387c73_45 later := reached_later h le
example : ¬ check_87e9c4387c73_45 20211231 ∧ check_87e9c4387c73_45 20220101 := by
  unfold check_87e9c4387c73_45 reached
  decide

end LocalLaw.Supplement
