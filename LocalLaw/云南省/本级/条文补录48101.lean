import LocalLaw.Activities
import LocalLaw.AssignedOffices
import LocalLaw.Calendar
import LocalLaw.Commendations
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Discretion
import LocalLaw.EnumeratedTests
import LocalLaw.FirstTwoItems
import LocalLaw.JointTasks
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.Reach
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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7153991c2939_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7153991c2939_1 (e : Evidence) :
    review check_7153991c2939_1 e = .allSupported ↔ aligned check_7153991c2939_1 e :=
  allSupported_iff check_7153991c2939_1 e
example : tests check_7153991c2939_1 =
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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文
第二条　本条例适用于本省行政区域内的公民、法人和其他组织以及户籍在本省而离开本省行政区域的公民。
地域和事项 · 「本条例适用于本省行政区域内的公民、法人和其他组织以及户籍在本省而离开本省行政区域的公民。」
-/
def domain_7153991c2939_2 : Domain := ⟨"云南省", "", "的公民、法人和其他组织以及户籍在本省而离开本省行政区域的公民", false⟩
def check_7153991c2939_2 := route domain_7153991c2939_2
theorem rule_7153991c2939_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7153991c2939_2 p c fact other = .included ↔ territory domain_7153991c2939_2 p c ∧
    fact domain_7153991c2939_2.subject = .yes ∧ (domain_7153991c2939_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7153991c2939_2 p c fact other
example : check_7153991c2939_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7153991c2939_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7153991c2939_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三条（节选）　公民有生育的权利，也有依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_7153991c2939_3 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_7153991c2939_3 (e : Evidence) (f : String → Fact) :
    ((review check_7153991c2939_3 e).1 = .recorded ↔
      check_7153991c2939_3.verbs ≠ [] ∧ e.scope check_7153991c2939_3.context = .yes ∧
      e.sameSubject check_7153991c2939_3.subject = .yes ∧
      ∀ v ∈ check_7153991c2939_3.verbs, e.measure v check_7153991c2939_3.subject = .yes) ∧
    review check_7153991c2939_3 {e with outcome := f} = ((review check_7153991c2939_3 e).1, f check_7153991c2939_3.subject) :=
  ⟨recorded_iff check_7153991c2939_3 e, outcome_independent check_7153991c2939_3 e f⟩
example : tests check_7153991c2939_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第四条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_7153991c2939_4 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_7153991c2939_4 (e : Evidence) (t : Term) :
    review check_7153991c2939_4 e t = .stated ↔
    e.applies check_7153991c2939_4 = .yes ∧ e.matchesTopic check_7153991c2939_4 = .yes ∧
    (t = check_7153991c2939_4.main ∨ check_7153991c2939_4.paired = some t) :=
  stated_iff check_7153991c2939_4 e t
example : tests check_7153991c2939_4 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第五条（节选）　村（居）民委员会应当依法开展计划生育工作，并将计划生育工作纳入村（居）民自治内容。
并列义务
-/
def check_7153991c2939_5 : Clause := .both "村（居）民委员会" "依法开展计划生育工作" "将计划生育工作纳入村（居）民自治内容"
theorem rule_7153991c2939_5 (f : Key → Fact) :
    evaluate check_7153991c2939_5 f = .opposed ↔ Opposed check_7153991c2939_5 f :=
  opposed_iff _ _
example : probes check_7153991c2939_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第六条（节选）　各级人民政府应当将人口与计划生育经费纳入一般公共财政预算，并根据经济社会的发展逐步提高。
并列义务
-/
def check_7153991c2939_6 : Clause := .both "各级人民政府" "将人口与计划生育经费纳入一般公共财政预算" "根据经济社会的发展逐步提高"
theorem rule_7153991c2939_6 (f : Key → Fact) :
    evaluate check_7153991c2939_6 f = .opposed ↔ Opposed check_7153991c2939_6 f :=
  opposed_iff _ _
example : probes check_7153991c2939_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十一条（节选）　机关、企业事业单位、社会团体和其他组织应当做好计划生育工作，并接受所在地乡（镇）人民政府、街道办事处的指导和管理。
并列义务
-/
def check_7153991c2939_11 : Clause := .both "机关、企业事业单位、社会团体和其他组织" "做好计划生育工作" "接受所在地乡（镇）人民政府、街道办事处的指导和管理"
theorem rule_7153991c2939_11 (f : Key → Fact) :
    evaluate check_7153991c2939_11 f = .opposed ↔ Opposed check_7153991c2939_11 f :=
  opposed_iff _ _
example : probes check_7153991c2939_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第七条（节选）　各级人民政府对在人口与计划生育工作中作出显著成绩的单位和个人，按照国家和省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7153991c2939_7 : Rule :=
  ⟨"各级人民政府对", "在人口与计划生育工作中作出显著成绩的", true, true, "，按照国家和省的有关规定给予", .both⟩
theorem rule_7153991c2939_7 (e : Evidence) :
    review check_7153991c2939_7 e = .both ↔ ready check_7153991c2939_7 e :=
  ready_iff check_7153991c2939_7 e
example : tests check_7153991c2939_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第八条（节选）　县级以上人民政府应当科学编制本行政区域的人口发展规划，将其纳入国民经济和社会发展规划，制定并组织实施人口与计划生育实施方案。
县级以上职责
-/
def check_7153991c2939_8 : Rule := ⟨.countyUp, "县级以上人民政府", "科学编制本行政区域的人口发展规划，将其纳入国民经济和社会发展规划，制定并组织实施人口与计划生育实施方案", false⟩
theorem rule_7153991c2939_8 (xs : List Entry) :
    review check_7153991c2939_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_8 x :=
  witness _ _
example : tests check_7153991c2939_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十六条（节选）　县级以上人民政府应当将婴幼儿照护服务纳入经济社会发展规划，综合采取土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_7153991c2939_26 : Rule := ⟨.countyUp, "县级以上人民政府", "将婴幼儿照护服务纳入经济社会发展规划，综合采取土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_7153991c2939_26 (xs : List Entry) :
    review check_7153991c2939_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_26 x :=
  witness _ _
example : tests check_7153991c2939_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十七条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_7153991c2939_27 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_7153991c2939_27 (xs : List Entry) :
    review check_7153991c2939_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_27 x :=
  witness _ _
example : tests check_7153991c2939_27 .county .province .township =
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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第九条（节选）　各级人民政府应当完善计划生育服务机制，提高服务管理水平，加强生殖健康服务，预防和减少出生缺陷，保障人民群众享有基本的计划生育服务。
各级职责
-/
def check_7153991c2939_9 : Rule := ⟨.localLevels, "各级人民政府", "完善计划生育服务机制，提高服务管理水平，加强生殖健康服务，预防和减少出生缺陷，保障人民群众享有基本的计划生育服务", false⟩
theorem rule_7153991c2939_9 (xs : List Entry) :
    review check_7153991c2939_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_9 x :=
  witness _ _
example : tests check_7153991c2939_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十二条（节选）　各级人民政府应当将流动人口计划生育服务和管理纳入本行政区域内计划生育工作目标管理责任制。
各级职责
-/
def check_7153991c2939_12 : Rule := ⟨.localLevels, "各级人民政府", "将流动人口计划生育服务和管理纳入本行政区域内计划生育工作目标管理责任制", false⟩
theorem rule_7153991c2939_12 (xs : List Entry) :
    review check_7153991c2939_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_12 x :=
  witness _ _
example : tests check_7153991c2939_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十七条（节选）　各级人民政府应当建立健全计划生育利益导向机制，扶持帮助独生子女家庭和计划生育家庭全面发展。
各级职责
-/
def check_7153991c2939_17 : Rule := ⟨.localLevels, "各级人民政府", "建立健全计划生育利益导向机制，扶持帮助独生子女家庭和计划生育家庭全面发展", false⟩
theorem rule_7153991c2939_17 (xs : List Entry) :
    review check_7153991c2939_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_17 x :=
  witness _ _
example : tests check_7153991c2939_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十五条（节选）　各级人民政府应当根据国家有关规定，结合本地实际，执行税收优惠政策，采取财政、保险、教育、医疗、养老、托育、住房、就业、女职工劳动权益保障等支持措施，减轻家庭生育、养育、教育负担。
各级职责
-/
def check_7153991c2939_25 : Rule := ⟨.localLevels, "各级人民政府", "根据国家有关规定，结合本地实际，执行税收优惠政策，采取财政、保险、教育、医疗、养老、托育、住房、就业、女职工劳动权益保障等支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_7153991c2939_25 (xs : List Entry) :
    review check_7153991c2939_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7153991c2939_25 x :=
  witness _ _
example : tests check_7153991c2939_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十条（节选）　卫生健康、司法行政、教育、科技、文化和旅游、民政、民族宗教、广电等部门应当组织开展人口与计划生育宣传教育工作。
组织开展活动
-/
def check_7153991c2939_10 : Rule := ⟨"卫生健康、司法行政、教育、科技、文化和旅游、民政、民族宗教、广电等部门", .organizeConduct, "人口与计划生育宣传教育工作"⟩
theorem rule_7153991c2939_10 (e : Evidence) :
    review check_7153991c2939_10 e = .missing ↔ gap check_7153991c2939_10 e :=
  gap_iff check_7153991c2939_10 e
example : tests check_7153991c2939_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十三条（节选）　计划生育服务员的报酬，由县（市、区）、乡（镇）人民政府、街道办事处负责，村（居）民委员会可以给予补助。
可选办理方式
-/
def check_7153991c2939_13 : Rule := ⟨"计划生育服务员的报酬，由县（市、区）、乡（镇）人民政府、街道办事处负责，村（居）民委员会", none, none, .method, "给予", "补助"⟩
theorem rule_7153991c2939_13 (e : Evidence) (c : Claim) :
    review check_7153991c2939_13 e c = .supported ↔ supported check_7153991c2939_13 e c :=
  supported_iff check_7153991c2939_13 e c
example : tests check_7153991c2939_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当建立计划生育公示制度，接受社会监督。
并列两项任务
-/
def check_7153991c2939_14 : Rule := ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会", "建立计划生育公示制度", "接受社会监督", []⟩
theorem rule_7153991c2939_14 (x : Record) :
    review check_7153991c2939_14 x = .missing ↔ gap check_7153991c2939_14 x :=
  missing_iff check_7153991c2939_14 x
example : tests check_7153991c2939_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十五条（节选）　教育、公安、民政、卫生健康、医保、人力资源社会保障等部门应当做好人口服务基础信息共享工作。
明示主体的整句履行义务
-/
def check_7153991c2939_15 : Rule :=
  ⟨"教育、公安、民政、卫生健康、医保、人力资源社会保障等部门", "教育、公安、民政、卫生健康、医保、人力资源社会保障等部门", "", "做好人口服务基础信息共享工作", .duty⟩
theorem rule_7153991c2939_15 (e : Evidence) :
    review check_7153991c2939_15 e = outcome check_7153991c2939_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7153991c2939_15.context = .yes ∧ e.party check_7153991c2939_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7153991c2939_15.action = .yes ∧ qualification check_7153991c2939_15 e = .yes :=
  review_iff check_7153991c2939_15 e
example : tests check_7153991c2939_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十六条（节选）　夫妻生育子女的，在子女出生前或者出生后一年内，到一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处或者有条件的村（居）民委员会办理生育登记，领取《生育服务证》。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7153991c2939_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "夫妻生育子女的" && !excepted && true then some "在子女出生前或者出生后一年内，到一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处或者有条件的村（居）民委员会办理生育登记，领取《生育服务证》" else none
theorem rule_7153991c2939_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7153991c2939_16 s c e stage).isSome = true ↔
    s = true ∧ c "夫妻生育子女的" = true ∧ e = false := by
  simp [check_7153991c2939_16, and_assoc, apply_ite Option.isSome]
