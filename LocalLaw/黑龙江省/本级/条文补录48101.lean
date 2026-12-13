import LocalLaw.ActionRecords
import LocalLaw.Alternatives
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Communications
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.ConsequenceChecks
import LocalLaw.Designations
import LocalLaw.Discretion
import LocalLaw.DutyEvidence
import LocalLaw.EnumeratedTests
import LocalLaw.EventCriteria
import LocalLaw.FirstTwoItems
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.LocalDefinitions
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.PolicyTerms
import LocalLaw.Reach
import LocalLaw.ReferencedActs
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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，根据《中华人民共和国人口与计划生育法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7568e44c601_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益"], (some "根据《中华人民共和国人口与计划生育法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c7568e44c601_1 (e : Evidence) :
    review check_c7568e44c601_1 e = .allSupported ↔ aligned check_c7568e44c601_1 e :=
  allSupported_iff check_c7568e44c601_1 e
example : tests check_c7568e44c601_1 =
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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位和其他组织以及公民，均应当遵守本条例。
遵守执行核对
-/
def check_c7568e44c601_2 : Rule := ⟨"本省行政区域内的机关、团体、企业事业单位和其他组织以及公民，均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c7568e44c601_2 (e : Evidence) :
    review check_c7568e44c601_2 e = .unmet ↔ gap check_c7568e44c601_2 e :=
  gap_iff check_c7568e44c601_2 e
example : tests check_c7568e44c601_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三条（节选）　各级人民政府应当建立政府领导、部门指导、各方配合、单位管理、群众参与的工作机制，采取综合措施调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。
并列六项任务
-/
def check_c7568e44c601_3 : Rule := ⟨"各级人民政府", "建立政府领导、部门指导、各方配合、单位管理、群众参与的工作机制", "采取综合措施调控人口数量", ["提高人口素质", "推动实现适度生育水平", "优化人口结构", "促进人口长期均衡发展"]⟩
theorem rule_c7568e44c601_3 (x : Record) :
    review check_c7568e44c601_3 x = .missing ↔ gap check_c7568e44c601_3 x :=
  missing_iff check_c7568e44c601_3 x
example : tests check_c7568e44c601_3 =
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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四条（节选）　各级人民政府应当依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，开展人口与计划生育工作。
各级职责
-/
def check_c7568e44c601_4 : Rule := ⟨.localLevels, "各级人民政府", "依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，开展人口与计划生育工作", false⟩
theorem rule_c7568e44c601_4 (xs : List Entry) :
    review check_c7568e44c601_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_4 x :=
  witness _ _
example : tests check_c7568e44c601_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十五条（节选）　各级人民政府应当采取措施，保障公民享有计划生育服务，提高公民生殖健康水平。
各级职责
-/
def check_c7568e44c601_15 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，保障公民享有计划生育服务，提高公民生殖健康水平", false⟩
theorem rule_c7568e44c601_15 (xs : List Entry) :
    review check_c7568e44c601_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_15 x :=
  witness _ _
example : tests check_c7568e44c601_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十一条（节选）　各级人民政府应当把人口与计划生育经费纳入财政预算，切实予以保证。
各级职责
-/
def check_c7568e44c601_31 : Rule := ⟨.localLevels, "各级人民政府", "把人口与计划生育经费纳入财政预算，切实予以保证", false⟩
theorem rule_c7568e44c601_31 (xs : List Entry) :
    review check_c7568e44c601_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_31 x :=
  witness _ _
example : tests check_c7568e44c601_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十二条（节选）　各级人民政府及有关部门应当定期对下级人民政府人口与计划生育经费的投入和使用情况进行监督、检查。
各级职责
-/
def check_c7568e44c601_32 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "定期对下级人民政府人口与计划生育经费的投入和使用情况进行监督、检查", false⟩
theorem rule_c7568e44c601_32 (xs : List Entry) :
    review check_c7568e44c601_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_32 x :=
  witness _ _
