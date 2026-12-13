import LocalLaw.Activities
import LocalLaw.Authorizations
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.Discretion
import LocalLaw.EnumeratedTests
import LocalLaw.FirstTwoItems
import LocalLaw.ItemReviews
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.OptionRoutes
import LocalLaw.Participation
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第一条（节选）　为了促进人口长期均衡发展，实现人口与经济、社会、资源、环境协调可持续发展，推行计划生育，根据《中华人民共和国人口与计划生育法》（以下简称《人口与计划生育法》）等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_39fb13a7b2a0_1 : Rule :=
  ⟨"促进人口长期均衡发展", "实现人口与经济、社会、资源、环境协调可持续发展", ["推行计划生育"], (some "根据《中华人民共和国人口与计划生育法》（以下简称《人口与计划生育法》）等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_39fb13a7b2a0_1 (e : Evidence) :
    review check_39fb13a7b2a0_1 e = .allSupported ↔ aligned check_39fb13a7b2a0_1 e :=
  allSupported_iff check_39fb13a7b2a0_1 e
example : tests check_39fb13a7b2a0_1 =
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

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二条（节选）　在本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，居住在本省的以及户籍在本省而居住在省外的公民，应当遵守《人口与计划生育法》和本条例。
遵守执行核对
-/
def check_39fb13a7b2a0_2 : Rule := ⟨"在本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，居住在本省的以及户籍在本省而居住在省外的公民，", some "本省行政区域内", .observe, "《人口与计划生育法》和本条例",
    "《人口与计划生育法》和本条例", [], none⟩
theorem rule_39fb13a7b2a0_2 (e : Evidence) :
    review check_39fb13a7b2a0_2 e = .unmet ↔ gap check_39fb13a7b2a0_2 e :=
  gap_iff check_39fb13a7b2a0_2 e
example : tests check_39fb13a7b2a0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三条（节选）　各级人民政府应当严格执行国家优化生育政策，
办理程度核对
-/
def check_39fb13a7b2a0_3 : Rule := ⟨"各级人民政府", .quality, "严格", "执行国家优化生育政策"⟩
theorem rule_39fb13a7b2a0_3 (e : Evidence) :
    review check_39fb13a7b2a0_3 e = .met ↔ fulfilled check_39fb13a7b2a0_3 e :=
  met_iff check_39fb13a7b2a0_3 e
example : tests check_39fb13a7b2a0_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第四条（节选）　其他有关部门在各自职责范围内负责有关的人口与计划生育工作。
职责分工事项
-/
def check_39fb13a7b2a0_4 : Rule := ⟨.allocated, "其他有关部门", "负责有关的人口与计划生育工作"⟩
theorem rule_39fb13a7b2a0_4 (x : Record) :
    assess check_39fb13a7b2a0_4 x = .missing ↔
      x.inScope check_39fb13a7b2a0_4.office check_39fb13a7b2a0_4.matter = .yes ∧
      allocation check_39fb13a7b2a0_4 x = .yes ∧ x.performed check_39fb13a7b2a0_4.office check_39fb13a7b2a0_4.matter = .no :=
  missing_iff _ _
example : tests check_39fb13a7b2a0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十六条（节选）　卫生健康、公安、医疗保障、人力资源社会保障等部门在各自的职责范围内，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等联合办理。
职责分工事项
-/
def check_39fb13a7b2a0_16 : Rule := ⟨.allocated, "卫生健康、公安、医疗保障、人力资源社会保障等部门", "推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等联合办理"⟩
theorem rule_39fb13a7b2a0_16 (x : Record) :
    assess check_39fb13a7b2a0_16 x = .missing ↔
      x.inScope check_39fb13a7b2a0_16.office check_39fb13a7b2a0_16.matter = .yes ∧
      allocation check_39fb13a7b2a0_16 x = .yes ∧ x.performed check_39fb13a7b2a0_16.office check_39fb13a7b2a0_16.matter = .no :=
  missing_iff _ _
example : tests check_39fb13a7b2a0_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第五条（节选）　工会、共青团、妇联及计划生育协会等社会团体、企业事业单位和公民，应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_39fb13a7b2a0_5 : Rule := ⟨"工会、共青团、妇联及计划生育协会等社会团体、企业事业单位和公民，", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_39fb13a7b2a0_5 (e : Evidence) :
    review check_39fb13a7b2a0_5 e = .met ↔ fulfilled check_39fb13a7b2a0_5 e :=
  met_iff check_39fb13a7b2a0_5 e
example : tests check_39fb13a7b2a0_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第六条（节选）　省、市、县人民政府应当按照国家有关规定，对在人口与计划生育工作中做出显著成绩的组织和个人给予奖励。
遵照依据核对
-/
def check_39fb13a7b2a0_6 : Rule := ⟨"省、市、县人民政府", .source, "按照", "国家有关规定", "对在人口与计划生育工作中做出显著成绩的组织和个人给予奖励"⟩
theorem rule_39fb13a7b2a0_6 (e : Evidence) :
    review check_39fb13a7b2a0_6 e = .met ↔ fulfilled check_39fb13a7b2a0_6 e :=
  met_iff check_39fb13a7b2a0_6 e
example : tests check_39fb13a7b2a0_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第七条（节选）　省、市、县人民政府依据《人口与计划生育法》编制本行政区域的年度人口发展计划和中、长期人口发展规划，根据人口发展计划和规划，制定人口与计划生育实施方案并组织实施。
明示公共机构与工作事项核对
-/
def check_39fb13a7b2a0_7 : Rule :=
  ⟨"省、市、县人民政府", "依据《人口与计划生育法》编制本行政区域的年度人口发展计划和中、长期人口发展规划，根据人口发展计划和规划，制定人口与计划生育实施方案并组织实施", .responsible⟩
theorem rule_39fb13a7b2a0_7 (e : Evidence) :
    review check_39fb13a7b2a0_7 e = finding check_39fb13a7b2a0_7.role true ↔ e.sameCase = true ∧
    e.identity check_39fb13a7b2a0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39fb13a7b2a0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39fb13a7b2a0_7.office check_39fb13a7b2a0_7.remit = .yes :=
  seen_iff check_39fb13a7b2a0_7 e
example : tests check_39fb13a7b2a0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处负责本管辖区域内的人口与计划生育工作，贯彻落实人口与计划生育实施方案。
机构身份与职责记录
-/
def check_39fb13a7b2a0_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "本管辖区域内的人口与计划生育工作，贯彻落实人口与计划生育实施方案", .responsible⟩
theorem rule_39fb13a7b2a0_8 (e : Evidence) :
    review check_39fb13a7b2a0_8 e = finding check_39fb13a7b2a0_8.role true ↔ e.sameCase = true ∧
    e.identity check_39fb13a7b2a0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39fb13a7b2a0_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39fb13a7b2a0_8.office check_39fb13a7b2a0_8.remit = .yes :=
  seen_iff check_39fb13a7b2a0_8 e
example : tests check_39fb13a7b2a0_8 =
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

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第九条（节选）　各级人民政府应当根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费。
各级职责
-/
def check_39fb13a7b2a0_9 : Rule := ⟨.localLevels, "各级人民政府", "根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费", false⟩
theorem rule_39fb13a7b2a0_9 (xs : List Entry) :
    review check_39fb13a7b2a0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39fb13a7b2a0_9 x :=
  witness _ _
example : tests check_39fb13a7b2a0_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十条（节选）　流动人口计划生育工作由流动人口户籍所在地和现居住地的人民政府共同负责，以现居住地人民政府为主，户籍所在地人民政府予以配合。
指定主体共同办理的核对
-/
def check_39fb13a7b2a0_10 : Rule :=
  ⟨"流动人口计划生育工作由", "流动人口户籍所在地和现居住地的人民政府", "共同负责，以现居住地人民政府为主，户籍所在地人民政府予以配合", .coordination⟩
theorem rule_39fb13a7b2a0_10 (e : Evidence) :
    completed check_39fb13a7b2a0_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_39fb13a7b2a0_10.scope = .yes ∧
    e.identity check_39fb13a7b2a0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39fb13a7b2a0_10.office check_39fb13a7b2a0_10.task = .yes ∧
    e.recorded check_39fb13a7b2a0_10.office check_39fb13a7b2a0_10.task = .yes ∧ routeCheck check_39fb13a7b2a0_10.route e = .yes :=
  completed_iff check_39fb13a7b2a0_10 e
example : tests check_39fb13a7b2a0_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十一条（节选）　卫生健康、教育、科技、文化和旅游、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传。
组织开展活动
-/
def check_39fb13a7b2a0_11 : Rule := ⟨"卫生健康、教育、科技、文化和旅游、民政、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传"⟩
theorem rule_39fb13a7b2a0_11 (e : Evidence) :
    review check_39fb13a7b2a0_11 e = .missing ↔ gap check_39fb13a7b2a0_11 e :=
  gap_iff check_39fb13a7b2a0_11 e
example : tests check_39fb13a7b2a0_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十二条（节选）　教育主管部门应当指导学校安排必要的课时，在学生中开展人口理论教育、生理卫生教育、青春期教育或者性健康教育。
机构身份与应办事项记录
-/
def check_39fb13a7b2a0_12 : Rule :=
  ⟨"教育主管部门", "指导学校安排必要的课时，在学生中开展人口理论教育、生理卫生教育、青春期教育或者性健康教育", .duty⟩
theorem rule_39fb13a7b2a0_12 (e : Evidence) :
    review check_39fb13a7b2a0_12 e = finding check_39fb13a7b2a0_12.role true ↔ e.sameCase = true ∧
    e.identity check_39fb13a7b2a0_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39fb13a7b2a0_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39fb13a7b2a0_12.office check_39fb13a7b2a0_12.remit = .yes :=
  seen_iff check_39fb13a7b2a0_12 e
example : tests check_39fb13a7b2a0_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位和村（居）民委员会，可以根据实际情况，设立计划生育机构或者指定人员，
可选组织及规划
-/
def check_39fb13a7b2a0_13 : Rule := ⟨"国家机关、社会团体、企业事业单位和村（居）民委员会，", none, some "根据实际情况", .organization, "设立", "计划生育机构或者指定人员"⟩
theorem rule_39fb13a7b2a0_13 (e : Evidence) (c : Claim) :
    review check_39fb13a7b2a0_13 e c = .supported ↔ supported check_39fb13a7b2a0_13 e c :=
  supported_iff check_39fb13a7b2a0_13 e c
example : tests check_39fb13a7b2a0_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十四条（节选）　建立国家机关、社会团体、企业事业单位法定代表人计划生育工作责任制，并采取日常监督与定期检查相结合的方式进行考核。
地方行动与政策成效分开记录
-/
def check_39fb13a7b2a0_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "国家机关、社会团体、企业事业单位法定代表人计划生育工作责任制，并采取日常监督与定期检查相结合的方式进行考核"⟩
theorem rule_39fb13a7b2a0_14 (e : Evidence) (f : String → Fact) :
    ((review check_39fb13a7b2a0_14 e).1 = .recorded ↔
      check_39fb13a7b2a0_14.verbs ≠ [] ∧ e.scope check_39fb13a7b2a0_14.context = .yes ∧
      e.sameSubject check_39fb13a7b2a0_14.subject = .yes ∧
      ∀ v ∈ check_39fb13a7b2a0_14.verbs, e.measure v check_39fb13a7b2a0_14.subject = .yes) ∧
    review check_39fb13a7b2a0_14 {e with outcome := f} = ((review check_39fb13a7b2a0_14 e).1, f check_39fb13a7b2a0_14.subject) :=
  ⟨recorded_iff check_39fb13a7b2a0_14 e, outcome_independent check_39fb13a7b2a0_14 e f⟩
example : tests check_39fb13a7b2a0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十五条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_39fb13a7b2a0_15 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_39fb13a7b2a0_15 (e : Evidence) (t : Term) :
    review check_39fb13a7b2a0_15 e t = .stated ↔
    e.applies check_39fb13a7b2a0_15 = .yes ∧ e.matchesTopic check_39fb13a7b2a0_15 = .yes ∧
    (t = check_39fb13a7b2a0_15.main ∨ check_39fb13a7b2a0_15.paired = some t) :=
  stated_iff check_39fb13a7b2a0_15 e t
example : tests check_39fb13a7b2a0_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十七条（节选）　前款规定所需经费，按照国家有关规定列入财政预算或者由社会保险予以保障。
按明文援引核对办理
-/
def check_39fb13a7b2a0_17 : Rule :=
  ⟨"前款规定所需经费，", "按照", "国家有关规定", "列入财政预算或者由社会保险予以保障", .direct⟩
theorem rule_39fb13a7b2a0_17 (e : Evidence) :
    review check_39fb13a7b2a0_17 e = success check_39fb13a7b2a0_17.mode ↔
    e.scope check_39fb13a7b2a0_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39fb13a7b2a0_17.authority = .yes ∧ e.version check_39fb13a7b2a0_17.authority = .yes ∧
    route check_39fb13a7b2a0_17 e = .yes ∧ e.performed check_39fb13a7b2a0_17.act = .yes ∧
    e.conformity check_39fb13a7b2a0_17.authority check_39fb13a7b2a0_17.act = .yes :=
  success_iff check_39fb13a7b2a0_17 e
example : tests check_39fb13a7b2a0_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十六条（节选）　在确定城乡最低生活保障对象时，按照前款规定发放的特别扶助金、奖励扶助金不计入家庭收入。
按明文援引核对办理
-/
def check_39fb13a7b2a0_26 : Rule :=
  ⟨"在确定城乡最低生活保障对象时，", "按照", "前款规定", "发放的特别扶助金、奖励扶助金不计入家庭收入", .direct⟩
theorem rule_39fb13a7b2a0_26 (e : Evidence) :
    review check_39fb13a7b2a0_26 e = success check_39fb13a7b2a0_26.mode ↔
    e.scope check_39fb13a7b2a0_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39fb13a7b2a0_26.authority = .yes ∧ e.version check_39fb13a7b2a0_26.authority = .yes ∧
    route check_39fb13a7b2a0_26 e = .yes ∧ e.performed check_39fb13a7b2a0_26.act = .yes ∧
    e.conformity check_39fb13a7b2a0_26.authority check_39fb13a7b2a0_26.act = .yes :=
  success_iff check_39fb13a7b2a0_26 e
example : tests check_39fb13a7b2a0_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第十八条（节选）　建立、健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，实行计划生育利益导向机制，满足公民实行计划生育的基本需求，促进计划生育。
地方治理明确措施的记录
-/
def check_39fb13a7b2a0_18 : Rule :=
  ⟨"建立、健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，", ["实行"], "计划生育利益导向机制"⟩
theorem rule_39fb13a7b2a0_18 (e : Evidence) (f : String → Fact) :
    ((review check_39fb13a7b2a0_18 e).1 = .recorded ↔
      check_39fb13a7b2a0_18.verbs ≠ [] ∧ e.scope check_39fb13a7b2a0_18.context = .yes ∧
      e.sameSubject check_39fb13a7b2a0_18.subject = .yes ∧
      ∀ v ∈ check_39fb13a7b2a0_18.verbs, e.measure v check_39fb13a7b2a0_18.subject = .yes) ∧
    review check_39fb13a7b2a0_18 {e with outcome := f} = ((review check_39fb13a7b2a0_18 e).1, f check_39fb13a7b2a0_18.subject) :=
  ⟨recorded_iff check_39fb13a7b2a0_18 e, outcome_independent check_39fb13a7b2a0_18 e f⟩
example : tests check_39fb13a7b2a0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十条（节选）　施行计划生育手术的职工，享受下列休假待遇：（一）放置宫内节育器的，休假三日，七日内不安排重体力劳动，产假期间放置的，产假顺延；（二）放置皮下埋植避孕剂的，休假五日，产假期间放置的，产假顺延；（三）取出宫内节育器的，休假二日，取出皮下埋植避孕剂的，休假五日；（四）施行输卵管结扎术的，休假二十一日，产假期间结扎的，产假顺延；（五）施行输精管结扎术的，休假十日；（六）施行人工流产术的，未满四个月流产的，休假十五日；满四个月流产的，休假四十二日；（七）施行输卵管复通术的，休假二十一日，施行输精管复通术的，休假十五日。
连续编号分项核对·列举事项的分项归属
-/
def check_39fb13a7b2a0_20 : Rule :=
  ⟨"施行计划生育手术的职工，享受下列休假待遇：", .candidate, ["放置宫内节育器的，休假三日，七日内不安排重体力劳动，产假期间放置的，产假顺延", "放置皮下埋植避孕剂的，休假五日，产假期间放置的，产假顺延", "取出宫内节育器的，休假二日，取出皮下埋植避孕剂的，休假五日", "施行输卵管结扎术的，休假二十一日，产假期间结扎的，产假顺延", "施行输精管结扎术的，休假十日", "施行人工流产术的，未满四个月流产的，休假十五日；满四个月流产的，休假四十二日", "施行输卵管复通术的，休假二十一日，施行输精管复通术的，休假十五日"]⟩
theorem rule_39fb13a7b2a0_20 (e : Evidence) :
    confirmed check_39fb13a7b2a0_20 e = true ↔ e.sameCase = true ∧ e.common check_39fb13a7b2a0_20.head = .yes ∧
      (∃ s ∈ check_39fb13a7b2a0_20.items, matched check_39fb13a7b2a0_20 e s = true) ∧
      (requiresAll check_39fb13a7b2a0_20.mode = true → ∀ s ∈ check_39fb13a7b2a0_20.items, accounted check_39fb13a7b2a0_20 e s = true) :=
  confirmed_iff check_39fb13a7b2a0_20 e
set_option maxRecDepth 4096 in
example : tests check_39fb13a7b2a0_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十一条（节选）　无工作单位人员男满六十周岁、女满五十五周岁后，按照有单位人员标准发给补助费，由当地财政支付。
办理管理主体
-/
def check_39fb13a7b2a0_21 : Rule := ⟨"无工作单位人员男满六十周岁、女满五十五周岁后，按照有单位人员标准发给补助费，", "当地财政", .administer, "支付", false, false⟩
theorem rule_39fb13a7b2a0_21 (e : Evidence) :
    review check_39fb13a7b2a0_21 e = .missing ↔ gap check_39fb13a7b2a0_21 e :=
  gap_iff check_39fb13a7b2a0_21 e
example : tests check_39fb13a7b2a0_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十二条（节选）　获得《独生子女父母光荣证》的农村居民，享受下列待遇：（一）从获得《独生子女父母光荣证》之月起至子女十八周岁止，每月发给独生子女父母不低于十元奖励费或者一次性奖励二千元；（二）在子女入学、就医、入托、招工、参军等方面给予照顾；（三）优先列为家庭经济发展的重点扶持对象，在资金、技术、培训和信息服务等方面给予照顾；（四）年老或者丧失劳动能力后，由当地人民政府给予照顾。
清单权利适用
-/
def check_39fb13a7b2a0_22 : Rule := ⟨.right, "获得《独生子女父母光荣证》的农村居民，享受下列待遇：", ["从获得《独生子女父母光荣证》之月起至子女十八周岁止，每月发给独生子女父母不低于十元奖励费或者一次性奖励二千元", "在子女入学、就医、入托、招工、参军等方面给予照顾", "优先列为家庭经济发展的重点扶持对象，在资金、技术、培训和信息服务等方面给予照顾", "年老或者丧失劳动能力后，由当地人民政府给予照顾"]⟩
theorem rule_39fb13a7b2a0_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_39fb13a7b2a0_22.items[k]? = some s) (a : eligible e s) :
    review check_39fb13a7b2a0_22 e (k+1) = resolve .right (e.acted s) :=
  applicable check_39fb13a7b2a0_22 e k s h a
