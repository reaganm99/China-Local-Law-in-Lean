import LocalLaw.Activities
import LocalLaw.ApplicationRoutes
import LocalLaw.BasisActions
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Directions
import LocalLaw.EnumeratedTests
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.PolicyTerms
import LocalLaw.Reach
import LocalLaw.ScopedActs
import LocalLaw.TwinClauses

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第一条（节选）　根据《中华人民共和国人口与计划生育法》和其他有关法律法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b346852454ab_1 : Rule :=
  ⟨"根据《中华人民共和国人口与计划生育法》和其他有关法律法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b346852454ab_1 (e : Evidence) :
    review check_b346852454ab_1 e = .recorded ↔ e.scope check_b346852454ab_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b346852454ab_1 e = .yes ∧ e.record check_b346852454ab_1.action = .yes ∧
      e.follows check_b346852454ab_1.basis check_b346852454ab_1.action = .yes :=
  recorded_iff check_b346852454ab_1 e
example : tests check_b346852454ab_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二条（节选）　本条例适用于户籍或者居住地在本省行政区域内的公民以及本省行政区域内的法人和其他组织。
直接适用与事项核对
-/
def check_b346852454ab_2 : Rule :=
  ⟨none, "户籍或者居住地在本省行政区域内的公民以及本省行政区域内的法人和其他组织", .direct, "本条例", false⟩
theorem rule_b346852454ab_2 (e : Evidence) :
    review check_b346852454ab_2 e = expected check_b346852454ab_2 ↔ applies check_b346852454ab_2 e :=
  conclusion_iff check_b346852454ab_2 e
example : tests check_b346852454ab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三条（节选）　实行计划生育是我国的基本国策。
地方行动与政策成效分开记录
-/
def check_b346852454ab_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是我国的基本国策"⟩
theorem rule_b346852454ab_3 (e : Evidence) (f : String → Fact) :
    ((review check_b346852454ab_3 e).1 = .recorded ↔
      check_b346852454ab_3.verbs ≠ [] ∧ e.scope check_b346852454ab_3.context = .yes ∧
      e.sameSubject check_b346852454ab_3.subject = .yes ∧
      ∀ v ∈ check_b346852454ab_3.verbs, e.measure v check_b346852454ab_3.subject = .yes) ∧
    review check_b346852454ab_3 {e with outcome := f} = ((review check_b346852454ab_3 e).1, f check_b346852454ab_3.subject) :=
  ⟨recorded_iff check_b346852454ab_3 e, outcome_independent check_b346852454ab_3 e f⟩
example : tests check_b346852454ab_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第四条（节选）　各级人民政府领导本行政区域内的人口与计划生育工作，坚持和完善目标管理责任制，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。
指定主体实际经办的核对
-/
def check_b346852454ab_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口与计划生育工作，坚持和完善目标管理责任制，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展", .routine⟩
theorem rule_b346852454ab_4 (e : Evidence) :
    completed check_b346852454ab_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b346852454ab_4.scope = .yes ∧
    e.identity check_b346852454ab_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b346852454ab_4.office check_b346852454ab_4.task = .yes ∧
    e.recorded check_b346852454ab_4.office check_b346852454ab_4.task = .yes ∧ routeCheck check_b346852454ab_4.route e = .yes :=
  completed_iff check_b346852454ab_4 e
example : tests check_b346852454ab_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十四条（节选）　各级人民政府及有关部门对农村实行计划生育的家庭在开展小额贷款、项目开发、科技扶持、以工代赈、帮扶助教和社会救济等方面给予优待。
指定主体实际经办的核对
-/
def check_b346852454ab_24 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "对农村实行计划生育的家庭在开展小额贷款、项目开发、科技扶持、以工代赈、帮扶助教和社会救济等方面给予优待", .routine⟩
theorem rule_b346852454ab_24 (e : Evidence) :
    completed check_b346852454ab_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_b346852454ab_24.scope = .yes ∧
    e.identity check_b346852454ab_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b346852454ab_24.office check_b346852454ab_24.task = .yes ∧
    e.recorded check_b346852454ab_24.office check_b346852454ab_24.task = .yes ∧ routeCheck check_b346852454ab_24.route e = .yes :=
  completed_iff check_b346852454ab_24 e
