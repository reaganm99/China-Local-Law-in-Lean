import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.AnnualEvents
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Circumstances
import LocalLaw.CitedRequirements
import LocalLaw.Communications
import LocalLaw.ConditionalRoutes
import LocalLaw.CorrectionOrders
import LocalLaw.Discretion
import LocalLaw.FirstTwoItems
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.MixedConduct
import LocalLaw.Numeric
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.RecordSets
import LocalLaw.ReferencedActs
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ecf0313b0d3_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》和国家有关规定"), (some "结合本省实际")⟩
theorem rule_2ecf0313b0d3_1 (e : Evidence) :
    review check_2ecf0313b0d3_1 e = .allSupported ↔ aligned check_2ecf0313b0d3_1 e :=
  allSupported_iff check_2ecf0313b0d3_1 e
example : tests check_2ecf0313b0d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二条（节选）　实行计划生育是我国的一项基本国策，是全社会的共同责任。
制度和政策行动的记录与成效分核
-/
def check_2ecf0313b0d3_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是我国的一项基本国策，是全社会的共同责任"⟩
theorem rule_2ecf0313b0d3_2 (e : Evidence) (f : String → Fact) :
    ((review check_2ecf0313b0d3_2 e).1 = .recorded ↔
      check_2ecf0313b0d3_2.verbs ≠ [] ∧ e.scope check_2ecf0313b0d3_2.context = .yes ∧
      e.sameSubject check_2ecf0313b0d3_2.subject = .yes ∧
      ∀ v ∈ check_2ecf0313b0d3_2.verbs, e.measure v check_2ecf0313b0d3_2.subject = .yes) ∧
    review check_2ecf0313b0d3_2 {e with outcome := f} = ((review check_2ecf0313b0d3_2 e).1, f check_2ecf0313b0d3_2.subject) :=
  ⟨recorded_iff check_2ecf0313b0d3_2 e, outcome_independent check_2ecf0313b0d3_2 e f⟩
example : tests check_2ecf0313b0d3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第七条（节选）　县级以上人民政府应根据国家和上一级人民政府的人口发展规划，结合本地实际，制定本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划。
制度和政策行动的记录与成效分核
-/
def check_2ecf0313b0d3_7 : Rule :=
  ⟨"县级以上人民政府应根据国家和上一级人民政府的人口发展规划，结合本地实际，", ["制定"], "本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划"⟩
theorem rule_2ecf0313b0d3_7 (e : Evidence) (f : String → Fact) :
    ((review check_2ecf0313b0d3_7 e).1 = .recorded ↔
      check_2ecf0313b0d3_7.verbs ≠ [] ∧ e.scope check_2ecf0313b0d3_7.context = .yes ∧
      e.sameSubject check_2ecf0313b0d3_7.subject = .yes ∧
      ∀ v ∈ check_2ecf0313b0d3_7.verbs, e.measure v check_2ecf0313b0d3_7.subject = .yes) ∧
    review check_2ecf0313b0d3_7 {e with outcome := f} = ((review check_2ecf0313b0d3_7 e).1, f check_2ecf0313b0d3_7.subject) :=
  ⟨recorded_iff check_2ecf0313b0d3_7 e, outcome_independent check_2ecf0313b0d3_7 e f⟩
example : tests check_2ecf0313b0d3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十三条（节选）　公民有生育的权利，也有依法实行计划生育的义务。
制度和政策行动的记录与成效分核
-/
def check_2ecf0313b0d3_13 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务"⟩
theorem rule_2ecf0313b0d3_13 (e : Evidence) (f : String → Fact) :
    ((review check_2ecf0313b0d3_13 e).1 = .recorded ↔
      check_2ecf0313b0d3_13.verbs ≠ [] ∧ e.scope check_2ecf0313b0d3_13.context = .yes ∧
      e.sameSubject check_2ecf0313b0d3_13.subject = .yes ∧
      ∀ v ∈ check_2ecf0313b0d3_13.verbs, e.measure v check_2ecf0313b0d3_13.subject = .yes) ∧
    review check_2ecf0313b0d3_13 {e with outcome := f} = ((review check_2ecf0313b0d3_13 e).1, f check_2ecf0313b0d3_13.subject) :=
  ⟨recorded_iff check_2ecf0313b0d3_13 e, outcome_independent check_2ecf0313b0d3_13 e f⟩
