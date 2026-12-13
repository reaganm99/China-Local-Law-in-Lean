import LocalLaw.ActionRows
import LocalLaw.BasisActions
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.Discretion
import LocalLaw.HandlingStages
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.OptionRoutes
import LocalLaw.PolicyMeasures
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.TerritorialBranches
import LocalLaw.TwinClauses
import Std

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第一条（节选）　根据《中华人民共和国人口与计划生育法》及有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_463fb10f1ff0_1 : Rule :=
  ⟨"根据《中华人民共和国人口与计划生育法》及有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_463fb10f1ff0_1 (e : Evidence) :
    review check_463fb10f1ff0_1 e = .recorded ↔ e.scope check_463fb10f1ff0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_463fb10f1ff0_1 e = .yes ∧ e.record check_463fb10f1ff0_1.action = .yes ∧
      e.follows check_463fb10f1ff0_1.basis check_463fb10f1ff0_1.action = .yes :=
  recorded_iff check_463fb10f1ff0_1 e
example : tests check_463fb10f1ff0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二条（节选）　本条例适用于自治区行政区域内的人口与计划生育工作。
地域与主事项核对
-/
def check_463fb10f1ff0_2 : Rule := ⟨"自治区行政区域内", "的人口与计划生育工作", none⟩
theorem rule_463fb10f1ff0_2 (e : Evidence) :
    matched (review check_463fb10f1ff0_2 e) ↔ (e check_463fb10f1ff0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_463fb10f1ff0_2).excluded = .no ∧
      ((e check_463fb10f1ff0_2).primary "的人口与计划生育工作" = .yes ∨ extensionFact check_463fb10f1ff0_2 (e check_463fb10f1ff0_2) = .yes) :=
  review_iff check_463fb10f1ff0_2 e
example : tests check_463fb10f1ff0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三条（节选）　自治区实施各民族统一的计划生育政策。
工作措施与目标分列核对
-/
def check_463fb10f1ff0_3 : Rule :=
  ⟨"自治区", ["实施"], "各民族统一的计划生育政策"⟩
theorem rule_463fb10f1ff0_3 (e : Evidence) (f : String → Fact) :
    ((review check_463fb10f1ff0_3 e).1 = .recorded ↔
      check_463fb10f1ff0_3.verbs ≠ [] ∧ e.scope check_463fb10f1ff0_3.context = .yes ∧
      e.sameSubject check_463fb10f1ff0_3.subject = .yes ∧
      ∀ v ∈ check_463fb10f1ff0_3.verbs, e.measure v check_463fb10f1ff0_3.subject = .yes) ∧
    review check_463fb10f1ff0_3 {e with outcome := f} = ((review check_463fb10f1ff0_3 e).1, f check_463fb10f1ff0_3.subject) :=
  ⟨recorded_iff check_463fb10f1ff0_3 e, outcome_independent check_463fb10f1ff0_3 e f⟩
example : tests check_463fb10f1ff0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四条（节选）　开展人口与计划生育工作，应当坚持与发展经济、帮助群众勤劳致富、建设文明幸福家庭相结合，坚持与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合。
核对同一事项的多项行动记录
-/
def check_463fb10f1ff0_4 : Rule :=
  ⟨"开展人口与计划生育工作，应当", ["坚持与发展经济、帮助群众勤劳致富、建设文明幸福家庭相结合", "坚持与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合"]⟩
theorem rule_463fb10f1ff0_4 (e : Evidence) :
    (review check_463fb10f1ff0_4 e = .supported ↔
      check_463fb10f1ff0_4.actions ≠ [] ∧ e.scope check_463fb10f1ff0_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_463fb10f1ff0_4.actions, e.action s = .yes) ∧
    (review check_463fb10f1ff0_4 e = .gap ↔
      check_463fb10f1ff0_4.actions ≠ [] ∧ e.scope check_463fb10f1ff0_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_463fb10f1ff0_4.actions, e.action s = .no) :=
  outcomes check_463fb10f1ff0_4 e