example : tests check_b346852454ab_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十五条（节选）　没有工作单位的，由户籍所在地乡（镇）人民政府或者街道办事处给予适当照顾。
指定主体实际经办的核对
-/
def check_b346852454ab_25 : Rule :=
  ⟨"没有工作单位的，由", "户籍所在地乡（镇）人民政府或者街道办事处", "给予适当照顾", .routine⟩
theorem rule_b346852454ab_25 (e : Evidence) :
    completed check_b346852454ab_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_b346852454ab_25.scope = .yes ∧
    e.identity check_b346852454ab_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b346852454ab_25.office check_b346852454ab_25.task = .yes ∧
    e.recorded check_b346852454ab_25.office check_b346852454ab_25.task = .yes ∧ routeCheck check_b346852454ab_25.route e = .yes :=
  completed_iff check_b346852454ab_25 e
example : tests check_b346852454ab_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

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

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自的职责，做好有关的人口与计划生育工作。
县级以上职责
-/
def check_b346852454ab_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自的职责，做好有关的人口与计划生育工作", false⟩
theorem rule_b346852454ab_5 (xs : List Entry) :
    review check_b346852454ab_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_5 x :=
  witness _ _
example : tests check_b346852454ab_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三十二条（节选）　县级以上人民政府卫生健康主管部门应当做好计划生育药具的组织供应、发放和管理工作，协同市场监管、发展改革等部门对计划生育药具的经营活动进行监督检查。
县级以上职责
-/
def check_b346852454ab_32 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "做好计划生育药具的组织供应、发放和管理工作，协同市场监管、发展改革等部门对计划生育药具的经营活动进行监督检查", false⟩
theorem rule_b346852454ab_32 (xs : List Entry) :
    review check_b346852454ab_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_32 x :=
  witness _ _
example : tests check_b346852454ab_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_b346852454ab_6 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_b346852454ab_6 (x : Record) :
    assess check_b346852454ab_6 x = .missing ↔
      x.inScope check_b346852454ab_6.office check_b346852454ab_6.matter = .yes ∧
      allocation check_b346852454ab_6 x = .yes ∧ x.performed check_b346852454ab_6.office check_b346852454ab_6.matter = .no :=
  missing_iff _ _
example : tests check_b346852454ab_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处负责本辖区内的人口与计划生育工作，落实人口与计划生育实施方案。
机构身份与职责记录
-/
def check_b346852454ab_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "本辖区内的人口与计划生育工作，落实人口与计划生育实施方案", .responsible⟩
theorem rule_b346852454ab_7 (e : Evidence) :
    review check_b346852454ab_7 e = finding check_b346852454ab_7.role true ↔ e.sameCase = true ∧
    e.identity check_b346852454ab_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b346852454ab_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b346852454ab_7.office check_b346852454ab_7.remit = .yes :=
  seen_iff check_b346852454ab_7 e
example : tests check_b346852454ab_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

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

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第八条（节选）　村（居）民委员会应当依法做好人口与计划生育工作，将人口与计划生育工作纳入村（居）民自治的内容，并确定人员具体管理。
村居委员会职责
-/
def check_b346852454ab_8 : Rule := ⟨.committees, "村（居）民委员会", "依法做好人口与计划生育工作，将人口与计划生育工作纳入村（居）民自治的内容，并确定人员具体管理", false⟩
theorem rule_b346852454ab_8 (xs : List Entry) :
    review check_b346852454ab_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_8 x :=
  witness _ _
