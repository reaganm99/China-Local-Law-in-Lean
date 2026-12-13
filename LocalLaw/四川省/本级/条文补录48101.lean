import LocalLaw.Activities
import LocalLaw.AfterApproval
import LocalLaw.BasisActions
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.NamedOffices
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.Referrals
import LocalLaw.ScopedActs

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第一条（节选）　根据《中华人民共和国人口与计划生育法》，结合四川省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_4fba21a7b4f6_1 : Rule :=
  ⟨"根据《中华人民共和国人口与计划生育法》，", .circumstance, "结合四川省实际", "制定本条例"⟩
theorem rule_4fba21a7b4f6_1 (e : Evidence) :
    review check_4fba21a7b4f6_1 e = .recorded ↔ e.scope check_4fba21a7b4f6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4fba21a7b4f6_1 e = .yes ∧ e.record check_4fba21a7b4f6_1.action = .yes ∧
      e.follows check_4fba21a7b4f6_1.basis check_4fba21a7b4f6_1.action = .yes :=
  recorded_iff check_4fba21a7b4f6_1 e
example : tests check_4fba21a7b4f6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文
第二条　本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位、群众性自治组织和公民以及户籍在本省而离开本省行政区域的公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位、群众性自治组织和公民以及户籍在本省而离开本省行政区域的公民。」
-/
def domain_4fba21a7b4f6_2 : Domain := ⟨"四川省", "", "的国家机关、社会团体、企业事业单位、群众性自治组织和公民以及户籍在本省而离开本省行政区域的公民", false⟩
def check_4fba21a7b4f6_2 := route domain_4fba21a7b4f6_2
theorem rule_4fba21a7b4f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4fba21a7b4f6_2 p c fact other = .included ↔ territory domain_4fba21a7b4f6_2 p c ∧
    fact domain_4fba21a7b4f6_2.subject = .yes ∧ (domain_4fba21a7b4f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4fba21a7b4f6_2 p c fact other
example : check_4fba21a7b4f6_2 "四川省" "" (fun _ => .yes) .no = .included := by decide
example : check_4fba21a7b4f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4fba21a7b4f6_2 "四川省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三条（节选）　地方各级人民政府应当坚持以人民为中心的发展思想，倡导积极婚育观，推动建设生育友好型社会，严格执行国家优化生育政策，健全人口发展支持和服务体系，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。
机构身份与应办事项记录
-/
def check_4fba21a7b4f6_3 : Rule :=
  ⟨"地方各级人民政府", "坚持以人民为中心的发展思想，倡导积极婚育观，推动建设生育友好型社会，严格执行国家优化生育政策，健全人口发展支持和服务体系，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展", .duty⟩
theorem rule_4fba21a7b4f6_3 (e : Evidence) :
    review check_4fba21a7b4f6_3 e = finding check_4fba21a7b4f6_3.role true ↔ e.sameCase = true ∧
    e.identity check_4fba21a7b4f6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4fba21a7b4f6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4fba21a7b4f6_3.office check_4fba21a7b4f6_3.remit = .yes :=
  seen_iff check_4fba21a7b4f6_3 e
example : tests check_4fba21a7b4f6_3 =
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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第四条（节选）　地方各级人民政府应当坚持和完善目标管理责任制，加强统筹规划、政策协调和工作落实，推动出台积极生育支持措施。
各级职责
-/
def check_4fba21a7b4f6_4 : Rule := ⟨.localLevels, "地方各级人民政府", "坚持和完善目标管理责任制，加强统筹规划、政策协调和工作落实，推动出台积极生育支持措施", false⟩
theorem rule_4fba21a7b4f6_4 (xs : List Entry) :
    review check_4fba21a7b4f6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_4 x :=
  witness _ _
example : tests check_4fba21a7b4f6_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第五条（节选）　地方各级人民政府应当按照国家有关规定安排落实人口与计划生育工作经费，确保人口与计划生育工作的需要。
各级职责
-/
def check_4fba21a7b4f6_5 : Rule := ⟨.localLevels, "地方各级人民政府", "按照国家有关规定安排落实人口与计划生育工作经费，确保人口与计划生育工作的需要", false⟩
theorem rule_4fba21a7b4f6_5 (xs : List Entry) :
    review check_4fba21a7b4f6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_5 x :=
  witness _ _
example : tests check_4fba21a7b4f6_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十六条（节选）　地方各级人民政府应当采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平。
各级职责
-/
def check_4fba21a7b4f6_16 : Rule := ⟨.localLevels, "地方各级人民政府", "采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平", false⟩
theorem rule_4fba21a7b4f6_16 (xs : List Entry) :
    review check_4fba21a7b4f6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_16 x :=
  witness _ _
example : tests check_4fba21a7b4f6_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第六条（节选）　对在人口与计划生育工作中作出显著成绩的组织和个人，按照国家有关规定给予奖励。
单类引用要求核对
-/
def check_4fba21a7b4f6_6 : Rule :=
  ⟨"对在人口与计划生育工作中作出显著成绩的组织和个人，", "按照国家有关规定", .national, none, "给予奖励"⟩
theorem rule_4fba21a7b4f6_6 (e : Evidence) :
    review check_4fba21a7b4f6_6 e = .conforms ↔ aligned check_4fba21a7b4f6_6 e :=
  aligned_iff check_4fba21a7b4f6_6 e
example : tests check_4fba21a7b4f6_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第七条（节选）　村民委员会、居民委员会应当依法做好计划生育工作，将人口与计划生育纳入自治的内容。
村居委员会职责
-/
def check_4fba21a7b4f6_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法做好计划生育工作，将人口与计划生育纳入自治的内容", false⟩
theorem rule_4fba21a7b4f6_7 (xs : List Entry) :
    review check_4fba21a7b4f6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_7 x :=
  witness _ _
example : tests check_4fba21a7b4f6_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当根据其职责和特点，支持和配合政府做好促进人口发展、家庭建设、生育支持等方面的工作。
遵照依据核对
-/
def check_4fba21a7b4f6_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .source, "根据", "其职责和特点", "支持和配合政府做好促进人口发展、家庭建设、生育支持等方面的工作"⟩
theorem rule_4fba21a7b4f6_8 (e : Evidence) :
    review check_4fba21a7b4f6_8 e = .met ↔ fulfilled check_4fba21a7b4f6_8 e :=
  met_iff check_4fba21a7b4f6_8 e
example : tests check_4fba21a7b4f6_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第九条（节选）　卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育。
组织开展活动
-/
def check_4fba21a7b4f6_9 : Rule := ⟨"卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_4fba21a7b4f6_9 (e : Evidence) :
    review check_4fba21a7b4f6_9 e = .missing ↔ gap check_4fba21a7b4f6_9 e :=
  gap_iff check_4fba21a7b4f6_9 e
example : tests check_4fba21a7b4f6_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主。
指定主体共同办理的核对
-/
def check_4fba21a7b4f6_10 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地的人民政府", "共同负责管理，以现居住地为主", .coordination⟩
theorem rule_4fba21a7b4f6_10 (e : Evidence) :
    completed check_4fba21a7b4f6_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_4fba21a7b4f6_10.scope = .yes ∧
    e.identity check_4fba21a7b4f6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4fba21a7b4f6_10.office check_4fba21a7b4f6_10.task = .yes ∧
    e.recorded check_4fba21a7b4f6_10.office check_4fba21a7b4f6_10.task = .yes ∧ routeCheck check_4fba21a7b4f6_10.route e = .yes :=
  completed_iff check_4fba21a7b4f6_10 e
example : tests check_4fba21a7b4f6_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十一条（节选）　县级以上地方人民政府卫生健康、教育、公安、民政、人力资源社会保障、医疗保障、统计等部门应当互相提供有关人口数据，实行人口信息资源共享。
县级以上职责
-/
def check_4fba21a7b4f6_11 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康、教育、公安、民政、人力资源社会保障、医疗保障、统计等部门", "互相提供有关人口数据，实行人口信息资源共享", false⟩
theorem rule_4fba21a7b4f6_11 (xs : List Entry) :
    review check_4fba21a7b4f6_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_11 x :=
  witness _ _
example : tests check_4fba21a7b4f6_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十七条（节选）　县级以上地方人民政府卫生健康主管部门应当完善婚前保健和孕前保健制度。
县级以上职责
-/
def check_4fba21a7b4f6_17 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康主管部门", "完善婚前保健和孕前保健制度", false⟩
theorem rule_4fba21a7b4f6_17 (xs : List Entry) :
    review check_4fba21a7b4f6_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_17 x :=
  witness _ _
example : tests check_4fba21a7b4f6_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十九条（节选）　县级以上地方人民政府应当加强出生缺陷综合防治工作，支持产前筛查和新生儿疾病筛查，预防和减少出生缺陷，提高出生人口素质。
县级以上职责
-/
def check_4fba21a7b4f6_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强出生缺陷综合防治工作，支持产前筛查和新生儿疾病筛查，预防和减少出生缺陷，提高出生人口素质", false⟩
theorem rule_4fba21a7b4f6_19 (xs : List Entry) :
    review check_4fba21a7b4f6_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_19 x :=
  witness _ _
example : tests check_4fba21a7b4f6_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十二条（节选）　县级以上地方人民政府应当建立健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，促进计划生育。
县级以上职责
-/
def check_4fba21a7b4f6_22 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，促进计划生育", false⟩
theorem rule_4fba21a7b4f6_22 (xs : List Entry) :
    review check_4fba21a7b4f6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_22 x :=
  witness _ _
example : tests check_4fba21a7b4f6_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十三条（节选）　县级以上地方人民政府应当落实国家财政、税收、保险、教育、住房、就业等生育支持措施，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_4fba21a7b4f6_23 : Rule := ⟨.countyUp, "县级以上地方人民政府", "落实国家财政、税收、保险、教育、住房、就业等生育支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_4fba21a7b4f6_23 (xs : List Entry) :
    review check_4fba21a7b4f6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_23 x :=
  witness _ _
example : tests check_4fba21a7b4f6_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十五条（节选）　县级以上地方人民政府应当统筹多渠道资金，建立合理的生育休假成本共担机制。
县级以上职责
-/
def check_4fba21a7b4f6_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "统筹多渠道资金，建立合理的生育休假成本共担机制", false⟩
theorem rule_4fba21a7b4f6_25 (xs : List Entry) :
    review check_4fba21a7b4f6_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_25 x :=
  witness _ _
example : tests check_4fba21a7b4f6_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十七条（节选）　县级以上地方人民政府卫生健康主管部门应当建立托育机构负责人和保育人员岗位培训制度，组织开展培训。
县级以上职责
-/
def check_4fba21a7b4f6_27 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康主管部门", "建立托育机构负责人和保育人员岗位培训制度，组织开展培训", false⟩
theorem rule_4fba21a7b4f6_27 (xs : List Entry) :
    review check_4fba21a7b4f6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_27 x :=
  witness _ _
example : tests check_4fba21a7b4f6_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十八条（节选）　县级以上地方人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_4fba21a7b4f6_28 : Rule := ⟨.countyUp, "县级以上地方人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_4fba21a7b4f6_28 (xs : List Entry) :
    review check_4fba21a7b4f6_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_28 x :=
  witness _ _
example : tests check_4fba21a7b4f6_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十九条（节选）　县级以上地方人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_4fba21a7b4f6_29 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_4fba21a7b4f6_29 (xs : List Entry) :
    review check_4fba21a7b4f6_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fba21a7b4f6_29 x :=
  witness _ _
example : tests check_4fba21a7b4f6_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十二条（节选）　提倡适龄婚育，优生优育。
单项政策用词核对
-/
def check_4fba21a7b4f6_12 : Rule :=
  ⟨"", "适龄婚育，优生优育", .promote, none⟩
theorem rule_4fba21a7b4f6_12 (e : Evidence) (t : Term) :
    review check_4fba21a7b4f6_12 e t = .stated ↔
    e.applies check_4fba21a7b4f6_12 = .yes ∧ e.matchesTopic check_4fba21a7b4f6_12 = .yes ∧
    (t = check_4fba21a7b4f6_12.main ∨ check_4fba21a7b4f6_12.paired = some t) :=
  stated_iff check_4fba21a7b4f6_12 e t
example : tests check_4fba21a7b4f6_12 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十三条（节选）　符合下列情形之一的，可以再生育子女：（一）有子女死亡的；（二）有子女按规定鉴定为残疾，医学上认为适宜再生育的。
择一事由和适用性核对
-/
def check_4fba21a7b4f6_13 : Rule :=
  ⟨"符合下列情形之一的，可以再生育子女：", .trigger, "有子女死亡的", "有子女按规定鉴定为残疾，医学上认为适宜再生育的", []⟩
theorem rule_4fba21a7b4f6_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4fba21a7b4f6_13 s xs = hit check_4fba21a7b4f6_13.mode ↔
      s = .yes ∧ xs.length = count check_4fba21a7b4f6_13 ∧ witness check_4fba21a7b4f6_13.mode ∈ xs :=
  hit_iff check_4fba21a7b4f6_13 s xs
example : tests check_4fba21a7b4f6_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十四条（节选）　民族自治地方实行计划生育的具体办法，由民族自治地方的人民代表大会根据法律、行政法规和本条例的基本原则，结合当地实际情况制定，报省人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_4fba21a7b4f6_14 : Rule := ⟨"民族自治地方实行计划生育的具体办法，由民族自治地方的人民代表大会根据法律、行政法规和本条例的基本原则，结合当地实际情况制定，", "报", "省人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_4fba21a7b4f6_14 (e : Evidence) : review check_4fba21a7b4f6_14 e = .met ↔ inOrder check_4fba21a7b4f6_14 e :=
  ordered_iff check_4fba21a7b4f6_14 e
example : tests check_4fba21a7b4f6_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十五条（节选）　前款规定所需经费，按照国家有关规定列入财政预算或者由社会保险予以保障。
按明文援引核对办理
-/
def check_4fba21a7b4f6_15 : Rule :=
  ⟨"前款规定所需经费，", "按照", "国家有关规定", "列入财政预算或者由社会保险予以保障", .direct⟩
theorem rule_4fba21a7b4f6_15 (e : Evidence) :
    review check_4fba21a7b4f6_15 e = success check_4fba21a7b4f6_15.mode ↔
    e.scope check_4fba21a7b4f6_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4fba21a7b4f6_15.authority = .yes ∧ e.version check_4fba21a7b4f6_15.authority = .yes ∧
    route check_4fba21a7b4f6_15 e = .yes ∧ e.performed check_4fba21a7b4f6_15.act = .yes ∧
    e.conformity check_4fba21a7b4f6_15.authority check_4fba21a7b4f6_15.act = .yes :=
  success_iff check_4fba21a7b4f6_15 e
example : tests check_4fba21a7b4f6_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十一条（节选）　获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。
按明文援引核对办理
-/
def check_4fba21a7b4f6_31 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，", "按照", "规定", "获得扶助", .direct⟩
theorem rule_4fba21a7b4f6_31 (e : Evidence) :
    review check_4fba21a7b4f6_31 e = success check_4fba21a7b4f6_31.mode ↔
    e.scope check_4fba21a7b4f6_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4fba21a7b4f6_31.authority = .yes ∧ e.version check_4fba21a7b4f6_31.authority = .yes ∧
    route check_4fba21a7b4f6_31 e = .yes ∧ e.performed check_4fba21a7b4f6_31.act = .yes ∧
    e.conformity check_4fba21a7b4f6_31.authority check_4fba21a7b4f6_31.act = .yes :=
  success_iff check_4fba21a7b4f6_31 e
example : tests check_4fba21a7b4f6_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第十八条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fba21a7b4f6_18 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_4fba21a7b4f6_18 (e : Evidence) :
    review check_4fba21a7b4f6_18 e = outcome check_4fba21a7b4f6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fba21a7b4f6_18.context = .yes ∧ e.party check_4fba21a7b4f6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fba21a7b4f6_18.action = .yes ∧ qualification check_4fba21a7b4f6_18 e = .yes :=
  review_iff check_4fba21a7b4f6_18 e
example : tests check_4fba21a7b4f6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4fba21a7b4f6_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_4fba21a7b4f6_20 (e : Evidence) :
    review check_4fba21a7b4f6_20 e = outcome check_4fba21a7b4f6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fba21a7b4f6_20.context = .yes ∧ e.party check_4fba21a7b4f6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fba21a7b4f6_20.action = .yes ∧ qualification check_4fba21a7b4f6_20 e = .yes :=
  review_iff check_4fba21a7b4f6_20 e
example : tests check_4fba21a7b4f6_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十一条（节选）　农村居民由基层人民政府给予适当优待。
事项与原文指定办理方
-/
def check_4fba21a7b4f6_21 : Rule :=
  ⟨"农村居民", "由基层人民政府给予适当优待", .assignment⟩
theorem rule_4fba21a7b4f6_21 (e : Evidence) :
    applyRule check_4fba21a7b4f6_21 e = result check_4fba21a7b4f6_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fba21a7b4f6_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fba21a7b4f6_21.response = .yes :=
  triggered_iff check_4fba21a7b4f6_21 e
example : tests check_4fba21a7b4f6_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第二十六条（节选）　鼓励有条件的用人单位为职工提供托育服务。
鼓励事项
-/
def check_4fba21a7b4f6_26 : Rule := ⟨.encourage, "", some "有条件的", "用人单位为职工提供托育服务"⟩
theorem rule_4fba21a7b4f6_26 (e : Evidence) (c : Claim) :
    review check_4fba21a7b4f6_26 e c = .matchesText ↔ applies check_4fba21a7b4f6_26 e c :=
  matches_iff check_4fba21a7b4f6_26 e c
example : tests check_4fba21a7b4f6_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十条（节选）　领有《独生子女父母光荣证》的夫妻及其子女、家庭享受的相关政策不变，具体办法由省人民政府制定。
制定编制主体
-/
def check_4fba21a7b4f6_30 : Rule := ⟨"领有《独生子女父母光荣证》的夫妻及其子女、家庭享受的相关政策不变，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_4fba21a7b4f6_30 (e : Evidence) :
    review check_4fba21a7b4f6_30 e = .missing ↔ gap check_4fba21a7b4f6_30 e :=
  gap_iff check_4fba21a7b4f6_30 e
example : tests check_4fba21a7b4f6_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十二条（节选）　县级以上地方人民政府建立人口与计划生育奖励专项经费。
工作措施与目标分列核对
-/
def check_4fba21a7b4f6_32 : Rule :=
  ⟨"县级以上地方人民政府", ["建立"], "人口与计划生育奖励专项经费"⟩
theorem rule_4fba21a7b4f6_32 (e : Evidence) (f : String → Fact) :
    ((review check_4fba21a7b4f6_32 e).1 = .recorded ↔
      check_4fba21a7b4f6_32.verbs ≠ [] ∧ e.scope check_4fba21a7b4f6_32.context = .yes ∧
      e.sameSubject check_4fba21a7b4f6_32.subject = .yes ∧
      ∀ v ∈ check_4fba21a7b4f6_32.verbs, e.measure v check_4fba21a7b4f6_32.subject = .yes) ∧
    review check_4fba21a7b4f6_32 {e with outcome := f} = ((review check_4fba21a7b4f6_32 e).1, f check_4fba21a7b4f6_32.subject) :=
  ⟨recorded_iff check_4fba21a7b4f6_32 e, outcome_independent check_4fba21a7b4f6_32 e f⟩
example : tests check_4fba21a7b4f6_32 =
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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十三条（节选）　地方各级人民政府对农村实行计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠；
制度和政策行动的记录与成效分核
-/
def check_4fba21a7b4f6_33 : Rule :=
  ⟨"地方各级人民政府对农村", ["实行"], "计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠"⟩
theorem rule_4fba21a7b4f6_33 (e : Evidence) (f : String → Fact) :
    ((review check_4fba21a7b4f6_33 e).1 = .recorded ↔
      check_4fba21a7b4f6_33.verbs ≠ [] ∧ e.scope check_4fba21a7b4f6_33.context = .yes ∧
      e.sameSubject check_4fba21a7b4f6_33.subject = .yes ∧
      ∀ v ∈ check_4fba21a7b4f6_33.verbs, e.measure v check_4fba21a7b4f6_33.subject = .yes) ∧
    review check_4fba21a7b4f6_33 {e with outcome := f} = ((review check_4fba21a7b4f6_33 e).1, f check_4fba21a7b4f6_33.subject) :=
  ⟨recorded_iff check_4fba21a7b4f6_33 e, outcome_independent check_4fba21a7b4f6_33 e f⟩
example : tests check_4fba21a7b4f6_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十四条（节选）　独生子女父母婚姻变化后未再生育和未收养子女的一方或者双方，凭原《独生子女父母光荣证》继续享受有关奖励和优待。
特定人享有权益或待遇的条件
-/
def check_4fba21a7b4f6_34 : Rule :=
  ⟨"独生子女父母婚姻变化后未再生育和未收养子女的一方或者双方，凭原《独生子女父母光荣证》继续", "本分句依上下文确定的适用主体", "", "有关奖励和优待", .right⟩
theorem rule_4fba21a7b4f6_34 (e : Evidence) :
    review check_4fba21a7b4f6_34 e = outcome check_4fba21a7b4f6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fba21a7b4f6_34.context = .yes ∧ e.party check_4fba21a7b4f6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fba21a7b4f6_34.action = .yes ∧ qualification check_4fba21a7b4f6_34 e = .yes :=
  review_iff check_4fba21a7b4f6_34 e
example : tests check_4fba21a7b4f6_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十五条（节选）　取得《独生子女父母光荣证》后再生育的，《独生子女父母光荣证》作废，停止享受有关的奖励和优待。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4fba21a7b4f6_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "取得《独生子女父母光荣证》后再生育的" && !excepted && true then some "《独生子女父母光荣证》作废，停止享受有关的奖励和优待" else none
theorem rule_4fba21a7b4f6_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4fba21a7b4f6_35 s c e stage).isSome = true ↔
    s = true ∧ c "取得《独生子女父母光荣证》后再生育的" = true ∧ e = false := by
  simp [check_4fba21a7b4f6_35, and_assoc, apply_ite Option.isSome]
