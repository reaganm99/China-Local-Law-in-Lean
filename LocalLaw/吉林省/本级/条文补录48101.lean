import LocalLaw.ActionBasis
import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.AssignedOffices
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.CitedRequirements
import LocalLaw.Commendations
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Discretion
import LocalLaw.DistrictRemit
import LocalLaw.DutyEvidence
import LocalLaw.EnumeratedTests
import LocalLaw.EventClauses
import LocalLaw.HandlingStages
import LocalLaw.ItemReviews
import LocalLaw.JointOffices
import LocalLaw.JointSteps
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.MixedConduct
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PairedNorms
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.Reach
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

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调可持续发展，推行计划生育，提高人口素质，维护公民合法权益，根据《中华人民共和国人口与计划生育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_213965501aad_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调可持续发展", "推行计划生育", ["提高人口素质", "维护公民合法权益"], (some "根据《中华人民共和国人口与计划生育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_213965501aad_1 (e : Evidence) :
    review check_213965501aad_1 e = .allSupported ↔ aligned check_213965501aad_1 e :=
  allSupported_iff check_213965501aad_1 e
example : tests check_213965501aad_1 =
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

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文
第二条　本条例适用于本省行政区域内的一切组织和公民以及户籍在本省但离开本省行政区域的公民。
地域和事项 · 「本条例适用于本省行政区域内的一切组织和公民以及户籍在本省但离开本省行政区域的公民。」
-/
def domain_213965501aad_2 : Domain := ⟨"吉林省", "", "的一切组织和公民以及户籍在本省但离开本省行政区域的公民", false⟩
def check_213965501aad_2 := route domain_213965501aad_2
theorem rule_213965501aad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_213965501aad_2 p c fact other = .included ↔ territory domain_213965501aad_2 p c ∧
    fact domain_213965501aad_2.subject = .yes ∧ (domain_213965501aad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_213965501aad_2 p c fact other
example : check_213965501aad_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_213965501aad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_213965501aad_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三条（节选）　开展人口与计划生育工作，应当依靠宣传教育、科学技术进步，建立健全奖励和社会保障制度，实行综合管理。
主语或事项与履行记录
-/
def check_213965501aad_3 : Rule :=
  ⟨"开展人口与计划生育工作，", .subject, "应当依靠宣传教育、科学技术进步，建立健全奖励和社会保障制度，实行综合管理"⟩
theorem rule_213965501aad_3 (e : Evidence) :
    review check_213965501aad_3 e = .supports ↔ e.scope check_213965501aad_3.lead = .yes ∧
      e.subject check_213965501aad_3.lead = .yes ∧ frameMatches check_213965501aad_3 e = .yes ∧ e.excepted = .no ∧
      found check_213965501aad_3 e true = true ∧ found check_213965501aad_3 e false = false :=
  support_iff check_213965501aad_3 e
example : tests check_213965501aad_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四条（节选）　各级人民政府及其工作人员在人口与计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。
对应履行行为与禁止行为
-/
def check_213965501aad_4 : Rule :=
  ⟨"各级人民政府及其工作人员在人口与计划生育工作中", "严格依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_213965501aad_4 (e : Evidence) :
    (review check_213965501aad_4 e = .bothMet ↔
      e.scope check_213965501aad_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_213965501aad_4.required = .yes ∧ e.occurred check_213965501aad_4.forbidden = .no) ∧
    (review check_213965501aad_4 e = .bothFailed ↔
      e.scope check_213965501aad_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_213965501aad_4.required = .no ∧ e.occurred check_213965501aad_4.forbidden = .yes) :=
  outcomes check_213965501aad_4 e
example : tests check_213965501aad_4 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五条（节选）　县级以上人民政府根据国家以及上级人民政府人口发展规划，结合本地实际，制定本行政区域的人口发展规划和人口与计划生育实施方案并组织实施。
明示公共机构与工作事项核对
-/
def check_213965501aad_5 : Rule :=
  ⟨"县级以上人民政府", "根据国家以及上级人民政府人口发展规划，结合本地实际，制定本行政区域的人口发展规划和人口与计划生育实施方案并组织实施", .responsible⟩
theorem rule_213965501aad_5 (e : Evidence) :
    review check_213965501aad_5 e = finding check_213965501aad_5.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_5.office check_213965501aad_5.remit = .yes :=
  seen_iff check_213965501aad_5 e
example : tests check_213965501aad_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第六条（节选）　各级人民政府以及街道办事处实行由主要领导负责的人口与计划生育目标管理责任制。
明示公共机构与工作事项核对
-/
def check_213965501aad_6 : Rule :=
  ⟨"各级人民政府以及街道办事处", "实行由主要领导负责的人口与计划生育目标管理责任制", .responsible⟩
theorem rule_213965501aad_6 (e : Evidence) :
    review check_213965501aad_6 e = finding check_213965501aad_6.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_6.office check_213965501aad_6.remit = .yes :=
  seen_iff check_213965501aad_6 e
example : tests check_213965501aad_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十八条（节选）　医疗保障部门负责拟订并完善生育保险相关政策，做好城乡居民医保参保人员、生育保险参保人员相关待遇保障工作。
明示公共机构与工作事项核对
-/
def check_213965501aad_28 : Rule :=
  ⟨"医疗保障部门", "负责拟订并完善生育保险相关政策，做好城乡居民医保参保人员、生育保险参保人员相关待遇保障工作", .responsible⟩
theorem rule_213965501aad_28 (e : Evidence) :
    review check_213965501aad_28 e = finding check_213965501aad_28.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_28.office check_213965501aad_28.remit = .yes :=
  seen_iff check_213965501aad_28 e
example : tests check_213965501aad_28 =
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

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第七条（节选）　乡（镇）人民政府和街道办事处应当设置计划生育工作机构，配备专职计划生育工作人员。
乡镇和街道职责
-/
def check_213965501aad_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "设置计划生育工作机构，配备专职计划生育工作人员", false⟩
theorem rule_213965501aad_7 (xs : List Entry) :
    review check_213965501aad_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213965501aad_7 x :=
  witness _ _
example : tests check_213965501aad_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第八条（节选）　村（居）民委员会负责本居住区的人口与计划生育工作。
直接负责事项
-/
def check_213965501aad_8 : Rule := ⟨.direct, "村（居）民委员会", "本居住区的人口与计划生育工作"⟩
theorem rule_213965501aad_8 (x : Record) :
    assess check_213965501aad_8 x = .missing ↔
      x.inScope check_213965501aad_8.office check_213965501aad_8.matter = .yes ∧
      allocation check_213965501aad_8 x = .yes ∧ x.performed check_213965501aad_8.office check_213965501aad_8.matter = .no :=
  missing_iff _ _
example : tests check_213965501aad_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十八条（节选）　人力资源和社会保障部门负责落实有利于人口与计划生育工作的劳动就业以及社会保障的政策、法规。
直接负责事项
-/
def check_213965501aad_18 : Rule := ⟨.direct, "人力资源和社会保障部门", "落实有利于人口与计划生育工作的劳动就业以及社会保障的政策、法规"⟩
theorem rule_213965501aad_18 (x : Record) :
    assess check_213965501aad_18 x = .missing ↔
      x.inScope check_213965501aad_18.office check_213965501aad_18.matter = .yes ∧
      allocation check_213965501aad_18 x = .yes ∧ x.performed check_213965501aad_18.office check_213965501aad_18.matter = .no :=
  missing_iff _ _
example : tests check_213965501aad_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十四条（节选）　科学技术部门负责把人口与计划生育领域的科学研究和技术创新纳入本地科学研究总体规划；
直接负责事项
-/
def check_213965501aad_24 : Rule := ⟨.direct, "科学技术部门", "把人口与计划生育领域的科学研究和技术创新纳入本地科学研究总体规划"⟩
theorem rule_213965501aad_24 (x : Record) :
    assess check_213965501aad_24 x = .missing ↔
      x.inScope check_213965501aad_24.office check_213965501aad_24.matter = .yes ∧
      allocation check_213965501aad_24 x = .yes ∧ x.performed check_213965501aad_24.office check_213965501aad_24.matter = .no :=
  missing_iff _ _
example : tests check_213965501aad_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第九条（节选）　根据工作需要，配备专（兼）职工作人员。
实际情况和需要核对
-/
def check_213965501aad_9 : Rule :=
  ⟨"", .record, .need, "根据工作需要", "配备专（兼）职工作人员"⟩
theorem rule_213965501aad_9 (e : Evidence) :
    review check_213965501aad_9 e = .matched ↔ confirmed check_213965501aad_9 e :=
  matched_iff check_213965501aad_9 e
example : tests check_213965501aad_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十条（节选）　各级人民政府及其卫生健康主管部门，应当依法上报人口与计划生育统计数据，任何单位和个人不得虚报、瞒报、伪造、篡改人口与计划生育统计数据。
并列分句核对义务与禁止
-/
def check_213965501aad_10 : Rule :=
  ⟨⟨"各级人民政府及其卫生健康主管部门，", .duty, "依法上报人口与计划生育统计数据"⟩, ⟨"任何单位和个人", .ban, "虚报、瞒报、伪造、篡改人口与计划生育统计数据"⟩⟩
theorem rule_213965501aad_10 (a b : Evidence) :
    review check_213965501aad_10 a b =
      (interpret check_213965501aad_10.first.mode .yes, interpret check_213965501aad_10.second.mode .yes) ↔
      (a.applies check_213965501aad_10.first = .yes ∧ a.occurrence check_213965501aad_10.first = .yes) ∧
      (b.applies check_213965501aad_10.second = .yes ∧ b.occurrence check_213965501aad_10.second = .yes) :=
  review_iff check_213965501aad_10 a b
example : tests check_213965501aad_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十一条（节选）　从事人口与计划生育工作的事业编制人员，其工资应当全部列入财政预算，同时按照有关规定参加社会保险。
同案两步履行核对
-/
def check_213965501aad_11 : Rule :=
  ⟨"从事人口与计划生育工作的事业编制人员，其工资应当", "全部列入财政预算", "同时", "按照有关规定参加社会保险", .must⟩
theorem rule_213965501aad_11 (e : Evidence) :
    review check_213965501aad_11 e = .met ↔ complete check_213965501aad_11 e :=
  met_iff check_213965501aad_11 e
example : tests check_213965501aad_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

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

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十二条（节选）　有关部门应当履行各自的责任，并接受本级人民政府考核。
并列义务
-/
def check_213965501aad_12 : Clause := .both "有关部门" "履行各自的责任" "接受本级人民政府考核"
theorem rule_213965501aad_12 (f : Key → Fact) :
    evaluate check_213965501aad_12 f = .opposed ↔ Opposed check_213965501aad_12 f :=
  opposed_iff _ _
example : probes check_213965501aad_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十三条（节选）　卫生健康主管部门贯彻实施有关人口与计划生育的法律、法规；
制度和政策行动的记录与成效分核
-/
def check_213965501aad_13 : Rule :=
  ⟨"卫生健康主管部门", ["贯彻"], "实施有关人口与计划生育的法律、法规"⟩
theorem rule_213965501aad_13 (e : Evidence) (f : String → Fact) :
    ((review check_213965501aad_13 e).1 = .recorded ↔
      check_213965501aad_13.verbs ≠ [] ∧ e.scope check_213965501aad_13.context = .yes ∧
      e.sameSubject check_213965501aad_13.subject = .yes ∧
      ∀ v ∈ check_213965501aad_13.verbs, e.measure v check_213965501aad_13.subject = .yes) ∧
    review check_213965501aad_13 {e with outcome := f} = ((review check_213965501aad_13 e).1, f check_213965501aad_13.subject) :=
  ⟨recorded_iff check_213965501aad_13 e, outcome_independent check_213965501aad_13 e f⟩
example : tests check_213965501aad_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十四条（节选）　发展与改革部门会同卫生健康主管部门拟订人口发展规划，
会同机构与办理环节
-/
def check_213965501aad_14 : Rule :=
  ⟨"发展与改革部门", "卫生健康主管部门", "拟订人口发展规划", false⟩
theorem rule_213965501aad_14 (e : Evidence) :
    review check_213965501aad_14 e = .matched ↔ confirmed check_213965501aad_14 e :=
  matched_iff check_213965501aad_14 e
example : tests check_213965501aad_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十五条（节选）　财政部门负责安排人口与计划生育事业经费，
分工和事项分别核对
-/
def check_213965501aad_15 : Rule :=
  ⟨"财政部门", "", .responsible, none, "安排人口与计划生育事业经费"⟩
theorem rule_213965501aad_15 (e : Evidence) :
    review check_213965501aad_15 e = .matched ↔ confirmed check_213965501aad_15 e :=
  matched_iff check_213965501aad_15 e
example : tests check_213965501aad_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十九条（节选）　住房和城乡建设部门协助卫生健康主管部门做好建筑施工单位的计划生育工作。
分工和事项分别核对
-/
def check_213965501aad_19 : Rule :=
  ⟨"住房和城乡建设部门", "", .assist, none, "卫生健康主管部门做好建筑施工单位的计划生育工作"⟩
theorem rule_213965501aad_19 (e : Evidence) :
    review check_213965501aad_19 e = .matched ↔ confirmed check_213965501aad_19 e :=
  matched_iff check_213965501aad_19 e
example : tests check_213965501aad_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十条（节选）　民政部门负责将人口与计划生育工作纳入基层政权建设的规划中，
分工和事项分别核对
-/
def check_213965501aad_20 : Rule :=
  ⟨"民政部门", "", .responsible, none, "将人口与计划生育工作纳入基层政权建设的规划中"⟩
theorem rule_213965501aad_20 (e : Evidence) :
    review check_213965501aad_20 e = .matched ↔ confirmed check_213965501aad_20 e :=
  matched_iff check_213965501aad_20 e
example : tests check_213965501aad_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十三条（节选）　统计部门组织实施人口普查和年度人口变动情况的抽样调查，
分工和事项分别核对
-/
def check_213965501aad_23 : Rule :=
  ⟨"统计部门", "", .organize, none, "实施人口普查和年度人口变动情况的抽样调查"⟩
theorem rule_213965501aad_23 (e : Evidence) :
    review check_213965501aad_23 e = .matched ↔ confirmed check_213965501aad_23 e :=
  matched_iff check_213965501aad_23 e
example : tests check_213965501aad_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十六条（节选）　公安机关协助卫生健康主管部门做好人口核查工作，提供有关人口规模、结构、分布等统计资料和年度户籍人口、暂住人口统计资料。
分句明示机构与承办事项
-/
def check_213965501aad_16 : Rule :=
  ⟨"公安机关", "协助卫生健康主管部门做好人口核查工作，提供有关人口规模、结构、分布等统计资料和年度户籍人口、暂住人口统计资料", .responsible⟩
theorem rule_213965501aad_16 (e : Evidence) :
    review check_213965501aad_16 e = finding check_213965501aad_16.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_16.office check_213965501aad_16.remit = .yes :=
  seen_iff check_213965501aad_16 e
example : tests check_213965501aad_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十二条（节选）　教育部门指导学校有计划地开展符合受教育者特征的生理卫生教育、青春期教育和性健康教育；
分句明示机构与承办事项
-/
def check_213965501aad_22 : Rule :=
  ⟨"教育部门", "指导学校有计划地开展符合受教育者特征的生理卫生教育、青春期教育和性健康教育", .responsible⟩
theorem rule_213965501aad_22 (e : Evidence) :
    review check_213965501aad_22 e = finding check_213965501aad_22.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_22.office check_213965501aad_22.remit = .yes :=
  seen_iff check_213965501aad_22 e
example : tests check_213965501aad_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十七条（节选）　工会、共产主义青年团、妇女联合会以及计划生育协会等社会团体协助人民政府开展人口与计划生育工作。
分句明示机构与承办事项
-/
def check_213965501aad_27 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会以及计划生育协会等社会团体", "协助人民政府开展人口与计划生育工作", .responsible⟩
theorem rule_213965501aad_27 (e : Evidence) :
    review check_213965501aad_27 e = finding check_213965501aad_27.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_27.office check_213965501aad_27.remit = .yes :=
  seen_iff check_213965501aad_27 e
example : tests check_213965501aad_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第十七条（节选）　市场监督管理部门负责营利性婴幼儿照护服务机构法人的注册登记，对各类婴幼儿照护服务机构的饮食用药安全进行监管。
同一办理主体的机构身份与职责记录
-/
def check_213965501aad_17 : Rule :=
  ⟨"市场监督管理部门", "营利性婴幼儿照护服务机构法人的注册登记，对各类婴幼儿照护服务机构的饮食用药安全进行监管", .responsible⟩
theorem rule_213965501aad_17 (e : Evidence) :
    review check_213965501aad_17 e = finding check_213965501aad_17.role true ↔ e.sameCase = true ∧
    e.identity check_213965501aad_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_213965501aad_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_213965501aad_17.office check_213965501aad_17.remit = .yes :=
  seen_iff check_213965501aad_17 e
example : tests check_213965501aad_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十一条（节选）　农业农村部门在拟订农业和农村经济发展规划时，将农村人口与计划生育工作纳入其中，制定有利于计划生育家庭发展农业生产的有效措施。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_213965501aad_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农业农村部门在拟订农业和农村经济发展规划时" && !excepted && (stage == 2) then some "将农村人口与计划生育工作纳入其中，制定有利于计划生育家庭发展农业生产的有效措施" else none
theorem rule_213965501aad_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_213965501aad_21 s c e stage).isSome = true ↔
    s = true ∧ c "农业农村部门在拟订农业和农村经济发展规划时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_213965501aad_21, and_assoc, apply_ite Option.isSome]
