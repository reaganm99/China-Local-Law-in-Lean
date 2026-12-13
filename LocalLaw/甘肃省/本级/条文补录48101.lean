import LocalLaw.ActionRecords
import LocalLaw.Alternatives
import LocalLaw.ApplicationRoutes
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.DutyEvidence
import LocalLaw.EnumeratedTests
import LocalLaw.ExternalChoices
import LocalLaw.FirstTwoItems
import LocalLaw.ItemReviews
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeOptions
import LocalLaw.OfficeRemits
import LocalLaw.OptionRoutes
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98d9deb6a94c_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展", "推行计划生育", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_98d9deb6a94c_1 (e : Evidence) :
    review check_98d9deb6a94c_1 e = .allSupported ↔ aligned check_98d9deb6a94c_1 e :=
  allSupported_iff check_98d9deb6a94c_1 e
example : tests check_98d9deb6a94c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二条（节选）　本条例适用于户籍和住所在本省行政区域内的公民、法人和其他组织。
直接适用与事项核对
-/
def check_98d9deb6a94c_2 : Rule :=
  ⟨none, "户籍和住所在本省行政区域内的公民、法人和其他组织", .direct, "本条例", false⟩
theorem rule_98d9deb6a94c_2 (e : Evidence) :
    review check_98d9deb6a94c_2 e = expected check_98d9deb6a94c_2 ↔ applies check_98d9deb6a94c_2 e :=
  conclusion_iff check_98d9deb6a94c_2 e
example : tests check_98d9deb6a94c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三条（节选）　开展人口与计划生育工作，应当坚持人口与发展综合决策，坚持国家指导与群众自愿、宣传教育与利益导向、依法管理与优质服务相结合，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。
适用语境与履行义务
-/
def check_98d9deb6a94c_3 : Rule :=
  ⟨"开展人口与计划生育工作", "开展人口与计划生育工作", "", "坚持人口与发展综合决策，坚持国家指导与群众自愿、宣传教育与利益导向、依法管理与优质服务相结合，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展", .duty⟩
theorem rule_98d9deb6a94c_3 (e : Evidence) :
    review check_98d9deb6a94c_3 e = outcome check_98d9deb6a94c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_98d9deb6a94c_3.context = .yes ∧ e.party check_98d9deb6a94c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98d9deb6a94c_3.action = .yes ∧ qualification check_98d9deb6a94c_3 e = .yes :=
  review_iff check_98d9deb6a94c_3 e
example : tests check_98d9deb6a94c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四条（节选）　各级人民政府领导本行政区域内的人口与计划生育工作，实行行政首长负责制、目标管理责任制，完善考核办法，落实奖罚措施，并对在人口与计划生育工作中作出显著成绩的公民、法人和其他组织，给予表彰和奖励。
分句明示机构与承办事项
-/
def check_98d9deb6a94c_4 : Rule :=
  ⟨"各级人民政府", "领导本行政区域内的人口与计划生育工作，实行行政首长负责制、目标管理责任制，完善考核办法，落实奖罚措施，并对在人口与计划生育工作中作出显著成绩的公民、法人和其他组织，给予表彰和奖励", .responsible⟩
theorem rule_98d9deb6a94c_4 (e : Evidence) :
    review check_98d9deb6a94c_4 e = finding check_98d9deb6a94c_4.role true ↔ e.sameCase = true ∧
    e.identity check_98d9deb6a94c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98d9deb6a94c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98d9deb6a94c_4.office check_98d9deb6a94c_4.remit = .yes :=
  seen_iff check_98d9deb6a94c_4 e
example : tests check_98d9deb6a94c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、计划生育协会等社会团体以及企业事业组织和公民都有协助人民政府开展人口与计划生育工作的义务。
分句明示机构与承办事项
-/
def check_98d9deb6a94c_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、计划生育协会等社会团体以及企业事业组织和公民都有协助人民政府", "开展人口与计划生育工作的义务", .responsible⟩
theorem rule_98d9deb6a94c_6 (e : Evidence) :
    review check_98d9deb6a94c_6 e = finding check_98d9deb6a94c_6.role true ↔ e.sameCase = true ∧
    e.identity check_98d9deb6a94c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98d9deb6a94c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98d9deb6a94c_6.office check_98d9deb6a94c_6.remit = .yes :=
  seen_iff check_98d9deb6a94c_6 e