example : tests check_463fb10f1ff0_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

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

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第五条（节选）　各级人民政府应当对边远、欠发达区域开展人口与计划生育工作给予重点扶持。
各级职责
-/
def check_463fb10f1ff0_5 : Rule := ⟨.localLevels, "各级人民政府", "对边远、欠发达区域开展人口与计划生育工作给予重点扶持", false⟩
theorem rule_463fb10f1ff0_5 (xs : List Entry) :
    review check_463fb10f1ff0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_5 x :=
  witness _ _
example : tests check_463fb10f1ff0_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十二条（节选）　各级人民政府应当落实国家在财政、税收、保险、教育、住房、就业等方面的支持措施，减轻家庭生育、养育、教育负担。
各级职责
-/
def check_463fb10f1ff0_22 : Rule := ⟨.localLevels, "各级人民政府", "落实国家在财政、税收、保险、教育、住房、就业等方面的支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_463fb10f1ff0_22 (xs : List Entry) :
    review check_463fb10f1ff0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_22 x :=
  witness _ _
example : tests check_463fb10f1ff0_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十一条（节选）　各级人民政府应当建立健全计划生育生殖保健综合服务制度，普及避孕节育、优生优育、生殖健康科学知识，提供计划生育生殖健康服务，提高公民生殖健康和出生婴儿健康水平。
各级职责
-/
def check_463fb10f1ff0_31 : Rule := ⟨.localLevels, "各级人民政府", "建立健全计划生育生殖保健综合服务制度，普及避孕节育、优生优育、生殖健康科学知识，提供计划生育生殖健康服务，提高公民生殖健康和出生婴儿健康水平", false⟩
theorem rule_463fb10f1ff0_31 (xs : List Entry) :
    review check_463fb10f1ff0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_31 x :=
  witness _ _
example : tests check_463fb10f1ff0_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_463fb10f1ff0_6 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_463fb10f1ff0_6 (x : Record) :
    assess check_463fb10f1ff0_6 x = .missing ↔
      x.inScope check_463fb10f1ff0_6.office check_463fb10f1ff0_6.matter = .yes ∧
      allocation check_463fb10f1ff0_6 x = .yes ∧ x.performed check_463fb10f1ff0_6.office check_463fb10f1ff0_6.matter = .no :=
  missing_iff _ _
example : tests check_463fb10f1ff0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、计划生育协会等社会团体、企业事业单位和公民有义务协助人民政府开展人口与计划生育工作。
分句明示机构与承办事项
-/
def check_463fb10f1ff0_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、计划生育协会等社会团体、企业事业单位和公民有义务协助人民政府", "开展人口与计划生育工作", .responsible⟩
theorem rule_463fb10f1ff0_7 (e : Evidence) :
    review check_463fb10f1ff0_7 e = finding check_463fb10f1ff0_7.role true ↔ e.sameCase = true ∧
    e.identity check_463fb10f1ff0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_463fb10f1ff0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_463fb10f1ff0_7.office check_463fb10f1ff0_7.remit = .yes :=
  seen_iff check_463fb10f1ff0_7 e
example : tests check_463fb10f1ff0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第八条（节选）　各级人民政府对在人口与计划生育工作中作出显著成绩的组织和个人，按照国家和自治区的有关规定给予奖励。
两类引用要求核对
-/
def check_463fb10f1ff0_8 : Rule :=
  ⟨"各级人民政府对在人口与计划生育工作中作出显著成绩的组织和个人，", "按照国家和自治区的有关规定", .national, (some .regional), "给予奖励"⟩
theorem rule_463fb10f1ff0_8 (e : Evidence) :
    review check_463fb10f1ff0_8 e = .conforms ↔ aligned check_463fb10f1ff0_8 e :=
  aligned_iff check_463fb10f1ff0_8 e
