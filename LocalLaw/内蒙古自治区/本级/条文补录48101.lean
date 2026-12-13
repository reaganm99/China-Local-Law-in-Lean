import LocalLaw.ActionBasis
import LocalLaw.Activities
import LocalLaw.AssignedOffices
import LocalLaw.Authorizations
import LocalLaw.BasisActions
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.CitedRequirements
import LocalLaw.Communications
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.Directions
import LocalLaw.DutyEvidence
import LocalLaw.FallbackRoutes
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.LocalRegimes
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeOptions
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.SeparateClauses
import LocalLaw.StatedProcedure
import Std

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第一条（节选）　根据《中华人民共和国民族区域自治法》和《中华人民共和国人口与计划生育法》，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_52e2a8235acf_1 : Rule :=
  ⟨"根据《中华人民共和国民族区域自治法》和《中华人民共和国人口与计划生育法》，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_52e2a8235acf_1 (e : Evidence) :
    review check_52e2a8235acf_1 e = .recorded ↔ e.scope check_52e2a8235acf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_52e2a8235acf_1 e = .yes ∧ e.record check_52e2a8235acf_1.action = .yes ∧
      e.follows check_52e2a8235acf_1.basis check_52e2a8235acf_1.action = .yes :=
  recorded_iff check_52e2a8235acf_1 e
example : tests check_52e2a8235acf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二条（节选）　户籍或者居住在自治区行政区域内的公民以及自治区行政区域内的机关、社会团体和企业事业组织应当遵守本条例。
遵守执行核对
-/
def check_52e2a8235acf_2 : Rule := ⟨"户籍或者居住在自治区行政区域内的公民以及自治区行政区域内的机关、社会团体和企业事业组织", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_52e2a8235acf_2 (e : Evidence) :
    review check_52e2a8235acf_2 e = .unmet ↔ gap check_52e2a8235acf_2 e :=
  gap_iff check_52e2a8235acf_2 e
example : tests check_52e2a8235acf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三条（节选）　实行计划生育是国家的基本国策。
地方行动与政策成效分开记录
-/
def check_52e2a8235acf_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是国家的基本国策"⟩
theorem rule_52e2a8235acf_3 (e : Evidence) (f : String → Fact) :
    ((review check_52e2a8235acf_3 e).1 = .recorded ↔
      check_52e2a8235acf_3.verbs ≠ [] ∧ e.scope check_52e2a8235acf_3.context = .yes ∧
      e.sameSubject check_52e2a8235acf_3.subject = .yes ∧
      ∀ v ∈ check_52e2a8235acf_3.verbs, e.measure v check_52e2a8235acf_3.subject = .yes) ∧
    review check_52e2a8235acf_3 {e with outcome := f} = ((review check_52e2a8235acf_3 e).1, f check_52e2a8235acf_3.subject) :=
  ⟨recorded_iff check_52e2a8235acf_3 e, outcome_independent check_52e2a8235acf_3 e f⟩
example : tests check_52e2a8235acf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第四条（节选）　开展人口与计划生育工作，应当与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合。
结合关系核对
-/
def check_52e2a8235acf_4 : Rule := ⟨"开展人口与计划生育工作，", .relation, "与", "增加妇女受教育和就业机会、增进妇女健康、提高妇女地位", "相结合"⟩
theorem rule_52e2a8235acf_4 (e : Evidence) :
    review check_52e2a8235acf_4 e = .met ↔ fulfilled check_52e2a8235acf_4 e :=
  met_iff check_52e2a8235acf_4 e
example : tests check_52e2a8235acf_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第五条（节选）　旗县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_52e2a8235acf_5 : Rule := ⟨.direct, "旗县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_52e2a8235acf_5 (x : Record) :
    assess check_52e2a8235acf_5 x = .missing ↔
      x.inScope check_52e2a8235acf_5.office check_52e2a8235acf_5.matter = .yes ∧
      allocation check_52e2a8235acf_5 x = .yes ∧ x.performed check_52e2a8235acf_5.office check_52e2a8235acf_5.matter = .no :=
  missing_iff _ _