example : tests check_98d9deb6a94c_6 =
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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当在各自的职责范围内，负责做好有关的人口与计划生育工作。
县级以上职责
-/
def check_98d9deb6a94c_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自的职责范围内，负责做好有关的人口与计划生育工作", false⟩
theorem rule_98d9deb6a94c_5 (xs : List Entry) :
    review check_98d9deb6a94c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_5 x :=
  witness _ _
example : tests check_98d9deb6a94c_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十二条（节选）　县级以上人民政府应当依照国家有关规定，保障人口与计划生育工作必要经费，并将所需经费纳入财政预算。
县级以上职责
-/
def check_98d9deb6a94c_12 : Rule := ⟨.countyUp, "县级以上人民政府", "依照国家有关规定，保障人口与计划生育工作必要经费，并将所需经费纳入财政预算", false⟩
theorem rule_98d9deb6a94c_12 (xs : List Entry) :
    review check_98d9deb6a94c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_12 x :=
  witness _ _
example : tests check_98d9deb6a94c_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十条（节选）　县级以上人民政府应当完善财政、税收、保险、教育、住房、就业等各项支持措施，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_98d9deb6a94c_20 : Rule := ⟨.countyUp, "县级以上人民政府", "完善财政、税收、保险、教育、住房、就业等各项支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_98d9deb6a94c_20 (xs : List Entry) :
    review check_98d9deb6a94c_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_20 x :=
  witness _ _
example : tests check_98d9deb6a94c_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十二条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_98d9deb6a94c_22 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_98d9deb6a94c_22 (xs : List Entry) :
    review check_98d9deb6a94c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_22 x :=
  witness _ _
example : tests check_98d9deb6a94c_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十三条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_98d9deb6a94c_23 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_98d9deb6a94c_23 (xs : List Entry) :
    review check_98d9deb6a94c_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_23 x :=
  witness _ _
example : tests check_98d9deb6a94c_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十七条（节选）　县级以上人民政府有关部门应当建立健全避孕药具免费发放、市场零售供应、性保健用品等监督管理制度。
县级以上职责
-/
def check_98d9deb6a94c_37 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "建立健全避孕药具免费发放、市场零售供应、性保健用品等监督管理制度", false⟩
theorem rule_98d9deb6a94c_37 (xs : List Entry) :
    review check_98d9deb6a94c_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_37 x :=
  witness _ _
example : tests check_98d9deb6a94c_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第七条（节选）　县级以上人民政府根据人口发展规划制定的年度人口与计划生育实施方案，应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，增进生殖健康，加强母婴保健和婴幼儿照护服务，促进家庭发展的措施。
主语或事项与履行记录
-/
def check_98d9deb6a94c_7 : Rule :=
  ⟨"县级以上人民政府根据人口发展规划制定的年度人口与计划生育实施方案，", .subject, "应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，增进生殖健康，加强母婴保健和婴幼儿照护服务，促进家庭发展的措施"⟩
theorem rule_98d9deb6a94c_7 (e : Evidence) :
    review check_98d9deb6a94c_7 e = .supports ↔ e.scope check_98d9deb6a94c_7.lead = .yes ∧
      e.subject check_98d9deb6a94c_7.lead = .yes ∧ frameMatches check_98d9deb6a94c_7 e = .yes ∧ e.excepted = .no ∧
      found check_98d9deb6a94c_7 e true = true ∧ found check_98d9deb6a94c_7 e false = false :=
  support_iff check_98d9deb6a94c_7 e
example : tests check_98d9deb6a94c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十九条（节选）　农村居民中男方到有女无儿家结婚落户的和实行计划生育的贫困家庭，乡（镇）以上人民政府应当在以工代赈、帮扶项目、帮扶贷款和社会救济等方面给予优先照顾。
主语或事项与履行记录
-/
def check_98d9deb6a94c_29 : Rule :=
  ⟨"农村居民中男方到有女无儿家结婚落户的和实行计划生育的贫困家庭，乡（镇）以上人民政府", .subject, "应当在以工代赈、帮扶项目、帮扶贷款和社会救济等方面给予优先照顾"⟩