example : tests check_c7568e44c601_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第五条（节选）　各级人民政府领导本行政区域内的人口与计划生育工作，实行主要负责人责任制。
指定主体实际经办的核对
-/
def check_c7568e44c601_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口与计划生育工作，实行主要负责人责任制", .routine⟩
theorem rule_c7568e44c601_5 (e : Evidence) :
    completed check_c7568e44c601_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7568e44c601_5.scope = .yes ∧
    e.identity check_c7568e44c601_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7568e44c601_5.office check_c7568e44c601_5.task = .yes ∧
    e.recorded check_c7568e44c601_5.office check_c7568e44c601_5.task = .yes ∧ routeCheck check_c7568e44c601_5.route e = .yes :=
  completed_iff check_c7568e44c601_5 e
example : tests check_c7568e44c601_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第六条（节选）　各级卫生健康主管部门是本级人民政府人口与计划生育工作的主管部门，负责组织实施本条例。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c7568e44c601_6 : Rule := ⟨"本级人民政府人口与计划生育工作的主管部门", "各级卫生健康主管部门"⟩
def included_c7568e44c601_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c7568e44c601_6.term = .yes ∧
  r.description check_c7568e44c601_6.meaning = .yes
theorem rule_c7568e44c601_6 (r : Review) (h : included_c7568e44c601_6 r) :
    assess check_c7568e44c601_6 r = .conflict ↔ r.usage check_c7568e44c601_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c7568e44c601_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c7568e44c601_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第七条（节选）　公安、人力资源和社会保障、财政、民政、卫生健康、农业农村等成员单位应当按照职责分工履行人口与计划生育管理职责。
明示主体的整句履行义务
-/
def check_c7568e44c601_7 : Rule :=
  ⟨"公安、人力资源和社会保障、财政、民政、卫生健康、农业农村等成员单位", "公安、人力资源和社会保障、财政、民政、卫生健康、农业农村等成员单位", "", "按照职责分工履行人口与计划生育管理职责", .duty⟩
theorem rule_c7568e44c601_7 (e : Evidence) :
    review check_c7568e44c601_7 e = outcome check_c7568e44c601_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7568e44c601_7.context = .yes ∧ e.party check_c7568e44c601_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7568e44c601_7.action = .yes ∧ qualification check_c7568e44c601_7 e = .yes :=
  review_iff check_c7568e44c601_7 e
example : tests check_c7568e44c601_7 =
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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第八条（节选）　村（居）民委员会应当依法做好计划生育工作。
村居委员会职责
-/
def check_c7568e44c601_8 : Rule := ⟨.committees, "村（居）民委员会", "依法做好计划生育工作", false⟩
theorem rule_c7568e44c601_8 (xs : List Entry) :
    review check_c7568e44c601_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_8 x :=
  witness _ _
example : tests check_c7568e44c601_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第九条（节选）　人口与计划生育工作应当依法行政、严格执法、文明执法，不得侵犯公民的合法权益。
同案履行及禁止核对
-/
def check_c7568e44c601_9 : Rule :=
  ⟨"人口与计划生育工作应当", "依法行政、严格执法、文明执法", "不得", "侵犯公民的合法权益", .mustNot⟩
theorem rule_c7568e44c601_9 (e : Evidence) :
    review check_c7568e44c601_9 e = .met ↔ complete check_c7568e44c601_9 e :=
  met_iff check_c7568e44c601_9 e
example : tests check_c7568e44c601_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十条（节选）　组织和个人，给予表彰
地方分句所列主体与事项类别
-/
def participants_c7568e44c601_10 : List String := ["组织", "个人"]
def inClass_c7568e44c601_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c7568e44c601_10)
def roleFor_c7568e44c601_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c7568e44c601_10 p q e cat then some "表彰对象" else none
theorem rule_c7568e44c601_10 (p q e : Bool) (cat : String) :
    roleFor_c7568e44c601_10 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c7568e44c601_10 := by
  simp [roleFor_c7568e44c601_10, inClass_c7568e44c601_10, and_assoc]
example : roleFor_c7568e44c601_10 true true false "组织" = some "表彰对象" := by decide
example : roleFor_c7568e44c601_10 true true false "个人" = some "表彰对象" := by decide
example : roleFor_c7568e44c601_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_c7568e44c601_10 true false false "组织" = none := by decide
example : roleFor_c7568e44c601_10 true true true "组织" = none := by decide

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十一条（节选）　提倡适龄婚育，优生优育。
单项政策用词核对
-/
def check_c7568e44c601_11 : Rule :=
  ⟨"", "适龄婚育，优生优育", .promote, none⟩