example : tests check_52e2a8235acf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第六条（节选）　组织和个人给予表彰
地方分句所列主体与事项类别
-/
def participants_52e2a8235acf_6 : List String := ["组织", "个人"]
def inClass_52e2a8235acf_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_52e2a8235acf_6)
def roleFor_52e2a8235acf_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_52e2a8235acf_6 p q e cat then some "表彰对象" else none
theorem rule_52e2a8235acf_6 (p q e : Bool) (cat : String) :
    roleFor_52e2a8235acf_6 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_52e2a8235acf_6 := by
  simp [roleFor_52e2a8235acf_6, inClass_52e2a8235acf_6, and_assoc]
example : roleFor_52e2a8235acf_6 true true false "组织" = some "表彰对象" := by decide
example : roleFor_52e2a8235acf_6 true true false "个人" = some "表彰对象" := by decide
example : roleFor_52e2a8235acf_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_52e2a8235acf_6 true false false "组织" = none := by decide
example : roleFor_52e2a8235acf_6 true true true "组织" = none := by decide

end LocalLaw.Supplement

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第七条（节选）　自治区人民政府根据国家人口发展规划制定自治区人口发展规划，并将其纳入国民经济和社会发展计划。
明示办理依据和办理记录
-/
def check_52e2a8235acf_7 : Rule :=
  ⟨"自治区人民政府", .standard, "根据国家人口发展规划", "制定自治区人口发展规划，并将其纳入国民经济和社会发展计划"⟩
theorem rule_52e2a8235acf_7 (e : Evidence) :
    review check_52e2a8235acf_7 e = .recorded ↔ e.scope check_52e2a8235acf_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_52e2a8235acf_7 e = .yes ∧ e.record check_52e2a8235acf_7.action = .yes ∧
      e.follows check_52e2a8235acf_7.basis check_52e2a8235acf_7.action = .yes :=
  recorded_iff check_52e2a8235acf_7 e
example : tests check_52e2a8235acf_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第八条（节选）　旗县级以上人民政府根据人口发展规划，制定人口与计划生育实施方案并组织实施。
明列依据与办理记录核对
-/
def check_52e2a8235acf_8 : Rule :=
  ⟨"旗县级以上人民政府", .record, .plan, "根据人口发展规划", "制定人口与计划生育实施方案并组织实施"⟩
theorem rule_52e2a8235acf_8 (e : Evidence) :
    review check_52e2a8235acf_8 e = .matched ↔ confirmed check_52e2a8235acf_8 e :=
  matched_iff check_52e2a8235acf_8 e
example : tests check_52e2a8235acf_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第九条（节选）　嘎查村民委员会和居民委员会应当把人口与计划生育工作纳入基层管理和服务体系，
纳入或列入事项
-/
def check_52e2a8235acf_9 : Rule := ⟨.includeIn "基层管理和服务体系", "嘎查村民委员会和居民委员会", "人口与计划生育工作"⟩
theorem rule_52e2a8235acf_9 (e : Evidence) :
    review check_52e2a8235acf_9 e = .missing ↔ gap check_52e2a8235acf_9 e :=
  gap_iff check_52e2a8235acf_9 e
example : tests check_52e2a8235acf_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十条（节选）　卫生健康、教育、科技、文化和旅游、民政、广播电视等部门应当组织开展人口与计划生育宣传教育。
组织开展活动
-/
def check_52e2a8235acf_10 : Rule := ⟨"卫生健康、教育、科技、文化和旅游、民政、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_52e2a8235acf_10 (e : Evidence) :
    review check_52e2a8235acf_10 e = .missing ↔ gap check_52e2a8235acf_10 e :=
  gap_iff check_52e2a8235acf_10 e
example : tests check_52e2a8235acf_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十一条（节选）　各级人民政府实行由主要领导负总责的人口与计划生育目标管理责任制。
工作措施与目标分列核对
-/
def check_52e2a8235acf_11 : Rule :=
  ⟨"各级人民政府", ["实行"], "由主要领导负总责的人口与计划生育目标管理责任制"⟩
