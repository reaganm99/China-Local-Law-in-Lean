import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.CrossReferences
import LocalLaw.Designations
import LocalLaw.EnactmentPurpose
import LocalLaw.HandlingStages
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PairedNorms
import LocalLaw.PolicyMeasures
import LocalLaw.Reach
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import Std

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》和有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_85919c6b27be_1 : Rule :=
  ⟨["实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步"], some "根据《中华人民共和国人口与计划生育法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_85919c6b27be_1 (e : Review) :
    linked check_85919c6b27be_1 e = true ↔ e.sameVersion = true ∧ check_85919c6b27be_1.goals ≠ [] ∧
      (∀ g ∈ check_85919c6b27be_1.goals, e.supported g = true) ∧
      (∀ s, check_85919c6b27be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85919c6b27be_1.background = some s → e.identified s = true) :=
  linked_iff check_85919c6b27be_1 e
set_option maxRecDepth 4096 in
example : tests check_85919c6b27be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二条（节选）　实行计划生育是国家的基本国策。
地方行动与政策成效分开记录
-/
def check_85919c6b27be_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是国家的基本国策"⟩
theorem rule_85919c6b27be_2 (e : Evidence) (f : String → Fact) :
    ((review check_85919c6b27be_2 e).1 = .recorded ↔
      check_85919c6b27be_2.verbs ≠ [] ∧ e.scope check_85919c6b27be_2.context = .yes ∧
      e.sameSubject check_85919c6b27be_2.subject = .yes ∧
      ∀ v ∈ check_85919c6b27be_2.verbs, e.measure v check_85919c6b27be_2.subject = .yes) ∧
    review check_85919c6b27be_2 {e with outcome := f} = ((review check_85919c6b27be_2 e).1, f check_85919c6b27be_2.subject) :=
  ⟨recorded_iff check_85919c6b27be_2 e, outcome_independent check_85919c6b27be_2 e f⟩
example : tests check_85919c6b27be_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十二条（节选）　提倡适龄婚育、优生优育。
地方行动与政策成效分开记录
-/
def check_85919c6b27be_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "适龄婚育、优生优育"⟩
theorem rule_85919c6b27be_12 (e : Evidence) (f : String → Fact) :
    ((review check_85919c6b27be_12 e).1 = .recorded ↔
      check_85919c6b27be_12.verbs ≠ [] ∧ e.scope check_85919c6b27be_12.context = .yes ∧
      e.sameSubject check_85919c6b27be_12.subject = .yes ∧
      ∀ v ∈ check_85919c6b27be_12.verbs, e.measure v check_85919c6b27be_12.subject = .yes) ∧
    review check_85919c6b27be_12 {e with outcome := f} = ((review check_85919c6b27be_12 e).1, f check_85919c6b27be_12.subject) :=
  ⟨recorded_iff check_85919c6b27be_12 e, outcome_independent check_85919c6b27be_12 e f⟩
example : tests check_85919c6b27be_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三条（节选）　开展人口与计划生育工作，应当与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85919c6b27be_3 : Rule :=
  ⟨"开展人口与计划生育工作，", "本分句依上下文确定的适用主体", "", "与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合", .duty⟩
theorem rule_85919c6b27be_3 (e : Evidence) :
    review check_85919c6b27be_3 e = outcome check_85919c6b27be_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_3.context = .yes ∧ e.party check_85919c6b27be_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_3.action = .yes ∧ qualification check_85919c6b27be_3 e = .yes :=
  review_iff check_85919c6b27be_3 e
example : tests check_85919c6b27be_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第五条（节选）　工会、共青团、妇联及计划生育协会等社会团体、企业事业组织和公民，应当协助人民政府开展人口与计划生育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85919c6b27be_5 : Rule :=
  ⟨"工会、共青团、妇联及计划生育协会等社会团体、企业事业组织和公民，", "本分句依上下文确定的适用主体", "", "协助人民政府开展人口与计划生育工作", .duty⟩
theorem rule_85919c6b27be_5 (e : Evidence) :
    review check_85919c6b27be_5 e = outcome check_85919c6b27be_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_5.context = .yes ∧ e.party check_85919c6b27be_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_5.action = .yes ∧ qualification check_85919c6b27be_5 e = .yes :=
  review_iff check_85919c6b27be_5 e