theorem rule_c7568e44c601_11 (e : Evidence) (t : Term) :
    review check_c7568e44c601_11 e t = .stated ↔
    e.applies check_c7568e44c601_11 = .yes ∧ e.matchesTopic check_c7568e44c601_11 = .yes ∧
    (t = check_c7568e44c601_11.main ∨ check_c7568e44c601_11.paired = some t) :=
  stated_iff check_c7568e44c601_11 e t
example : tests check_c7568e44c601_11 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十三条（节选）　鼓励有条件的普通高校和职业院校开设婴幼儿托育服务与管理等专业。
单项政策用词核对
-/
def check_c7568e44c601_43 : Rule :=
  ⟨"", "有条件的普通高校和职业院校开设婴幼儿托育服务与管理等专业", .encourage, none⟩
theorem rule_c7568e44c601_43 (e : Evidence) (t : Term) :
    review check_c7568e44c601_43 e t = .stated ↔
    e.applies check_c7568e44c601_43 = .yes ∧ e.matchesTopic check_c7568e44c601_43 = .yes ∧
    (t = check_c7568e44c601_43.main ∨ check_c7568e44c601_43.paired = some t) :=
  stated_iff check_c7568e44c601_43 e t
example : tests check_c7568e44c601_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十二条（节选）　已生育三个子女的夫妻，符合下列条件之一的，可以再生育一胎子女：（一）夫妻双方均为边境地区居民的；（二）三个子女中有残疾儿的。
列举条件择一核对
-/
def check_c7568e44c601_12 : Rule := ⟨"已生育三个子女的夫妻，符合", "下列条件之一的，可以再生育一胎子女",
    "夫妻双方均为边境地区居民的", "三个子女中有残疾儿的", [], none⟩
theorem rule_c7568e44c601_12 (e : Evidence) :
    review check_c7568e44c601_12 e = .triggered ↔ hit check_c7568e44c601_12 e :=
  hit_iff check_c7568e44c601_12 e
example : tests check_c7568e44c601_12 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十三条（节选）　生育登记服务，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_c7568e44c601_13 : Rule :=
  ⟨"生育登记服务，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c7568e44c601_13 (e : Evidence) :
    review check_c7568e44c601_13 e = .conforms ↔ aligned check_c7568e44c601_13 e :=
  aligned_iff check_c7568e44c601_13 e
example : tests check_c7568e44c601_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十八条（节选）　具体管理办法按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_c7568e44c601_28 : Rule :=
  ⟨"具体管理办法", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c7568e44c601_28 (e : Evidence) :
    review check_c7568e44c601_28 e = .conforms ↔ aligned check_c7568e44c601_28 e :=
  aligned_iff check_c7568e44c601_28 e
example : tests check_c7568e44c601_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十四条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_c7568e44c601_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_c7568e44c601_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_c7568e44c601_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_c7568e44c601_14, and_assoc]
example : qualifiedEvent_c7568e44c601_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_c7568e44c601_14 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_c7568e44c601_14 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十六条（节选）　县级以上卫生健康主管部门负责本行政区域内计划生育技术服务的管理和监督工作。
直接负责事项
-/
def check_c7568e44c601_16 : Rule := ⟨.direct, "县级以上卫生健康主管部门", "本行政区域内计划生育技术服务的管理和监督工作"⟩
theorem rule_c7568e44c601_16 (x : Record) :
    assess check_c7568e44c601_16 x = .missing ↔
      x.inScope check_c7568e44c601_16.office check_c7568e44c601_16.matter = .yes ∧
      allocation check_c7568e44c601_16 x = .yes ∧ x.performed check_c7568e44c601_16.office check_c7568e44c601_16.matter = .no :=
  missing_iff _ _
example : tests check_c7568e44c601_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十七条（节选）　实施避孕节育手术、特殊检查或者特殊治疗时，应当征得受术者本人同意并保障受术者的安全。
阶段义务
-/
def check_c7568e44c601_17 : Clause := .duty "实施避孕节育手术、特殊检查或者特殊治疗时" "" "征得受术者本人同意并保障受术者的安全"
theorem rule_c7568e44c601_17 (f : Key → Fact) :
    evaluate check_c7568e44c601_17 f = .opposed ↔ Opposed check_c7568e44c601_17 f :=
  opposed_iff _ _