example : tests check_2ecf0313b0d3_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三条（节选）　各级人民政府必须加强对人口与计划生育工作的领导，
加强工作
-/
def check_2ecf0313b0d3_3 : Rule := ⟨"各级人民政府", .strengthen, "对人口与计划生育工作的领导"⟩
theorem rule_2ecf0313b0d3_3 (e : Evidence) :
    review check_2ecf0313b0d3_3 e = .missing ↔ gap check_2ecf0313b0d3_3 e :=
  gap_iff check_2ecf0313b0d3_3 e
example : tests check_2ecf0313b0d3_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第四条（节选）　有关部门在各自的职责范围内，负责有关的人口与计划生育工作。
职责分工事项
-/
def check_2ecf0313b0d3_4 : Rule := ⟨.allocated, "有关部门", "负责有关的人口与计划生育工作"⟩
theorem rule_2ecf0313b0d3_4 (x : Record) :
    assess check_2ecf0313b0d3_4 x = .missing ↔
      x.inScope check_2ecf0313b0d3_4.office check_2ecf0313b0d3_4.matter = .yes ∧
      allocation check_2ecf0313b0d3_4 x = .yes ∧ x.performed check_2ecf0313b0d3_4.office check_2ecf0313b0d3_4.matter = .no :=
  missing_iff _ _
example : tests check_2ecf0313b0d3_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第五条（节选）　各级人民政府及其工作人员在推行计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。
对应履行行为与禁止行为
-/
def check_2ecf0313b0d3_5 : Rule :=
  ⟨"各级人民政府及其工作人员在推行计划生育工作中", "严格依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_2ecf0313b0d3_5 (e : Evidence) :
    (review check_2ecf0313b0d3_5 e = .bothMet ↔
      e.scope check_2ecf0313b0d3_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2ecf0313b0d3_5.required = .yes ∧ e.occurred check_2ecf0313b0d3_5.forbidden = .no) ∧
    (review check_2ecf0313b0d3_5 e = .bothFailed ↔
      e.scope check_2ecf0313b0d3_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2ecf0313b0d3_5.required = .no ∧ e.occurred check_2ecf0313b0d3_5.forbidden = .yes) :=
  outcomes check_2ecf0313b0d3_5 e
example : tests check_2ecf0313b0d3_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第六条（节选）　每年的一月为全省人口与计划生育宣传月。
逐年活动月份核对
-/
def check_2ecf0313b0d3_6 : Rule :=
  ⟨"每年的一月为全省人口与计划生育宣传月。", .month, 1, 0, 0⟩
theorem rule_2ecf0313b0d3_6 (c : Calendar) (offset : Int) :
    within check_2ecf0313b0d3_6 c offset = some true ↔
      ∃ a b, window check_2ecf0313b0d3_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2ecf0313b0d3_6 c offset
example : tests check_2ecf0313b0d3_6 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第八条（节选）　县级以上人民政府应根据人口发展规划，制定人口与计划生育实施方案并组织实施。
义务履行逐份记录核对
-/
def check_2ecf0313b0d3_8 : Rule :=
  ⟨"县级以上人民政府", .duty, "根据人口发展规划，制定人口与计划生育实施方案并组织实施"⟩
theorem rule_2ecf0313b0d3_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_2ecf0313b0d3_8 s allSeen xs = positive check_2ecf0313b0d3_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2ecf0313b0d3_8 x) ∧
    (review check_2ecf0313b0d3_8 s allSeen xs = negative check_2ecf0313b0d3_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2ecf0313b0d3_8 xs = .no) :=
  ⟨positive_iff check_2ecf0313b0d3_8 s allSeen xs, negative_iff check_2ecf0313b0d3_8 s allSeen xs⟩