example : tests check_463fb10f1ff0_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十三条（节选）　实行计划生育的育龄夫妻免费享受国家规定基本项目的计划生育技术服务，所需经费按照国家和自治区有关规定列入财政预算或者由社会保险予以保障。
两类引用要求核对
-/
def check_463fb10f1ff0_33 : Rule :=
  ⟨"实行计划生育的育龄夫妻免费享受国家规定基本项目的计划生育技术服务，所需经费", "按照国家和自治区有关规定", .national, (some .regional), "列入财政预算或者由社会保险予以保障"⟩
theorem rule_463fb10f1ff0_33 (e : Evidence) :
    review check_463fb10f1ff0_33 e = .conforms ↔ aligned check_463fb10f1ff0_33 e :=
  aligned_iff check_463fb10f1ff0_33 e
example : tests check_463fb10f1ff0_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十九条（节选）　计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照有关法律、行政法规的规定承担相应的法律责任。
两类引用要求核对
-/
def check_463fb10f1ff0_39 : Rule :=
  ⟨"计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "承担相应的法律责任"⟩
theorem rule_463fb10f1ff0_39 (e : Evidence) :
    review check_463fb10f1ff0_39 e = .conforms ↔ aligned check_463fb10f1ff0_39 e :=
  aligned_iff check_463fb10f1ff0_39 e
example : tests check_463fb10f1ff0_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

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

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第九条（节选）　县级以上人民政府应当将人口发展规划纳入国民经济和社会发展规划，依法编制本行政区域内的人口发展规划，制定人口与计划生育实施方案并组织实施。
县级以上职责
-/
def check_463fb10f1ff0_9 : Rule := ⟨.countyUp, "县级以上人民政府", "将人口发展规划纳入国民经济和社会发展规划，依法编制本行政区域内的人口发展规划，制定人口与计划生育实施方案并组织实施", false⟩
theorem rule_463fb10f1ff0_9 (xs : List Entry) :
    review check_463fb10f1ff0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_9 x :=
  witness _ _
example : tests check_463fb10f1ff0_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十条（节选）　县级以上人民政府卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门应当组织开展适龄婚育、优生优育等人口与计划生育宣传教育。
县级以上职责
-/
def check_463fb10f1ff0_10 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、教育、科技、文化、民政、新闻出版、广播电视等部门", "组织开展适龄婚育、优生优育等人口与计划生育宣传教育", false⟩
theorem rule_463fb10f1ff0_10 (xs : List Entry) :
    review check_463fb10f1ff0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_10 x :=
  witness _ _
example : tests check_463fb10f1ff0_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十六条（节选）　县级以上人民政府应当加强新生儿户口登记工作，建立健全政府主导，公安、统计、卫生健康等部门人口信息共享、协作配合的工作机制。
县级以上职责
-/
def check_463fb10f1ff0_16 : Rule := ⟨.countyUp, "县级以上人民政府", "加强新生儿户口登记工作，建立健全政府主导，公安、统计、卫生健康等部门人口信息共享、协作配合的工作机制", false⟩
theorem rule_463fb10f1ff0_16 (xs : List Entry) :
    review check_463fb10f1ff0_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_16 x :=
  witness _ _
example : tests check_463fb10f1ff0_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十三条（节选）　县级以上人民政府应当将婴幼儿照护服务纳入国民经济和社会发展规划，建立健全托育机构建设运营体制，完善土地、住房、财政、金融、人才等支持措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_463fb10f1ff0_23 : Rule := ⟨.countyUp, "县级以上人民政府", "将婴幼儿照护服务纳入国民经济和社会发展规划，建立健全托育机构建设运营体制，完善土地、住房、财政、金融、人才等支持措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_463fb10f1ff0_23 (xs : List Entry) :
    review check_463fb10f1ff0_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_23 x :=
  witness _ _
example : tests check_463fb10f1ff0_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十四条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_463fb10f1ff0_24 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_463fb10f1ff0_24 (xs : List Entry) :
    review check_463fb10f1ff0_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_24 x :=
  witness _ _