example : check_213965501aad_21 true (fun _ => true) false 2 = some "将农村人口与计划生育工作纳入其中，制定有利于计划生育家庭发展农业生产的有效措施" := rfl
example : check_213965501aad_21 true (fun _ => false) false 2 = none := rfl
example : check_213965501aad_21 true (fun _ => true) true 2 = none := rfl
example : check_213965501aad_21 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十五条（节选）　民族事务部门教育引导少数民族群众实行计划生育，了解、反映少数民族群众对计划生育政策的意见、建议和要求。
条款中的公民权益与法定事项
-/
-- 仅核对条文所列部门的三项职责，具体对象以原文为准。第一项取「民族事务部门」这类主体或条件，第二项取「教育引导」这类对应事项。
def listedPair_213965501aad_25 (scope item : String) : Bool :=
  (["民族事务部门"] : List String).contains scope && (["教育引导", "了解", "反映"] : List String).contains item
theorem rule_213965501aad_25 (s i : String) :
    listedPair_213965501aad_25 s i = true ↔ s ∈ (["民族事务部门"] : List String) ∧ i ∈ (["教育引导", "了解", "反映"] : List String) := by
  simp only [listedPair_213965501aad_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_213965501aad_25 "民族事务部门" "教育引导" = true := by decide
example : listedPair_213965501aad_25 "民族事务部门" "反映" = true := by decide
example : listedPair_213965501aad_25 "民族事务部门" "未列事项" = false := by decide
example : listedPair_213965501aad_25 "未列对象" "反映" = false := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十六条（节选）　文化旅游、广播电视等部门应当组织开展人口与计划生育宣传教育；
组织开展活动
-/
def check_213965501aad_26 : Rule := ⟨"文化旅游、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_213965501aad_26 (e : Evidence) :
    review check_213965501aad_26 e = .missing ↔ gap check_213965501aad_26 e :=
  gap_iff check_213965501aad_26 e
example : tests check_213965501aad_26 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第二十九条（节选）　达到法定婚龄决定不再结婚并无子女的妇女，可以采取合法的医学辅助生育技术手段生育一个子女。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_213965501aad_29 : Rule :=
  ⟨"达到法定婚龄决定不再结婚并无子女的妇女，", "本分句依上下文确定的适用主体", "", "采取合法的医学辅助生育技术手段生育一个子女", .choice⟩
theorem rule_213965501aad_29 (e : Evidence) :
    review check_213965501aad_29 e = outcome check_213965501aad_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_213965501aad_29.context = .yes ∧ e.party check_213965501aad_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213965501aad_29.action = .yes ∧ qualification check_213965501aad_29 e = .yes :=
  review_iff check_213965501aad_29 e
example : tests check_213965501aad_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文
第三十条　公民应当依法生育，提倡适龄婚育、优生优育，一对夫妻可以生育三个子女。
夫妻有下列情形之一的，可以再生育一个子女：
（一）已生育三个子女，其中一个子女评为三级以上残疾的；
（二）户籍及居住地在边境县（市、区）的； 
（三）因特殊情况要求再生育的。
任一情形 · 「夫妻有下列情形之一的，可以再生育一个子女：」
-/
def check_213965501aad_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_213965501aad_30 (x1 x2 x3 : Bool) :
    check_213965501aad_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_213965501aad_30, and_assoc]