example : check_7153991c2939_16 true (fun _ => true) false 0 = some "在子女出生前或者出生后一年内，到一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处或者有条件的村（居）民委员会办理生育登记，领取《生育服务证》" := rfl
example : check_7153991c2939_16 true (fun _ => false) false 0 = none := rfl
example : check_7153991c2939_16 true (fun _ => true) true 0 = none := rfl
example : check_7153991c2939_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第十九条（节选）　机关、企业事业单位、社会团体和其他组织的工作人员，施行计划生育手术后，按照下列规定休假：（一）放置宫内节育器的，休假7天，产假期间放置的产假顺延；（二）摘取宫内节育器的，休假7天；（三）施行输卵管结扎的，休假30天，产假期间结扎的产假顺延；（四）施行输精管结扎的，休假15天；（五）施行输卵管复通术的，休假30天；施行输精管复通术的，休假15天；（六）因避孕措施失效而施行补救手术，怀孕不满4个月的，休假15天；怀孕4个月以上的，休假42天。
连续编号分项核对·列举事项的分项归属
-/
def check_7153991c2939_19 : Rule :=
  ⟨"机关、企业事业单位、社会团体和其他组织的工作人员，施行计划生育手术后，按照下列规定休假：", .candidate, ["放置宫内节育器的，休假7天，产假期间放置的产假顺延", "摘取宫内节育器的，休假7天", "施行输卵管结扎的，休假30天，产假期间结扎的产假顺延", "施行输精管结扎的，休假15天", "施行输卵管复通术的，休假30天；施行输精管复通术的，休假15天", "因避孕措施失效而施行补救手术，怀孕不满4个月的，休假15天；怀孕4个月以上的，休假42天"]⟩