example : tests check_2ecf0313b0d3_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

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

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第九条（节选）　任何单位和个人不得截留、克扣、挪用、虚报人口与计划生育工作费用。
普遍禁止
-/
def check_2ecf0313b0d3_9 : Rule := ⟨.publicActors, "任何单位和个人", "截留、克扣、挪用、虚报人口与计划生育工作费用", true⟩
theorem rule_2ecf0313b0d3_9 (xs : List Entry) :
    review check_2ecf0313b0d3_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ecf0313b0d3_9 x :=
  witness _ _
example : tests check_2ecf0313b0d3_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十条（节选）　卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育。
组织开展活动
-/
def check_2ecf0313b0d3_10 : Rule := ⟨"卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_2ecf0313b0d3_10 (e : Evidence) :
    review check_2ecf0313b0d3_10 e = .missing ↔ gap check_2ecf0313b0d3_10 e :=
  gap_iff check_2ecf0313b0d3_10 e
example : tests check_2ecf0313b0d3_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十一条（节选）　所有国家机关、社会团体、企业事业单位、村（居）民委员会应当根据需要配备计划生育专（兼）职工作人员，依法做好本单位、本辖区的计划生育工作，并实行法定代表人或主要负责人责任制。
并列行为核对
-/
def check_2ecf0313b0d3_11 : Rule := ⟨"所有国家机关、社会团体、企业事业单位、村（居）民委员会", "根据需要配备计划生育专（兼）职工作人员，依法做好本单位、本辖区的计划生育工作", .none, "实行法定代表人或主要负责人责任制"⟩
theorem rule_2ecf0313b0d3_11 (e : Evidence) :
    review check_2ecf0313b0d3_11 e = .met ↔ fulfilled check_2ecf0313b0d3_11 e :=
  met_iff check_2ecf0313b0d3_11 e
example : tests check_2ecf0313b0d3_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十三条（节选）　在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
并列行为核对
-/
def check_2ecf0313b0d3_33 : Rule := ⟨"在国家提倡一对夫妻生育一个子女期间，按照规定", "享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助", .none, "在老年人福利、养老服务等方面给予必要的优先和照顾"⟩
theorem rule_2ecf0313b0d3_33 (e : Evidence) :
    review check_2ecf0313b0d3_33 e = .met ↔ fulfilled check_2ecf0313b0d3_33 e :=
  met_iff check_2ecf0313b0d3_33 e
example : tests check_2ecf0313b0d3_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十二条（节选）　人口统计必须实事求是
明示必办分句的履行与缺失
-/
def assess_2ecf0313b0d3_12 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "实事求是").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2ecf0313b0d3_12 (s c e : Bool) (f : String → Option Bool) :
    assess_2ecf0313b0d3_12 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "实事求是" = some true := by
  cases h : f "实事求是" with
  | none => simp [assess_2ecf0313b0d3_12, h]
  | some v => cases v <;> simp [assess_2ecf0313b0d3_12, h, and_assoc]
example : assess_2ecf0313b0d3_12 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2ecf0313b0d3_12 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2ecf0313b0d3_12 true true false (fun _ => none) = none := by decide
example : assess_2ecf0313b0d3_12 true true true (fun _ => some true) = none := by decide
example : assess_2ecf0313b0d3_12 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十四条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_2ecf0313b0d3_14 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_2ecf0313b0d3_14 (e : Evidence) (t : Term) :
    review check_2ecf0313b0d3_14 e t = .stated ↔
    e.applies check_2ecf0313b0d3_14 = .yes ∧ e.matchesTopic check_2ecf0313b0d3_14 = .yes ∧
    (t = check_2ecf0313b0d3_14.main ∨ check_2ecf0313b0d3_14.paired = some t) :=
  stated_iff check_2ecf0313b0d3_14 e t