example : tests check_b346852454ab_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第九条（节选）　县级以上人民政府卫生健康、发展改革、财政、教育、公安、民政、人力资源社会保障、医疗保障、统计等部门应当按照各自职责提供人口数据，实行人口信息资源共享。
明示主体的整句履行义务
-/
def check_b346852454ab_9 : Rule :=
  ⟨"县级以上人民政府卫生健康、发展改革、财政、教育、公安、民政、人力资源社会保障、医疗保障、统计等部门", "县级以上人民政府卫生健康、发展改革、财政、教育、公安、民政、人力资源社会保障、医疗保障、统计等部门", "", "按照各自职责提供人口数据，实行人口信息资源共享", .duty⟩
theorem rule_b346852454ab_9 (e : Evidence) :
    review check_b346852454ab_9 e = outcome check_b346852454ab_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b346852454ab_9.context = .yes ∧ e.party check_b346852454ab_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b346852454ab_9.action = .yes ∧ qualification check_b346852454ab_9 e = .yes :=
  review_iff check_b346852454ab_9 e
example : tests check_b346852454ab_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十条（节选）　卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育。
组织开展活动
-/
def check_b346852454ab_10 : Rule := ⟨"卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_b346852454ab_10 (e : Evidence) :
    review check_b346852454ab_10 e = .missing ↔ gap check_b346852454ab_10 e :=
  gap_iff check_b346852454ab_10 e
example : tests check_b346852454ab_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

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

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十一条（节选）　各级人民政府应当将人口与计划生育经费列入财政预算。
各级职责
-/
def check_b346852454ab_11 : Rule := ⟨.localLevels, "各级人民政府", "将人口与计划生育经费列入财政预算", false⟩
theorem rule_b346852454ab_11 (xs : List Entry) :
    review check_b346852454ab_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_11 x :=
  witness _ _
example : tests check_b346852454ab_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十八条（节选）　各级人民政府应当采取措施，保障公民享有优生优育服务，提高公民的生殖健康水平。
各级职责
-/
def check_b346852454ab_28 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，保障公民享有优生优育服务，提高公民的生殖健康水平", false⟩
theorem rule_b346852454ab_28 (xs : List Entry) :
    review check_b346852454ab_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_28 x :=
  witness _ _
example : tests check_b346852454ab_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十二条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_b346852454ab_12 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_b346852454ab_12 (e : Evidence) (t : Term) :
    review check_b346852454ab_12 e t = .stated ↔
    e.applies check_b346852454ab_12 = .yes ∧ e.matchesTopic check_b346852454ab_12 = .yes ∧
    (t = check_b346852454ab_12.main ∨ check_b346852454ab_12.paired = some t) :=
  stated_iff check_b346852454ab_12 e t
example : tests check_b346852454ab_12 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十八条（节选）　鼓励金融机构开发和提供针对托育机构的金融产品和服务。
单项政策用词核对
-/
def check_b346852454ab_18 : Rule :=
  ⟨"", "金融机构开发和提供针对托育机构的金融产品和服务", .encourage, none⟩
theorem rule_b346852454ab_18 (e : Evidence) (t : Term) :
    review check_b346852454ab_18 e t = .stated ↔
    e.applies check_b346852454ab_18 = .yes ∧ e.matchesTopic check_b346852454ab_18 = .yes ∧
    (t = check_b346852454ab_18.main ∨ check_b346852454ab_18.paired = some t) :=
  stated_iff check_b346852454ab_18 e t
example : tests check_b346852454ab_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十三条（节选）　已生育三个子女的夫妻，有子女经鉴定为残疾且没有医学上认为不宜再生育情形的，可以再生育子女。
分句明示条件·完整前件与可选分支
-/
def check_b346852454ab_13 : Rule :=
  ⟨"已生育三个子女的夫妻，有子女经鉴定为残疾且没有医学上认为不宜再生育情形的", "可以再生育子女", .option⟩
theorem rule_b346852454ab_13 (e : Evidence) :
    applyRule check_b346852454ab_13 e = result check_b346852454ab_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b346852454ab_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b346852454ab_13.response = .yes :=
  triggered_iff check_b346852454ab_13 e