theorem rule_98d9deb6a94c_29 (e : Evidence) :
    review check_98d9deb6a94c_29 e = .supports ↔ e.scope check_98d9deb6a94c_29.lead = .yes ∧
      e.subject check_98d9deb6a94c_29.lead = .yes ∧ frameMatches check_98d9deb6a94c_29 e = .yes ∧ e.excepted = .no ∧
      found check_98d9deb6a94c_29 e true = true ∧ found check_98d9deb6a94c_29 e false = false :=
  support_iff check_98d9deb6a94c_29 e
example : tests check_98d9deb6a94c_29 =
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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第八条（节选）　各级人民政府应当建立和完善属地管理、单位负责、社区服务的城市人口与计划生育管理机制，把人口与计划生育工作纳入社区管理和服务体系，依托社区，为育龄人群提供生殖保健服务。
各级职责
-/
def check_98d9deb6a94c_8 : Rule := ⟨.localLevels, "各级人民政府", "建立和完善属地管理、单位负责、社区服务的城市人口与计划生育管理机制，把人口与计划生育工作纳入社区管理和服务体系，依托社区，为育龄人群提供生殖保健服务", false⟩
theorem rule_98d9deb6a94c_8 (xs : List Entry) :
    review check_98d9deb6a94c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_8 x :=
  witness _ _
example : tests check_98d9deb6a94c_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十一条（节选）　各级人民政府应当采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平。
各级职责
-/
def check_98d9deb6a94c_31 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，保障公民享有计划生育服务，提高公民的生殖健康水平", false⟩
theorem rule_98d9deb6a94c_31 (xs : List Entry) :
    review check_98d9deb6a94c_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_31 x :=
  witness _ _
example : tests check_98d9deb6a94c_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十二条（节选）　各级人民政府应当建立婚前保健、孕产期保健制度，组织开展出生缺陷干预、生殖道感染干预等工作，防止或者减少出生缺陷，提高妇女和出生婴儿的健康水平。
各级职责
-/
def check_98d9deb6a94c_32 : Rule := ⟨.localLevels, "各级人民政府", "建立婚前保健、孕产期保健制度，组织开展出生缺陷干预、生殖道感染干预等工作，防止或者减少出生缺陷，提高妇女和出生婴儿的健康水平", false⟩
theorem rule_98d9deb6a94c_32 (xs : List Entry) :
    review check_98d9deb6a94c_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_32 x :=
  witness _ _
example : tests check_98d9deb6a94c_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第九条（节选）　县级以上人民政府卫生健康主管部门负责年度人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_98d9deb6a94c_9 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "年度人口与计划生育实施方案的日常工作"⟩
theorem rule_98d9deb6a94c_9 (x : Record) :
    assess check_98d9deb6a94c_9 x = .missing ↔
      x.inScope check_98d9deb6a94c_9.office check_98d9deb6a94c_9.matter = .yes ∧
      allocation check_98d9deb6a94c_9 x = .yes ∧ x.performed check_98d9deb6a94c_9.office check_98d9deb6a94c_9.matter = .no :=
  missing_iff _ _
example : tests check_98d9deb6a94c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十条（节选）　村民委员会、居民委员会应当依照法律、法规和国家有关人口与计划生育的规定，协助乡(镇)人民政府、街道办事处落实人口与计划生育实施方案，并通过制定村规民约等方式，引导群众进行自我管理、自我教育、自我服务。
村居委员会职责
-/
def check_98d9deb6a94c_10 : Rule := ⟨.committees, "村民委员会、居民委员会", "依照法律、法规和国家有关人口与计划生育的规定，协助乡(镇)人民政府、街道办事处落实人口与计划生育实施方案，并通过制定村规民约等方式，引导群众进行自我管理、自我教育、自我服务", false⟩
theorem rule_98d9deb6a94c_10 (xs : List Entry) :
    review check_98d9deb6a94c_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98d9deb6a94c_10 x :=
  witness _ _
example : tests check_98d9deb6a94c_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十一条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主，纳入现居住地日常管理。
指定主体共同办理的核对
-/
def check_98d9deb6a94c_11 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地的人民政府", "共同负责管理，以现居住地为主，纳入现居住地日常管理", .coordination⟩
theorem rule_98d9deb6a94c_11 (e : Evidence) :
    completed check_98d9deb6a94c_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_98d9deb6a94c_11.scope = .yes ∧
    e.identity check_98d9deb6a94c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98d9deb6a94c_11.office check_98d9deb6a94c_11.task = .yes ∧
    e.recorded check_98d9deb6a94c_11.office check_98d9deb6a94c_11.task = .yes ∧ routeCheck check_98d9deb6a94c_11.route e = .yes :=
  completed_iff check_98d9deb6a94c_11 e