example : probes check_c7568e44c601_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十八条（节选）　具体经费来源以及支付方式按照省人民政府有关规定执行。
按明文援引核对办理
-/
def check_c7568e44c601_18 : Rule :=
  ⟨"具体经费来源以及支付方式", "按照", "省人民政府有关规定", "执行", .direct⟩
theorem rule_c7568e44c601_18 (e : Evidence) :
    review check_c7568e44c601_18 e = success check_c7568e44c601_18.mode ↔
    e.scope check_c7568e44c601_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7568e44c601_18.authority = .yes ∧ e.version check_c7568e44c601_18.authority = .yes ∧
    route check_c7568e44c601_18 e = .yes ∧ e.performed check_c7568e44c601_18.act = .yes ∧
    e.conformity check_c7568e44c601_18.authority check_c7568e44c601_18.act = .yes :=
  success_iff check_c7568e44c601_18 e
example : tests check_c7568e44c601_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第十九条（节选）　没有参加生育保险的，由用人单位支付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c7568e44c601_19 : Rule :=
  ⟨"没有参加生育保险的", "由用人单位支付", .assignment⟩
theorem rule_c7568e44c601_19 (e : Evidence) :
    applyRule check_c7568e44c601_19 e = result check_c7568e44c601_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7568e44c601_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7568e44c601_19.response = .yes :=
  triggered_iff check_c7568e44c601_19 e
example : tests check_c7568e44c601_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十条（节选）　经卫生健康主管部门组织鉴定，确系避孕节育措施引起的计划生育手术并发症，按照国家有关规定处理。
单类引用要求核对
-/
def check_c7568e44c601_20 : Rule :=
  ⟨"经卫生健康主管部门组织鉴定，确系避孕节育措施引起的计划生育手术并发症，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_c7568e44c601_20 (e : Evidence) :
    review check_c7568e44c601_20 e = .conforms ↔ aligned check_c7568e44c601_20 e :=
  aligned_iff check_c7568e44c601_20 e
example : tests check_c7568e44c601_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十一条（节选）　禁止生产经营伪劣避孕药具。
直接禁止行为
-/
def check_c7568e44c601_21 : Rule := ⟨.direct, "", "", "生产经营伪劣避孕药具"⟩
theorem rule_c7568e44c601_21 (e : Evidence) :
    review check_c7568e44c601_21 e = .conflict ↔ conflictFacts check_c7568e44c601_21 e :=
  conflict_iff check_c7568e44c601_21 e
example : tests check_c7568e44c601_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十二条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7568e44c601_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_c7568e44c601_22 (e : Evidence) :
    review check_c7568e44c601_22 e = outcome check_c7568e44c601_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7568e44c601_22.context = .yes ∧ e.party check_c7568e44c601_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7568e44c601_22.action = .yes ∧ qualification check_c7568e44c601_22 e = .yes :=
  review_iff check_c7568e44c601_22 e
example : tests check_c7568e44c601_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十三条（节选）　人口与计划生育实施方案应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，加强母婴保健和婴幼儿照护服务，促进家庭发展的措施。
主语或事项与履行记录
-/
def check_c7568e44c601_23 : Rule :=
  ⟨"人口与计划生育实施方案", .subject, "应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，加强母婴保健和婴幼儿照护服务，促进家庭发展的措施"⟩
theorem rule_c7568e44c601_23 (e : Evidence) :
    review check_c7568e44c601_23 e = .supports ↔ e.scope check_c7568e44c601_23.lead = .yes ∧
      e.subject check_c7568e44c601_23.lead = .yes ∧ frameMatches check_c7568e44c601_23 e = .yes ∧ e.excepted = .no ∧
      found check_c7568e44c601_23 e true = true ∧ found check_c7568e44c601_23 e false = false :=
  support_iff check_c7568e44c601_23 e