example : tests check_39fb13a7b2a0_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十三条（节选）　独生子女父母奖励费的支付，按照下列规定执行：（一）有工作单位的城镇居民，由夫妻双方所在单位各支付百分之五十，一方无工作单位或者亡故的，由另一方所在单位全额支付；（二）双方均无工作单位的城镇居民和农村居民，由当地财政支付。
按项核对办理规定
-/
def check_39fb13a7b2a0_23 : Rule :=
  ⟨"独生子女父母奖励费的支付，按照下列规定执行：", .standard, ["有工作单位的城镇居民，由夫妻双方所在单位各支付百分之五十，一方无工作单位或者亡故的，由另一方所在单位全额支付", "双方均无工作单位的城镇居民和农村居民，由当地财政支付"]⟩
theorem rule_39fb13a7b2a0_23 (i : Nat) (e : Evidence) :
    review check_39fb13a7b2a0_23 i e = positive check_39fb13a7b2a0_23.mode ↔
    e.scope check_39fb13a7b2a0_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39fb13a7b2a0_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39fb13a7b2a0_23 i e
example : tests check_39fb13a7b2a0_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十四条（节选）　获得《独生子女父母光荣证》的夫妻，其独生子女死亡或者意外丧失劳动能力后，不再生育或者收养子女的，享受下列待遇：（一）属于国家机关、事业单位职工的，国家机关事业单位养老保险制度改革前退休人员，按照本人基本工资的全额发放退休费；国家机关事业单位养老保险制度改革后退休人员，给予一次性补贴。已按其他规定享受全额退休费待遇或者一次性补贴的，每月增加十元；（二）属于企业职工的，退休后由其所在单位一次性发给不低于三千元补助费；
按引导语核对前两项的归属
-/
def check_39fb13a7b2a0_24 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻，其独生子女死亡或者意外丧失劳动能力后，不再生育或者收养子女的，享受下列待遇", .member, "属于国家机关、事业单位职工的，国家机关事业单位养老保险制度改革前退休人员，按照本人基本工资的全额发放退休费；国家机关事业单位养老保险制度改革后退休人员，给予一次性补贴。已按其他规定享受全额退休费待遇或者一次性补贴的，每月增加十元", "属于企业职工的，退休后由其所在单位一次性发给不低于三千元补助费"⟩
theorem rule_39fb13a7b2a0_24 (e : Evidence) (i : Position) :
    review check_39fb13a7b2a0_24 e i = .listed ↔
    e.applies check_39fb13a7b2a0_24 i (words check_39fb13a7b2a0_24 i) = .yes ∧
    e.fact check_39fb13a7b2a0_24 i (words check_39fb13a7b2a0_24 i) = .yes :=
  positive_iff check_39fb13a7b2a0_24 e i