example : (check_213965501aad_30 false false false, check_213965501aad_30 false false true, check_213965501aad_30 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十一条（节选）　夫妻有生育三个以内子女意愿的，到一方户籍所在地或者夫妻现居住地的村（居）民委员会登记，由村（居）民委员会报乡（镇）人民政府或者街道办事处备案。
明列事项的承办核对
-/
def check_213965501aad_31 : Rule :=
  ⟨"夫妻有生育三个以内子女意愿的，到一方户籍所在地或者夫妻现居住地的村（居）民委员会登记", .matter, "村（居）民委员会报乡（镇）人民政府或者街道办事处备案"⟩
theorem rule_213965501aad_31 (e : Evidence) :
    review check_213965501aad_31 e = .recorded ↔ e.scope check_213965501aad_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_213965501aad_31 e = .yes ∧ e.office check_213965501aad_31.handling = .yes ∧
      e.action check_213965501aad_31.handling = .yes :=
  recorded_iff check_213965501aad_31 e
example : tests check_213965501aad_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十二条（节选）　夫妻一方或者双方户籍所在地乡（镇）人民政府或者街道办事处接到申请后，应当签署意见，由一方户籍所在地县级卫生健康主管部门审核。
明示承办与办理环节
-/
def check_213965501aad_32 : Rule :=
  ⟨"夫妻一方或者双方户籍所在地乡（镇）人民政府或者街道办事处接到申请后，应当签署意见，", false, .department, "一方户籍所在地县级卫生健康主管部门", .approval, "审核"⟩
theorem rule_213965501aad_32 (e : Evidence) :
    review check_213965501aad_32 e = .matched ↔ confirmed check_213965501aad_32 e :=
  matched_iff check_213965501aad_32 e
example : tests check_213965501aad_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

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

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十三条（节选）　县级以上人民政府应当采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平。
县级以上职责
-/
def check_213965501aad_33 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平", false⟩
theorem rule_213965501aad_33 (xs : List Entry) :
    review check_213965501aad_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213965501aad_33 x :=
  witness _ _
example : tests check_213965501aad_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十四条（节选）　县级以上人民政府应当将婴幼儿照护服务发展纳入经济社会发展规划，优先支持普惠性婴幼儿照护服务机构。
县级以上职责
-/
def check_213965501aad_44 : Rule := ⟨.countyUp, "县级以上人民政府", "将婴幼儿照护服务发展纳入经济社会发展规划，优先支持普惠性婴幼儿照护服务机构", false⟩
theorem rule_213965501aad_44 (xs : List Entry) :
    review check_213965501aad_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213965501aad_44 x :=
  witness _ _
example : tests check_213965501aad_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十五条（节选）　县级以上人民政府应当通过提供场地、减免租金等政策措施，加大对普惠托育服务机构的支持力度。
县级以上职责
-/
def check_213965501aad_45 : Rule := ⟨.countyUp, "县级以上人民政府", "通过提供场地、减免租金等政策措施，加大对普惠托育服务机构的支持力度", false⟩
theorem rule_213965501aad_45 (xs : List Entry) :
    review check_213965501aad_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213965501aad_45 x :=
  witness _ _
example : tests check_213965501aad_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十四条（节选）　有生育意愿且符合本条例规定的，可以享受相关的生殖保健服务和优生健康服务。
条件授权分支核对
-/
def check_213965501aad_34 : Rule := ⟨"有生育意愿且符合本条例规定的", .caseFact, "", .permission, "享受相关的生殖保健服务和优生健康服务"⟩
theorem rule_213965501aad_34 (e : Evidence) :
    favorable (review check_213965501aad_34 e) ↔ supported check_213965501aad_34 e :=
  review_iff check_213965501aad_34 e
example : tests check_213965501aad_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十五条（节选）　妇幼保健计划生育服务人员，应当指导实行计划生育的公民选择安全、有效、适宜的避孕节育措施。
应为事项正反记录核对
-/
def check_213965501aad_35 : Rule :=
  ⟨"妇幼保健计划生育服务人员，", .duty, "指导实行计划生育的公民选择安全、有效、适宜的避孕节育措施"⟩
theorem rule_213965501aad_35 (e : Evidence) :
    (review check_213965501aad_35 e = present check_213965501aad_35.mode ↔ eligible check_213965501aad_35 e ∧
      e.confirms check_213965501aad_35.conduct = .yes ∧ e.refutes check_213965501aad_35.conduct = .no) ∧
    (review check_213965501aad_35 e = absent check_213965501aad_35.mode ↔ eligible check_213965501aad_35 e ∧
      e.confirms check_213965501aad_35.conduct = .no ∧ e.refutes check_213965501aad_35.conduct = .yes) ∧
    (review check_213965501aad_35 e = .conflict ↔ eligible check_213965501aad_35 e ∧
      e.confirms check_213965501aad_35.conduct = .yes ∧ e.refutes check_213965501aad_35.conduct = .yes) :=
  outcomes check_213965501aad_35 e
example : tests check_213965501aad_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十六条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_213965501aad_36 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_213965501aad_36 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_213965501aad_36 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_213965501aad_36, and_assoc]
example : qualifiedEvent_213965501aad_36 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_213965501aad_36 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_213965501aad_36 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十七条（节选）　实行计划生育的育龄夫妻，可以免费享受国家规定的孕情检查、宫内节育器的放取和检查、人工终止妊娠术以及输卵（精）管结扎术、复通术等基本项目的技术服务，所需经费按照下列规定支付:（一）农村居民由各级财政设立专项经费予以保证；（二）机关、团体、企业事业单位的职工，参加社会医疗保险的，在医疗保险费中支付，未参加的，由所在单位支付；（三）本条第二项以外的城镇居民，在当地计划生育事业费中支付。
连续编号分项核对·列举事项的分项归属
-/
def check_213965501aad_37 : Rule :=
  ⟨"实行计划生育的育龄夫妻，可以免费享受国家规定的孕情检查、宫内节育器的放取和检查、人工终止妊娠术以及输卵（精）管结扎术、复通术等基本项目的技术服务，所需经费按照下列规定支付:", .candidate, ["农村居民由各级财政设立专项经费予以保证", "机关、团体、企业事业单位的职工，参加社会医疗保险的，在医疗保险费中支付，未参加的，由所在单位支付", "本条第二项以外的城镇居民，在当地计划生育事业费中支付"]⟩