example : tests check_2ecf0313b0d3_14 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十五条（节选）　生育子女的夫妻，可以通过生育服务登记平台向卫生健康主管部门办理生育登记，
可选办理方式
-/
def check_2ecf0313b0d3_15 : Rule := ⟨"生育子女的夫妻，", none, none, .method, "通过", "生育服务登记平台向卫生健康主管部门办理生育登记"⟩
theorem rule_2ecf0313b0d3_15 (e : Evidence) (c : Claim) :
    review check_2ecf0313b0d3_15 e c = .supported ↔ supported check_2ecf0313b0d3_15 e c :=
  supported_iff check_2ecf0313b0d3_15 e c
example : tests check_2ecf0313b0d3_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十六条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ecf0313b0d3_16 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_2ecf0313b0d3_16 (e : Evidence) :
    review check_2ecf0313b0d3_16 e = outcome check_2ecf0313b0d3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ecf0313b0d3_16.context = .yes ∧ e.party check_2ecf0313b0d3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ecf0313b0d3_16.action = .yes ∧ qualification check_2ecf0313b0d3_16 e = .yes :=
  review_iff check_2ecf0313b0d3_16 e
example : tests check_2ecf0313b0d3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十五条（节选）　对参加城乡居民社会养老保险、城乡居民基本医疗保险的独生子女父母和计划生育双女父母，当地人民政府应当给予适当补贴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ecf0313b0d3_35 : Rule :=
  ⟨"对参加城乡居民社会养老保险、城乡居民基本医疗保险的独生子女父母和计划生育双女父母", "当地人民政府", "", "给予适当补贴", .duty⟩
theorem rule_2ecf0313b0d3_35 (e : Evidence) :
    review check_2ecf0313b0d3_35 e = outcome check_2ecf0313b0d3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ecf0313b0d3_35.context = .yes ∧ e.party check_2ecf0313b0d3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ecf0313b0d3_35.action = .yes ∧ qualification check_2ecf0313b0d3_35 e = .yes :=
  review_iff check_2ecf0313b0d3_35 e
example : tests check_2ecf0313b0d3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十七条（节选）　医疗卫生机构发现育龄夫妻患有严重遗传性疾病的，应当提出医学意见；
分句条件义务
-/
def check_2ecf0313b0d3_17 : Branch := ⟨.d, "医疗卫生机构发现育龄夫妻患有严重遗传性疾病的", "", "提出医学意见", ""⟩
theorem rule_2ecf0313b0d3_17 (e) :
    evaluate check_2ecf0313b0d3_17 e = .opposed ↔ Violated check_2ecf0313b0d3_17 e :=
  conflict_iff _ _
example : tests check_2ecf0313b0d3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十八条（节选）　妇女妊娠期间，所在单位应当调换对其健康有害的工作岗位或场所，以保护孕妇和胎儿。
期间履责分支核对
-/
def check_2ecf0313b0d3_18 : Rule := ⟨"妇女妊娠期间", .during, "所在单位", .duty, "调换对其健康有害的工作岗位或场所，以保护孕妇和胎儿"⟩
theorem rule_2ecf0313b0d3_18 (e : Evidence) :
    favorable (review check_2ecf0313b0d3_18 e) ↔ supported check_2ecf0313b0d3_18 e :=
  review_iff check_2ecf0313b0d3_18 e
example : tests check_2ecf0313b0d3_18 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第十九条（节选）　计划生育技术服务人员应当指导实行计划生育的公民知情选择安全、有效、适宜的避孕措施。
正向行为及其限定核对
-/
def check_2ecf0313b0d3_19 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "实行计划生育的公民知情选择安全、有效、适宜的避孕措施"⟩
theorem rule_2ecf0313b0d3_19 (e : Evidence) :
    review check_2ecf0313b0d3_19 e = .fulfilled ∨ review check_2ecf0313b0d3_19 e = .exercised ∨
      review check_2ecf0313b0d3_19 e = .prohibited ↔ occurred check_2ecf0313b0d3_19 e :=
  event_iff check_2ecf0313b0d3_19 e
example : tests check_2ecf0313b0d3_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十条（节选）　所需经费由各级人民政府按照国家有关规定列入财政预算或者由社会保险予以保障。
按明文援引核对办理
-/
def check_2ecf0313b0d3_20 : Rule :=
  ⟨"所需经费由各级人民政府", "按照", "国家有关规定", "列入财政预算或者由社会保险予以保障", .direct⟩