example : tests check_b346852454ab_13 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十四条（节选）　禁止歧视、虐待生育女婴的妇女和不育的妇女，禁止歧视、虐待、遗弃女婴和病残婴儿。
禁令和禁令分句分别核对
-/
def check_b346852454ab_14 : Rule :=
  ⟨⟨"", .ban, "歧视、虐待生育女婴的妇女和不育的妇女"⟩, ⟨"", .ban, "歧视、虐待、遗弃女婴和病残婴儿"⟩⟩
theorem rule_b346852454ab_14 (a b : Evidence) :
    verified check_b346852454ab_14.first a (review check_b346852454ab_14 a b).1 ∧
    verified check_b346852454ab_14.second b (review check_b346852454ab_14 a b).2 :=
  verified_pair check_b346852454ab_14 a b
example : tests check_b346852454ab_14 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十五条（节选）　卫生健康主管部门按照国家有关规定实行生育登记服务制度，做好相关服务工作。
明示公共机构与工作事项核对
-/
def check_b346852454ab_15 : Rule :=
  ⟨"卫生健康主管部门", "按照国家有关规定实行生育登记服务制度，做好相关服务工作", .responsible⟩
theorem rule_b346852454ab_15 (e : Evidence) :
    review check_b346852454ab_15 e = finding check_b346852454ab_15.role true ↔ e.sameCase = true ∧
    e.identity check_b346852454ab_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b346852454ab_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b346852454ab_15.office check_b346852454ab_15.remit = .yes :=
  seen_iff check_b346852454ab_15 e
example : tests check_b346852454ab_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十七条（节选）　鼓励县级以上人民政府对依法生育第二个及以上子女的家庭建立育儿补贴制度。
工作措施与目标分列核对
-/
def check_b346852454ab_17 : Rule :=
  ⟨"", ["鼓励"], "县级以上人民政府对依法生育第二个及以上子女的家庭建立育儿补贴制度"⟩
theorem rule_b346852454ab_17 (e : Evidence) (f : String → Fact) :
    ((review check_b346852454ab_17 e).1 = .recorded ↔
      check_b346852454ab_17.verbs ≠ [] ∧ e.scope check_b346852454ab_17.context = .yes ∧
      e.sameSubject check_b346852454ab_17.subject = .yes ∧
      ∀ v ∈ check_b346852454ab_17.verbs, e.measure v check_b346852454ab_17.subject = .yes) ∧
    review check_b346852454ab_17 {e with outcome := f} = ((review check_b346852454ab_17 e).1, f check_b346852454ab_17.subject) :=
  ⟨recorded_iff check_b346852454ab_17 e, outcome_independent check_b346852454ab_17 e f⟩
example : tests check_b346852454ab_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第十九条（节选）　鼓励机关、企事业单位、社会组织采取单独或联合方式为职工提供福利性的婴幼儿照护服务。
鼓励事项
-/
def check_b346852454ab_19 : Rule := ⟨.encourage, "", none, "机关、企事业单位、社会组织采取单独或联合方式为职工提供福利性的婴幼儿照护服务"⟩
theorem rule_b346852454ab_19 (e : Evidence) (c : Claim) :
    review check_b346852454ab_19 e c = .matchesText ↔ applies check_b346852454ab_19 e c :=
  matches_iff check_b346852454ab_19 e c