example : tests check_c7568e44c601_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十四条（节选）　乡（镇）人民政府和街道办事处应当设置计划生育管理机构或者配备专职工作人员。
乡镇和街道职责
-/
def check_c7568e44c601_24 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "设置计划生育管理机构或者配备专职工作人员", false⟩
theorem rule_c7568e44c601_24 (xs : List Entry) :
    review check_c7568e44c601_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_24 x :=
  witness _ _
example : tests check_c7568e44c601_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十五条（节选）　机关、社会团体、企业事业单位的计划生育工作应当实行主要负责人或者法定代表人责任制，设置计划生育机构或者配备专兼职人员，负责本单位计划生育管理和服务工作。
应为事项正反记录核对
-/
def check_c7568e44c601_25 : Rule :=
  ⟨"机关、社会团体、企业事业单位的计划生育工作", .duty, "实行主要负责人或者法定代表人责任制，设置计划生育机构或者配备专兼职人员，负责本单位计划生育管理和服务工作"⟩
theorem rule_c7568e44c601_25 (e : Evidence) :
    (review check_c7568e44c601_25 e = present check_c7568e44c601_25.mode ↔ eligible check_c7568e44c601_25 e ∧
      e.confirms check_c7568e44c601_25.conduct = .yes ∧ e.refutes check_c7568e44c601_25.conduct = .no) ∧
    (review check_c7568e44c601_25 e = absent check_c7568e44c601_25.mode ↔ eligible check_c7568e44c601_25 e ∧
      e.confirms check_c7568e44c601_25.conduct = .no ∧ e.refutes check_c7568e44c601_25.conduct = .yes) ∧
    (review check_c7568e44c601_25 e = .conflict ↔ eligible check_c7568e44c601_25 e ∧
      e.confirms check_c7568e44c601_25.conduct = .yes ∧ e.refutes check_c7568e44c601_25.conduct = .yes) :=
  outcomes check_c7568e44c601_25 e
example : tests check_c7568e44c601_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十六条（节选）　城镇人口与计划生育工作应当依托社区，实行属地管理、单位负责、居民自治、社区服务的管理体制。
应为事项正反记录核对
-/
def check_c7568e44c601_26 : Rule :=
  ⟨"城镇人口与计划生育工作", .duty, "依托社区，实行属地管理、单位负责、居民自治、社区服务的管理体制"⟩
theorem rule_c7568e44c601_26 (e : Evidence) :
    (review check_c7568e44c601_26 e = present check_c7568e44c601_26.mode ↔ eligible check_c7568e44c601_26 e ∧
      e.confirms check_c7568e44c601_26.conduct = .yes ∧ e.refutes check_c7568e44c601_26.conduct = .no) ∧
    (review check_c7568e44c601_26 e = absent check_c7568e44c601_26.mode ↔ eligible check_c7568e44c601_26 e ∧
      e.confirms check_c7568e44c601_26.conduct = .no ∧ e.refutes check_c7568e44c601_26.conduct = .yes) ∧
    (review check_c7568e44c601_26 e = .conflict ↔ eligible check_c7568e44c601_26 e ∧
      e.confirms check_c7568e44c601_26.conduct = .yes ∧ e.refutes check_c7568e44c601_26.conduct = .yes) :=
  outcomes check_c7568e44c601_26 e
example : tests check_c7568e44c601_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十七条（节选）　各级人民政府应当根据实际情况在农村逐步建立独生子女父母养老保险以及其他有利于计划生育的社会保障制度。
应为事项正反记录核对
-/
def check_c7568e44c601_37 : Rule :=
  ⟨"各级人民政府", .duty, "根据实际情况在农村逐步建立独生子女父母养老保险以及其他有利于计划生育的社会保障制度"⟩
theorem rule_c7568e44c601_37 (e : Evidence) :
    (review check_c7568e44c601_37 e = present check_c7568e44c601_37.mode ↔ eligible check_c7568e44c601_37 e ∧
      e.confirms check_c7568e44c601_37.conduct = .yes ∧ e.refutes check_c7568e44c601_37.conduct = .no) ∧
    (review check_c7568e44c601_37 e = absent check_c7568e44c601_37.mode ↔ eligible check_c7568e44c601_37 e ∧
      e.confirms check_c7568e44c601_37.conduct = .no ∧ e.refutes check_c7568e44c601_37.conduct = .yes) ∧
    (review check_c7568e44c601_37 e = .conflict ↔ eligible check_c7568e44c601_37 e ∧
      e.confirms check_c7568e44c601_37.conduct = .yes ∧ e.refutes check_c7568e44c601_37.conduct = .yes) :=
  outcomes check_c7568e44c601_37 e