example : tests check_463fb10f1ff0_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十五条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_463fb10f1ff0_25 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_463fb10f1ff0_25 (xs : List Entry) :
    review check_463fb10f1ff0_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_25 x :=
  witness _ _
example : tests check_463fb10f1ff0_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十六条（节选）　县级以上人民政府有关部门应当建立健全避孕药具免费发放、市场零售供应和性保健用品销售等的监督管理制度。
县级以上职责
-/
def check_463fb10f1ff0_36 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "建立健全避孕药具免费发放、市场零售供应和性保健用品销售等的监督管理制度", false⟩
theorem rule_463fb10f1ff0_36 (xs : List Entry) :
    review check_463fb10f1ff0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463fb10f1ff0_36 x :=
  witness _ _
example : tests check_463fb10f1ff0_36 .county .province .township =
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

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十一条（节选）　任何单位和个人不得提供不真实的统计资料，不得伪造、篡改或者拒报人口与计划生育统计数据。
两项禁止
-/
def check_463fb10f1ff0_11 : Branch := ⟨.bb, "", "任何单位和个人", "提供不真实的统计资料", "伪造、篡改或者拒报人口与计划生育统计数据"⟩
theorem rule_463fb10f1ff0_11 (e) :
    evaluate check_463fb10f1ff0_11 e = .opposed ↔ Violated check_463fb10f1ff0_11 e :=
  conflict_iff _ _
example : tests check_463fb10f1ff0_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十二条（节选）　县级以上人民政府有关部门、基层组织、从事人口与计划生育工作的人员应当严格依法开展人口与计划生育工作，不得侵犯公民的合法权益，有关部门及相关工作人员依法执行公务受法律保护。
义务和禁令分句分别核对
-/
def check_463fb10f1ff0_12 : Rule :=
  ⟨⟨"县级以上人民政府有关部门、基层组织、从事人口与计划生育工作的人员", .duty, "严格依法开展人口与计划生育工作"⟩, ⟨"", .ban, "侵犯公民的合法权益，有关部门及相关工作人员依法执行公务受法律保护"⟩⟩
theorem rule_463fb10f1ff0_12 (a b : Evidence) :
    verified check_463fb10f1ff0_12.first a (review check_463fb10f1ff0_12 a b).1 ∧
    verified check_463fb10f1ff0_12.second b (review check_463fb10f1ff0_12 a b).2 :=
  verified_pair check_463fb10f1ff0_12 a b
example : tests check_463fb10f1ff0_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十三条（节选）　公民有生育的权利和依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_463fb10f1ff0_13 : Rule :=
  ⟨"公民有生育的权利和依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_463fb10f1ff0_13 (e : Evidence) (f : String → Fact) :
    ((review check_463fb10f1ff0_13 e).1 = .recorded ↔
      check_463fb10f1ff0_13.verbs ≠ [] ∧ e.scope check_463fb10f1ff0_13.context = .yes ∧
      e.sameSubject check_463fb10f1ff0_13.subject = .yes ∧
      ∀ v ∈ check_463fb10f1ff0_13.verbs, e.measure v check_463fb10f1ff0_13.subject = .yes) ∧
    review check_463fb10f1ff0_13 {e with outcome := f} = ((review check_463fb10f1ff0_13 e).1, f check_463fb10f1ff0_13.subject) :=
  ⟨recorded_iff check_463fb10f1ff0_13 e, outcome_independent check_463fb10f1ff0_13 e f⟩
example : tests check_463fb10f1ff0_13 =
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

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十四条（节选）　一对夫妻可以生育三个子女。
可选行为记录
-/
def check_463fb10f1ff0_14 : Rule :=
  ⟨"一对夫妻", "生育三个子女", .ordinary⟩