example : tests check_39fb13a7b2a0_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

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

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十五条（节选）　法律、法规或者规章规定给予获得《独生子女父母光荣证》夫妻的奖励由其所在单位执行的，单位主要负责人应当承担落实责任。
条件义务
-/
def check_39fb13a7b2a0_25 : Clause := .duty "法律、法规或者规章规定给予获得《独生子女父母光荣证》夫妻的奖励由其所在单位执行的" "单位主要负责人" "承担落实责任"
theorem rule_39fb13a7b2a0_25 (f : Key → Fact) :
    evaluate check_39fb13a7b2a0_25 f = .opposed ↔ Opposed check_39fb13a7b2a0_25 f :=
  opposed_iff _ _
example : probes check_39fb13a7b2a0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十七条（节选）　鼓励各类社会组织、企业事业单位和基层群众自治组织开展对独生子女死亡或者伤残的计划生育家庭的社会关怀活动。
鼓励事项
-/
def check_39fb13a7b2a0_27 : Rule := ⟨.encourage, "", none, "各类社会组织、企业事业单位和基层群众自治组织开展对独生子女死亡或者伤残的计划生育家庭的社会关怀活动"⟩
theorem rule_39fb13a7b2a0_27 (e : Evidence) (c : Claim) :
    review check_39fb13a7b2a0_27 e c = .matchesText ↔ applies check_39fb13a7b2a0_27 e c :=
  matches_iff check_39fb13a7b2a0_27 e c
