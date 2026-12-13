import LocalLaw.ActionRecords
import LocalLaw.Alternatives
import LocalLaw.AssignedOffices
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Circumstances
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.CorrectionOrders
import LocalLaw.Designations
import LocalLaw.Discretion
import LocalLaw.EnumeratedTests
import LocalLaw.ItemReviews
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.MixedConduct
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyMeasures
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第一条（节选）　为了统筹解决人口问题，实现人口与经济、社会、资源、环境的协调和可持续发展，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94ef6ff1e255_1 : Rule :=
  ⟨"统筹解决人口问题", "实现人口与经济、社会、资源、环境的协调和可持续发展", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_94ef6ff1e255_1 (e : Evidence) :
    review check_94ef6ff1e255_1 e = .allSupported ↔ aligned check_94ef6ff1e255_1 e :=
  allSupported_iff check_94ef6ff1e255_1 e
example : tests check_94ef6ff1e255_1 =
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

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二条（节选）　本省行政区域内的公民、法人和其他组织应当遵守本条例。
遵守执行核对
-/
def check_94ef6ff1e255_2 : Rule := ⟨"本省行政区域内的公民、法人和其他组织", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_94ef6ff1e255_2 (e : Evidence) :
    review check_94ef6ff1e255_2 e = .unmet ↔ gap check_94ef6ff1e255_2 e :=
  gap_iff check_94ef6ff1e255_2 e
example : tests check_94ef6ff1e255_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三条（节选）　公民有生育的权利，也有依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_94ef6ff1e255_3 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_94ef6ff1e255_3 (e : Evidence) (f : String → Fact) :
    ((review check_94ef6ff1e255_3 e).1 = .recorded ↔
      check_94ef6ff1e255_3.verbs ≠ [] ∧ e.scope check_94ef6ff1e255_3.context = .yes ∧
      e.sameSubject check_94ef6ff1e255_3.subject = .yes ∧
      ∀ v ∈ check_94ef6ff1e255_3.verbs, e.measure v check_94ef6ff1e255_3.subject = .yes) ∧
    review check_94ef6ff1e255_3 {e with outcome := f} = ((review check_94ef6ff1e255_3 e).1, f check_94ef6ff1e255_3.subject) :=
  ⟨recorded_iff check_94ef6ff1e255_3 e, outcome_independent check_94ef6ff1e255_3 e f⟩
example : tests check_94ef6ff1e255_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四条（节选）　实行计划生育，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。
地方行动与政策成效分开记录
-/
def check_94ef6ff1e255_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展"⟩
theorem rule_94ef6ff1e255_4 (e : Evidence) (f : String → Fact) :
    ((review check_94ef6ff1e255_4 e).1 = .recorded ↔
      check_94ef6ff1e255_4.verbs ≠ [] ∧ e.scope check_94ef6ff1e255_4.context = .yes ∧
      e.sameSubject check_94ef6ff1e255_4.subject = .yes ∧
      ∀ v ∈ check_94ef6ff1e255_4.verbs, e.measure v check_94ef6ff1e255_4.subject = .yes) ∧
    review check_94ef6ff1e255_4 {e with outcome := f} = ((review check_94ef6ff1e255_4 e).1, f check_94ef6ff1e255_4.subject) :=
  ⟨recorded_iff check_94ef6ff1e255_4 e, outcome_independent check_94ef6ff1e255_4 e f⟩
example : tests check_94ef6ff1e255_4 =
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

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第五条（节选）　各级人民政府应当把人口与计划生育经费列入财政预算，随着财政收入的增长增加对计划生育事业的投入，逐步提高人口与计划生育经费投入的总体水平，并予以保障。
各级职责
-/
def check_94ef6ff1e255_5 : Rule := ⟨.localLevels, "各级人民政府", "把人口与计划生育经费列入财政预算，随着财政收入的增长增加对计划生育事业的投入，逐步提高人口与计划生育经费投入的总体水平，并予以保障", false⟩
theorem rule_94ef6ff1e255_5 (xs : List Entry) :
    review check_94ef6ff1e255_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_5 x :=
  witness _ _
example : tests check_94ef6ff1e255_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十一条（节选）　各级人民政府应当建立政府负责、部门配合、群众参与的综合治理出生人口性别比失衡工作机制，明确专（兼）职人员，实施综合治理过程评估和责任考核。
各级职责
-/
def check_94ef6ff1e255_11 : Rule := ⟨.localLevels, "各级人民政府", "建立政府负责、部门配合、群众参与的综合治理出生人口性别比失衡工作机制，明确专（兼）职人员，实施综合治理过程评估和责任考核", false⟩
theorem rule_94ef6ff1e255_11 (xs : List Entry) :
    review check_94ef6ff1e255_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_11 x :=
  witness _ _