theorem rule_7153991c2939_19 (e : Evidence) :
    confirmed check_7153991c2939_19 e = true ↔ e.sameCase = true ∧ e.common check_7153991c2939_19.head = .yes ∧
      (∃ s ∈ check_7153991c2939_19.items, matched check_7153991c2939_19 e s = true) ∧
      (requiresAll check_7153991c2939_19.mode = true → ∀ s ∈ check_7153991c2939_19.items, accounted check_7153991c2939_19 e s = true) :=
  confirmed_iff check_7153991c2939_19 e
set_option maxRecDepth 4096 in
example : tests check_7153991c2939_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十一条（节选）　领取《独生子女父母光荣证》或者《独生子女证》的，除享受本条例第十七条、第二十条规定的待遇外，还享受下列奖励和优待：（一）从领证之月起到子女14周岁，每月领取不低于10元的独生子女保健费；（二）在同等条件下给予社会救助，子女非义务教育阶段入学等方面的优先照顾；（三）享受退休（退职）待遇的，机关、事业单位工作人员自退休次月起每月发给相当于退休当月基本工资5%的计划生育奖励金；企业职工自批准退休次月起每月发给上年度全省月平均养老金5%的计划生育奖励金。
连续编号分项核对·列举事项的分项归属
-/
def check_7153991c2939_21 : Rule :=
  ⟨"领取《独生子女父母光荣证》或者《独生子女证》的，除享受本条例第十七条、第二十条规定的待遇外，还享受下列奖励和优待：", .candidate, ["从领证之月起到子女14周岁，每月领取不低于10元的独生子女保健费", "在同等条件下给予社会救助，子女非义务教育阶段入学等方面的优先照顾", "享受退休（退职）待遇的，机关、事业单位工作人员自退休次月起每月发给相当于退休当月基本工资5%的计划生育奖励金；企业职工自批准退休次月起每月发给上年度全省月平均养老金5%的计划生育奖励金"]⟩