theorem rule_2ecf0313b0d3_20 (e : Evidence) :
    review check_2ecf0313b0d3_20 e = success check_2ecf0313b0d3_20.mode ↔
    e.scope check_2ecf0313b0d3_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2ecf0313b0d3_20.authority = .yes ∧ e.version check_2ecf0313b0d3_20.authority = .yes ∧
    route check_2ecf0313b0d3_20 e = .yes ∧ e.performed check_2ecf0313b0d3_20.act = .yes ∧
    e.conformity check_2ecf0313b0d3_20.authority check_2ecf0313b0d3_20.act = .yes :=
  success_iff check_2ecf0313b0d3_20 e
example : tests check_2ecf0313b0d3_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十一条（节选）　是农村居民和城镇居民生活困难的，由所在村（居）民委员会给予照顾，并由当地人民政府酌情给予救济。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2ecf0313b0d3_21 : Rule :=
  ⟨"是农村居民和城镇居民生活困难的", "由所在村（居）民委员会给予照顾，并由当地人民政府酌情给予救济", .assignment⟩
theorem rule_2ecf0313b0d3_21 (e : Evidence) :
    applyRule check_2ecf0313b0d3_21 e = result check_2ecf0313b0d3_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ecf0313b0d3_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ecf0313b0d3_21.response = .yes :=
  triggered_iff check_2ecf0313b0d3_21 e
example : tests check_2ecf0313b0d3_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十二条（节选）　县级以上卫生健康主管部门的药具管理机构负责本行政区域内计划生育药具及用品的免费发放管理工作。
直接负责事项
-/
def check_2ecf0313b0d3_22 : Rule := ⟨.direct, "县级以上卫生健康主管部门的药具管理机构", "本行政区域内计划生育药具及用品的免费发放管理工作"⟩
theorem rule_2ecf0313b0d3_22 (x : Record) :
    assess check_2ecf0313b0d3_22 x = .missing ↔
      x.inScope check_2ecf0313b0d3_22.office check_2ecf0313b0d3_22.matter = .yes ∧
      allocation check_2ecf0313b0d3_22 x = .yes ∧ x.performed check_2ecf0313b0d3_22.office check_2ecf0313b0d3_22.matter = .no :=
  missing_iff _ _
example : tests check_2ecf0313b0d3_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十三条（节选）　保证计划生育家庭优先分享改革发展成果，并根据经济社会发展及国家民生政策有关规定提高奖扶标准。
转引依据与办理记录
-/
def check_2ecf0313b0d3_23 : Rule :=
  ⟨"保证计划生育家庭优先分享改革发展成果，并", "经济社会发展及国家民生政策有关规定", "提高奖扶标准", .direct⟩
theorem rule_2ecf0313b0d3_23 (e : Evidence) :
    documented check_2ecf0313b0d3_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ecf0313b0d3_23.matter = .yes ∧
      e.identified check_2ecf0313b0d3_23.basis = .yes ∧ e.fits check_2ecf0313b0d3_23.matter check_2ecf0313b0d3_23.basis = .yes ∧
      condition check_2ecf0313b0d3_23.mode e = true ∧ e.performed check_2ecf0313b0d3_23.basis check_2ecf0313b0d3_23.action = .yes :=
  documented_iff check_2ecf0313b0d3_23 e
example : tests check_2ecf0313b0d3_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十四条（节选）　对人口与计划生育工作取得显著成绩的单位和个人，各级人民政府及卫生健康主管部门应当按照规定给予表彰奖励。
行动与明示依据核对
-/
def check_2ecf0313b0d3_24 : Rule := ⟨"对人口与计划生育工作取得显著成绩的单位和个人，各级人民政府及卫生健康主管部门", .reference, "按照规定", "给予表彰奖励"⟩
theorem rule_2ecf0313b0d3_24 (e : Evidence) :
    review check_2ecf0313b0d3_24 e = .met ↔ fulfilled check_2ecf0313b0d3_24 e :=
  met_iff check_2ecf0313b0d3_24 e