example : tests check_94ef6ff1e255_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十二条（节选）　各级人民政府应当制定提高出生人口素质的规划，建立健全出生缺陷干预防治网络，加强出生缺陷干预能力建设，实施出生缺陷干预。
各级职责
-/
def check_94ef6ff1e255_12 : Rule := ⟨.localLevels, "各级人民政府", "制定提高出生人口素质的规划，建立健全出生缺陷干预防治网络，加强出生缺陷干预能力建设，实施出生缺陷干预", false⟩
theorem rule_94ef6ff1e255_12 (xs : List Entry) :
    review check_94ef6ff1e255_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_12 x :=
  witness _ _
example : tests check_94ef6ff1e255_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第六条（节选）　各级人民政府及其工作人员在推行计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。
对应履行行为与禁止行为
-/
def check_94ef6ff1e255_6 : Rule :=
  ⟨"各级人民政府及其工作人员在推行计划生育工作中", "严格依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_94ef6ff1e255_6 (e : Evidence) :
    (review check_94ef6ff1e255_6 e = .bothMet ↔
      e.scope check_94ef6ff1e255_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_94ef6ff1e255_6.required = .yes ∧ e.occurred check_94ef6ff1e255_6.forbidden = .no) ∧
    (review check_94ef6ff1e255_6 e = .bothFailed ↔
      e.scope check_94ef6ff1e255_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_94ef6ff1e255_6.required = .no ∧ e.occurred check_94ef6ff1e255_6.forbidden = .yes) :=
  outcomes check_94ef6ff1e255_6 e
example : tests check_94ef6ff1e255_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第七条（节选）　省人民政府卫生健康主管部门负责全省计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_94ef6ff1e255_7 : Rule := ⟨.direct, "省人民政府卫生健康主管部门", "全省计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_94ef6ff1e255_7 (x : Record) :
    assess check_94ef6ff1e255_7 x = .missing ↔
      x.inScope check_94ef6ff1e255_7.office check_94ef6ff1e255_7.matter = .yes ∧
      allocation check_94ef6ff1e255_7 x = .yes ∧ x.performed check_94ef6ff1e255_7.office check_94ef6ff1e255_7.matter = .no :=
  missing_iff _ _
example : tests check_94ef6ff1e255_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第八条（节选）　各级人民政府对在人口与计划生育工作中有突出成绩或者特殊贡献的组织和个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_94ef6ff1e255_8 : Rule :=
  ⟨"各级人民政府对在人口与计划生育工作中有突出成绩或者特殊贡献的组织和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_94ef6ff1e255_8 (e : Evidence) :
    review check_94ef6ff1e255_8 e = .fulfilled ∨ review check_94ef6ff1e255_8 e = .exercised ∨
      review check_94ef6ff1e255_8 e = .prohibited ↔ occurred check_94ef6ff1e255_8 e :=
  event_iff check_94ef6ff1e255_8 e
example : tests check_94ef6ff1e255_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第九条（节选）　县级以上人民政府根据上一级人民政府制定的人口发展规划，结合当地实际，编制本行政区域的人口发展规划和年度人口计划，并将其纳入国民经济和社会发展计划。
明示公共机构与工作事项核对
-/
def check_94ef6ff1e255_9 : Rule :=
  ⟨"县级以上人民政府", "根据上一级人民政府制定的人口发展规划，结合当地实际，编制本行政区域的人口发展规划和年度人口计划，并将其纳入国民经济和社会发展计划", .responsible⟩
theorem rule_94ef6ff1e255_9 (e : Evidence) :
    review check_94ef6ff1e255_9 e = finding check_94ef6ff1e255_9.role true ↔ e.sameCase = true ∧
    e.identity check_94ef6ff1e255_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94ef6ff1e255_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94ef6ff1e255_9.office check_94ef6ff1e255_9.remit = .yes :=
  seen_iff check_94ef6ff1e255_9 e
example : tests check_94ef6ff1e255_9 =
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

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十条（节选）　村（居）民委员会应当依法做好计划生育工作。
村居委员会职责
-/
def check_94ef6ff1e255_10 : Rule := ⟨.committees, "村（居）民委员会", "依法做好计划生育工作", false⟩
theorem rule_94ef6ff1e255_10 (xs : List Entry) :
    review check_94ef6ff1e255_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_10 x :=
  witness _ _
example : tests check_94ef6ff1e255_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十三条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主。
指定主体共同办理的核对
-/
def check_94ef6ff1e255_13 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地的人民政府", "共同负责管理，以现居住地为主", .coordination⟩
theorem rule_94ef6ff1e255_13 (e : Evidence) :
    completed check_94ef6ff1e255_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_94ef6ff1e255_13.scope = .yes ∧
    e.identity check_94ef6ff1e255_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94ef6ff1e255_13.office check_94ef6ff1e255_13.task = .yes ∧
    e.recorded check_94ef6ff1e255_13.office check_94ef6ff1e255_13.task = .yes ∧ routeCheck check_94ef6ff1e255_13.route e = .yes :=
  completed_iff check_94ef6ff1e255_13 e