theorem rule_52e2a8235acf_11 (e : Evidence) (f : String → Fact) :
    ((review check_52e2a8235acf_11 e).1 = .recorded ↔
      check_52e2a8235acf_11.verbs ≠ [] ∧ e.scope check_52e2a8235acf_11.context = .yes ∧
      e.sameSubject check_52e2a8235acf_11.subject = .yes ∧
      ∀ v ∈ check_52e2a8235acf_11.verbs, e.measure v check_52e2a8235acf_11.subject = .yes) ∧
    review check_52e2a8235acf_11 {e with outcome := f} = ((review check_52e2a8235acf_11 e).1, f check_52e2a8235acf_11.subject) :=
  ⟨recorded_iff check_52e2a8235acf_11 e, outcome_independent check_52e2a8235acf_11 e f⟩
example : tests check_52e2a8235acf_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十二条（节选）　苏木乡镇人民政府和街道办事处应当配备人口与计划生育工作人员。嘎查村民委员会、居民委员会应当有一名副主任负责人口与计划生育工作。
两项义务分句核对
-/
def check_52e2a8235acf_12 : Rule :=
  ⟨⟨"苏木乡镇人民政府和街道办事处", .must, "配备人口与计划生育工作人员"⟩, ⟨"嘎查村民委员会、居民委员会", .must, "有一名副主任负责人口与计划生育工作"⟩⟩
theorem rule_52e2a8235acf_12 (e : Evidence) :
    review check_52e2a8235acf_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_52e2a8235acf_12.first = .yes ∧ e.happened true check_52e2a8235acf_12.first = desired .must) ∧
      (e.applies false check_52e2a8235acf_12.second = .yes ∧ e.happened false check_52e2a8235acf_12.second = desired .must) :=
  both_iff check_52e2a8235acf_12 e
example : tests check_52e2a8235acf_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十四条（节选）　旗县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施。公共场所和女职工比较多的用人单位应当配置母婴设施，为婴幼儿照护、哺乳提供便利条件。
两项义务分句核对
-/
def check_52e2a8235acf_34 : Rule :=
  ⟨⟨"旗县级以上人民政府", .must, "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施"⟩, ⟨"公共场所和女职工比较多的用人单位", .must, "配置母婴设施，为婴幼儿照护、哺乳提供便利条件"⟩⟩
theorem rule_52e2a8235acf_34 (e : Evidence) :
    review check_52e2a8235acf_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_52e2a8235acf_34.first = .yes ∧ e.happened true check_52e2a8235acf_34.first = desired .must) ∧
      (e.applies false check_52e2a8235acf_34.second = .yes ∧ e.happened false check_52e2a8235acf_34.second = desired .must) :=
  both_iff check_52e2a8235acf_34 e
example : tests check_52e2a8235acf_34 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十三条（节选）　在嘎查村民委员会、居民委员会连续从事人口与计划生育工作满十年离职的，当地人民政府应当给予生活补助，具体办法由旗县级人民政府制定。
明示承办与办理环节
-/
def check_52e2a8235acf_13 : Rule :=
  ⟨"在嘎查村民委员会、居民委员会连续从事人口与计划生育工作满十年离职的，当地人民政府应当给予生活补助，具体办法", false, .government, "旗县级人民政府", .drafting, "制定"⟩
theorem rule_52e2a8235acf_13 (e : Evidence) :
    review check_52e2a8235acf_13 e = .matched ↔ confirmed check_52e2a8235acf_13 e :=
  matched_iff check_52e2a8235acf_13 e
example : tests check_52e2a8235acf_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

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

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十四条（节选）　各级人民政府应当将人口与计划生育经费列入财政预算。
各级职责
-/
def check_52e2a8235acf_14 : Rule := ⟨.localLevels, "各级人民政府", "将人口与计划生育经费列入财政预算", false⟩
theorem rule_52e2a8235acf_14 (xs : List Entry) :
    review check_52e2a8235acf_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52e2a8235acf_14 x :=
  witness _ _
example : tests check_52e2a8235acf_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十五条（节选）　发展和改革、卫生健康、公安、人力资源和社会保障、民政、教育、统计、医疗保障等部门，应当相互提供有关人口数据，实行信息资源共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52e2a8235acf_15 : Rule :=
  ⟨"发展和改革、卫生健康、公安、人力资源和社会保障、民政、教育、统计、医疗保障等部门，", "本分句依上下文确定的适用主体", "", "相互提供有关人口数据，实行信息资源共享", .duty⟩