example : tests check_39fb13a7b2a0_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十八条（节选）　鼓励和支持有条件的幼儿园招收二至三周岁幼儿。
鼓励与支持事项
-/
def check_39fb13a7b2a0_28 : Rule := ⟨.both, "", some "有条件的", "幼儿园招收二至三周岁幼儿"⟩
theorem rule_39fb13a7b2a0_28 (e : Evidence) (c : Claim) :
    review check_39fb13a7b2a0_28 e c = .matchesText ↔ applies check_39fb13a7b2a0_28 e c :=
  matches_iff check_39fb13a7b2a0_28 e c
example : tests check_39fb13a7b2a0_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第二十九条（节选）　市、县人民政府在配租公租房时，对于符合当地住房保障条件且有未成年子女的家庭，可以根据未成年子女数量在户型选择等方面给予适当照顾。
可选行为记录
-/
def check_39fb13a7b2a0_29 : Rule :=
  ⟨"市、县人民政府在配租公租房时，对于符合当地住房保障条件且有未成年子女的家庭，", "根据未成年子女数量在户型选择等方面给予适当照顾", .ordinary⟩
theorem rule_39fb13a7b2a0_29 (e : Evidence) :
    (review check_39fb13a7b2a0_29 e = success check_39fb13a7b2a0_29.mode ↔
      e.scope check_39fb13a7b2a0_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_39fb13a7b2a0_29 e = .yes ∧ e.actionRecord check_39fb13a7b2a0_29.action = .yes) ∧
    (review check_39fb13a7b2a0_29 e = .unused ↔
      e.scope check_39fb13a7b2a0_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_39fb13a7b2a0_29 e, unused_iff check_39fb13a7b2a0_29 e⟩
example : tests check_39fb13a7b2a0_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十条（节选）　农村居民成建制转为城镇居民后，在未享受城镇居民社会保障和福利待遇前以及享受农村居民生育政策过渡期间，继续享受原农村计划生育奖励优惠政策。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_39fb13a7b2a0_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农村居民成建制转为城镇居民后，在未享受城镇居民社会保障和福利待遇前以及享受农村居民生育政策过渡期间" && !excepted && (stage == 2) then some "继续享受原农村计划生育奖励优惠政策" else none
theorem rule_39fb13a7b2a0_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_39fb13a7b2a0_30 s c e stage).isSome = true ↔
    s = true ∧ c "农村居民成建制转为城镇居民后，在未享受城镇居民社会保障和福利待遇前以及享受农村居民生育政策过渡期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_39fb13a7b2a0_30, and_assoc, apply_ite Option.isSome]