example : tests check_94ef6ff1e255_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十四条（节选）　实行人口与计划生育综合治理目标管理责任制，有关部门应当履行职责，并接受同级人民政府和上级人民政府卫生健康主管部门督查、督导。
并列行为核对
-/
def check_94ef6ff1e255_14 : Rule := ⟨"实行人口与计划生育综合治理目标管理责任制，有关部门", "履行职责", .none, "接受同级人民政府和上级人民政府卫生健康主管部门督查、督导"⟩
theorem rule_94ef6ff1e255_14 (e : Evidence) :
    review check_94ef6ff1e255_14 e = .met ↔ fulfilled check_94ef6ff1e255_14 e :=
  met_iff check_94ef6ff1e255_14 e
example : tests check_94ef6ff1e255_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十五条（节选）　人口与计划生育统计必须执行《中华人民共和国统计法》，
同一记录办理事项核对
-/
def check_94ef6ff1e255_15 : Rule :=
  ⟨"人口与计划生育统计必须", false, .actExecute, "《中华人民共和国统计法》"⟩
theorem rule_94ef6ff1e255_15 (e : Evidence) :
    review check_94ef6ff1e255_15 e = .matched ↔ backed check_94ef6ff1e255_15 e :=
  matched_iff check_94ef6ff1e255_15 e
example : tests check_94ef6ff1e255_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十六条（节选）　一对夫妻可以生育三个子女。
适用语境与选择办理
-/
def check_94ef6ff1e255_16 : Rule :=
  ⟨"一对夫妻", "一对夫妻", "", "生育三个子女", .choice⟩
theorem rule_94ef6ff1e255_16 (e : Evidence) :
    review check_94ef6ff1e255_16 e = outcome check_94ef6ff1e255_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ef6ff1e255_16.context = .yes ∧ e.party check_94ef6ff1e255_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ef6ff1e255_16.action = .yes ∧ qualification check_94ef6ff1e255_16 e = .yes :=
  review_iff check_94ef6ff1e255_16 e
example : tests check_94ef6ff1e255_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十七条（节选）　公民依法结婚符合法定条件生育子女的，应当到现居住地乡镇人民政府、街道办事处、村（居）民委员会或者通过在线服务平台登记，免费领取生育服务证。
条件履责分支核对
-/
def check_94ef6ff1e255_17 : Rule := ⟨"公民依法结婚符合法定条件生育子女的", .caseFact, "", .duty, "到现居住地乡镇人民政府、街道办事处、村（居）民委员会或者通过在线服务平台登记，免费领取生育服务证"⟩
theorem rule_94ef6ff1e255_17 (e : Evidence) :
    favorable (review check_94ef6ff1e255_17 e) ↔ supported check_94ef6ff1e255_17 e :=
  review_iff check_94ef6ff1e255_17 e
example : tests check_94ef6ff1e255_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十八条（节选）　夫妻双方或者一方是归国华侨或者台湾、香港、澳门同胞以及涉外婚姻的生育，按照国家有关规定执行。
单类引用要求核对
-/
def check_94ef6ff1e255_18 : Rule :=
  ⟨"夫妻双方或者一方是归国华侨或者台湾、香港、澳门同胞以及涉外婚姻的生育，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_94ef6ff1e255_18 (e : Evidence) :
    review check_94ef6ff1e255_18 e = .conforms ↔ aligned check_94ef6ff1e255_18 e :=
  aligned_iff check_94ef6ff1e255_18 e
example : tests check_94ef6ff1e255_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十四条（节选）　计划生育手术发生事故的，按照国家有关规定处理。
单类引用要求核对
-/
def check_94ef6ff1e255_24 : Rule :=
  ⟨"计划生育手术发生事故的，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_94ef6ff1e255_24 (e : Evidence) :
    review check_94ef6ff1e255_24 e = .conforms ↔ aligned check_94ef6ff1e255_24 e :=
  aligned_iff check_94ef6ff1e255_24 e
example : tests check_94ef6ff1e255_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十二条（节选）　妇女怀孕、生育和哺乳期间，按照国家有关规定享受特殊劳动保护并可以获得帮助和补偿。
单类引用要求核对
-/
def check_94ef6ff1e255_32 : Rule :=
  ⟨"妇女怀孕、生育和哺乳期间，", "按照国家有关规定", .national, none, "享受特殊劳动保护并可以获得帮助和补偿"⟩
theorem rule_94ef6ff1e255_32 (e : Evidence) :
    review check_94ef6ff1e255_32 e = .conforms ↔ aligned check_94ef6ff1e255_32 e :=
  aligned_iff check_94ef6ff1e255_32 e