theorem rule_52e2a8235acf_15 (e : Evidence) :
    review check_52e2a8235acf_15 e = outcome check_52e2a8235acf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e2a8235acf_15.context = .yes ∧ e.party check_52e2a8235acf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e2a8235acf_15.action = .yes ∧ qualification check_52e2a8235acf_15 e = .yes :=
  review_iff check_52e2a8235acf_15 e
example : tests check_52e2a8235acf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十三条（节选）　旗县级以上人民政府应当开展免费婚前医学检查，防止或者减少出生缺陷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52e2a8235acf_23 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "开展免费婚前医学检查，防止或者减少出生缺陷", .duty⟩
theorem rule_52e2a8235acf_23 (e : Evidence) :
    review check_52e2a8235acf_23 e = outcome check_52e2a8235acf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e2a8235acf_23.context = .yes ∧ e.party check_52e2a8235acf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e2a8235acf_23.action = .yes ∧ qualification check_52e2a8235acf_23 e = .yes :=
  review_iff check_52e2a8235acf_23 e
example : tests check_52e2a8235acf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十六条（节选）　公民有生育的权利，同时应当依法履行计划生育的义务。
行动合法性核对
-/
def check_52e2a8235acf_16 : Rule := ⟨"公民有生育的权利，同时", .lawful, "依法", "履行计划生育的义务"⟩
theorem rule_52e2a8235acf_16 (e : Evidence) :
    review check_52e2a8235acf_16 e = .met ↔ fulfilled check_52e2a8235acf_16 e :=
  met_iff check_52e2a8235acf_16 e
example : tests check_52e2a8235acf_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十七条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_52e2a8235acf_17 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_52e2a8235acf_17 (e : Evidence) (t : Term) :
    review check_52e2a8235acf_17 e t = .stated ↔
    e.applies check_52e2a8235acf_17 = .yes ∧ e.matchesTopic check_52e2a8235acf_17 = .yes ∧
    (t = check_52e2a8235acf_17.main ∨ check_52e2a8235acf_17.paired = some t) :=
  stated_iff check_52e2a8235acf_17 e t
example : tests check_52e2a8235acf_17 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十八条（节选）　夫妻双方生育的子女中有死亡的，可以再生育至三个子女。
许可条件与完整事项
-/
def check_52e2a8235acf_18 : Rule := ⟨.may, some "夫妻双方生育的子女中有死亡的", none, .none, "再生育至三个子女"⟩
theorem rule_52e2a8235acf_18 (e : Evidence) :
    review check_52e2a8235acf_18 e = .allowed ↔ established check_52e2a8235acf_18 e :=
  established_iff check_52e2a8235acf_18 e
example : tests check_52e2a8235acf_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第十九条（节选）　涉境外人员的生育政策，按照国家有关规定执行。
单类引用要求核对
-/
def check_52e2a8235acf_19 : Rule :=
  ⟨"涉境外人员的生育政策，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_52e2a8235acf_19 (e : Evidence) :
    review check_52e2a8235acf_19 e = .conforms ↔ aligned check_52e2a8235acf_19 e :=
  aligned_iff check_52e2a8235acf_19 e
example : tests check_52e2a8235acf_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十条（节选）　夫妻双方是两个民族的，可以自主选择适用一方民族的生育规定。
条件许可行为
-/
def check_52e2a8235acf_20 : Rule := ⟨.may, some "夫妻双方是两个民族的", none, "自主选择适用一方民族的生育规定"⟩
theorem rule_52e2a8235acf_20 (x : Request) :
    basis check_52e2a8235acf_20 x = .allowed ↔ established check_52e2a8235acf_20 x :=
  basis_iff check_52e2a8235acf_20 x
example : tests check_52e2a8235acf_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十一条（节选）　实行生育登记服务制度，具体办法按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_52e2a8235acf_21 : Rule :=
  ⟨"实行生育登记服务制度，具体办法", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_52e2a8235acf_21 (e : Evidence) :
    review check_52e2a8235acf_21 e = .conforms ↔ aligned check_52e2a8235acf_21 e :=
  aligned_iff check_52e2a8235acf_21 e