example : tests check_85919c6b27be_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十一条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85919c6b27be_31 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_85919c6b27be_31 (e : Evidence) :
    review check_85919c6b27be_31 e = outcome check_85919c6b27be_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_31.context = .yes ∧ e.party check_85919c6b27be_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_31.action = .yes ∧ qualification check_85919c6b27be_31 e = .yes :=
  review_iff check_85919c6b27be_31 e
example : tests check_85919c6b27be_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第四条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
明示公共机构与工作事项核对
-/
def check_85919c6b27be_4 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "负责本行政区域内的计划生育工作和与计划生育有关的人口工作", .responsible⟩
theorem rule_85919c6b27be_4 (e : Evidence) :
    review check_85919c6b27be_4 e = finding check_85919c6b27be_4.role true ↔ e.sameCase = true ∧
    e.identity check_85919c6b27be_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85919c6b27be_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85919c6b27be_4.office check_85919c6b27be_4.remit = .yes :=
  seen_iff check_85919c6b27be_4 e
example : tests check_85919c6b27be_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第八条（节选）　县级以上人民政府根据上一级人民政府的人口发展规划，结合当地实际情况，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划，制定人口与计划生育实施方案并组织实施。
明示公共机构与工作事项核对
-/
def check_85919c6b27be_8 : Rule :=
  ⟨"县级以上人民政府", "根据上一级人民政府的人口发展规划，结合当地实际情况，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划，制定人口与计划生育实施方案并组织实施", .responsible⟩
theorem rule_85919c6b27be_8 (e : Evidence) :
    review check_85919c6b27be_8 e = finding check_85919c6b27be_8.role true ↔ e.sameCase = true ∧
    e.identity check_85919c6b27be_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85919c6b27be_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85919c6b27be_8.office check_85919c6b27be_8.remit = .yes :=
  seen_iff check_85919c6b27be_8 e
example : tests check_85919c6b27be_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第六条（节选）　各级人民政府及其工作人员在推行计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。
并列分句核对义务与禁止
-/
def check_85919c6b27be_6 : Rule :=
  ⟨⟨"各级人民政府及其工作人员在推行计划生育工作中", .duty, "严格依法行政，文明执法"⟩, ⟨"", .ban, "侵犯公民的合法权益"⟩⟩
theorem rule_85919c6b27be_6 (a b : Evidence) :
    review check_85919c6b27be_6 a b =
      (interpret check_85919c6b27be_6.first.mode .yes, interpret check_85919c6b27be_6.second.mode .yes) ↔
      (a.applies check_85919c6b27be_6.first = .yes ∧ a.occurrence check_85919c6b27be_6.first = .yes) ∧
      (b.applies check_85919c6b27be_6.second = .yes ∧ b.occurrence check_85919c6b27be_6.second = .yes) :=
  review_iff check_85919c6b27be_6 a b
example : tests check_85919c6b27be_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第七条（节选）　县级以上人民政府对在人口与计划生育工作中作出显著成绩的组织和个人，应当给予表彰或者奖励。
应为事项正反记录核对
-/
def check_85919c6b27be_7 : Rule :=
  ⟨"县级以上人民政府对在人口与计划生育工作中作出显著成绩的组织和个人，", .duty, "给予表彰或者奖励"⟩
theorem rule_85919c6b27be_7 (e : Evidence) :
    (review check_85919c6b27be_7 e = present check_85919c6b27be_7.mode ↔ eligible check_85919c6b27be_7 e ∧
      e.confirms check_85919c6b27be_7.conduct = .yes ∧ e.refutes check_85919c6b27be_7.conduct = .no) ∧
    (review check_85919c6b27be_7 e = absent check_85919c6b27be_7.mode ↔ eligible check_85919c6b27be_7 e ∧
      e.confirms check_85919c6b27be_7.conduct = .no ∧ e.refutes check_85919c6b27be_7.conduct = .yes) ∧
    (review check_85919c6b27be_7 e = .conflict ↔ eligible check_85919c6b27be_7 e ∧
      e.confirms check_85919c6b27be_7.conduct = .yes ∧ e.refutes check_85919c6b27be_7.conduct = .yes) :=
  outcomes check_85919c6b27be_7 e