theorem rule_463fb10f1ff0_14 (e : Evidence) :
    (review check_463fb10f1ff0_14 e = success check_463fb10f1ff0_14.mode ↔
      e.scope check_463fb10f1ff0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_463fb10f1ff0_14 e = .yes ∧ e.actionRecord check_463fb10f1ff0_14.action = .yes) ∧
    (review check_463fb10f1ff0_14 e = .unused ↔
      e.scope check_463fb10f1ff0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_463fb10f1ff0_14 e, unused_iff check_463fb10f1ff0_14 e⟩
example : tests check_463fb10f1ff0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十五条（节选）　公民依法办理结婚登记后，符合规定要求生育的，向夫妻一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处办理生育服务登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_463fb10f1ff0_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民依法办理结婚登记后，符合规定要求生育的" && !excepted && true then some "向夫妻一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处办理生育服务登记" else none
theorem rule_463fb10f1ff0_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_463fb10f1ff0_15 s c e stage).isSome = true ↔
    s = true ∧ c "公民依法办理结婚登记后，符合规定要求生育的" = true ∧ e = false := by
  simp [check_463fb10f1ff0_15, and_assoc, apply_ite Option.isSome]
example : check_463fb10f1ff0_15 true (fun _ => true) false 0 = some "向夫妻一方户籍所在地或者现居住地的乡（镇）人民政府、街道办事处办理生育服务登记" := rfl
example : check_463fb10f1ff0_15 true (fun _ => false) false 0 = none := rfl
example : check_463fb10f1ff0_15 true (fun _ => true) true 0 = none := rfl
example : check_463fb10f1ff0_15 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十八条（节选）　列入社会救济对象的，优先发放社会救济金和生活困难补助费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_463fb10f1ff0_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入社会救济对象的" && !excepted && true then some "优先发放社会救济金和生活困难补助费" else none
theorem rule_463fb10f1ff0_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_463fb10f1ff0_28 s c e stage).isSome = true ↔
    s = true ∧ c "列入社会救济对象的" = true ∧ e = false := by
  simp [check_463fb10f1ff0_28, and_assoc, apply_ite Option.isSome]
example : check_463fb10f1ff0_28 true (fun _ => true) false 0 = some "优先发放社会救济金和生活困难补助费" := rfl
example : check_463fb10f1ff0_28 true (fun _ => false) false 0 = none := rfl
example : check_463fb10f1ff0_28 true (fun _ => true) true 0 = none := rfl
example : check_463fb10f1ff0_28 false (fun _ => true) false 1 = none := rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四十二条（节选）　违反本条例规定,不履行协助计划生育管理义务的,由县级以上人民政府责令改正,并给予通报批评;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_463fb10f1ff0_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定,不履行协助计划生育管理义务的" && !excepted && true then some "由县级以上人民政府责令改正,并给予通报批评" else none
theorem rule_463fb10f1ff0_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_463fb10f1ff0_42 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定,不履行协助计划生育管理义务的" = true ∧ e = false := by
  simp [check_463fb10f1ff0_42, and_assoc, apply_ite Option.isSome]
example : check_463fb10f1ff0_42 true (fun _ => true) false 0 = some "由县级以上人民政府责令改正,并给予通报批评" := rfl
example : check_463fb10f1ff0_42 true (fun _ => false) false 0 = none := rfl
example : check_463fb10f1ff0_42 true (fun _ => true) true 0 = none := rfl
example : check_463fb10f1ff0_42 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十七条（节选）　禁止歧视、虐待生育女婴的妇女和不育的妇女。
直接禁止行为
-/
def check_463fb10f1ff0_17 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_463fb10f1ff0_17 (e : Evidence) :
    review check_463fb10f1ff0_17 e = .conflict ↔ conflictFacts check_463fb10f1ff0_17 e :=
  conflict_iff check_463fb10f1ff0_17 e
example : tests check_463fb10f1ff0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只译所引地方机关名称自身的机关类别和层级。“县级以上”包括县级。
   输入层级按乡、县、地、省分别编码为 1、2、3、4，仅在地方行政层次中核对。
   “各级”以辖区内实际设置该类机关的层级为准。对部门、办公机构、人员和授权关系，
   仅核对名称中所指的政府、代表大会或常委会，不将其代入从属单位的职责。
   州、市、区的具体行政等级及辖区归属、条款对其他主体的规定和适用条件由外部核实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十八条（节选）　县级以上人民政府