example : tests check_98d9deb6a94c_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十三条（节选）　人口与计划生育统计应当执行国家有关统计法律、法规的规定，
同一记录办理事项核对
-/
def check_98d9deb6a94c_13 : Rule :=
  ⟨"人口与计划生育统计应当", false, .actExecute, "国家有关统计法律、法规的规定"⟩
theorem rule_98d9deb6a94c_13 (e : Evidence) :
    review check_98d9deb6a94c_13 e = .matched ↔ backed check_98d9deb6a94c_13 e :=
  matched_iff check_98d9deb6a94c_13 e
example : tests check_98d9deb6a94c_13 =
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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十四条（节选）　公民享有依法生育的权利，
明文权利的行使记录
-/
def check_98d9deb6a94c_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "依法生育", .right⟩
theorem rule_98d9deb6a94c_14 (e : Evidence) :
    review check_98d9deb6a94c_14 e = outcome check_98d9deb6a94c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_98d9deb6a94c_14.context = .yes ∧ e.party check_98d9deb6a94c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98d9deb6a94c_14.action = .yes ∧ qualification check_98d9deb6a94c_14 e = .yes :=
  review_iff check_98d9deb6a94c_14 e
example : tests check_98d9deb6a94c_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十五条（节选）　一对夫妻可以生育三个子女。
可选行为记录
-/
def check_98d9deb6a94c_15 : Rule :=
  ⟨"一对夫妻", "生育三个子女", .ordinary⟩