example : tests check_85919c6b27be_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第九条（节选）　村（居）民委员会应当配备计划生育工作专（兼）职人员，协助所在地的乡（镇）人民政府或者街道办事处推行计划生育工作。
明示主体的整句履行义务
-/
def check_85919c6b27be_9 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "配备计划生育工作专（兼）职人员，协助所在地的乡（镇）人民政府或者街道办事处推行计划生育工作", .duty⟩
theorem rule_85919c6b27be_9 (e : Evidence) :
    review check_85919c6b27be_9 e = outcome check_85919c6b27be_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_9.context = .yes ∧ e.party check_85919c6b27be_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_9.action = .yes ∧ qualification check_85919c6b27be_9 e = .yes :=
  review_iff check_85919c6b27be_9 e
example : tests check_85919c6b27be_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十条（节选）　各级人民政府应当根据当地经济和社会发展状况，逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作经费，重点扶持欠发达地区、少数民族地区的人口与计划生育工作。
明示主体的整句履行义务
-/
def check_85919c6b27be_10 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "根据当地经济和社会发展状况，逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作经费，重点扶持欠发达地区、少数民族地区的人口与计划生育工作", .duty⟩
theorem rule_85919c6b27be_10 (e : Evidence) :
    review check_85919c6b27be_10 e = outcome check_85919c6b27be_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_10.context = .yes ∧ e.party check_85919c6b27be_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_10.action = .yes ∧ qualification check_85919c6b27be_10 e = .yes :=
  review_iff check_85919c6b27be_10 e
example : tests check_85919c6b27be_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十一条（节选）　任何单位和个人都应当如实报告人口与计划生育数据资料。
普遍义务
-/
def check_85919c6b27be_11 : Rule := ⟨.publicActors, "任何单位和个人都", "如实报告人口与计划生育数据资料", false⟩
theorem rule_85919c6b27be_11 (xs : List Entry) :
    review check_85919c6b27be_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85919c6b27be_11 x :=
  witness _ _
example : tests check_85919c6b27be_11 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文
第十三条　一对夫妻可以生育三个子女，有下列情形之一的，不合并计算子女数：
（一）再婚夫妻(不含复婚)再婚前生育子女的；
（二）夫妻已经合法生育三个子女，有子女患有非遗传性疾病，经鉴定为残疾的；
（三）依法收养子女的；
（四）其他法律法规规定的特殊情形。
任一情形 · 「一对夫妻可以生育三个子女，有下列情形之一的，不合并计算子女数：」
-/
def check_85919c6b27be_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85919c6b27be_13 (x1 x2 x3 x4 : Bool) :
    check_85919c6b27be_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85919c6b27be_13, and_assoc]
example : (check_85919c6b27be_13 false false false false, check_85919c6b27be_13 false false false true, check_85919c6b27be_13 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十四条（节选）　流动人口的计划生育工作，由其户籍所在地和现居住地人民政府共同负责管理，以现居住地为主。
明列事项的承办核对
-/
def check_85919c6b27be_14 : Rule :=
  ⟨"流动人口的计划生育工作", .matter, "其户籍所在地和现居住地人民政府共同负责管理，以现居住地为主"⟩
theorem rule_85919c6b27be_14 (e : Evidence) :
    review check_85919c6b27be_14 e = .recorded ↔ e.scope check_85919c6b27be_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_85919c6b27be_14 e = .yes ∧ e.office check_85919c6b27be_14.handling = .yes ∧
      e.action check_85919c6b27be_14.handling = .yes :=
  recorded_iff check_85919c6b27be_14 e
example : tests check_85919c6b27be_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十五条（节选）　禁止歧视、虐待生育女婴的妇女和不育妇女；
直接禁止行为
-/
def check_85919c6b27be_15 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育妇女"⟩
theorem rule_85919c6b27be_15 (e : Evidence) :
    review check_85919c6b27be_15 e = .conflict ↔ conflictFacts check_85919c6b27be_15 e :=
  conflict_iff check_85919c6b27be_15 e
example : tests check_85919c6b27be_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十七条（节选）　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，由夫妻双方共同申请，经县级人民政府卫生健康主管部门审查，发给《独生子女父母光荣证》。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_85919c6b27be_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在国家提倡一对夫妻生育一个子女期间" && !excepted && (stage == 2) then some "自愿终身只生育一个子女的夫妻，由夫妻双方共同申请，经县级人民政府卫生健康主管部门审查，发给《独生子女父母光荣证》" else none
theorem rule_85919c6b27be_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_85919c6b27be_17 s c e stage).isSome = true ↔
    s = true ∧ c "在国家提倡一对夫妻生育一个子女期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_85919c6b27be_17, and_assoc, apply_ite Option.isSome]