example : tests check_2ecf0313b0d3_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十六条（节选）　妇女怀孕、生育和哺乳期间，按照国家和本省有关规定享受特殊劳动保护并可以获得帮助和补偿。
两类引用要求核对
-/
def check_2ecf0313b0d3_26 : Rule :=
  ⟨"妇女怀孕、生育和哺乳期间，", "按照国家和本省有关规定", .national, (some .provincial), "享受特殊劳动保护并可以获得帮助和补偿"⟩
theorem rule_2ecf0313b0d3_26 (e : Evidence) :
    review check_2ecf0313b0d3_26 e = .conforms ↔ aligned check_2ecf0313b0d3_26 e :=
  aligned_iff check_2ecf0313b0d3_26 e
example : tests check_2ecf0313b0d3_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十七条（节选）　按照规定采取避孕措施的，分别享受以下待遇：（一）放置宫内节育器，休息二日，七日内不安排重体力劳动；（二）结扎输精管，休息二十一日；（三）结扎输卵管，休息二十一日。
清单权利适用
-/
def check_2ecf0313b0d3_27 : Rule := ⟨.right, "按照规定采取避孕措施的，分别享受以下待遇：", ["放置宫内节育器，休息二日，七日内不安排重体力劳动", "结扎输精管，休息二十一日", "结扎输卵管，休息二十一日"]⟩
theorem rule_2ecf0313b0d3_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ecf0313b0d3_27.items[k]? = some s) (a : eligible e s) :
    review check_2ecf0313b0d3_27 e (k+1) = resolve .right (e.acted s) :=
  applicable check_2ecf0313b0d3_27 e k s h a
example : tests check_2ecf0313b0d3_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十八条（节选）　女职工符合人口与计划生育有关规定终止妊娠，按照职工生育保险有关规定休假和享受生育津贴。
分项核对（职工待遇）
-/
-- 限符合所引规定的女职工，仅核对休假与生育津贴两项待遇的缺项，专业事实由外部提供。
def appliesTo_2ecf0313b0d3_28 (employee qualifyingCase leaveBenefit allowance : Bool) : Bool :=
  employee && (qualifyingCase && (!leaveBenefit || !allowance))
theorem rule_2ecf0313b0d3_28 (employee qualifyingCase leaveBenefit allowance : Bool) :
    appliesTo_2ecf0313b0d3_28 employee qualifyingCase leaveBenefit allowance = true ↔ employee = true ∧ (qualifyingCase = true ∧ (leaveBenefit = false ∨ allowance = false)) := by
  simp [appliesTo_2ecf0313b0d3_28]
example : appliesTo_2ecf0313b0d3_28 true true true false = true := by decide
example : appliesTo_2ecf0313b0d3_28 true true false true = true := by decide
example : appliesTo_2ecf0313b0d3_28 true true false false = true := by decide
example : appliesTo_2ecf0313b0d3_28 true true true true = false := by decide
example : appliesTo_2ecf0313b0d3_28 true false true true = false := by decide
example : appliesTo_2ecf0313b0d3_28 true false true false = false := by decide
example : appliesTo_2ecf0313b0d3_28 true false false true = false := by decide
example : appliesTo_2ecf0313b0d3_28 true false false false = false := by decide

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第二十九条（节选）　托育机构应当向县级人民政府卫生健康主管部门备案。
登记备案要求
-/
def check_2ecf0313b0d3_29 : Rule := ⟨"托育机构", none, "向县级人民政府卫生健康主管部门", none, .register, "备案", ""⟩
theorem rule_2ecf0313b0d3_29 (e : Evidence) :
    review check_2ecf0313b0d3_29 e = .missing ↔ gap check_2ecf0313b0d3_29 e :=
  gap_iff check_2ecf0313b0d3_29 e
example : tests check_2ecf0313b0d3_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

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

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_2ecf0313b0d3_30 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_2ecf0313b0d3_30 (xs : List Entry) :
    review check_2ecf0313b0d3_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ecf0313b0d3_30 x :=
  witness _ _