theorem rule_98d9deb6a94c_15 (e : Evidence) :
    (review check_98d9deb6a94c_15 e = success check_98d9deb6a94c_15.mode ↔
      e.scope check_98d9deb6a94c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98d9deb6a94c_15 e = .yes ∧ e.actionRecord check_98d9deb6a94c_15.action = .yes) ∧
    (review check_98d9deb6a94c_15 e = .unused ↔
      e.scope check_98d9deb6a94c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98d9deb6a94c_15 e, unused_iff check_98d9deb6a94c_15 e⟩
example : tests check_98d9deb6a94c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十六条（节选）　卫生健康主管部门按照国家有关规定实行生育登记服务制度，做好相关服务工作。
单类引用要求核对
-/
def check_98d9deb6a94c_16 : Rule :=
  ⟨"卫生健康主管部门", "按照国家有关规定", .national, none, "实行生育登记服务制度，做好相关服务工作"⟩
theorem rule_98d9deb6a94c_16 (e : Evidence) :
    review check_98d9deb6a94c_16 e = .conforms ↔ aligned check_98d9deb6a94c_16 e :=
  aligned_iff check_98d9deb6a94c_16 e
example : tests check_98d9deb6a94c_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十九条（节选）　妇女怀孕、生育和哺乳期间，按照国家有关规定享受特殊劳动保护并可以获得帮助和补偿。
单类引用要求核对
-/
def check_98d9deb6a94c_19 : Rule :=
  ⟨"妇女怀孕、生育和哺乳期间，", "按照国家有关规定", .national, none, "享受特殊劳动保护并可以获得帮助和补偿"⟩
theorem rule_98d9deb6a94c_19 (e : Evidence) :
    review check_98d9deb6a94c_19 e = .conforms ↔ aligned check_98d9deb6a94c_19 e :=
  aligned_iff check_98d9deb6a94c_19 e
example : tests check_98d9deb6a94c_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十五条（节选）　实行计划生育的育龄夫妻免费享受国家规定的计划生育基本项目的技术服务，所需经费按照国家规定列入财政预算或者由社会保险予以保障。
单类引用要求核对
-/
def check_98d9deb6a94c_35 : Rule :=
  ⟨"实行计划生育的育龄夫妻免费享受国家规定的计划生育基本项目的技术服务，所需经费", "按照国家规定", .national, none, "列入财政预算或者由社会保险予以保障"⟩
theorem rule_98d9deb6a94c_35 (e : Evidence) :
    review check_98d9deb6a94c_35 e = .conforms ↔ aligned check_98d9deb6a94c_35 e :=
  aligned_iff check_98d9deb6a94c_35 e
example : tests check_98d9deb6a94c_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十四条（节选）　夫妻双方或者一方系香港、澳门特别行政区居民、台湾同胞或者华侨到我省定居的，或者系出国留学人员的，其生育问题依照国家有关规定执行。
单类引用要求核对
-/
def check_98d9deb6a94c_44 : Rule :=
  ⟨"夫妻双方或者一方系香港、澳门特别行政区居民、台湾同胞或者华侨到我省定居的，或者系出国留学人员的，其生育问题", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_98d9deb6a94c_44 (e : Evidence) :
    review check_98d9deb6a94c_44 e = .conforms ↔ aligned check_98d9deb6a94c_44 e :=
  aligned_iff check_98d9deb6a94c_44 e
example : tests check_98d9deb6a94c_44 =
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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第十七条（节选）　禁止歧视、虐待生育女婴的妇女和不育妇女；
直接禁止行为
-/
def check_98d9deb6a94c_17 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育妇女"⟩
theorem rule_98d9deb6a94c_17 (e : Evidence) :
    review check_98d9deb6a94c_17 e = .conflict ↔ conflictFacts check_98d9deb6a94c_17 e :=
  conflict_iff check_98d9deb6a94c_17 e
example : tests check_98d9deb6a94c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十一条（节选）　托育机构的设置和服务应当符合托育服务相关标准和规范。
符合要求核对
-/
def check_98d9deb6a94c_21 : Rule := ⟨"托育机构的设置和服务", none, .matchRule, "托育服务相关标准和规范",
    "托育服务相关标准和规范", [], none⟩
theorem rule_98d9deb6a94c_21 (e : Evidence) :
    review check_98d9deb6a94c_21 e = .unmet ↔ gap check_98d9deb6a94c_21 e :=
  gap_iff check_98d9deb6a94c_21 e
example : tests check_98d9deb6a94c_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十四条（节选）　在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
并列行为核对
-/
def check_98d9deb6a94c_24 : Rule := ⟨"在国家提倡一对夫妻生育一个子女期间，按照规定", "享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助", .none, "在老年人福利、养老服务等方面给予必要的优先和照顾"⟩
theorem rule_98d9deb6a94c_24 (e : Evidence) :
    review check_98d9deb6a94c_24 e = .met ↔ fulfilled check_98d9deb6a94c_24 e :=
  met_iff check_98d9deb6a94c_24 e
example : tests check_98d9deb6a94c_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十五条（节选）　在全面两孩政策实施前，自愿终身只生育一个子女，并领取了《独生子女父母光荣证》的夫妻，享受下列奖励和优待：（一）自领证之月起至独生子女十六周岁止，每月给予不低于十元的独生子女父母奖励费；（二）独生子女父母属国家机关、事业单位工作人员或者企业职工的，退休时由各自所在单位给予不低于一千元的一次性奖励；（三）安排就业、组织劳务输出时，应当在同等条件下优先安排；（四）其独生子女优先入托、入园、入学、就医，有条件的单位可以免费；（五）对贫困的独生子女父母，优先发放或者适量增加社会救助金和生活困难补助费；（六）其独生子女发生意外伤残、死亡的，按照规定获得特别扶助，符合条件的可享受相应的社会救助和福利。
连续编号分项核对·列举事项的分项归属
-/
def check_98d9deb6a94c_25 : Rule :=
  ⟨"在全面两孩政策实施前，自愿终身只生育一个子女，并领取了《独生子女父母光荣证》的夫妻，享受下列奖励和优待：", .candidate, ["自领证之月起至独生子女十六周岁止，每月给予不低于十元的独生子女父母奖励费", "独生子女父母属国家机关、事业单位工作人员或者企业职工的，退休时由各自所在单位给予不低于一千元的一次性奖励", "安排就业、组织劳务输出时，应当在同等条件下优先安排", "其独生子女优先入托、入园、入学、就医，有条件的单位可以免费", "对贫困的独生子女父母，优先发放或者适量增加社会救助金和生活困难补助费", "其独生子女发生意外伤残、死亡的，按照规定获得特别扶助，符合条件的可享受相应的社会救助和福利"]⟩
theorem rule_98d9deb6a94c_25 (e : Evidence) :
    confirmed check_98d9deb6a94c_25 e = true ↔ e.sameCase = true ∧ e.common check_98d9deb6a94c_25.head = .yes ∧
      (∃ s ∈ check_98d9deb6a94c_25.items, matched check_98d9deb6a94c_25 e s = true) ∧
      (requiresAll check_98d9deb6a94c_25.mode = true → ∀ s ∈ check_98d9deb6a94c_25.items, accounted check_98d9deb6a94c_25 e s = true) :=
  confirmed_iff check_98d9deb6a94c_25 e
set_option maxRecDepth 4096 in
example : tests check_98d9deb6a94c_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十六条（节选）　已经获得《独生子女父母光荣证》的农村居民家庭，除享受本条例第二十五条的规定之外，还应当享受下列优待与奖励：（一）申请使用宅基地，在符合规定条件下应当给予优先审批；（二）优先安排夫妻双方或者其独生子女在乡（镇）公益岗位中就业；（三）对贫困家庭，优先发放帮扶贷款，落实帮扶资金，安排帮扶项目和技术培训。
按项核对办理要求
-/
def check_98d9deb6a94c_26 : Rule :=
  ⟨"已经获得《独生子女父母光荣证》的农村居民家庭，除享受本条例第二十五条的规定之外，还应当享受下列优待与奖励：", .duty, ["申请使用宅基地，在符合规定条件下应当给予优先审批", "优先安排夫妻双方或者其独生子女在乡（镇）公益岗位中就业", "对贫困家庭，优先发放帮扶贷款，落实帮扶资金，安排帮扶项目和技术培训"]⟩
theorem rule_98d9deb6a94c_26 (i : Nat) (e : Evidence) :
    review check_98d9deb6a94c_26 i e = positive check_98d9deb6a94c_26.mode ↔
    e.scope check_98d9deb6a94c_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98d9deb6a94c_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98d9deb6a94c_26 i e
example : tests check_98d9deb6a94c_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十七条（节选）　育龄夫妻系农村居民，在全面两孩政策实施前，只生育一个女孩，不再生育的，并已经获得《独生子女父母光荣证》的，由县级人民政府给予不低于一千元的一次性奖励。
按条内指引核对完整前件与指定办理分支
-/
def check_98d9deb6a94c_27 : Rule :=
  ⟨"育龄夫妻系农村居民，在全面两孩政策实施前，只生育一个女孩，不再生育的，并已经获得《独生子女父母光荣证》的", "由县级人民政府给予不低于一千元的一次性奖励", .assignment⟩
theorem rule_98d9deb6a94c_27 (e : Evidence) :
    applyRule check_98d9deb6a94c_27 e = result check_98d9deb6a94c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98d9deb6a94c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98d9deb6a94c_27.response = .yes :=
  triggered_iff check_98d9deb6a94c_27 e
example : tests check_98d9deb6a94c_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第二十八条（节选）　夫妻双方均系城镇无业居民或者农村居民的，由其住所地的街道办事处或者乡（镇）人民政府发放，
机关承办候选逐项核对
-/
def check_98d9deb6a94c_28 : Rule :=
  ⟨"夫妻双方均系城镇无业居民或者农村居民的，", "其住所地的街道办事处", "乡（镇）人民政府", "发放"⟩
theorem rule_98d9deb6a94c_28 (e : Evidence) :
    review check_98d9deb6a94c_28 e = .found ↔ (e check_98d9deb6a94c_28).applicable = .yes ∧
      (documented check_98d9deb6a94c_28 e check_98d9deb6a94c_28.first ∨ documented check_98d9deb6a94c_28 e check_98d9deb6a94c_28.second) :=
  found_iff check_98d9deb6a94c_28 e
example : tests check_98d9deb6a94c_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十条（节选）　已经享受本条例第二十五条、第二十六条规定的家庭和夫妻，再生育或者收养子女的，停止享受相关奖励和优待，已经享受的不再退回。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_98d9deb6a94c_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已经享受本条例第二十五条、第二十六条规定的家庭和夫妻，再生育或者收养子女的" && !excepted && true then some "停止享受相关奖励和优待，已经享受的不再退回" else none
theorem rule_98d9deb6a94c_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_98d9deb6a94c_30 s c e stage).isSome = true ↔
    s = true ∧ c "已经享受本条例第二十五条、第二十六条规定的家庭和夫妻，再生育或者收养子女的" = true ∧ e = false := by
  simp [check_98d9deb6a94c_30, and_assoc, apply_ite Option.isSome]