example : tests check_b346852454ab_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文
第二十条　在国家提倡一对夫妻生育一个子女期间，夫妻自愿终身只生育一个子女并持有《独生子女父母光荣证》的，继续享受下列优待：
（一）从领证之月起到子女十四周岁止，每月发给五至二十元的独生子女保健费。夫妻双方均有工作单位的，由双方工作单位各负担一半；一方有工作单位，另一方没有工作单位的，由有工作单位一方的工作单位支付；夫妻双方均无工作单位的由户籍所在地乡（镇）人民政府或者街道办事处支付，所需费用由计划生育扶助保障经费分担。
（二）农村集体经济组织分配集体经济收益、征地补偿费时，对独生子女家庭增加一人份额；在划分宅基地、扶持生产、介绍就业等方面，对独生子女家庭给予照顾。
（三）有关部门和单位根据实际情况，对独生子女就学、就医、就业以及就业培训等方面给予优待。
（四）各级人民政府和独生子女父母所在单位或者村（居）民委员会规定的其他奖励与优待。
独生子女父母年满六十周岁，因病住院治疗期间，其子女每年可累计享受十五天的独生子女父母护理假，视为出勤。
年满周岁 · 「年满六十周岁」
-/
def check_b346852454ab_20 := floorMet 60
theorem rule_b346852454ab_20 (actual : Nat) : check_b346852454ab_20 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_b346852454ab_20 59, check_b346852454ab_20 60, check_b346852454ab_20 61) = (false, true, true) := by decide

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

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处应当为独生子女伤残、死亡家庭确定帮扶联系人。
乡镇和街道职责
-/
def check_b346852454ab_21 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "为独生子女伤残、死亡家庭确定帮扶联系人", false⟩
theorem rule_b346852454ab_21 (xs : List Entry) :
    review check_b346852454ab_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b346852454ab_21 x :=
  witness _ _
example : tests check_b346852454ab_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十二条（节选）　领取《独生子女父母光荣证》后生育子女的，自子女出生之月起注销其《独生子女父母光荣证》，停止享受相关奖励优待。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b346852454ab_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "领取《独生子女父母光荣证》后生育子女的" && !excepted && true then some "自子女出生之月起注销其《独生子女父母光荣证》，停止享受相关奖励优待" else none
theorem rule_b346852454ab_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b346852454ab_22 s c e stage).isSome = true ↔
    s = true ∧ c "领取《独生子女父母光荣证》后生育子女的" = true ∧ e = false := by
  simp [check_b346852454ab_22, and_assoc, apply_ite Option.isSome]
example : check_b346852454ab_22 true (fun _ => true) false 0 = some "自子女出生之月起注销其《独生子女父母光荣证》，停止享受相关奖励优待" := rfl
example : check_b346852454ab_22 true (fun _ => false) false 0 = none := rfl
example : check_b346852454ab_22 true (fun _ => true) true 0 = none := rfl
example : check_b346852454ab_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十三条（节选）　实行计划生育的育龄夫妻免费享受下列基本项目的计划生育技术服务：（一）发放基本避孕药具；（二）放置、取出宫内节育器及其技术常规规定的各项医学检查；（三）放置、取出皮下埋植剂术及其技术常规规定的各项医学检查；（四）输卵管绝育术、吻合术及其技术常规规定的各项医学检查；（五）输精管绝育术、吻合术及其技术常规规定的各项医学检查；（六）人工终止妊娠术及其技术常规规定的各项医学检查；（七）计划生育手术并发症的治疗。
连续编号分项核对·列举事项的分项归属
-/
def check_b346852454ab_23 : Rule :=
  ⟨"实行计划生育的育龄夫妻免费享受下列基本项目的计划生育技术服务：", .candidate, ["发放基本避孕药具", "放置、取出宫内节育器及其技术常规规定的各项医学检查", "放置、取出皮下埋植剂术及其技术常规规定的各项医学检查", "输卵管绝育术、吻合术及其技术常规规定的各项医学检查", "输精管绝育术、吻合术及其技术常规规定的各项医学检查", "人工终止妊娠术及其技术常规规定的各项医学检查", "计划生育手术并发症的治疗"]⟩
theorem rule_b346852454ab_23 (e : Evidence) :
    confirmed check_b346852454ab_23 e = true ↔ e.sameCase = true ∧ e.common check_b346852454ab_23.head = .yes ∧
      (∃ s ∈ check_b346852454ab_23.items, matched check_b346852454ab_23 e s = true) ∧
      (requiresAll check_b346852454ab_23.mode = true → ∀ s ∈ check_b346852454ab_23.items, accounted check_b346852454ab_23 e s = true) :=
  confirmed_iff check_b346852454ab_23 e