example : tests check_c7568e44c601_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十七条（节选）　离开原工作单位人员的计划生育管理和服务，有聘用单位的由聘用单位负责；
办理管理主体
-/
def check_c7568e44c601_27 : Rule := ⟨"离开原工作单位人员的计划生育管理和服务，有聘用单位的", "聘用单位", .administer, "负责", false, false⟩
theorem rule_c7568e44c601_27 (e : Evidence) :
    review check_c7568e44c601_27 e = .missing ↔ gap check_c7568e44c601_27 e :=
  gap_iff check_c7568e44c601_27 e
example : tests check_c7568e44c601_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第二十九条（节选）　卫生健康、教育、科技、文化旅游、民政、农业农村、新闻出版、广播电视等部门，以及工会、共产主义青年团、妇女联合会、计划生育协会等社会团体，应当开展人口与计划生育宣传教育，
同一记录办理事项核对
-/
def check_c7568e44c601_29 : Rule :=
  ⟨"卫生健康、教育、科技、文化旅游、民政、农业农村、新闻出版、广播电视等部门，以及工会、共产主义青年团、妇女联合会、计划生育协会等社会团体，应当", false, .actCarryOut, "人口与计划生育宣传教育"⟩
theorem rule_c7568e44c601_29 (e : Evidence) :
    review check_c7568e44c601_29 e = .matched ↔ backed check_c7568e44c601_29 e :=
  matched_iff check_c7568e44c601_29 e
example : tests check_c7568e44c601_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十条（节选）　人口与计划生育统计工作应当执行《中华人民共和国统计法》等法律、法规以及有关规定，
规定要求核对
-/
def check_c7568e44c601_30 : Rule := ⟨.provisions, "人口与计划生育统计工作", "执行", "《中华人民共和国统计法》等法律、法规以及有关规定", []⟩
theorem rule_c7568e44c601_30 (e : Evidence) :
    review check_c7568e44c601_30 e = .unmet ↔ gap check_c7568e44c601_30 e :=
  gap_iff check_c7568e44c601_30 e
example : tests check_c7568e44c601_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十三条（节选）　对从事人口与计划生育工作的人员应当发给必要的劳动保护用品。
文件送达要求
-/
def check_c7568e44c601_33 : Rule := ⟨"对从事人口与计划生育工作的人员", none, "", none, .deliver, "发给", "必要的劳动保护用品"⟩
theorem rule_c7568e44c601_33 (e : Evidence) :
    review check_c7568e44c601_33 e = .missing ↔ gap check_c7568e44c601_33 e :=
  gap_iff check_c7568e44c601_33 e
example : tests check_c7568e44c601_33 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十五条（节选）　在国家提倡一对夫妻生育一个子女期间，依法生育一个子女后自愿不再生育的夫妻，领取《独生子女父母光荣证》后，享受以下优待：（一）从领证之月起至子女满十八周岁止，每月发给不低于十元的独生子女父母奖励费或者给予相应待遇；（二）在社会救济、扶贫、以工代赈、生产资料供应、技术培训等方面优先照顾；
按引导语核对前两项的归属
-/
def check_c7568e44c601_35 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，依法生育一个子女后自愿不再生育的夫妻，领取《独生子女父母光荣证》后，享受以下优待", .member, "从领证之月起至子女满十八周岁止，每月发给不低于十元的独生子女父母奖励费或者给予相应待遇", "在社会救济、扶贫、以工代赈、生产资料供应、技术培训等方面优先照顾"⟩
theorem rule_c7568e44c601_35 (e : Evidence) (i : Position) :
    review check_c7568e44c601_35 e i = .listed ↔
    e.applies check_c7568e44c601_35 i (words check_c7568e44c601_35 i) = .yes ∧
    e.fact check_c7568e44c601_35 i (words check_c7568e44c601_35 i) = .yes :=
  positive_iff check_c7568e44c601_35 e i