example : tests check_52e2a8235acf_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十二条（节选）　自治区建立健全婚前保健、孕产期保健制度，
制度建立和完善分项核对
-/
def check_52e2a8235acf_22 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "婚前保健、孕产期保健制度"⟩
theorem rule_52e2a8235acf_22 (e : Evidence) :
    review check_52e2a8235acf_22 e = .matched ↔ confirmed check_52e2a8235acf_22 e :=
  matched_iff check_52e2a8235acf_22 e
example : tests check_52e2a8235acf_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十四条（节选）　旗县级以上人民政府应当建设标准化的妇幼保健机构，健全妇幼健康服务网络，提高妇幼健康服务能力。
并列三项任务
-/
def check_52e2a8235acf_24 : Rule := ⟨"旗县级以上人民政府", "建设标准化的妇幼保健机构", "健全妇幼健康服务网络", ["提高妇幼健康服务能力"]⟩
theorem rule_52e2a8235acf_24 (x : Record) :
    review check_52e2a8235acf_24 x = .missing ↔ gap check_52e2a8235acf_24 x :=
  missing_iff check_52e2a8235acf_24 x
example : tests check_52e2a8235acf_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十五条（节选）　苏木乡镇卫生院和社区卫生服务中心应当配备妇幼保健专业技术人员。
主语或事项与履行记录
-/
def check_52e2a8235acf_25 : Rule :=
  ⟨"苏木乡镇卫生院和社区卫生服务中心", .subject, "应当配备妇幼保健专业技术人员"⟩
theorem rule_52e2a8235acf_25 (e : Evidence) :
    review check_52e2a8235acf_25 e = .supports ↔ e.scope check_52e2a8235acf_25.lead = .yes ∧
      e.subject check_52e2a8235acf_25.lead = .yes ∧ frameMatches check_52e2a8235acf_25 e = .yes ∧ e.excepted = .no ∧
      found check_52e2a8235acf_25 e true = true ∧ found check_52e2a8235acf_25 e false = false :=
  support_iff check_52e2a8235acf_25 e
example : tests check_52e2a8235acf_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十六条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52e2a8235acf_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_52e2a8235acf_26 (e : Evidence) :
    review check_52e2a8235acf_26 e = outcome check_52e2a8235acf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e2a8235acf_26.context = .yes ∧ e.party check_52e2a8235acf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e2a8235acf_26.action = .yes ∧ qualification check_52e2a8235acf_26 e = .yes :=
  review_iff check_52e2a8235acf_26 e
example : tests check_52e2a8235acf_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十七条（节选）　所需经费，应当按照有关规定列入财政预算或者由社会保险予以保障。
明示办理依据核对
-/
def check_52e2a8235acf_27 : Rule :=
  ⟨"所需经费，应当", false, "按照有关规定", "列入财政预算或者由社会保险予以保障", .rules, false⟩
theorem rule_52e2a8235acf_27 (e : Evidence) :
    review check_52e2a8235acf_27 e = .met ↔ observed check_52e2a8235acf_27 e :=
  met_iff check_52e2a8235acf_27 e
example : tests check_52e2a8235acf_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十八条（节选）　对实行计划生育的夫妻，由当地人民政府或者有关单位给予奖励和优待。
机关承办候选逐项核对
-/
def check_52e2a8235acf_28 : Rule :=
  ⟨"对实行计划生育的夫妻，", "当地人民政府", "有关单位", "给予奖励和优待"⟩
theorem rule_52e2a8235acf_28 (e : Evidence) :
    review check_52e2a8235acf_28 e = .found ↔ (e check_52e2a8235acf_28).applicable = .yes ∧
      (documented check_52e2a8235acf_28 e check_52e2a8235acf_28.first ∨ documented check_52e2a8235acf_28 e check_52e2a8235acf_28.second) :=
  found_iff check_52e2a8235acf_28 e