example : check_39fb13a7b2a0_30 true (fun _ => true) false 2 = some "继续享受原农村计划生育奖励优惠政策" := rfl
example : check_39fb13a7b2a0_30 true (fun _ => false) false 2 = none := rfl
example : check_39fb13a7b2a0_30 true (fun _ => true) true 2 = none := rfl
example : check_39fb13a7b2a0_30 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十一条（节选）　各地区、各单位可以根据实际情况，在本章规定以外，制定其他优惠措施。
许可条件与依据
-/
def check_39fb13a7b2a0_31 : Rule := ⟨.may, none, some "各地区、各单位", .basis "根据实际情况", "在本章规定以外，制定其他优惠措施"⟩
theorem rule_39fb13a7b2a0_31 (e : Evidence) :
    review check_39fb13a7b2a0_31 e = .allowed ↔ established check_39fb13a7b2a0_31 e :=
  established_iff check_39fb13a7b2a0_31 e
example : tests check_39fb13a7b2a0_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十二条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务。
明示主体的整句履行义务
-/
def check_39fb13a7b2a0_32 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务", .duty⟩
theorem rule_39fb13a7b2a0_32 (e : Evidence) :
    review check_39fb13a7b2a0_32 e = outcome check_39fb13a7b2a0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_39fb13a7b2a0_32.context = .yes ∧ e.party check_39fb13a7b2a0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39fb13a7b2a0_32.action = .yes ∧ qualification check_39fb13a7b2a0_32 e = .yes :=
  review_iff check_39fb13a7b2a0_32 e