set_option maxRecDepth 4096 in
example : tests check_b346852454ab_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十六条（节选）　鼓励接受婚前医学检查、孕前医学检查、产前筛查、产前诊断和新生儿疾病筛查，预防出生缺陷的发生。
政策表述与事项
-/
def check_b346852454ab_26 : Rule := ⟨"", [.encourage], .none, "接受婚前医学检查、孕前医学检查、产前筛查、产前诊断和新生儿疾病筛查，预防出生缺陷的发生"⟩
theorem rule_b346852454ab_26 (e : Evidence) (cs : List Claim) :
    review check_b346852454ab_26 e cs = .matchesText ↔ applies check_b346852454ab_26 e cs :=
  matches_iff check_b346852454ab_26 e cs
example : tests check_b346852454ab_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十七条（节选）　夫妻双方或者一方患有医学上认为不宜生育的严重遗传性疾病的，应当采用长效避孕措施或者施行绝育术；
分句条件义务
-/
def check_b346852454ab_27 : Branch := ⟨.d, "夫妻双方或者一方患有医学上认为不宜生育的严重遗传性疾病的", "", "采用长效避孕措施或者施行绝育术", ""⟩
theorem rule_b346852454ab_27 (e) :
    evaluate check_b346852454ab_27 e = .opposed ↔ Violated check_b346852454ab_27 e :=
  conflict_iff _ _
example : tests check_b346852454ab_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第二十九条（节选）　医疗卫生机构应当加强优生优育指导和出生缺陷防治工作，
加强工作
-/
def check_b346852454ab_29 : Rule := ⟨"医疗卫生机构", .strengthen, "优生优育指导和出生缺陷防治工作"⟩
theorem rule_b346852454ab_29 (e : Evidence) :
    review check_b346852454ab_29 e = .missing ↔ gap check_b346852454ab_29 e :=
  gap_iff check_b346852454ab_29 e
example : tests check_b346852454ab_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三十条（节选）　医疗卫生机构应当保障公民知情选择安全、有效、适宜的避孕节育措施，
首项明确行为的履行义务
-/
def check_b346852454ab_30 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗卫生机构", "", "保障公民知情选择安全、有效、适宜的避孕节育措施", .duty⟩
theorem rule_b346852454ab_30 (e : Evidence) :
    review check_b346852454ab_30 e = outcome check_b346852454ab_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b346852454ab_30.context = .yes ∧ e.party check_b346852454ab_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b346852454ab_30.action = .yes ∧ qualification check_b346852454ab_30 e = .yes :=
  review_iff check_b346852454ab_30 e
example : tests check_b346852454ab_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三十一条（节选）　禁止采用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b346852454ab_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_b346852454ab_31 (e : Evidence) :
    review check_b346852454ab_31 e = outcome check_b346852454ab_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b346852454ab_31.context = .yes ∧ e.party check_b346852454ab_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b346852454ab_31.action = .yes ∧ qualification check_b346852454ab_31 e = .yes :=
  review_iff check_b346852454ab_31 e
example : tests check_b346852454ab_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三十三条（节选）　2021年5月31日至本条例实施前，符合本条例规定生育的，按本条例规定执行。
完整前件与适用依据分支
-/
def check_b346852454ab_33 : Rule :=
  ⟨"2021年5月31日至本条例实施前，符合本条例规定生育的", "按本条例规定执行", .referral⟩
theorem rule_b346852454ab_33 (e : Evidence) :
    applyRule check_b346852454ab_33 e = result check_b346852454ab_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b346852454ab_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b346852454ab_33.response = .yes :=
  triggered_iff check_b346852454ab_33 e
example : tests check_b346852454ab_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《湖南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069a35e844ba
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b346852454ab_34 (published day : Nat) := reached published day
theorem rule_b346852454ab_34 (published d later : Nat) (h : check_b346852454ab_34 published d) (le : d ≤ later) :
    check_b346852454ab_34 published later := reached_later h le
example : ¬ check_b346852454ab_34 20240229 20240228 := by
  unfold check_b346852454ab_34 reached
  decide
example : check_b346852454ab_34 20240229 20240229 ∧ check_b346852454ab_34 20240229 20240301 := by
  unfold check_b346852454ab_34 reached
  decide

end LocalLaw.Supplement