example : tests check_52e2a8235acf_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第二十九条（节选）　对农村牧区的独生子女户、双女户家庭，在土地及草牧场承包、宅基地划分、就业培训、改水改厕、沼气应用、新技术推广、移民搬迁、危旧房改造和社会救济等生产、生活各方面应当继续给予优待和照顾。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52e2a8235acf_29 : Rule :=
  ⟨"对农村牧区的独生子女户、双女户家庭，在土地及草牧场承包、宅基地划分、就业培训、改水改厕、沼气应用、新技术推广、移民搬迁、危旧房改造和社会救济等生产、生活各方面", "本分句依上下文确定的适用主体", "", "继续给予优待和照顾", .duty⟩
theorem rule_52e2a8235acf_29 (e : Evidence) :
    review check_52e2a8235acf_29 e = outcome check_52e2a8235acf_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e2a8235acf_29.context = .yes ∧ e.party check_52e2a8235acf_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e2a8235acf_29.action = .yes ∧ qualification check_52e2a8235acf_29 e = .yes :=
  review_iff check_52e2a8235acf_29 e
example : tests check_52e2a8235acf_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十一条（节选）　旗县级以上人民政府应当按照国家有关规定，采取财政、税收、保险、教育、住房、就业等支持措施，
依明示要求办理
-/
def check_52e2a8235acf_31 : Rule := ⟨"旗县级以上人民政府", .instruction, "按照国家有关规定", "采取财政、税收、保险、教育、住房、就业等支持措施"⟩
theorem rule_52e2a8235acf_31 (e : Evidence) :
    review check_52e2a8235acf_31 e = .missing ↔ gap check_52e2a8235acf_31 e :=
  gap_iff check_52e2a8235acf_31 e
example : tests check_52e2a8235acf_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十二条（节选）　支持机关、企业事业组织、社区提供托育服务。
支持事项
-/
def check_52e2a8235acf_32 : Rule := ⟨.support, "", none, "机关、企业事业组织、社区提供托育服务"⟩
theorem rule_52e2a8235acf_32 (e : Evidence) (c : Claim) :
    review check_52e2a8235acf_32 e c = .matchesText ↔ applies check_52e2a8235acf_32 e c :=
  matches_iff check_52e2a8235acf_32 e c
example : tests check_52e2a8235acf_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十六条（节选）　支持有条件的地区建立育儿补贴制度。
支持事项
-/
def check_52e2a8235acf_36 : Rule := ⟨.support, "", some "有条件的", "地区建立育儿补贴制度"⟩
theorem rule_52e2a8235acf_36 (e : Evidence) (c : Claim) :
    review check_52e2a8235acf_36 e c = .matchesText ↔ applies check_52e2a8235acf_36 e c :=
  matches_iff check_52e2a8235acf_36 e c
example : tests check_52e2a8235acf_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十三条（节选）　托育机构应当向所在地旗县级人民政府卫生健康主管部门备案。
登记备案要求
-/
def check_52e2a8235acf_33 : Rule := ⟨"托育机构", none, "向所在地旗县级人民政府卫生健康主管部门", none, .register, "备案", ""⟩
theorem rule_52e2a8235acf_33 (e : Evidence) :
    review check_52e2a8235acf_33 e = .missing ↔ gap check_52e2a8235acf_33 e :=
  gap_iff check_52e2a8235acf_33 e
example : tests check_52e2a8235acf_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十五条（节选）　旗县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，
加强工作力度核对
-/
def check_52e2a8235acf_35 : Rule := ⟨"旗县级以上人民政府", .strengthen, "加强", "对家庭婴幼儿照护的支持和指导"⟩
theorem rule_52e2a8235acf_35 (e : Evidence) :
    review check_52e2a8235acf_35 e = .met ↔ fulfilled check_52e2a8235acf_35 e :=
  met_iff check_52e2a8235acf_35 e