example : tests check_39fb13a7b2a0_32 =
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

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十三条（节选）　省、市、县人民政府应当加强出生缺陷综合防治工作，
加强工作
-/
def check_39fb13a7b2a0_33 : Rule := ⟨"省、市、县人民政府", .strengthen, "出生缺陷综合防治工作"⟩
theorem rule_39fb13a7b2a0_33 (e : Evidence) :
    review check_39fb13a7b2a0_33 e = .missing ↔ gap check_39fb13a7b2a0_33 e :=
  gap_iff check_39fb13a7b2a0_33 e
example : tests check_39fb13a7b2a0_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十四条（节选）　禁止采用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_39fb13a7b2a0_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠", .ban⟩
theorem rule_39fb13a7b2a0_34 (e : Evidence) :
    review check_39fb13a7b2a0_34 e = outcome check_39fb13a7b2a0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_39fb13a7b2a0_34.context = .yes ∧ e.party check_39fb13a7b2a0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39fb13a7b2a0_34.action = .yes ∧ qualification check_39fb13a7b2a0_34 e = .yes :=
  review_iff check_39fb13a7b2a0_34 e
example : tests check_39fb13a7b2a0_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十五条（节选）　归国华侨、出国留学人员以及与港澳台同胞、外国公民结婚的我国公民要求生育的，由卫生健康主管部门按照国家有关规定办理。
单类引用要求核对
-/
def check_39fb13a7b2a0_35 : Rule :=
  ⟨"归国华侨、出国留学人员以及与港澳台同胞、外国公民结婚的我国公民要求生育的，由卫生健康主管部门", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_39fb13a7b2a0_35 (e : Evidence) :
    review check_39fb13a7b2a0_35 e = .conforms ↔ aligned check_39fb13a7b2a0_35 e :=
  aligned_iff check_39fb13a7b2a0_35 e
example : tests check_39fb13a7b2a0_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《辽宁省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0999fc43207d
原文节选
第三十六条（节选）　本条例自2003年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39fb13a7b2a0_36 := reached 20030401
theorem rule_39fb13a7b2a0_36 (d : Nat) (h : check_39fb13a7b2a0_36 d) (later : Nat) (le : d ≤ later) :
    check_39fb13a7b2a0_36 later := reached_later h le
example : ¬ check_39fb13a7b2a0_36 20030331 ∧ check_39fb13a7b2a0_36 20030401 := by
  unfold check_39fb13a7b2a0_36 reached
  decide

end LocalLaw.Supplement