theorem rule_7153991c2939_21 (e : Evidence) :
    confirmed check_7153991c2939_21 e = true ↔ e.sameCase = true ∧ e.common check_7153991c2939_21.head = .yes ∧
      (∃ s ∈ check_7153991c2939_21.items, matched check_7153991c2939_21 e s = true) ∧
      (requiresAll check_7153991c2939_21.mode = true → ∀ s ∈ check_7153991c2939_21.items, accounted check_7153991c2939_21 e s = true) :=
  confirmed_iff check_7153991c2939_21 e
set_option maxRecDepth 4096 in
example : tests check_7153991c2939_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十条（节选）　领取《独生子女父母光荣证》或者《独生子女证》的夫妻，独生子女伤残、死亡的，按照规定获得扶助。
按明文援引核对办理
-/
def check_7153991c2939_20 : Rule :=
  ⟨"领取《独生子女父母光荣证》或者《独生子女证》的夫妻，独生子女伤残、死亡的，", "按照", "规定", "获得扶助", .direct⟩
theorem rule_7153991c2939_20 (e : Evidence) :
    review check_7153991c2939_20 e = success check_7153991c2939_20.mode ↔
    e.scope check_7153991c2939_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7153991c2939_20.authority = .yes ∧ e.version check_7153991c2939_20.authority = .yes ∧
    route check_7153991c2939_20 e = .yes ∧ e.performed check_7153991c2939_20.act = .yes ∧
    e.conformity check_7153991c2939_20.authority check_7153991c2939_20.act = .yes :=
  success_iff check_7153991c2939_20 e