theorem rule_213965501aad_37 (e : Evidence) :
    confirmed check_213965501aad_37 e = true ↔ e.sameCase = true ∧ e.common check_213965501aad_37.head = .yes ∧
      (∃ s ∈ check_213965501aad_37.items, matched check_213965501aad_37 e s = true) ∧
      (requiresAll check_213965501aad_37.mode = true → ∀ s ∈ check_213965501aad_37.items, accounted check_213965501aad_37 e s = true) :=
  confirmed_iff check_213965501aad_37 e
set_option maxRecDepth 4096 in
example : tests check_213965501aad_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十八条（节选）　执行国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_213965501aad_38 : List String := ["国家", "省"]
def ready_213965501aad_38 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_213965501aad_38.all fun level => evidence level "有关规定" "执行" == some true)
theorem rule_213965501aad_38 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_213965501aad_38 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_213965501aad_38, r level "有关规定" "执行" = some true := by
  simp [ready_213965501aad_38, List.all_eq_true, and_assoc]
example : ready_213965501aad_38 true true false (fun _ _ _ => some true) = true := by decide
example : ready_213965501aad_38 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_213965501aad_38 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_213965501aad_38 true true true (fun _ _ _ => some true) = false := by decide
example : ready_213965501aad_38 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第三十九条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_213965501aad_39 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_213965501aad_39 (e : Evidence) :
    review check_213965501aad_39 e = outcome check_213965501aad_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_213965501aad_39.context = .yes ∧ e.party check_213965501aad_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213965501aad_39.action = .yes ∧ qualification check_213965501aad_39 e = .yes :=
  review_iff check_213965501aad_39 e