example : check_85919c6b27be_17 true (fun _ => true) false 2 = some "自愿终身只生育一个子女的夫妻，由夫妻双方共同申请，经县级人民政府卫生健康主管部门审查，发给《独生子女父母光荣证》" := rfl
example : check_85919c6b27be_17 true (fun _ => false) false 2 = none := rfl
example : check_85919c6b27be_17 true (fun _ => true) true 2 = none := rfl
example : check_85919c6b27be_17 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十八条（节选）　持有《独生子女父母光荣证》的城镇居民家庭，自领证之月起，每月发给独生子女保健费十元，至子女满十四周岁止。
分项核对（保健费范围）
-/
-- 只核对持证城镇居民家庭、已到领证月且子女未满十四周岁的情形，不据此确定满龄当月的结算方式。
def appliesTo_85919c6b27be_18 (urban holdsCertificate fromIssueMonth beforeFourteen : Bool) : Bool :=
  urban && (holdsCertificate && (fromIssueMonth && beforeFourteen))
theorem rule_85919c6b27be_18 (urban holdsCertificate fromIssueMonth beforeFourteen : Bool) :
    appliesTo_85919c6b27be_18 urban holdsCertificate fromIssueMonth beforeFourteen = true ↔ urban = true ∧ (holdsCertificate = true ∧ (fromIssueMonth = true ∧ beforeFourteen = true)) := by
  simp [appliesTo_85919c6b27be_18]
example : appliesTo_85919c6b27be_18 true true true true = true := by decide
example : appliesTo_85919c6b27be_18 true true true false = false := by decide
example : appliesTo_85919c6b27be_18 true true false true = false := by decide
example : appliesTo_85919c6b27be_18 true true false false = false := by decide
example : appliesTo_85919c6b27be_18 true false true true = false := by decide
example : appliesTo_85919c6b27be_18 true false true false = false := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第十九条（节选）　夫妻一方为城镇居民的，按城镇的优待规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_85919c6b27be_19 : Rule :=
  ⟨"夫妻一方为城镇居民的", "按城镇的优待规定执行", .referral⟩
theorem rule_85919c6b27be_19 (e : Evidence) :
    applyRule check_85919c6b27be_19 e = result check_85919c6b27be_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_19.response = .yes :=
  triggered_iff check_85919c6b27be_19 e
example : tests check_85919c6b27be_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十条（节选）　农村已生育两个女孩且夫妻一方实施了长效节育措施的家庭，享受本条例第十九条第一款的优待。
特定人享有权益或待遇的条件
-/
def check_85919c6b27be_20 : Rule :=
  ⟨"农村已生育两个女孩且夫妻一方实施了长效节育措施的家庭，", "本分句依上下文确定的适用主体", "", "本条例第十九条第一款的优待", .right⟩
theorem rule_85919c6b27be_20 (e : Evidence) :
    review check_85919c6b27be_20 e = outcome check_85919c6b27be_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_20.context = .yes ∧ e.party check_85919c6b27be_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_20.action = .yes ∧ qualification check_85919c6b27be_20 e = .yes :=
  review_iff check_85919c6b27be_20 e
example : tests check_85919c6b27be_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十一条（节选）　独生子女保健费及其他优待开支，夫妻均为国家工作人员、企业事业组织从业人员的，由双方所在单位各承担百分之五十（男方上半年，女方下半年）；
分句明示条件·完整前件与指定办理分支
-/
def check_85919c6b27be_21 : Rule :=
  ⟨"独生子女保健费及其他优待开支，夫妻均为国家工作人员、企业事业组织从业人员的", "由双方所在单位各承担百分之五十（男方上半年，女方下半年）", .assignment⟩
theorem rule_85919c6b27be_21 (e : Evidence) :
    applyRule check_85919c6b27be_21 e = result check_85919c6b27be_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_21.response = .yes :=
  triggered_iff check_85919c6b27be_21 e