example : tests check_c7568e44c601_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十八条（节选）　在国家提倡一对夫妻生育一个子女期间，自愿只生育一个子女的，独生子女父母奖励费按照下列规定执行：（一）夫妻双方为职工的，由双方所在单位各承担百分之五十；（二）一方为职工，另一方无工作单位，或者丧偶的，由职工所在单位全部承担；
按引导语核对前两项的归属
-/
def check_c7568e44c601_38 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，自愿只生育一个子女的，独生子女父母奖励费按照下列规定执行", .member, "夫妻双方为职工的，由双方所在单位各承担百分之五十", "一方为职工，另一方无工作单位，或者丧偶的，由职工所在单位全部承担"⟩
theorem rule_c7568e44c601_38 (e : Evidence) (i : Position) :
    review check_c7568e44c601_38 e i = .listed ↔
    e.applies check_c7568e44c601_38 i (words check_c7568e44c601_38 i) = .yes ∧
    e.fact check_c7568e44c601_38 i (words check_c7568e44c601_38 i) = .yes :=
  positive_iff check_c7568e44c601_38 e i
example : tests check_c7568e44c601_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十六条（节选）　经县级卫生健康主管部门审核
经指定机关办理的程序前提
-/
def check_c7568e44c601_36 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级卫生健康主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_c7568e44c601_36 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c7568e44c601_36 who act same scope status = true ↔ who = "县级卫生健康主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c7568e44c601_36, and_assoc]
example : check_c7568e44c601_36 "县级卫生健康主管部门" "审核" true true (some true) = true := by decide
example : check_c7568e44c601_36 "县级卫生健康主管部门" "审核" true true (some false) = false := by decide
example : check_c7568e44c601_36 "县级卫生健康主管部门" "审核" true true none = false := by decide
example : check_c7568e44c601_36 "另一机关" "审核" true true (some true) = false := by decide
example : check_c7568e44c601_36 "县级卫生健康主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第三十九条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_c7568e44c601_39 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_c7568e44c601_39 (qualified : Bool) (status : String → Bool) :
    party_c7568e44c601_39 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_c7568e44c601_39]
example : party_c7568e44c601_39 true (fun x => x == "企业") = true := by decide
example : party_c7568e44c601_39 true (fun x => x == "事业单位") = true := by decide
example : party_c7568e44c601_39 true (fun _ => false) = false := by decide
example : party_c7568e44c601_39 false (fun _ => true) = false := by decide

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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十条（节选）　县级以上人民政府应当建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
县级以上职责
-/
def check_c7568e44c601_40 : Rule := ⟨.countyUp, "县级以上人民政府", "建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度", false⟩
theorem rule_c7568e44c601_40 (xs : List Entry) :
    review check_c7568e44c601_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7568e44c601_40 x :=
  witness _ _
example : tests check_c7568e44c601_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十一条（节选）　已领取《独生子女父母光荣证》的夫妻，再生育子女的，应当交回《独生子女父母光荣证》，不再享受对独生子女父母的优待和奖励。
触发事实下的义务记录
-/
def check_c7568e44c601_41 : Rule :=
  ⟨"已领取《独生子女父母光荣证》的夫妻，再生育子女的", "", "交回《独生子女父母光荣证》，不再享受对独生子女父母的优待和奖励", .condition, .duty⟩
theorem rule_c7568e44c601_41 (e : Evidence) :
    review check_c7568e44c601_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_c7568e44c601_41.condition = .yes ∧
      e.sameSubject check_c7568e44c601_41.subject = .yes ∧ stageFact check_c7568e44c601_41 e = .yes ∧
      e.occurrence check_c7568e44c601_41.action = .yes :=
  positive_iff check_c7568e44c601_41 e
example : tests check_c7568e44c601_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十二条（节选）　发放育儿补贴具体办法由市级和县级人民政府制定，省级财政可以给予适当补助。
可选办理方式
-/
def check_c7568e44c601_42 : Rule := ⟨"发放育儿补贴具体办法由市级和县级人民政府制定，省级财政", none, none, .method, "给予", "适当补助"⟩
theorem rule_c7568e44c601_42 (e : Evidence) (c : Claim) :
    review check_c7568e44c601_42 e c = .supported ↔ supported check_c7568e44c601_42 e c :=
  supported_iff check_c7568e44c601_42 e c