example : check_4fba21a7b4f6_35 true (fun _ => true) false 0 = some "《独生子女父母光荣证》作废，停止享受有关的奖励和优待" := rfl
example : check_4fba21a7b4f6_35 true (fun _ => false) false 0 = none := rfl
example : check_4fba21a7b4f6_35 true (fun _ => true) true 0 = none := rfl
example : check_4fba21a7b4f6_35 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十六条（节选）　本章规定的奖励和社会保障措施，省人民政府、设区的市、自治州的人民代表大会及其常务委员会或者人民政府根据《中华人民共和国人口与计划生育法》第三十四条规定，结合当地实际，制定具体实施办法。
地方治理明确措施的记录
-/
def check_4fba21a7b4f6_36 : Rule :=
  ⟨"本章规定的奖励和社会保障措施，省人民政府、设区的市、自治州的人民代表大会及其常务委员会或者人民政府根据《中华人民共和国人口与计划生育法》第三十四条规定，结合当地实际，", ["制定"], "具体实施办法"⟩
theorem rule_4fba21a7b4f6_36 (e : Evidence) (f : String → Fact) :
    ((review check_4fba21a7b4f6_36 e).1 = .recorded ↔
      check_4fba21a7b4f6_36.verbs ≠ [] ∧ e.scope check_4fba21a7b4f6_36.context = .yes ∧
      e.sameSubject check_4fba21a7b4f6_36.subject = .yes ∧
      ∀ v ∈ check_4fba21a7b4f6_36.verbs, e.measure v check_4fba21a7b4f6_36.subject = .yes) ∧
    review check_4fba21a7b4f6_36 {e with outcome := f} = ((review check_4fba21a7b4f6_36 e).1, f check_4fba21a7b4f6_36.subject) :=
  ⟨recorded_iff check_4fba21a7b4f6_36 e, outcome_independent check_4fba21a7b4f6_36 e f⟩