example : tests check_213965501aad_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十条（节选）　接受节育手术的夫妻符合本条例规定需要再生育的，可以持再生育证明接受恢复生育手术。
条件与规范方向核对
-/
def check_213965501aad_40 : Rule :=
  ⟨"接受节育手术的夫妻符合本条例规定需要再生育", .condition, "", .option, "持再生育证明接受恢复生育手术"⟩
theorem rule_213965501aad_40 (e : Evidence) :
    (review check_213965501aad_40 e = .missing ∨ review check_213965501aad_40 e = .prohibited) ↔
    conflict check_213965501aad_40 e := conflict_iff check_213965501aad_40 e
example : tests check_213965501aad_40 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十一条（节选）　各级人民政府按照国家和省有关规定，对在开展人口与计划生育工作中做出显著成绩的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_213965501aad_41 : Rule :=
  ⟨"各级人民政府按照国家和省有关规定，对", "在开展人口与计划生育工作中做出显著成绩的", true, true, "给予", .combined⟩
theorem rule_213965501aad_41 (e : Evidence) :
    review check_213965501aad_41 e = .combined ↔ ready check_213965501aad_41 e :=
  ready_iff check_213965501aad_41 e
example : tests check_213965501aad_41 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十三条（节选）　公民接受计划生育手术分别享受以下优惠待遇:（一）放置宫内节育器，休息两天，七天内不安排重体力劳动；（二）取宫内节育器，休息一天；（三）结扎、复通输精管，休息十五天；（四）结扎、复通输卵管，休息二十一天；（五）怀孕二十八周以内终止妊娠的，根据妊娠时间休息二十一天至四十二天。
逐项权利行使核对
-/
def check_213965501aad_43 : Rule :=
  ⟨"公民接受计划生育手术分别享受以下优惠待遇:", .right, "放置宫内节育器，休息两天，七天内不安排重体力劳动", "取宫内节育器，休息一天", ["结扎、复通输精管，休息十五天",
   "结扎、复通输卵管，休息二十一天",
   "怀孕二十八周以内终止妊娠的，根据妊娠时间休息二十一天至四十二天"]⟩