example : tests check_94ef6ff1e255_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第十九条（节选）　医疗卫生机构应当按照国家有关规定，认真履行职责，做好以下服务：（一）对育龄人群开展人口与计划生育基础知识宣传教育，对育龄妇女开展计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗；（二）指导育龄夫妻知情选择安全、有效、适宜的避孕措施；（三）做好婚前保健、围孕期、孕产期保健服务，防止或者减少出生缺陷，提高出生婴儿健康水平；（四）做好与计划生育有关的医疗卫生服务。
连续编号分项核对·列举事项的分项归属
-/
def check_94ef6ff1e255_19 : Rule :=
  ⟨"医疗卫生机构应当按照国家有关规定，认真履行职责，做好以下服务：", .candidate, ["对育龄人群开展人口与计划生育基础知识宣传教育，对育龄妇女开展计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", "指导育龄夫妻知情选择安全、有效、适宜的避孕措施", "做好婚前保健、围孕期、孕产期保健服务，防止或者减少出生缺陷，提高出生婴儿健康水平", "做好与计划生育有关的医疗卫生服务"]⟩
theorem rule_94ef6ff1e255_19 (e : Evidence) :
    confirmed check_94ef6ff1e255_19 e = true ↔ e.sameCase = true ∧ e.common check_94ef6ff1e255_19.head = .yes ∧
      (∃ s ∈ check_94ef6ff1e255_19.items, matched check_94ef6ff1e255_19 e s = true) ∧
      (requiresAll check_94ef6ff1e255_19.mode = true → ∀ s ∈ check_94ef6ff1e255_19.items, accounted check_94ef6ff1e255_19 e s = true) :=
  confirmed_iff check_94ef6ff1e255_19 e
set_option maxRecDepth 4096 in
example : tests check_94ef6ff1e255_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十条（节选）　卫生健康主管部门负责避孕药具统一发放、供应的管理，配合有关部门对避孕药具市场进行监督。
分句明示机构与承办事项
-/
def check_94ef6ff1e255_20 : Rule :=
  ⟨"卫生健康主管部门", "负责避孕药具统一发放、供应的管理，配合有关部门对避孕药具市场进行监督", .responsible⟩
theorem rule_94ef6ff1e255_20 (e : Evidence) :
    review check_94ef6ff1e255_20 e = finding check_94ef6ff1e255_20.role true ↔ e.sameCase = true ∧
    e.identity check_94ef6ff1e255_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94ef6ff1e255_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94ef6ff1e255_20.office check_94ef6ff1e255_20.remit = .yes :=
  seen_iff check_94ef6ff1e255_20 e
example : tests check_94ef6ff1e255_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十一条（节选）　禁止利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_94ef6ff1e255_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_94ef6ff1e255_21 (e : Evidence) :
    review check_94ef6ff1e255_21 e = outcome check_94ef6ff1e255_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ef6ff1e255_21.context = .yes ∧ e.party check_94ef6ff1e255_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ef6ff1e255_21.action = .yes ∧ qualification check_94ef6ff1e255_21 e = .yes :=
  review_iff check_94ef6ff1e255_21 e
example : tests check_94ef6ff1e255_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十二条（节选）　患有不孕不育症的夫妻可以到具有开展人类辅助生殖技术资质的医疗机构，选择人类辅助生殖技术生育子女。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ef6ff1e255_22 : Rule :=
  ⟨"患有不孕不育症的夫妻", "本分句依上下文确定的适用主体", "", "到具有开展人类辅助生殖技术资质的医疗机构，选择人类辅助生殖技术生育子女", .choice⟩
theorem rule_94ef6ff1e255_22 (e : Evidence) :
    review check_94ef6ff1e255_22 e = outcome check_94ef6ff1e255_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ef6ff1e255_22.context = .yes ∧ e.party check_94ef6ff1e255_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ef6ff1e255_22.action = .yes ∧ qualification check_94ef6ff1e255_22 e = .yes :=
  review_iff check_94ef6ff1e255_22 e
example : tests check_94ef6ff1e255_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十六条（节选）　接受节育手术后，需要施行取出宫内节育器、取出皮下埋置剂、输卵管吻合、输精管吻合等恢复生育手术的，医疗机构可以为其施行手术。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ef6ff1e255_26 : Rule :=
  ⟨"接受节育手术后，需要施行取出宫内节育器、取出皮下埋置剂、输卵管吻合、输精管吻合等恢复生育手术的", "医疗机构", "", "为其施行手术", .choice⟩
theorem rule_94ef6ff1e255_26 (e : Evidence) :
    review check_94ef6ff1e255_26 e = outcome check_94ef6ff1e255_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ef6ff1e255_26.context = .yes ∧ e.party check_94ef6ff1e255_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ef6ff1e255_26.action = .yes ∧ qualification check_94ef6ff1e255_26 e = .yes :=
  review_iff check_94ef6ff1e255_26 e