example : tests check_4fba21a7b4f6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十七条（节选）　违反本条例规定，其他法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4fba21a7b4f6_37 : Rule := ⟨"违反本条例规定，", "其他法律法规", "已有处罚规定", .penalty⟩
theorem rule_4fba21a7b4f6_37 (e : Evidence) :
    review check_4fba21a7b4f6_37 e = .refer ↔ directs check_4fba21a7b4f6_37 e :=
  refer_iff check_4fba21a7b4f6_37 e
example : tests check_4fba21a7b4f6_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fba21a7b4f6_38 : Rule := ⟨"4fba21a7b4f6_38", .criminal, "构成犯罪的"⟩
theorem rule_4fba21a7b4f6_38 (x : Evidence) :
    review check_4fba21a7b4f6_38 x = .criminal ↔ supported check_4fba21a7b4f6_38 x :=
  supported_iff check_4fba21a7b4f6_38 x
example : tests check_4fba21a7b4f6_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第三十九条（节选）　职工与用人单位因对落实本条例规定假期发生争议的，依照劳动人事争议调解仲裁等有关法律、法规处理。
完整前件与适用依据分支
-/
def check_4fba21a7b4f6_39 : Rule :=
  ⟨"职工与用人单位因对落实本条例规定假期发生争议的", "依照劳动人事争议调解仲裁等有关法律、法规处理", .referral⟩
theorem rule_4fba21a7b4f6_39 (e : Evidence) :
    applyRule check_4fba21a7b4f6_39 e = result check_4fba21a7b4f6_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fba21a7b4f6_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fba21a7b4f6_39.response = .yes :=
  triggered_iff check_4fba21a7b4f6_39 e
example : tests check_4fba21a7b4f6_39 =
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

/- 《四川省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b65f9852f95
原文节选
第四十条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fba21a7b4f6_40 := reached 20021001
theorem rule_4fba21a7b4f6_40 (d : Nat) (h : check_4fba21a7b4f6_40 d) (later : Nat) (le : d ≤ later) :
    check_4fba21a7b4f6_40 later := reached_later h le
example : ¬ check_4fba21a7b4f6_40 20020930 ∧ check_4fba21a7b4f6_40 20021001 := by
  unfold check_4fba21a7b4f6_40 reached
  decide

end LocalLaw.Supplement