example : tests check_2ecf0313b0d3_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十一条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_2ecf0313b0d3_31 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_2ecf0313b0d3_31 (xs : List Entry) :
    review check_2ecf0313b0d3_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ecf0313b0d3_31 x :=
  witness _ _
example : tests check_2ecf0313b0d3_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文
第三十二条　国家提倡一对夫妻生育一个子女期间，获得《独生子女父母光荣证》的夫妻，凭证继续享受下列待遇：
（一）从发证之月起至子女满十八周岁止，奖给独生子女父母每人每月奖励费二十元以上。
（二）年满六十周岁后，住院治疗期间，给予其子女每年累计不超过二十日的护理假，护理假期间视为出勤。
（三）农村在调整责任田时，对独生子女父母每人按二人（份）分给；按人分配城镇拆迁安置、移民搬迁安置、新农村建设安置、集体经济收入、集体福利、征地补偿等经济利益时，独生子女家庭多分一人份；在招收乡（镇）、村集体企业事业职工及农业经济发展、贷款、扶贫、救灾等方面给予优先照顾。
（四）城镇无业人员、个体经营者和农村居民申请最低生活保障、保障性住房和其他社会保障时，应当优先保障，并给予优惠。其享受的各种计划生育奖励、扶助资金和其他优惠资金不计入家庭收入。
获得《独生子女父母光荣证》后又生育的，终止享受相关的优惠待遇，由县级卫生健康主管部门注销《独生子女父母光荣证》。其在国家提倡一对夫妻生育一个子女期间领取的独生子女父母奖励费不再收回。
年满周岁 · 「年满六十周岁」
-/
def check_2ecf0313b0d3_32 := floorMet 60
theorem rule_2ecf0313b0d3_32 (actual : Nat) : check_2ecf0313b0d3_32 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_2ecf0313b0d3_32 59, check_2ecf0313b0d3_32 60, check_2ecf0313b0d3_32 61) = (false, true, true) := by decide

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文
第三十四条　获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。县级以上人民政府建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
对独生子女意外伤残、死亡的夫妻和计划生育手术并发症患者，符合国家有关特别扶助条件的，在国家扶助标准的基础上，再增加一倍的特别扶助金。
国家对独生子女意外伤残、死亡的夫妻特别扶助标准城乡不相同时，按较高标准执行。
对独生子女死亡的夫妻，省辖市、县级人民政府应当给予救助。
对独生子女意外伤残、死亡且女方年满四十九周岁的夫妻，在生活确有困难或者住院期间可以发放护理补贴。年满六十周岁的独生子女父母可以参照执行。
对独生子女死亡的夫妻失去生活自理能力的，参照特困人员管理体制、供养办法和标准给予生活照顾和物质帮助。
年满周岁 · 「年满四十九周岁」
-/
def check_2ecf0313b0d3_34 := floorMet 49
theorem rule_2ecf0313b0d3_34 (actual : Nat) : check_2ecf0313b0d3_34 actual = true ↔ 49 - actual = 0 :=
  floor_gap 49 actual
example : (check_2ecf0313b0d3_34 48, check_2ecf0313b0d3_34 49, check_2ecf0313b0d3_34 50) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ecf0313b0d3_36 : Rule := ⟨"2ecf0313b0d3_36", .criminal, "构成犯罪的"⟩
theorem rule_2ecf0313b0d3_36 (x : Evidence) :
    review check_2ecf0313b0d3_36 x = .criminal ↔ supported check_2ecf0313b0d3_36 x :=
  supported_iff check_2ecf0313b0d3_36 x