政府或议事机关在地方层级中的位置
-/
def publicBody_463fb10f1ff0_18 (tier : Nat) (body : String) (inTerritory existsAtTier : Bool) : Bool :=
  decide (2 ≤ tier ∧ tier ≤ 4 ∧ body = "人民政府" ∧ inTerritory = true ∧ existsAtTier = true)
theorem rule_463fb10f1ff0_18 (n : Nat) (b : String) :
    publicBody_463fb10f1ff0_18 n b true true = true ↔ 2 ≤ n ∧ n ≤ 4 ∧ b = "人民政府" := by simp [publicBody_463fb10f1ff0_18]
example : publicBody_463fb10f1ff0_18 2 "人民政府" true true = true := by decide
example : publicBody_463fb10f1ff0_18 4 "人民政府" true true = true := by decide
example : publicBody_463fb10f1ff0_18 1 "人民政府" true true = false := by decide
example : publicBody_463fb10f1ff0_18 5 "人民政府" true true = false := by decide
example : publicBody_463fb10f1ff0_18 2 "人民代表大会" true true = false := by decide
example : publicBody_463fb10f1ff0_18 2 "人民政府" false true = false := by decide

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第十九条（节选）　自治区依法建立健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，促进计划生育。
地方行动与政策成效分开记录
-/
def check_463fb10f1ff0_19 : Rule :=
  ⟨"自治区依法", ["建立健全"], "基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，促进计划生育"⟩
theorem rule_463fb10f1ff0_19 (e : Evidence) (f : String → Fact) :
    ((review check_463fb10f1ff0_19 e).1 = .recorded ↔
      check_463fb10f1ff0_19.verbs ≠ [] ∧ e.scope check_463fb10f1ff0_19.context = .yes ∧
      e.sameSubject check_463fb10f1ff0_19.subject = .yes ∧
      ∀ v ∈ check_463fb10f1ff0_19.verbs, e.measure v check_463fb10f1ff0_19.subject = .yes) ∧
    review check_463fb10f1ff0_19 {e with outcome := f} = ((review check_463fb10f1ff0_19 e).1, f check_463fb10f1ff0_19.subject) :=
  ⟨recorded_iff check_463fb10f1ff0_19 e, outcome_independent check_463fb10f1ff0_19 e f⟩
example : tests check_463fb10f1ff0_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十一条（节选）　妇女怀孕、生育和哺乳期间，依法享受特殊劳动保护并可以获得帮助和补偿。
适用语境与选择办理
-/
def check_463fb10f1ff0_21 : Rule :=
  ⟨"妇女怀孕、生育和哺乳期间", "依法享受特殊劳动保护并", "", "获得帮助和补偿", .choice⟩
theorem rule_463fb10f1ff0_21 (e : Evidence) :
    review check_463fb10f1ff0_21 e = outcome check_463fb10f1ff0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_463fb10f1ff0_21.context = .yes ∧ e.party check_463fb10f1ff0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463fb10f1ff0_21.action = .yes ∧ qualification check_463fb10f1ff0_21 e = .yes :=
  review_iff check_463fb10f1ff0_21 e
example : tests check_463fb10f1ff0_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十六条（节选）　已领取《光荣证》又生育的，不再享受《光荣证》待遇。
完整前件与排除分支
-/
def check_463fb10f1ff0_26 : Rule :=
  ⟨"已领取《光荣证》又生育的", "不再享受《光荣证》待遇", .exclusion⟩
theorem rule_463fb10f1ff0_26 (e : Evidence) :
    applyRule check_463fb10f1ff0_26 e = result check_463fb10f1ff0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_463fb10f1ff0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_463fb10f1ff0_26.response = .yes :=
  triggered_iff check_463fb10f1ff0_26 e