example : tests check_7153991c2939_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十二条（节选）　母婴保健技术服务机构对实行计划生育的育龄夫妻，免费提供国家和地方规定的基本项目的技术服务。
指定主体实际经办的核对
-/
def check_7153991c2939_22 : Rule :=
  ⟨"母婴保健技术服务机构", "母婴保健技术服务机构", "对实行计划生育的育龄夫妻，免费提供国家和地方规定的基本项目的技术服务", .routine⟩
theorem rule_7153991c2939_22 (e : Evidence) :
    completed check_7153991c2939_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_7153991c2939_22.scope = .yes ∧
    e.identity check_7153991c2939_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7153991c2939_22.office check_7153991c2939_22.task = .yes ∧
    e.recorded check_7153991c2939_22.office check_7153991c2939_22.task = .yes ∧ routeCheck check_7153991c2939_22.route e = .yes :=
  completed_iff check_7153991c2939_22 e
example : tests check_7153991c2939_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十三条（节选）　卫生健康行政主管部门及医疗卫生机构负责指导公民选择安全、有效、适宜的避孕节育措施。
直接负责事项
-/
def check_7153991c2939_23 : Rule := ⟨.direct, "卫生健康行政主管部门及医疗卫生机构", "指导公民选择安全、有效、适宜的避孕节育措施"⟩
theorem rule_7153991c2939_23 (x : Record) :
    assess check_7153991c2939_23 x = .missing ↔
      x.inScope check_7153991c2939_23.office check_7153991c2939_23.matter = .yes ∧
      allocation check_7153991c2939_23 x = .yes ∧ x.performed check_7153991c2939_23.office check_7153991c2939_23.matter = .no :=
  missing_iff _ _
example : tests check_7153991c2939_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十四条（节选）　参加生育保险的机关、企业事业单位、社会团体和其他组织的女职工，按照国家规定享受生育保险待遇；
特定人享有权益或待遇的条件
-/
def check_7153991c2939_24 : Rule :=
  ⟨"参加生育保险的机关、企业事业单位、社会团体和其他组织的女职工", "按照国家规定", "", "生育保险待遇", .right⟩
theorem rule_7153991c2939_24 (e : Evidence) :
    review check_7153991c2939_24 e = outcome check_7153991c2939_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7153991c2939_24.context = .yes ∧ e.party check_7153991c2939_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7153991c2939_24.action = .yes ∧ qualification check_7153991c2939_24 e = .yes :=
  review_iff check_7153991c2939_24 e
example : tests check_7153991c2939_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第二十八条（节选）　禁止任何机构和个人利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7153991c2939_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何机构和个人利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_7153991c2939_28 (e : Evidence) :
    review check_7153991c2939_28 e = outcome check_7153991c2939_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7153991c2939_28.context = .yes ∧ e.party check_7153991c2939_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7153991c2939_28.action = .yes ∧ qualification check_7153991c2939_28 e = .yes :=
  review_iff check_7153991c2939_28 e
example : tests check_7153991c2939_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文
第二十九条　违反本条例规定的医疗机构或者执业人员，有下列行为之一的，由县级以上卫生健康行政主管部门责令改正，给予警告，没收违法所得；没有违法所得或者违法所得不足1万元的，处1万元以上3万元以下罚款；违法所得1万元以上的，处违法所得2倍以上6倍以下罚款；情节严重的，由发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术或者其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7153991c2939_29 := inBand 1000000 3000000
theorem rule_7153991c2939_29 (fen : Nat) :
    check_7153991c2939_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7153991c2939_29 999999, check_7153991c2939_29 1000000, check_7153991c2939_29 3000000, check_7153991c2939_29 3000001) =
    (false, true, true, false) := by decide

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文
第三十条　托育机构违反托育服务相关标准和规范的，由县级以上卫生健康行政主管部门责令改正，给予警告；拒不改正的，处5000元以上5万元以下罚款；情节严重的，责令停止托育服务，并处5万元以上10万元以下罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_7153991c2939_30 := inBand 500000 5000000
theorem rule_7153991c2939_30 (fen : Nat) :
    check_7153991c2939_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7153991c2939_30 499999, check_7153991c2939_30 500000, check_7153991c2939_30 5000000, check_7153991c2939_30 5000001) =
    (false, true, true, false) := by decide

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文
第三十一条　有下列情形之一的，由县级以上卫生健康行政主管部门给予警告，责令限期改正；情节严重的，处1000元以上3000元以下罚款：
（一）干涉、阻碍他人实行避孕节育措施的；
（二）其他妨害计划生育管理的行为。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_7153991c2939_31 := inBand 100000 300000
theorem rule_7153991c2939_31 (fen : Nat) :
    check_7153991c2939_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_7153991c2939_31 99999, check_7153991c2939_31 100000, check_7153991c2939_31 300000, check_7153991c2939_31 300001) =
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

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7153991c2939_32 : Rule := ⟨"7153991c2939_32", .criminal, "构成犯罪的"⟩
theorem rule_7153991c2939_32 (x : Evidence) :
    review check_7153991c2939_32 x = .criminal ↔ supported check_7153991c2939_32 x :=
  supported_iff check_7153991c2939_32 x