example : check_98d9deb6a94c_30 true (fun _ => true) false 0 = some "停止享受相关奖励和优待，已经享受的不再退回" := rfl
example : check_98d9deb6a94c_30 true (fun _ => false) false 0 = none := rfl
example : check_98d9deb6a94c_30 true (fun _ => true) true 0 = none := rfl
example : check_98d9deb6a94c_30 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十三条（节选）　各级医疗卫生机构应当依法履行职责，
行动合法性核对
-/
def check_98d9deb6a94c_33 : Rule := ⟨"各级医疗卫生机构", .lawful, "依法", "履行职责"⟩
theorem rule_98d9deb6a94c_33 (e : Evidence) :
    review check_98d9deb6a94c_33 e = .met ↔ fulfilled check_98d9deb6a94c_33 e :=
  met_iff check_98d9deb6a94c_33 e
example : tests check_98d9deb6a94c_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十四条（节选）　计划生育技术服务人员应当指导实行计划生育的公民选择安全、有效、适宜的避孕节育措施。
应为事项正反记录核对
-/
def check_98d9deb6a94c_34 : Rule :=
  ⟨"计划生育技术服务人员", .duty, "指导实行计划生育的公民选择安全、有效、适宜的避孕节育措施"⟩
theorem rule_98d9deb6a94c_34 (e : Evidence) :
    (review check_98d9deb6a94c_34 e = present check_98d9deb6a94c_34.mode ↔ eligible check_98d9deb6a94c_34 e ∧
      e.confirms check_98d9deb6a94c_34.conduct = .yes ∧ e.refutes check_98d9deb6a94c_34.conduct = .no) ∧
    (review check_98d9deb6a94c_34 e = absent check_98d9deb6a94c_34.mode ↔ eligible check_98d9deb6a94c_34 e ∧
      e.confirms check_98d9deb6a94c_34.conduct = .no ∧ e.refutes check_98d9deb6a94c_34.conduct = .yes) ∧
    (review check_98d9deb6a94c_34 e = .conflict ↔ eligible check_98d9deb6a94c_34 e ∧
      e.confirms check_98d9deb6a94c_34.conduct = .yes ∧ e.refutes check_98d9deb6a94c_34.conduct = .yes) :=
  outcomes check_98d9deb6a94c_34 e