theorem rule_213965501aad_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_213965501aad_43 s xs = hit check_213965501aad_43.mode ↔
      s = .yes ∧ xs.length = count check_213965501aad_43 ∧ witness check_213965501aad_43.mode ∈ xs :=
  hit_iff check_213965501aad_43 s xs
example : tests check_213965501aad_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十七条（节选）　获得《独生子女父母光荣证》的职工，享受以下优惠待遇:（一）每月领取独生子女父母奖励十元，从领证之月起至子女满十八周岁止，有条件的地方可以适当提高奖励标准；（二）退休时，夫妻双方所在单位根据实际情况，可以给予适当的奖励。
逐项权利行使核对
-/
def check_213965501aad_47 : Rule :=
  ⟨"获得《独生子女父母光荣证》的职工，享受以下优惠待遇:", .right, "每月领取独生子女父母奖励十元，从领证之月起至子女满十八周岁止，有条件的地方可以适当提高奖励标准", "退休时，夫妻双方所在单位根据实际情况，可以给予适当的奖励", []⟩
theorem rule_213965501aad_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_213965501aad_47 s xs = hit check_213965501aad_47.mode ↔
      s = .yes ∧ xs.length = count check_213965501aad_47 ∧ witness check_213965501aad_47.mode ∈ xs :=
  hit_iff check_213965501aad_47 s xs