example : tests check_c7568e44c601_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十四条（节选）　县级以上人民政府应当鼓励和引导社会力量兴办托育机构，支持社会力量通过下列形式提供普惠托育服务：（一）企业等市场主体采取公办民营、民办公助等形式提供托育服务；（二）社区提供婴幼儿活动场所和托育服务；（三）有条件的幼儿园提供二至三周岁幼儿托育服务；（四）有条件的用人单位为职工提供托育服务；（五）家政企业提供育儿服务；（六）其他形式的托育服务。
连续编号分项核对·列举事项的分项归属
-/
def check_c7568e44c601_44 : Rule :=
  ⟨"县级以上人民政府应当鼓励和引导社会力量兴办托育机构，支持社会力量通过下列形式提供普惠托育服务：", .candidate, ["企业等市场主体采取公办民营、民办公助等形式提供托育服务", "社区提供婴幼儿活动场所和托育服务", "有条件的幼儿园提供二至三周岁幼儿托育服务", "有条件的用人单位为职工提供托育服务", "家政企业提供育儿服务", "其他形式的托育服务"]⟩
theorem rule_c7568e44c601_44 (e : Evidence) :
    confirmed check_c7568e44c601_44 e = true ↔ e.sameCase = true ∧ e.common check_c7568e44c601_44.head = .yes ∧
      (∃ s ∈ check_c7568e44c601_44.items, matched check_c7568e44c601_44 e s = true) ∧
      (requiresAll check_c7568e44c601_44.mode = true → ∀ s ∈ check_c7568e44c601_44.items, accounted check_c7568e44c601_44 e s = true) :=
  confirmed_iff check_c7568e44c601_44 e
set_option maxRecDepth 4096 in
example : tests check_c7568e44c601_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文
第四十五条　违反本条例，有下列行为之一的，由县级以上卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_c7568e44c601_45 := inBand 1000000 3000000
theorem rule_c7568e44c601_45 (fen : Nat) :
    check_c7568e44c601_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c7568e44c601_45 999999, check_c7568e44c601_45 1000000, check_c7568e44c601_45 3000000, check_c7568e44c601_45 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c7568e44c601_46 : Rule := ⟨"c7568e44c601_46", .criminal, "构成犯罪的"⟩
theorem rule_c7568e44c601_46 (x : Evidence) :
    review check_c7568e44c601_46 x = .criminal ↔ supported check_c7568e44c601_46 x :=
  supported_iff check_c7568e44c601_46 x
example : tests check_c7568e44c601_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7568e44c601_48 : Rule := ⟨"c7568e44c601_48", .criminal, "构成犯罪的"⟩
theorem rule_c7568e44c601_48 (x : Evidence) :
    review check_c7568e44c601_48 x = .criminal ↔ supported check_c7568e44c601_48 x :=
  supported_iff check_c7568e44c601_48 x
example : tests check_c7568e44c601_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第四十七条（节选）　对不履行计划生育工作职责的相关部门、单位和人员，由当地人民政府责令改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_c7568e44c601_47 : Rule :=
  ⟨"对不履行计划生育工作职责的相关部门、单位和人员", "由当地人民政府责令改正，并给予通报批评", .rectify⟩
theorem rule_c7568e44c601_47 (e : Evidence) :
    inspectCase check_c7568e44c601_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7568e44c601_47.situation = .yes ∧ e.responseScope check_c7568e44c601_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7568e44c601_47.branch e = .yes ∧
    e.record check_c7568e44c601_47.branch check_c7568e44c601_47.response = .yes :=
  documented_iff check_c7568e44c601_47 e
example : tests check_c7568e44c601_47 =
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

/- 《黑龙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12dc1cdd0962
原文节选
第五十条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7568e44c601_50 := reached 20030101
theorem rule_c7568e44c601_50 (d : Nat) (h : check_c7568e44c601_50 d) (later : Nat) (le : d ≤ later) :
    check_c7568e44c601_50 later := reached_later h le
example : ¬ check_c7568e44c601_50 20021231 ∧ check_c7568e44c601_50 20030101 := by
  unfold check_c7568e44c601_50 reached
  decide

end LocalLaw.Supplement