example : tests check_2ecf0313b0d3_36 =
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

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文
第三十七条　违反本条例规定，有下列行为之一的，由卫生健康主管部门依据职权责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_2ecf0313b0d3_37 := inBand 1000000 3000000
theorem rule_2ecf0313b0d3_37 (fen : Nat) :
    check_2ecf0313b0d3_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2ecf0313b0d3_37 999999, check_2ecf0313b0d3_37 1000000, check_2ecf0313b0d3_37 3000000, check_2ecf0313b0d3_37 3000001) =
    (false, true, true, false) := by decide

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文
第三十八条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_2ecf0313b0d3_38 := inBand 500000 5000000
theorem rule_2ecf0313b0d3_38 (fen : Nat) :
    check_2ecf0313b0d3_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2ecf0313b0d3_38 499999, check_2ecf0313b0d3_38 500000, check_2ecf0313b0d3_38 5000000, check_2ecf0313b0d3_38 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第三十九条（节选）　国家机关工作人员在计划生育工作中，有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得：（一）侵犯公民人身权、财产权和其他合法权益的；（二）滥用职权、玩忽职守、徇私舞弊的；（三）索取、收受贿赂的；（四）贪污、挪用、截留、克扣、虚报计划生育经费的；（五）虚报、瞒报、伪造、篡改、拒报人口与计划生育统计数据的。
列举行为择一核对
-/
def check_2ecf0313b0d3_39 : Rule := ⟨"国家机关工作人员在计划生育工作中，有", "下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得",
    "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的", ["索取、收受贿赂的", "贪污、挪用、截留、克扣、虚报计划生育经费的", "虚报、瞒报、伪造、篡改、拒报人口与计划生育统计数据的"], none⟩
theorem rule_2ecf0313b0d3_39 (e : Evidence) :
    review check_2ecf0313b0d3_39 e = .triggered ↔ hit check_2ecf0313b0d3_39 e :=
  hit_iff check_2ecf0313b0d3_39 e
example : tests check_2ecf0313b0d3_39 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第四十条（节选）　违反本条例规定，不履行协助计划生育管理义务的，由有关地方人民政府责令改正，
责令改正事项核对
-/
def check_2ecf0313b0d3_40 : Rule :=
  ⟨"违反本条例规定，不履行协助计划生育管理义务的", "有关地方人民政府", "改正", .unspecified⟩
theorem rule_2ecf0313b0d3_40 (e : Evidence) :
    review check_2ecf0313b0d3_40 e = .matched ↔ confirmed check_2ecf0313b0d3_40 e :=
  matched_iff check_2ecf0313b0d3_40 e
example : tests check_2ecf0313b0d3_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第四十一条（节选）　对不履行人口与计划生育工作职责，或者没有完成年度人口与计划生育工作目标的省辖市、县（市、区）、乡（镇）人民政府、街道办事处和国家机关、社会团体、企业事业单位、村（居）民委员会给予下列处理：（一）当年不得评为综合性先进集体和文明单位；（二）通报批评；
按引导语核对前两项的归属
-/
def check_2ecf0313b0d3_41 : Rule :=
  ⟨"对不履行人口与计划生育工作职责，或者没有完成年度人口与计划生育工作目标的省辖市、县（市、区）、乡（镇）人民政府、街道办事处和国家机关、社会团体、企业事业单位、村（居）民委员会给予下列处理", .member, "当年不得评为综合性先进集体和文明单位", "通报批评"⟩
theorem rule_2ecf0313b0d3_41 (e : Evidence) (i : Position) :
    review check_2ecf0313b0d3_41 e i = .listed ↔
    e.applies check_2ecf0313b0d3_41 i (words check_2ecf0313b0d3_41 i) = .yes ∧
    e.fact check_2ecf0313b0d3_41 i (words check_2ecf0313b0d3_41 i) = .yes :=
  positive_iff check_2ecf0313b0d3_41 e i
example : tests check_2ecf0313b0d3_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《河南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017e001e6c6014b5
原文节选
第四十二条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ecf0313b0d3_42 := reached 20030101
theorem rule_2ecf0313b0d3_42 (d : Nat) (h : check_2ecf0313b0d3_42 d) (later : Nat) (le : d ≤ later) :
    check_2ecf0313b0d3_42 later := reached_later h le
example : ¬ check_2ecf0313b0d3_42 20021231 ∧ check_2ecf0313b0d3_42 20030101 := by
  unfold check_2ecf0313b0d3_42 reached
  decide

end LocalLaw.Supplement