example : tests check_85919c6b27be_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十二条（节选）　持有《独生子女父母光荣证》的家庭，独生子女发生意外伤残、死亡的，由县级以上人民政府给予生活、养老、医疗、精神慰藉等全方位帮扶保障。
分句明示条件·完整前件与指定办理分支
-/
def check_85919c6b27be_22 : Rule :=
  ⟨"持有《独生子女父母光荣证》的家庭，独生子女发生意外伤残、死亡的", "由县级以上人民政府给予生活、养老、医疗、精神慰藉等全方位帮扶保障", .assignment⟩
theorem rule_85919c6b27be_22 (e : Evidence) :
    applyRule check_85919c6b27be_22 e = result check_85919c6b27be_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_22.response = .yes :=
  triggered_iff check_85919c6b27be_22 e
example : tests check_85919c6b27be_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十四条（节选）　经鉴定因计划生育手术并发症丧失劳动能力的，由当地人民政府或者其所在单位给予适当补助，生活上给予照顾。
分句明示条件·完整前件与指定办理分支
-/
def check_85919c6b27be_34 : Rule :=
  ⟨"经鉴定因计划生育手术并发症丧失劳动能力的", "由当地人民政府或者其所在单位给予适当补助，生活上给予照顾", .assignment⟩
theorem rule_85919c6b27be_34 (e : Evidence) :
    applyRule check_85919c6b27be_34 e = result check_85919c6b27be_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_34.response = .yes :=
  triggered_iff check_85919c6b27be_34 e
example : tests check_85919c6b27be_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十三条（节选）　持有《独生子女父母光荣证》的夫妻丧偶或者离婚后未再婚的，抚养子女的一方继续享受独生子女奖励和优待。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_85919c6b27be_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "持有《独生子女父母光荣证》的夫妻丧偶或者离婚后未再婚的" && !excepted && true then some "抚养子女的一方继续享受独生子女奖励和优待" else none
theorem rule_85919c6b27be_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_85919c6b27be_23 s c e stage).isSome = true ↔
    s = true ∧ c "持有《独生子女父母光荣证》的夫妻丧偶或者离婚后未再婚的" = true ∧ e = false := by
  simp [check_85919c6b27be_23, and_assoc, apply_ite Option.isSome]
example : check_85919c6b27be_23 true (fun _ => true) false 0 = some "抚养子女的一方继续享受独生子女奖励和优待" := rfl
example : check_85919c6b27be_23 true (fun _ => false) false 0 = none := rfl
example : check_85919c6b27be_23 true (fun _ => true) true 0 = none := rfl
example : check_85919c6b27be_23 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十四条（节选）　乡（镇、街道）计划生育工作专职人员从事计划生育工作期间享受岗位津贴，具体办法由省人民政府制定。
制定编制主体
-/
def check_85919c6b27be_24 : Rule := ⟨"乡（镇、街道）计划生育工作专职人员从事计划生育工作期间享受岗位津贴，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_85919c6b27be_24 (e : Evidence) :
    review check_85919c6b27be_24 e = .missing ↔ gap check_85919c6b27be_24 e :=
  gap_iff check_85919c6b27be_24 e
example : tests check_85919c6b27be_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十五条（节选）　鼓励和引导社会力量兴办托育机构，支持幼儿园和机关、企业事业单位、社区提供托育服务。
两项措施逐项核对
-/
def check_85919c6b27be_25 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会力量兴办托育机构，支持幼儿园和机关、企业事业单位、社区提供托育服务"⟩
theorem rule_85919c6b27be_25 (e : Evidence) (f : String → Fact) :
    ((review check_85919c6b27be_25 e).1 = .recorded ↔
      check_85919c6b27be_25.verbs ≠ [] ∧ e.scope check_85919c6b27be_25.context = .yes ∧
      e.sameSubject check_85919c6b27be_25.subject = .yes ∧
      ∀ v ∈ check_85919c6b27be_25.verbs, e.measure v check_85919c6b27be_25.subject = .yes) ∧
    review check_85919c6b27be_25 {e with outcome := f} = ((review check_85919c6b27be_25 e).1, f check_85919c6b27be_25.subject) :=
  ⟨recorded_iff check_85919c6b27be_25 e, outcome_independent check_85919c6b27be_25 e f⟩