example : tests check_52e2a8235acf_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文
第三十七条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女并领取《独生子女父母光荣证》的夫妻，可以继续享受下列奖励：
（一）每月十元以上的独生子女父母奖励费，农牧民独女户夫妻每月二十元以上的独生子女父母奖励费，至子女年满十四周岁止；
（二）适当补助托幼费；
（三）退休时，夫妻双方所在单位应当给予适当的奖励。
旗县级人民政府可以制定具体奖励标准。
第一款所列奖励经费按照下列办法发放：
（一）机关、社会团体和企业事业组织职工的奖励费由所在单位发给；
（二）农牧民、城镇无业居民等其他人员的奖励费由各级财政设立专项经费分级负担；
（三）流动人口的奖励费由户籍所在地负责。
国家提倡一对夫妻生育两个子女后，自愿只生育一个子女的夫妻，不再办理《独生子女父母光荣证》，不再享受独生子女父母奖励优惠待遇。
年满周岁 · 「年满十四周岁」
-/
def check_52e2a8235acf_37 := floorMet 14
theorem rule_52e2a8235acf_37 (actual : Nat) : check_52e2a8235acf_37 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_52e2a8235acf_37 13, check_52e2a8235acf_37 14, check_52e2a8235acf_37 15) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十八条（节选）　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女并领取《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，户籍所在地旗县级人民政府应当一次性发给相当于当地上一年度城镇居民人均可支配收入或者农牧民人均纯收入一倍至三倍的扶助金。
条件履责分支核对
-/
def check_52e2a8235acf_38 : Rule := ⟨"在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女并领取《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的", .caseFact, "户籍所在地旗县级人民政府", .duty, "一次性发给相当于当地上一年度城镇居民人均可支配收入或者农牧民人均纯收入一倍至三倍的扶助金"⟩
theorem rule_52e2a8235acf_38 (e : Evidence) :
    favorable (review check_52e2a8235acf_38 e) ↔ supported check_52e2a8235acf_38 e :=
  review_iff check_52e2a8235acf_38 e
example : tests check_52e2a8235acf_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第三十九条（节选）　领取《独生子女父母光荣证》的夫妻，符合本条例规定再生育的，停止享受独生子女父母奖励，已经享受的奖励不再退还。
分句明示条件·完整前件与排除分支
-/
def check_52e2a8235acf_39 : Rule :=
  ⟨"领取《独生子女父母光荣证》的夫妻，符合本条例规定再生育的", "停止享受独生子女父母奖励，已经享受的奖励不再退还", .exclusion⟩
theorem rule_52e2a8235acf_39 (e : Evidence) :
    applyRule check_52e2a8235acf_39 e = result check_52e2a8235acf_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52e2a8235acf_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52e2a8235acf_39.response = .yes :=
  triggered_iff check_52e2a8235acf_39 e
example : tests check_52e2a8235acf_39 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国人口与计划生育法》等国家有关法律、法规已经作出处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_52e2a8235acf_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国人口与计划生育法》等国家有关法律、法规", "已经作出处罚规定的", "从其规定", none⟩
theorem rule_52e2a8235acf_40 (e : Evidence) (action : String) :
    (review check_52e2a8235acf_40 e = .refer check_52e2a8235acf_40.referral ↔
      ready check_52e2a8235acf_40 e ∧ e.provision check_52e2a8235acf_40.sources check_52e2a8235acf_40.criterion = .yes) ∧
    (review check_52e2a8235acf_40 e = .applyLocal action ↔ ready check_52e2a8235acf_40 e ∧
      e.provision check_52e2a8235acf_40.sources check_52e2a8235acf_40.criterion = .no ∧
      ∃ c, check_52e2a8235acf_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_52e2a8235acf_40 e action
example : tests check_52e2a8235acf_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52e2a8235acf_41 : Rule := ⟨"52e2a8235acf_41", .criminal, "构成犯罪的"⟩
theorem rule_52e2a8235acf_41 (x : Evidence) :
    review check_52e2a8235acf_41 x = .criminal ↔ supported check_52e2a8235acf_41 x :=
  supported_iff check_52e2a8235acf_41 x
example : tests check_52e2a8235acf_41 =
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

/- 《内蒙古自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c58b0405c61
原文节选
第四十二条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52e2a8235acf_42 := reached 20081001
theorem rule_52e2a8235acf_42 (d : Nat) (h : check_52e2a8235acf_42 d) (later : Nat) (le : d ≤ later) :
    check_52e2a8235acf_42 later := reached_later h le
example : ¬ check_52e2a8235acf_42 20080930 ∧ check_52e2a8235acf_42 20081001 := by
  unfold check_52e2a8235acf_42 reached
  decide

end LocalLaw.Supplement