example : tests check_94ef6ff1e255_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十三条（节选）　禁止非法为他人施行计划生育手术。
直接禁止行为
-/
def check_94ef6ff1e255_23 : Rule := ⟨.direct, "", "", "非法为他人施行计划生育手术"⟩
theorem rule_94ef6ff1e255_23 (e : Evidence) :
    review check_94ef6ff1e255_23 e = .conflict ↔ conflictFacts check_94ef6ff1e255_23 e :=
  conflict_iff check_94ef6ff1e255_23 e
example : tests check_94ef6ff1e255_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十五条（节选）　计划生育手术费用、手术并发症的治疗费用，受术者是国家机关工作人员、企业事业单位职工，参加了统筹地区生育保险的，其费用在职工基本医疗保险统筹基金中列支，未参加统筹地区生育保险的，由用人单位支付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_94ef6ff1e255_25 : Rule :=
  ⟨"计划生育手术费用、手术并发症的治疗费用，受术者是国家机关工作人员、企业事业单位职工，参加了统筹地区生育保险的，其费用在职工基本医疗保险统筹基金中列支，未参加统筹地区生育保险的", "由用人单位支付", .assignment⟩
theorem rule_94ef6ff1e255_25 (e : Evidence) :
    applyRule check_94ef6ff1e255_25 e = result check_94ef6ff1e255_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94ef6ff1e255_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94ef6ff1e255_25.response = .yes :=
  triggered_iff check_94ef6ff1e255_25 e
example : tests check_94ef6ff1e255_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十七条（节选）　经鉴定确因计划生育手术事故丧失劳动能力，导致生活困难的城乡居民，符合救助条件的，由民政部门负责社会救助。
明示承办与办理环节
-/
def check_94ef6ff1e255_27 : Rule :=
  ⟨"经鉴定确因计划生育手术事故丧失劳动能力，导致生活困难的城乡居民，符合救助条件的，", false, .department, "民政部门", .operation, "负责社会救助"⟩
theorem rule_94ef6ff1e255_27 (e : Evidence) :
    review check_94ef6ff1e255_27 e = .matched ↔ confirmed check_94ef6ff1e255_27 e :=
  matched_iff check_94ef6ff1e255_27 e
example : tests check_94ef6ff1e255_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十八条（节选）　省人民政府采取财政、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
工作措施与目标分列核对
-/
def check_94ef6ff1e255_28 : Rule :=
  ⟨"省人民政府", ["采取"], "财政、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担"⟩
theorem rule_94ef6ff1e255_28 (e : Evidence) (f : String → Fact) :
    ((review check_94ef6ff1e255_28 e).1 = .recorded ↔
      check_94ef6ff1e255_28.verbs ≠ [] ∧ e.scope check_94ef6ff1e255_28.context = .yes ∧
      e.sameSubject check_94ef6ff1e255_28.subject = .yes ∧
      ∀ v ∈ check_94ef6ff1e255_28.verbs, e.measure v check_94ef6ff1e255_28.subject = .yes) ∧
    review check_94ef6ff1e255_28 {e with outcome := f} = ((review check_94ef6ff1e255_28 e).1, f check_94ef6ff1e255_28.subject) :=
  ⟨recorded_iff check_94ef6ff1e255_28 e, outcome_independent check_94ef6ff1e255_28 e f⟩
example : tests check_94ef6ff1e255_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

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

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第二十九条（节选）　托育机构应当按照托育服务相关标准和规范进行设置和提供服务，并向县级人民政府卫生健康主管部门备案。
并列义务
-/
def check_94ef6ff1e255_29 : Clause := .both "托育机构" "按照托育服务相关标准和规范进行设置和提供服务" "向县级人民政府卫生健康主管部门备案"
theorem rule_94ef6ff1e255_29 (f : Key → Fact) :
    evaluate check_94ef6ff1e255_29 f = .opposed ↔ Opposed check_94ef6ff1e255_29 f :=
  opposed_iff _ _
example : probes check_94ef6ff1e255_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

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

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十条（节选）　县级以上人民政府应当综合考虑城乡区域发展特点，在城乡社区建设改造中，采取新建、改建、购置、置换、租赁等方式，配置与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_94ef6ff1e255_30 : Rule := ⟨.countyUp, "县级以上人民政府", "综合考虑城乡区域发展特点，在城乡社区建设改造中，采取新建、改建、购置、置换、租赁等方式，配置与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_94ef6ff1e255_30 (xs : List Entry) :
    review check_94ef6ff1e255_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_30 x :=
  witness _ _
example : tests check_94ef6ff1e255_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十一条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，依托妇幼保健机构、普惠托育机构等普及科学育儿知识，增强家庭的科学育儿能力。
县级以上职责
-/
def check_94ef6ff1e255_31 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，依托妇幼保健机构、普惠托育机构等普及科学育儿知识，增强家庭的科学育儿能力", false⟩
theorem rule_94ef6ff1e255_31 (xs : List Entry) :
    review check_94ef6ff1e255_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ef6ff1e255_31 x :=
  witness _ _