example : tests check_85919c6b27be_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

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

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十六条（节选）　县级以上人民政府应当加强对托育机构的监管，建立健全登记备案、信息公示、评估、应急处置等监管制度，并加强动态管理。
县级以上职责
-/
def check_85919c6b27be_26 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对托育机构的监管，建立健全登记备案、信息公示、评估、应急处置等监管制度，并加强动态管理", false⟩
theorem rule_85919c6b27be_26 (xs : List Entry) :
    review check_85919c6b27be_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85919c6b27be_26 x :=
  witness _ _
example : tests check_85919c6b27be_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十七条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_85919c6b27be_27 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_85919c6b27be_27 (xs : List Entry) :
    review check_85919c6b27be_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85919c6b27be_27 x :=
  witness _ _
example : tests check_85919c6b27be_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十八条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导,增强家庭的科学育儿能力。
县级以上职责
-/
def check_85919c6b27be_28 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导,增强家庭的科学育儿能力", false⟩
theorem rule_85919c6b27be_28 (xs : List Entry) :
    review check_85919c6b27be_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85919c6b27be_28 x :=
  witness _ _
example : tests check_85919c6b27be_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第二十九条（节选）　设区的市、自治州的人民代表大会及其常务委员会或者人民政府可以结合当地实际情况，制定生育奖励优惠政策和社会保障措施。
明示主体的整句选择办理
-/
def check_85919c6b27be_29 : Rule :=
  ⟨"设区的市、自治州的人民代表大会及其常务委员会或者人民政府", "设区的市、自治州的人民代表大会及其常务委员会或者人民政府", "", "结合当地实际情况，制定生育奖励优惠政策和社会保障措施", .choice⟩
theorem rule_85919c6b27be_29 (e : Evidence) :
    review check_85919c6b27be_29 e = outcome check_85919c6b27be_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_29.context = .yes ∧ e.party check_85919c6b27be_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_29.action = .yes ∧ qualification check_85919c6b27be_29 e = .yes :=
  review_iff check_85919c6b27be_29 e
example : tests check_85919c6b27be_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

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

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十条（节选）　各级人民政府应当采取措施，健全出生缺陷防治网络，落实三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作，防止或者减少出生缺陷。
各级职责
-/
def check_85919c6b27be_30 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，健全出生缺陷防治网络，落实三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作，防止或者减少出生缺陷", false⟩
theorem rule_85919c6b27be_30 (xs : List Entry) :
    review check_85919c6b27be_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85919c6b27be_30 x :=
  witness _ _
example : tests check_85919c6b27be_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十二条（节选）　从事计划生育服务的医疗卫生机构实行避孕、节育手术、特殊检查或者特殊治疗时，应当征得受术者同意，并保证受术者的安全。
条件下的两项义务
-/
def check_85919c6b27be_32 : Branch := ⟨.dd, "从事计划生育服务的医疗卫生机构实行避孕、节育手术、特殊检查或者特殊治疗时", "", "征得受术者同意", "保证受术者的安全"⟩
theorem rule_85919c6b27be_32 (e) :
    evaluate check_85919c6b27be_32 e = .opposed ↔ Violated check_85919c6b27be_32 e :=
  conflict_iff _ _
example : tests check_85919c6b27be_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十三条（节选）　实行计划生育的育龄夫妻免费享受国家规定基本项目的计划生育服务。
制度和政策行动的记录与成效分核
-/
def check_85919c6b27be_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的育龄夫妻免费享受国家规定基本项目的计划生育服务"⟩
theorem rule_85919c6b27be_33 (e : Evidence) (f : String → Fact) :
    ((review check_85919c6b27be_33 e).1 = .recorded ↔
      check_85919c6b27be_33.verbs ≠ [] ∧ e.scope check_85919c6b27be_33.context = .yes ∧
      e.sameSubject check_85919c6b27be_33.subject = .yes ∧
      ∀ v ∈ check_85919c6b27be_33.verbs, e.measure v check_85919c6b27be_33.subject = .yes) ∧
    review check_85919c6b27be_33 {e with outcome := f} = ((review check_85919c6b27be_33 e).1, f check_85919c6b27be_33.subject) :=
  ⟨recorded_iff check_85919c6b27be_33 e, outcome_independent check_85919c6b27be_33 e f⟩