example : tests check_213965501aad_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十六条（节选）　在国家提倡一对夫妻生育一个子女期间，夫妻决定终生只生（养）育一个子女的，由双方提出申请，经所在单位或者户籍所在地村（居）民委员会证明，由乡（镇）人民政府或者街道办事处发给其《独生子女父母光荣证》。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_213965501aad_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在国家提倡一对夫妻生育一个子女期间，夫妻决定终生只生（养）育一个子女的" && !excepted && true then some "由双方提出申请，经所在单位或者户籍所在地村（居）民委员会证明，由乡（镇）人民政府或者街道办事处发给其《独生子女父母光荣证》" else none
theorem rule_213965501aad_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_213965501aad_46 s c e stage).isSome = true ↔
    s = true ∧ c "在国家提倡一对夫妻生育一个子女期间，夫妻决定终生只生（养）育一个子女的" = true ∧ e = false := by
  simp [check_213965501aad_46, and_assoc, apply_ite Option.isSome]
example : check_213965501aad_46 true (fun _ => true) false 0 = some "由双方提出申请，经所在单位或者户籍所在地村（居）民委员会证明，由乡（镇）人民政府或者街道办事处发给其《独生子女父母光荣证》" := rfl
example : check_213965501aad_46 true (fun _ => false) false 0 = none := rfl
example : check_213965501aad_46 true (fun _ => true) true 0 = none := rfl
example : check_213965501aad_46 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十八条（节选）　获得《独生子女父母光荣证》的农村居民，可以享受独生子女父母奖励，
可选办理方式
-/
def check_213965501aad_48 : Rule := ⟨"获得《独生子女父母光荣证》的农村居民，", none, none, .method, "享受", "独生子女父母奖励"⟩
theorem rule_213965501aad_48 (e : Evidence) (c : Claim) :
    review check_213965501aad_48 e c = .supported ↔ supported check_213965501aad_48 e c :=
  supported_iff check_213965501aad_48 e c
example : tests check_213965501aad_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第四十九条（节选）　独生子女父母奖励费按下列规定支付:（一）机关、团体、企业事业单位的职工，由双方所在单位各承担百分之五十；（二）一方是职工，另一方是城镇无业居民、个体工商户或者农村居民的，由职工所在单位全部承担；（三）离开原单位并保留劳动关系的人员由原单位承担，有接收单位的由接收单位承担；（四）双方为无业居民、个体工商户和享受城市居民最低生活保障金的人员由户籍所在地人民政府承担。
按项核对办理规定
-/
def check_213965501aad_49 : Rule :=
  ⟨"独生子女父母奖励费按下列规定支付:", .standard, ["机关、团体、企业事业单位的职工，由双方所在单位各承担百分之五十", "一方是职工，另一方是城镇无业居民、个体工商户或者农村居民的，由职工所在单位全部承担", "离开原单位并保留劳动关系的人员由原单位承担，有接收单位的由接收单位承担", "双方为无业居民、个体工商户和享受城市居民最低生活保障金的人员由户籍所在地人民政府承担"]⟩
theorem rule_213965501aad_49 (i : Nat) (e : Evidence) :
    review check_213965501aad_49 i e = positive check_213965501aad_49.mode ↔
    e.scope check_213965501aad_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_213965501aad_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_213965501aad_49 i e
example : tests check_213965501aad_49 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十条（节选）　获得《独生子女父母光荣证》的人员，再婚后不再生育的，可以继续享受本条例规定的对独生子女父母的奖励。
可选事项正反记录核对
-/
def check_213965501aad_50 : Rule :=
  ⟨"获得《独生子女父母光荣证》的人员，再婚后不再生育的，", .choice, "继续享受本条例规定的对独生子女父母的奖励"⟩