example : tests check_463fb10f1ff0_26 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十七条（节选）　城镇居民获得《光荣证》的家庭，继续享受保健费等待遇，夫妻退休，由所在单位各给予加发本人工资百分之五的奖励金，或者各给予不低于三千元的一次性奖励。
明列事项的承办核对
-/
def check_463fb10f1ff0_27 : Rule :=
  ⟨"城镇居民获得《光荣证》的家庭，继续享受保健费等待遇，夫妻退休", .matter, "所在单位各给予加发本人工资百分之五的奖励金，或者各给予不低于三千元的一次性奖励"⟩
theorem rule_463fb10f1ff0_27 (e : Evidence) :
    review check_463fb10f1ff0_27 e = .recorded ↔ e.scope check_463fb10f1ff0_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_463fb10f1ff0_27 e = .yes ∧ e.office check_463fb10f1ff0_27.handling = .yes ∧
      e.action check_463fb10f1ff0_27.handling = .yes :=
  recorded_iff check_463fb10f1ff0_27 e
example : tests check_463fb10f1ff0_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第二十九条（节选）　在国家提倡一对夫妻生育一个子女和实施全面两孩政策期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
并列行为核对
-/
def check_463fb10f1ff0_29 : Rule := ⟨"在国家提倡一对夫妻生育一个子女和实施全面两孩政策期间，按照规定", "享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助", .none, "在老年人福利、养老服务等方面给予必要的优先和照顾"⟩
theorem rule_463fb10f1ff0_29 (e : Evidence) :
    review check_463fb10f1ff0_29 e = .met ↔ fulfilled check_463fb10f1ff0_29 e :=
  met_iff check_463fb10f1ff0_29 e
example : tests check_463fb10f1ff0_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十条（节选）　获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。
按明文援引核对办理
-/
def check_463fb10f1ff0_30 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，", "按照", "规定", "获得扶助", .direct⟩
theorem rule_463fb10f1ff0_30 (e : Evidence) :
    review check_463fb10f1ff0_30 e = success check_463fb10f1ff0_30.mode ↔
    e.scope check_463fb10f1ff0_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_463fb10f1ff0_30.authority = .yes ∧ e.version check_463fb10f1ff0_30.authority = .yes ∧
    route check_463fb10f1ff0_30 e = .yes ∧ e.performed check_463fb10f1ff0_30.act = .yes ∧
    e.conformity check_463fb10f1ff0_30.authority check_463fb10f1ff0_30.act = .yes :=
  success_iff check_463fb10f1ff0_30 e
example : tests check_463fb10f1ff0_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十二条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，提供避孕节育医学检查服务，提高避孕节育的安全性和有效性；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_463fb10f1ff0_32 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，提供避孕节育医学检查服务，提高避孕节育的安全性和有效性", .duty⟩
theorem rule_463fb10f1ff0_32 (e : Evidence) :
    review check_463fb10f1ff0_32 e = outcome check_463fb10f1ff0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_463fb10f1ff0_32.context = .yes ∧ e.party check_463fb10f1ff0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463fb10f1ff0_32.action = .yes ∧ qualification check_463fb10f1ff0_32 e = .yes :=
  review_iff check_463fb10f1ff0_32 e
example : tests check_463fb10f1ff0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十五条（节选）　开展计划生育技术服务应当依法取得《医疗机构执业许可证》和《母婴保健专项技术服务许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_463fb10f1ff0_35 : Rule :=
  ⟨"开展计划生育技术服务", "开展计划生育技术服务", "依法", "取得《医疗机构执业许可证》和《母婴保健专项技术服务许可证》", .duty⟩
theorem rule_463fb10f1ff0_35 (e : Evidence) :
    review check_463fb10f1ff0_35 e = outcome check_463fb10f1ff0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_463fb10f1ff0_35.context = .yes ∧ e.party check_463fb10f1ff0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463fb10f1ff0_35.action = .yes ∧ qualification check_463fb10f1ff0_35 e = .yes :=
  review_iff check_463fb10f1ff0_35 e