example : tests check_94ef6ff1e255_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十四条（节选）　各级人民政府应当建立健全计划生育利益导向机制，
建立与健全事项
-/
def check_94ef6ff1e255_34 : Rule := ⟨.both, "各级人民政府", "计划生育利益导向机制"⟩
theorem rule_94ef6ff1e255_34 (e : Evidence) :
    review check_94ef6ff1e255_34 e = .missing ↔ gap check_94ef6ff1e255_34 e :=
  gap_iff check_94ef6ff1e255_34 e
example : tests check_94ef6ff1e255_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十五条（节选）　已经领取《独生子女父母光荣证》的，以及依法生育两个女孩并已落实绝育措施的，继续享受原有各项计划生育奖励优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94ef6ff1e255_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已经领取《独生子女父母光荣证》的，以及依法生育两个女孩并已落实绝育措施的" && !excepted && true then some "继续享受原有各项计划生育奖励优惠政策" else none
theorem rule_94ef6ff1e255_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94ef6ff1e255_35 s c e stage).isSome = true ↔
    s = true ∧ c "已经领取《独生子女父母光荣证》的，以及依法生育两个女孩并已落实绝育措施的" = true ∧ e = false := by
  simp [check_94ef6ff1e255_35, and_assoc, apply_ite Option.isSome]
example : check_94ef6ff1e255_35 true (fun _ => true) false 0 = some "继续享受原有各项计划生育奖励优惠政策" := rfl
example : check_94ef6ff1e255_35 true (fun _ => false) false 0 = none := rfl
example : check_94ef6ff1e255_35 true (fun _ => true) true 0 = none := rfl
example : check_94ef6ff1e255_35 false (fun _ => true) false 1 = none := rfl

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十三条（节选）　对已经领取《独生子女父母光荣证》的夫妻生育第二个子女，二女绝育户再生育的，停止原享受的各项计划生育奖励优惠待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94ef6ff1e255_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对已经领取《独生子女父母光荣证》的夫妻生育第二个子女，二女绝育户再生育的" && !excepted && true then some "停止原享受的各项计划生育奖励优惠待遇" else none
theorem rule_94ef6ff1e255_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94ef6ff1e255_43 s c e stage).isSome = true ↔
    s = true ∧ c "对已经领取《独生子女父母光荣证》的夫妻生育第二个子女，二女绝育户再生育的" = true ∧ e = false := by
  simp [check_94ef6ff1e255_43, and_assoc, apply_ite Option.isSome]
example : check_94ef6ff1e255_43 true (fun _ => true) false 0 = some "停止原享受的各项计划生育奖励优惠待遇" := rfl
example : check_94ef6ff1e255_43 true (fun _ => false) false 0 = none := rfl
example : check_94ef6ff1e255_43 true (fun _ => true) true 0 = none := rfl
example : check_94ef6ff1e255_43 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十六条（节选）　各级人民政府为农村中已经领取《独生子女父母光荣证》的家庭、生育两个女孩并已落实绝育措施的家庭和其他实行计划生育的家庭，推行养老保险制度及提供其他社会保障。
地方治理明确措施的记录
-/
def check_94ef6ff1e255_36 : Rule :=
  ⟨"各级人民政府为农村中已经领取《独生子女父母光荣证》的家庭、生育两个女孩并已落实绝育措施的家庭和其他实行计划生育的家庭，", ["推行"], "养老保险制度及提供其他社会保障"⟩
theorem rule_94ef6ff1e255_36 (e : Evidence) (f : String → Fact) :
    ((review check_94ef6ff1e255_36 e).1 = .recorded ↔
      check_94ef6ff1e255_36.verbs ≠ [] ∧ e.scope check_94ef6ff1e255_36.context = .yes ∧
      e.sameSubject check_94ef6ff1e255_36.subject = .yes ∧
      ∀ v ∈ check_94ef6ff1e255_36.verbs, e.measure v check_94ef6ff1e255_36.subject = .yes) ∧
    review check_94ef6ff1e255_36 {e with outcome := f} = ((review check_94ef6ff1e255_36 e).1, f check_94ef6ff1e255_36.subject) :=
  ⟨recorded_iff check_94ef6ff1e255_36 e, outcome_independent check_94ef6ff1e255_36 e f⟩
example : tests check_94ef6ff1e255_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十七条（节选）　县级人民政府在实施城乡居民基本医疗保险中，应当为农村已经领取《独生子女父母光荣证》的独生子女户、生育两个女孩并已落实绝育措施的二女户的父母及其未成年子女缴纳需要由个人缴纳的基本医疗保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ef6ff1e255_37 : Rule :=
  ⟨"县级人民政府在实施城乡居民基本医疗保险中，", "本分句依上下文确定的适用主体", "", "为农村已经领取《独生子女父母光荣证》的独生子女户、生育两个女孩并已落实绝育措施的二女户的父母及其未成年子女缴纳需要由个人缴纳的基本医疗保险费", .duty⟩