theorem rule_213965501aad_50 (e : Evidence) :
    (review check_213965501aad_50 e = present check_213965501aad_50.mode ↔ eligible check_213965501aad_50 e ∧
      e.confirms check_213965501aad_50.conduct = .yes ∧ e.refutes check_213965501aad_50.conduct = .no) ∧
    (review check_213965501aad_50 e = absent check_213965501aad_50.mode ↔ eligible check_213965501aad_50 e ∧
      e.confirms check_213965501aad_50.conduct = .no ∧ e.refutes check_213965501aad_50.conduct = .yes) ∧
    (review check_213965501aad_50 e = .conflict ↔ eligible check_213965501aad_50 e ∧
      e.confirms check_213965501aad_50.conduct = .yes ∧ e.refutes check_213965501aad_50.conduct = .yes) :=
  outcomes check_213965501aad_50 e
example : tests check_213965501aad_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十一条（节选）　在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
并列行为核对
-/
def check_213965501aad_51 : Rule := ⟨"在国家提倡一对夫妻生育一个子女期间，按照规定", "享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助", .none, "在老年人福利、养老服务等方面给予必要的优先和照顾"⟩
theorem rule_213965501aad_51 (e : Evidence) :
    review check_213965501aad_51 e = .met ↔ fulfilled check_213965501aad_51 e :=
  met_iff check_213965501aad_51 e
example : tests check_213965501aad_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十二条（节选）　企业事业单位从事人口与计划生育工作人员的劳动保护待遇，按照当地人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_213965501aad_52 : Rule :=
  ⟨"企业事业单位从事人口与计划生育工作人员的劳动保护待遇，", .record, .rule, "按照当地人民政府有关规定", "执行"⟩
theorem rule_213965501aad_52 (e : Evidence) :
    review check_213965501aad_52 e = .matched ↔ confirmed check_213965501aad_52 e :=
  matched_iff check_213965501aad_52 e
example : tests check_213965501aad_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文
第五十三条　违反本条例规定，有下列行为之一的，由县级以上卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上四倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任:
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_213965501aad_53 := inBand 1000000 3000000
theorem rule_213965501aad_53 (fen : Nat) :
    check_213965501aad_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_213965501aad_53 999999, check_213965501aad_53 1000000, check_213965501aad_53 3000000, check_213965501aad_53 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文
第五十六条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_213965501aad_56 := inBand 500000 5000000
theorem rule_213965501aad_56 (fen : Nat) :
    check_213965501aad_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_213965501aad_56 499999, check_213965501aad_56 500000, check_213965501aad_56 5000000, check_213965501aad_56 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十四条（节选）　单位违反本条例规定有下列行为之一的，由县级以上人民政府责令改正，并给予通报批评；对法定代表人和直接责任者依法给予处分:（一）对本条例规定的奖励优待政策不执行的；（二）不履行人口与计划生育目标责任的。
列举行为择一核对
-/
def check_213965501aad_54 : Rule := ⟨"单位违反本条例规定有", "下列行为之一的，由县级以上人民政府责令改正，并给予通报批评；对法定代表人和直接责任者依法给予处分",
    "对本条例规定的奖励优待政策不执行的", "不履行人口与计划生育目标责任的", [], none⟩
theorem rule_213965501aad_54 (e : Evidence) :
    review check_213965501aad_54 e = .triggered ↔ hit check_213965501aad_54 e :=
  hit_iff check_213965501aad_54 e
example : tests check_213965501aad_54 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十五条（节选）　妇幼保健计划生育服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照有关法律、行政法规的规定承担相应的法律责任。
两类引用要求核对
-/
def check_213965501aad_55 : Rule :=
  ⟨"妇幼保健计划生育服务人员违章操作或者延误抢救、诊治，造成严重后果的，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "承担相应的法律责任"⟩
theorem rule_213965501aad_55 (e : Evidence) :
    review check_213965501aad_55 e = .conforms ↔ aligned check_213965501aad_55 e :=
  aligned_iff check_213965501aad_55 e
example : tests check_213965501aad_55 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_213965501aad_57 : Rule := ⟨"213965501aad_57", .criminal, "构成犯罪的"⟩
theorem rule_213965501aad_57 (x : Evidence) :
    review check_213965501aad_57 x = .criminal ↔ supported check_213965501aad_57 x :=
  supported_iff check_213965501aad_57 x
example : tests check_213965501aad_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_213965501aad_58 : Rule := ⟨"213965501aad_58", .criminal, "构成犯罪的"⟩
theorem rule_213965501aad_58 (x : Evidence) :
    review check_213965501aad_58 x = .criminal ↔ supported check_213965501aad_58 x :=
  supported_iff check_213965501aad_58 x
example : tests check_213965501aad_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第五十九条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_213965501aad_59 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_213965501aad_59 (x : Request) :
    basis check_213965501aad_59 x = .allowed ↔ established check_213965501aad_59 x :=
  basis_iff check_213965501aad_59 x
example : tests check_213965501aad_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《吉林省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5bb1fac1542
原文节选
第六十条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_213965501aad_60 := reached 20110901
theorem rule_213965501aad_60 (d : Nat) (h : check_213965501aad_60 d) (later : Nat) (le : d ≤ later) :
    check_213965501aad_60 later := reached_later h le
example : ¬ check_213965501aad_60 20110831 ∧ check_213965501aad_60 20110901 := by
  unfold check_213965501aad_60 reached
  decide

end LocalLaw.Supplement