example : tests check_98d9deb6a94c_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文
第三十六条　任何机构和个人不得有下列行为：
（一）非法为他人施行计划生育手术；
（二）使用超声诊断仪、染色体检测以及其他科学技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠。
禁止行为 · 「任何机构和个人不得有下列行为：」
-/
def check_98d9deb6a94c_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_98d9deb6a94c_36 (x1 x2 : Bool) :
    check_98d9deb6a94c_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_98d9deb6a94c_36]
example : (check_98d9deb6a94c_36 false false, check_98d9deb6a94c_36 false true, check_98d9deb6a94c_36 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文
第三十八条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_98d9deb6a94c_38 := inBand 500000 5000000
theorem rule_98d9deb6a94c_38 (fen : Nat) :
    check_98d9deb6a94c_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_98d9deb6a94c_38 499999, check_98d9deb6a94c_38 500000, check_98d9deb6a94c_38 5000000, check_98d9deb6a94c_38 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文
第四十条　违反本条例第三十六条规定的，由县级以上人民政府卫生健康主管部门责令其改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_98d9deb6a94c_40 := inBand 1000000 3000000
theorem rule_98d9deb6a94c_40 (fen : Nat) :
    check_98d9deb6a94c_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_98d9deb6a94c_40 999999, check_98d9deb6a94c_40 1000000, check_98d9deb6a94c_40 3000000, check_98d9deb6a94c_40 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第三十九条（节选）　违反本条例规定，不履行下列协助人口和计划生育管理义务的，由当地人民政府给予通报批评，责令其改正；拒不改正的，可以对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未开展人口与计划生育宣传教育的；（二）未配合卫生健康主管部门或者技术服务机构向实行计划生育的公民提供计划生育技术、生殖保健和咨询指导等服务的；
按引导语核对前两项的归属
-/
def check_98d9deb6a94c_39 : Rule :=
  ⟨"违反本条例规定，不履行下列协助人口和计划生育管理义务的，由当地人民政府给予通报批评，责令其改正；拒不改正的，可以对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未开展人口与计划生育宣传教育的", "未配合卫生健康主管部门或者技术服务机构向实行计划生育的公民提供计划生育技术、生殖保健和咨询指导等服务的"⟩
theorem rule_98d9deb6a94c_39 (e : Evidence) (i : Position) :
    review check_98d9deb6a94c_39 e i = .listed ↔
    e.applies check_98d9deb6a94c_39 i (words check_98d9deb6a94c_39 i) = .yes ∧
    e.fact check_98d9deb6a94c_39 i (words check_98d9deb6a94c_39 i) = .yes :=
  positive_iff check_98d9deb6a94c_39 e i
example : tests check_98d9deb6a94c_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十一条（节选）　国家机关工作人员在人口与计划生育工作中，有下列行为之一，尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的；（二）截留、挪用、贪污、私分计划生育经费的；（三）索取、收受贿赂的；（四）滥用职权、玩忽职守、徇私舞弊的；（五）侵犯公民人身权、财产权和其他合法权益的。
列举行为择一核对
-/
def check_98d9deb6a94c_41 : Rule := ⟨"国家机关工作人员在人口与计划生育工作中，有", "下列行为之一，尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任",
    "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的", "截留、挪用、贪污、私分计划生育经费的", ["索取、收受贿赂的", "滥用职权、玩忽职守、徇私舞弊的", "侵犯公民人身权、财产权和其他合法权益的"], none⟩
theorem rule_98d9deb6a94c_41 (e : Evidence) :
    review check_98d9deb6a94c_41 e = .triggered ↔ hit check_98d9deb6a94c_41 e :=
  hit_iff check_98d9deb6a94c_41 e
example : tests check_98d9deb6a94c_41 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98d9deb6a94c_42 : Rule := ⟨"98d9deb6a94c_42", .criminal, "构成犯罪的"⟩
theorem rule_98d9deb6a94c_42 (x : Evidence) :
    review check_98d9deb6a94c_42 x = .criminal ↔ supported check_98d9deb6a94c_42 x :=
  supported_iff check_98d9deb6a94c_42 x
example : tests check_98d9deb6a94c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十三条（节选）　法律、行政法规对人口与计划生育违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_98d9deb6a94c_43 : Rule :=
  ⟨"", "法律、行政法规对人口与计划生育违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_98d9deb6a94c_43 (e : Evidence) :
    review check_98d9deb6a94c_43 e = branch check_98d9deb6a94c_43 ↔ matched check_98d9deb6a94c_43 e :=
  branch_iff check_98d9deb6a94c_43 e
example : tests check_98d9deb6a94c_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十五条（节选）　本条例规定的病残儿医学鉴定费用（含鉴定费和相关检查费），由申请鉴定的个人负担。
事项与原文指定办理方
-/
def check_98d9deb6a94c_45 : Rule :=
  ⟨"本条例规定的病残儿医学鉴定费用（含鉴定费和相关检查费），", "由申请鉴定的个人负担", .assignment⟩
theorem rule_98d9deb6a94c_45 (e : Evidence) :
    applyRule check_98d9deb6a94c_45 e = result check_98d9deb6a94c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98d9deb6a94c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98d9deb6a94c_45.response = .yes :=
  triggered_iff check_98d9deb6a94c_45 e
example : tests check_98d9deb6a94c_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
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

/- 《甘肃省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f427d72280a9d
原文节选
第四十六条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98d9deb6a94c_46 (promulgated day : Nat) := reached promulgated day
theorem rule_98d9deb6a94c_46 (promulgated d later : Nat) (h : check_98d9deb6a94c_46 promulgated d) (le : d ≤ later) :
    check_98d9deb6a94c_46 promulgated later := reached_later h le
example : ¬ check_98d9deb6a94c_46 20240229 20240228 := by
  unfold check_98d9deb6a94c_46 reached
  decide
example : check_98d9deb6a94c_46 20240229 20240229 ∧ check_98d9deb6a94c_46 20240229 20240301 := by
  unfold check_98d9deb6a94c_46 reached
  decide

end LocalLaw.Supplement