theorem rule_94ef6ff1e255_37 (e : Evidence) :
    review check_94ef6ff1e255_37 e = outcome check_94ef6ff1e255_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ef6ff1e255_37.context = .yes ∧ e.party check_94ef6ff1e255_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ef6ff1e255_37.action = .yes ∧ qualification check_94ef6ff1e255_37 e = .yes :=
  review_iff check_94ef6ff1e255_37 e
example : tests check_94ef6ff1e255_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十八条（节选）　已经领取《独生子女父母光荣证》的家庭，可以享受以下奖励和优惠待遇：（一）发给独生子女父母一次性奖励费100元至500元，并从领证当月起每月领取5元以上的独生子女保健费，至子女满14周岁止；（二）国家机关工作人员、事业单位职工按照规定退休的，按本人退休当月基本工资的5%加发退休补贴，但加发后的计发比例不得超过100%，退休补贴可以一次性发放，企业职工按照规定退休的，按退休时基本养老金的5%加发养老金，具体办法由省人民政府制定；（三）在老年人福利、养老服务等方面给予必要的优先和照顾；（四）独生子女升学、劳动就业、农村安排宅基地，在同等条件下优先照顾。
清单许可适用
-/
def check_94ef6ff1e255_38 : Rule := ⟨.option, "已经领取《独生子女父母光荣证》的家庭，可以享受以下奖励和优惠待遇：", ["发给独生子女父母一次性奖励费100元至500元，并从领证当月起每月领取5元以上的独生子女保健费，至子女满14周岁止", "国家机关工作人员、事业单位职工按照规定退休的，按本人退休当月基本工资的5%加发退休补贴，但加发后的计发比例不得超过100%，退休补贴可以一次性发放，企业职工按照规定退休的，按退休时基本养老金的5%加发养老金，具体办法由省人民政府制定", "在老年人福利、养老服务等方面给予必要的优先和照顾", "独生子女升学、劳动就业、农村安排宅基地，在同等条件下优先照顾"]⟩
theorem rule_94ef6ff1e255_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_94ef6ff1e255_38.items[k]? = some s) (a : eligible e s) :
    review check_94ef6ff1e255_38 e (k+1) = resolve .option (e.acted s) :=
  applicable check_94ef6ff1e255_38 e k s h a
example : tests check_94ef6ff1e255_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第三十九条（节选）　夫妻双方均不是国家机关工作人员、企业事业单位职工的，由户籍所在地县级人民政府承担。
办理管理主体
-/
def check_94ef6ff1e255_39 : Rule := ⟨"夫妻双方均不是国家机关工作人员、企业事业单位职工的，", "户籍所在地县级人民政府", .administer, "承担", false, false⟩
theorem rule_94ef6ff1e255_39 (e : Evidence) :
    review check_94ef6ff1e255_39 e = .missing ↔ gap check_94ef6ff1e255_39 e :=
  gap_iff check_94ef6ff1e255_39 e
example : tests check_94ef6ff1e255_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十条（节选）　已经领取《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。
按明文援引核对办理
-/
def check_94ef6ff1e255_40 : Rule :=
  ⟨"已经领取《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，", "按照", "规定", "获得扶助", .direct⟩
theorem rule_94ef6ff1e255_40 (e : Evidence) :
    review check_94ef6ff1e255_40 e = success check_94ef6ff1e255_40.mode ↔
    e.scope check_94ef6ff1e255_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_94ef6ff1e255_40.authority = .yes ∧ e.version check_94ef6ff1e255_40.authority = .yes ∧
    route check_94ef6ff1e255_40 e = .yes ∧ e.performed check_94ef6ff1e255_40.act = .yes ∧
    e.conformity check_94ef6ff1e255_40.authority check_94ef6ff1e255_40.act = .yes :=
  success_iff check_94ef6ff1e255_40 e
example : tests check_94ef6ff1e255_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十一条（节选）　在乡镇以上人民政府、街道办事处、企业事业单位从事计划生育工作的专职（含招聘）人员，可以享受人民政府或者单位发放的岗位津贴和劳动保护待遇。
可选办理方式
-/
def check_94ef6ff1e255_41 : Rule := ⟨"在乡镇以上人民政府、街道办事处、企业事业单位从事计划生育工作的专职（含招聘）人员，", none, none, .method, "享受", "人民政府或者单位发放的岗位津贴和劳动保护待遇"⟩
theorem rule_94ef6ff1e255_41 (e : Evidence) (c : Claim) :
    review check_94ef6ff1e255_41 e c = .supported ↔ supported check_94ef6ff1e255_41 e c :=
  supported_iff check_94ef6ff1e255_41 e c