example : tests check_85919c6b27be_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十五条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_85919c6b27be_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠", .ban⟩
theorem rule_85919c6b27be_35 (e : Evidence) :
    review check_85919c6b27be_35 e = outcome check_85919c6b27be_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_85919c6b27be_35.context = .yes ∧ e.party check_85919c6b27be_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85919c6b27be_35.action = .yes ∧ qualification check_85919c6b27be_35 e = .yes :=
  review_iff check_85919c6b27be_35 e
example : tests check_85919c6b27be_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_85919c6b27be_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_85919c6b27be_36 (e : Evidence) :
    review check_85919c6b27be_36 e = .refer ↔ directs check_85919c6b27be_36 e :=
  refer_iff check_85919c6b27be_36 e
example : tests check_85919c6b27be_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十七条（节选）　违反本条例规定，有下列行为之一的，由县级人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；
按条内指引核对完整前件与指定办理分支
-/
def check_85919c6b27be_37 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由县级人民政府卫生健康主管部门责令改正，给予警告，没收违法所得", .assignment⟩
theorem rule_85919c6b27be_37 (e : Evidence) :
    applyRule check_85919c6b27be_37 e = result check_85919c6b27be_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_37.response = .yes :=
  triggered_iff check_85919c6b27be_37 e
example : tests check_85919c6b27be_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第四十一条（节选）　有下列行为之一的，由县级人民政府卫生健康主管部门给予批评教育并予以制止；
按条内指引核对完整前件与指定办理分支
-/
def check_85919c6b27be_41 : Rule :=
  ⟨"有下列行为之一的", "由县级人民政府卫生健康主管部门给予批评教育并予以制止", .assignment⟩
theorem rule_85919c6b27be_41 (e : Evidence) :
    applyRule check_85919c6b27be_41 e = result check_85919c6b27be_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85919c6b27be_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85919c6b27be_41.response = .yes :=
  triggered_iff check_85919c6b27be_41 e
example : tests check_85919c6b27be_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十八条（节选）　计划生育服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照有关法律、行政法规的规定承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_85919c6b27be_38 : Rule :=
  ⟨"计划生育服务人员违章操作或者延误抢救、诊治，造成严重后果的", "依照有关法律、行政法规的规定承担相应的法律责任", .liability⟩
theorem rule_85919c6b27be_38 (e : Evidence) :
    inspectCase check_85919c6b27be_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85919c6b27be_38.situation = .yes ∧ e.responseScope check_85919c6b27be_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85919c6b27be_38.branch e = .yes ∧
    e.record check_85919c6b27be_38.branch check_85919c6b27be_38.response = .yes :=
  documented_iff check_85919c6b27be_38 e
example : tests check_85919c6b27be_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_85919c6b27be_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_85919c6b27be_39 (e : Evidence) :
    inspectCase check_85919c6b27be_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85919c6b27be_39.situation = .yes ∧ e.responseScope check_85919c6b27be_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85919c6b27be_39.branch e = .yes ∧
    e.record check_85919c6b27be_39.branch check_85919c6b27be_39.response = .yes :=
  documented_iff check_85919c6b27be_39 e
example : tests check_85919c6b27be_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第四十条（节选）　违反本条例规定，不履行协助计划生育管理义务的，由当地人民政府责令改正，并给予通报批评；
明示条件分句·责令事项及前提核对
-/
def check_85919c6b27be_40 : Rule :=
  ⟨"违反本条例规定，不履行协助计划生育管理义务的", "由当地人民政府责令改正，并给予通报批评", .rectify⟩
theorem rule_85919c6b27be_40 (e : Evidence) :
    inspectCase check_85919c6b27be_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85919c6b27be_40.situation = .yes ∧ e.responseScope check_85919c6b27be_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85919c6b27be_40.branch e = .yes ∧
    e.record check_85919c6b27be_40.branch check_85919c6b27be_40.response = .yes :=
  documented_iff check_85919c6b27be_40 e
example : tests check_85919c6b27be_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《青海省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc0478ce01f8
原文节选
第四十二条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85919c6b27be_42 := reached 20030101
theorem rule_85919c6b27be_42 (d : Nat) (h : check_85919c6b27be_42 d) (later : Nat) (le : d ≤ later) :
    check_85919c6b27be_42 later := reached_later h le
example : ¬ check_85919c6b27be_42 20021231 ∧ check_85919c6b27be_42 20030101 := by
  unfold check_85919c6b27be_42 reached
  decide

end LocalLaw.Supplement