example : tests check_463fb10f1ff0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第三十四条（节选）　计划生育技术服务人员应当指导实行计划生育的公民知情选择安全、有效、适宜的避孕节育措施。
正向行为及其限定核对
-/
def check_463fb10f1ff0_34 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "实行计划生育的公民知情选择安全、有效、适宜的避孕节育措施"⟩
theorem rule_463fb10f1ff0_34 (e : Evidence) :
    review check_463fb10f1ff0_34 e = .fulfilled ∨ review check_463fb10f1ff0_34 e = .exercised ∨
      review check_463fb10f1ff0_34 e = .prohibited ↔ occurred check_463fb10f1ff0_34 e :=
  event_iff check_463fb10f1ff0_34 e
example : tests check_463fb10f1ff0_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文
第三十七条　托育机构违反托育服务相关标准和规范的，由县级以上人民政府卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_463fb10f1ff0_37 := inBand 500000 5000000
theorem rule_463fb10f1ff0_37 (fen : Nat) :
    check_463fb10f1ff0_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_463fb10f1ff0_37 499999, check_463fb10f1ff0_37 500000, check_463fb10f1ff0_37 5000000, check_463fb10f1ff0_37 5000001) =
    (false, true, true, false) := by decide

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文
第三十八条　有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_463fb10f1ff0_38 := inBand 1000000 3000000
theorem rule_463fb10f1ff0_38 (fen : Nat) :
    check_463fb10f1ff0_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_463fb10f1ff0_38 999999, check_463fb10f1ff0_38 1000000, check_463fb10f1ff0_38 3000000, check_463fb10f1ff0_38 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_463fb10f1ff0_40 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_463fb10f1ff0_40 (e : Evidence) :
    inspectCase check_463fb10f1ff0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_463fb10f1ff0_40.situation = .yes ∧ e.responseScope check_463fb10f1ff0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_463fb10f1ff0_40.branch e = .yes ∧
    e.record check_463fb10f1ff0_40.branch check_463fb10f1ff0_40.response = .yes :=
  documented_iff check_463fb10f1ff0_40 e
example : tests check_463fb10f1ff0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四十一条（节选）　有下列行为之一的，由县级以上人民政府卫生健康主管部门给予批评教育，并予以制止；
按条内指引核对完整前件与指定办理分支
-/
def check_463fb10f1ff0_41 : Rule :=
  ⟨"有下列行为之一的", "由县级以上人民政府卫生健康主管部门给予批评教育，并予以制止", .assignment⟩
theorem rule_463fb10f1ff0_41 (e : Evidence) :
    applyRule check_463fb10f1ff0_41 e = result check_463fb10f1ff0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_463fb10f1ff0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_463fb10f1ff0_41.response = .yes :=
  triggered_iff check_463fb10f1ff0_41 e
example : tests check_463fb10f1ff0_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四十三条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益,可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_463fb10f1ff0_43 : Rule := ⟨"公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益,", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_463fb10f1ff0_43 (e : Evidence) (c : Claim) :
    review check_463fb10f1ff0_43 e c = .supported ↔ supported check_463fb10f1ff0_43 e c :=
  supported_iff check_463fb10f1ff0_43 e c
example : tests check_463fb10f1ff0_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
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

/- 《新疆维吾尔自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605d8963269a
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_463fb10f1ff0_44 (published day : Nat) := reached published day
theorem rule_463fb10f1ff0_44 (published d later : Nat) (h : check_463fb10f1ff0_44 published d) (le : d ≤ later) :
    check_463fb10f1ff0_44 published later := reached_later h le
example : ¬ check_463fb10f1ff0_44 20240229 20240228 := by
  unfold check_463fb10f1ff0_44 reached
  decide
example : check_463fb10f1ff0_44 20240229 20240229 ∧ check_463fb10f1ff0_44 20240229 20240301 := by
  unfold check_463fb10f1ff0_44 reached
  decide

end LocalLaw.Supplement