example : tests check_94ef6ff1e255_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文
第四十二条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处5000元以上5万元以下的罚款；情节严重的，责令停止托育服务，并处5万元以上10万元以下的罚款。
托育机构有虐待婴幼儿行为尚不构成犯罪的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_94ef6ff1e255_42 := inBand 500000 5000000
theorem rule_94ef6ff1e255_42 (fen : Nat) :
    check_94ef6ff1e255_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_94ef6ff1e255_42 499999, check_94ef6ff1e255_42 500000, check_94ef6ff1e255_42 5000000, check_94ef6ff1e255_42 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文
第四十五条　违反本条例规定，有下列情形之一，尚不构成犯罪的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得1万元以上的，处违法所得2倍以上6倍以下的罚款；没有违法所得或者违法所得不足1万元的，处1万元以上3万元以下的罚款：
（一）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的；
（二）非法为他人施行计划生育手术的。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_94ef6ff1e255_45 := inBand 1000000 3000000
theorem rule_94ef6ff1e255_45 (fen : Nat) :
    check_94ef6ff1e255_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_94ef6ff1e255_45 999999, check_94ef6ff1e255_45 1000000, check_94ef6ff1e255_45 3000000, check_94ef6ff1e255_45 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十四条（节选）　单位或者个人违反本条例规定，不履行计划生育管理职责的，由同级人民政府责令改正，
责令改正事项核对
-/
def check_94ef6ff1e255_44 : Rule :=
  ⟨"单位或者个人违反本条例规定，不履行计划生育管理职责的", "同级人民政府", "改正", .unspecified⟩
theorem rule_94ef6ff1e255_44 (e : Evidence) :
    review check_94ef6ff1e255_44 e = .matched ↔ confirmed check_94ef6ff1e255_44 e :=
  matched_iff check_94ef6ff1e255_44 e
example : tests check_94ef6ff1e255_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十六条（节选）　国家机关工作人员在计划生育工作中，有下列行为之一，尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得：（一）侵犯公民人身权、财产权和其他合法权益的；（二）滥用职权、玩忽职守、徇私舞弊的；（三）索取、收受贿赂的；（四）截留、克扣、挪用、贪污、私分计划生育经费的；（五）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的。
列举行为择一核对
-/
def check_94ef6ff1e255_46 : Rule := ⟨"国家机关工作人员在计划生育工作中，有", "下列行为之一，尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得",
    "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的", ["索取、收受贿赂的", "截留、克扣、挪用、贪污、私分计划生育经费的", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的"], none⟩
theorem rule_94ef6ff1e255_46 (e : Evidence) :
    review check_94ef6ff1e255_46 e = .triggered ↔ hit check_94ef6ff1e255_46 e :=
  hit_iff check_94ef6ff1e255_46 e
example : tests check_94ef6ff1e255_46 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十七条（节选）　计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照有关法律、法规的规定承担相应的法律责任。
两类引用要求核对
-/
def check_94ef6ff1e255_47 : Rule :=
  ⟨"计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，", "依照有关法律、法规的规定", .laws, (some .regulations), "承担相应的法律责任"⟩
theorem rule_94ef6ff1e255_47 (e : Evidence) :
    review check_94ef6ff1e255_47 e = .conforms ↔ aligned check_94ef6ff1e255_47 e :=
  aligned_iff check_94ef6ff1e255_47 e
example : tests check_94ef6ff1e255_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十八条（节选）　有下列行为之一，由县级以上人民政府卫生健康主管部门对其进行批评教育并予以制止；构成违反治安管理行为的，依法给予治安管理处罚：（一）妨碍卫生健康主管部门及其工作人员依法执行公务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_94ef6ff1e255_48 : Rule :=
  ⟨"有下列行为之一，由县级以上人民政府卫生健康主管部门对其进行批评教育并予以制止；构成违反治安管理行为的，依法给予治安管理处罚", .includeItem, ["妨碍卫生健康主管部门及其工作人员依法执行公务的"]⟩
theorem rule_94ef6ff1e255_48 (e : Evidence) :
    review check_94ef6ff1e255_48 1 e = positive check_94ef6ff1e255_48.mode ↔
    e.scope check_94ef6ff1e255_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94ef6ff1e255_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_94ef6ff1e255_48 1 e
set_option maxRecDepth 4096 in
example : tests check_94ef6ff1e255_48 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_94ef6ff1e255_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《贵州省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a8e0dac1aa2
原文节选
第四十九条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_94ef6ff1e255_49 : Rule := ⟨"公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_94ef6ff1e255_49 (e : Evidence) (c : Claim) :
    review check_94ef6ff1e255_49 e c = .supported ↔ supported check_94ef6ff1e255_49 e c :=
  supported_iff check_94ef6ff1e255_49 e c
example : tests check_94ef6ff1e255_49 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