example : tests check_7153991c2939_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三十三条（节选）　有下列情形之一的，由县级以上卫生健康行政主管部门给予批评教育并予以制止；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）对计划生育工作人员及其家庭成员实施报复，造成伤害的；（二）因生育原因虐待妇女、儿童的；
按引导语核对前两项的归属
-/
def check_7153991c2939_33 : Rule :=
  ⟨"有下列情形之一的，由县级以上卫生健康行政主管部门给予批评教育并予以制止；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "对计划生育工作人员及其家庭成员实施报复，造成伤害的", "因生育原因虐待妇女、儿童的"⟩
theorem rule_7153991c2939_33 (e : Evidence) (i : Position) :
    review check_7153991c2939_33 e i = .listed ↔
    e.applies check_7153991c2939_33 i (words check_7153991c2939_33 i) = .yes ∧
    e.fact check_7153991c2939_33 i (words check_7153991c2939_33 i) = .yes :=
  positive_iff check_7153991c2939_33 e i
example : tests check_7153991c2939_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三十四条（节选）　在推进城镇化进程中，农村居民迁移到城镇的，其计划生育的规定，由省人民政府制定。
明示承办与办理环节
-/
def check_7153991c2939_34 : Rule :=
  ⟨"在推进城镇化进程中，农村居民迁移到城镇的，其计划生育的规定，", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_7153991c2939_34 (e : Evidence) :
    review check_7153991c2939_34 e = .matched ↔ confirmed check_7153991c2939_34 e :=
  matched_iff check_7153991c2939_34 e
example : tests check_7153991c2939_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三十五条（节选）　本条例所指的休假均为日历天数。休假期占用正常工作日的，所占用的工作日期间带薪。
分项核对（休假工资）
-/
-- 按单日核对本条例休假占用正常工作日而未带薪的情形。
def appliesTo_7153991c2939_35 (coveredLeave normalWorkday paid : Bool) : Bool :=
  coveredLeave && (normalWorkday && !paid)
theorem rule_7153991c2939_35 (coveredLeave normalWorkday paid : Bool) :
    appliesTo_7153991c2939_35 coveredLeave normalWorkday paid = true ↔ coveredLeave = true ∧ (normalWorkday = true ∧ paid = false) := by
  simp [appliesTo_7153991c2939_35]
example : appliesTo_7153991c2939_35 true true false = true := by decide
example : appliesTo_7153991c2939_35 true true true = false := by decide
example : appliesTo_7153991c2939_35 true false true = false := by decide
example : appliesTo_7153991c2939_35 true false false = false := by decide
example : appliesTo_7153991c2939_35 false true true = false := by decide
example : appliesTo_7153991c2939_35 false true false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《云南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea520bd8e01d1
原文节选
第三十六条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7153991c2939_36 := reached 20151001
theorem rule_7153991c2939_36 (d : Nat) (h : check_7153991c2939_36 d) (later : Nat) (le : d ≤ later) :
    check_7153991c2939_36 later := reached_later h le
example : ¬ check_7153991c2939_36 20150930 ∧ check_7153991c2939_36 20151001 := by
  unfold check_7153991c2939_36 reached
  decide

end LocalLaw.Supplement
