import LocalLaw.Alternatives
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.Communications
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.CorrectionOrders
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.EnumeratedTests
import LocalLaw.ExternalChoices
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import LocalLaw.TermCases
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第一条（节选）　为推动实现适度生育水平，优化人口结构，提高人口素质，促进人口长期均衡发展，实现人口与经济、社会、资源、环境的协调可持续发展，根据《中华人民共和国人口与计划生育法》和其他有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4f1212d79ba_1 : Rule :=
  ⟨"推动实现适度生育水平", "优化人口结构", ["提高人口素质", "促进人口长期均衡发展", "实现人口与经济、社会、资源、环境的协调可持续发展"], (some "根据《中华人民共和国人口与计划生育法》和其他有关法律法规"), (some "结合本省实际")⟩
theorem rule_a4f1212d79ba_1 (e : Evidence) :
    review check_a4f1212d79ba_1 e = .allSupported ↔ aligned check_a4f1212d79ba_1 e :=
  allSupported_iff check_a4f1212d79ba_1 e
example : tests check_a4f1212d79ba_1 =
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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二条（节选）　公民实行计划生育的合法权益受法律保护。
制度和政策行动的记录与成效分核
-/
def check_a4f1212d79ba_2 : Rule :=
  ⟨"公民", ["实行"], "计划生育的合法权益受法律保护"⟩
theorem rule_a4f1212d79ba_2 (e : Evidence) (f : String → Fact) :
    ((review check_a4f1212d79ba_2 e).1 = .recorded ↔
      check_a4f1212d79ba_2.verbs ≠ [] ∧ e.scope check_a4f1212d79ba_2.context = .yes ∧
      e.sameSubject check_a4f1212d79ba_2.subject = .yes ∧
      ∀ v ∈ check_a4f1212d79ba_2.verbs, e.measure v check_a4f1212d79ba_2.subject = .yes) ∧
    review check_a4f1212d79ba_2 {e with outcome := f} = ((review check_a4f1212d79ba_2 e).1, f check_a4f1212d79ba_2.subject) :=
  ⟨recorded_iff check_a4f1212d79ba_2 e, outcome_independent check_a4f1212d79ba_2 e f⟩
example : tests check_a4f1212d79ba_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十七条（节选）　实行计划生育的夫妻，可自主选择安全、有效、适宜的避孕节育措施，预防和减少非意愿妊娠。
制度和政策行动的记录与成效分核
-/
def check_a4f1212d79ba_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的夫妻，可自主选择安全、有效、适宜的避孕节育措施，预防和减少非意愿妊娠"⟩
theorem rule_a4f1212d79ba_17 (e : Evidence) (f : String → Fact) :
    ((review check_a4f1212d79ba_17 e).1 = .recorded ↔
      check_a4f1212d79ba_17.verbs ≠ [] ∧ e.scope check_a4f1212d79ba_17.context = .yes ∧
      e.sameSubject check_a4f1212d79ba_17.subject = .yes ∧
      ∀ v ∈ check_a4f1212d79ba_17.verbs, e.measure v check_a4f1212d79ba_17.subject = .yes) ∧
    review check_a4f1212d79ba_17 {e with outcome := f} = ((review check_a4f1212d79ba_17 e).1, f check_a4f1212d79ba_17.subject) :=
  ⟨recorded_iff check_a4f1212d79ba_17 e, outcome_independent check_a4f1212d79ba_17 e f⟩
example : tests check_a4f1212d79ba_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三条（节选）　计划生育工作应当推动优生优育，
推动职责核对
-/
def check_a4f1212d79ba_3 : Rule := ⟨"计划生育工作", .promotion, "推动", "优生优育"⟩
theorem rule_a4f1212d79ba_3 (e : Evidence) :
    review check_a4f1212d79ba_3 e = .met ↔ fulfilled check_a4f1212d79ba_3 e :=
  met_iff check_a4f1212d79ba_3 e
example : tests check_a4f1212d79ba_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四条（节选）　县级以上地方人民政府卫生健康主管部门负责本行政区域的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_a4f1212d79ba_4 : Rule := ⟨.direct, "县级以上地方人民政府卫生健康主管部门", "本行政区域的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_a4f1212d79ba_4 (x : Record) :
    assess check_a4f1212d79ba_4 x = .missing ↔
      x.inScope check_a4f1212d79ba_4.office check_a4f1212d79ba_4.matter = .yes ∧
      allocation check_a4f1212d79ba_4 x = .yes ∧ x.performed check_a4f1212d79ba_4.office check_a4f1212d79ba_4.matter = .no :=
  missing_iff _ _
example : tests check_a4f1212d79ba_4 =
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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第五条（节选）　村（居）民委员会应当依法做好人口与计划生育工作。
村居委员会职责
-/
def check_a4f1212d79ba_5 : Rule := ⟨.committees, "村（居）民委员会", "依法做好人口与计划生育工作", false⟩
theorem rule_a4f1212d79ba_5 (xs : List Entry) :
    review check_a4f1212d79ba_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_5 x :=
  witness _ _
example : tests check_a4f1212d79ba_5 .village .residents .township =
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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第六条（节选）　地方各级人民政府应当把人口与计划生育工作纳入国民经济和社会发展计划，把人口与计划生育经费纳入年度财政预算，并根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费。
各级职责
-/
def check_a4f1212d79ba_6 : Rule := ⟨.localLevels, "地方各级人民政府", "把人口与计划生育工作纳入国民经济和社会发展计划，把人口与计划生育经费纳入年度财政预算，并根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费", false⟩
theorem rule_a4f1212d79ba_6 (xs : List Entry) :
    review check_a4f1212d79ba_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_6 x :=
  witness _ _
example : tests check_a4f1212d79ba_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十一条（节选）　地方各级人民政府应当加强妇幼保健机构标准化建设和规范化管理，改善服务条件，规范服务标准，增强服务能力。
各级职责
-/
def check_a4f1212d79ba_21 : Rule := ⟨.localLevels, "地方各级人民政府", "加强妇幼保健机构标准化建设和规范化管理，改善服务条件，规范服务标准，增强服务能力", false⟩
theorem rule_a4f1212d79ba_21 (xs : List Entry) :
    review check_a4f1212d79ba_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_21 x :=
  witness _ _
example : tests check_a4f1212d79ba_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第七条（节选）　卫生健康、教育、科技、文化旅游、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育，引导公民树立科学、文明的生育、养育观念。
并列两项任务
-/
def check_a4f1212d79ba_7 : Rule := ⟨"卫生健康、教育、科技、文化旅游、民政、新闻出版、广播电视等部门", "组织开展人口与计划生育宣传教育", "引导公民树立科学、文明的生育、养育观念", []⟩
theorem rule_a4f1212d79ba_7 (x : Record) :
    review check_a4f1212d79ba_7 x = .missing ↔ gap check_a4f1212d79ba_7 x :=
  missing_iff check_a4f1212d79ba_7 x
example : tests check_a4f1212d79ba_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会及计划生育协会等社会团体、企业事业组织和公民应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_a4f1212d79ba_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会及计划生育协会等社会团体、企业事业组织和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_a4f1212d79ba_8 (e : Evidence) :
    review check_a4f1212d79ba_8 e = .met ↔ fulfilled check_a4f1212d79ba_8 e :=
  met_iff check_a4f1212d79ba_8 e
example : tests check_a4f1212d79ba_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第九条（节选）　县级以上地方人民政府公安、民政、教育、统计、人力资源和社会保障等部门应当与同级卫生健康主管部门、医疗保障部门定期相互通告有关人口与计划生育信息，实行信息资源共享。
县级以上职责
-/
def check_a4f1212d79ba_9 : Rule := ⟨.countyUp, "县级以上地方人民政府公安、民政、教育、统计、人力资源和社会保障等部门", "与同级卫生健康主管部门、医疗保障部门定期相互通告有关人口与计划生育信息，实行信息资源共享", false⟩
theorem rule_a4f1212d79ba_9 (xs : List Entry) :
    review check_a4f1212d79ba_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_9 x :=
  witness _ _
example : tests check_a4f1212d79ba_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十二条（节选）　县级以上地方人民政府卫生健康主管部门和有关部门应当做好避孕药具的计划、管理、发放，负责查处将国家免费供应的避孕药具有偿销售的行为。
县级以上职责
-/
def check_a4f1212d79ba_22 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康主管部门和有关部门", "做好避孕药具的计划、管理、发放，负责查处将国家免费供应的避孕药具有偿销售的行为", false⟩
theorem rule_a4f1212d79ba_22 (xs : List Entry) :
    review check_a4f1212d79ba_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_22 x :=
  witness _ _
example : tests check_a4f1212d79ba_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十八条（节选）　县级以上地方人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_a4f1212d79ba_28 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_a4f1212d79ba_28 (xs : List Entry) :
    review check_a4f1212d79ba_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_28 x :=
  witness _ _
example : tests check_a4f1212d79ba_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十条（节选）　县级以上地方人民政府应当简政放权、简化手续、方便群众，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等出生相关事项联办。
县级以上职责
-/
def check_a4f1212d79ba_30 : Rule := ⟨.countyUp, "县级以上地方人民政府", "简政放权、简化手续、方便群众，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等出生相关事项联办", false⟩
theorem rule_a4f1212d79ba_30 (xs : List Entry) :
    review check_a4f1212d79ba_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_30 x :=
  witness _ _
example : tests check_a4f1212d79ba_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十一条（节选）　县级以上地方人民政府应当多渠道筹措资金，设立人口与计划生育奖励扶助专项经费，用于对实行计划生育公民的奖励，具体办法由省人民政府规定。
县级以上职责
-/
def check_a4f1212d79ba_31 : Rule := ⟨.countyUp, "县级以上地方人民政府", "多渠道筹措资金，设立人口与计划生育奖励扶助专项经费，用于对实行计划生育公民的奖励，具体办法由省人民政府规定", false⟩
theorem rule_a4f1212d79ba_31 (xs : List Entry) :
    review check_a4f1212d79ba_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4f1212d79ba_31 x :=
  witness _ _
example : tests check_a4f1212d79ba_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十条（节选）　法律、法规和国家规定其他情形的，可以按照规定生育子女。
条件许可行为
-/
def check_a4f1212d79ba_10 : Rule := ⟨.may, some "法律、法规和国家规定其他情形的", none, "按照规定生育子女"⟩
theorem rule_a4f1212d79ba_10 (x : Request) :
    basis check_a4f1212d79ba_10 x = .allowed ↔ established check_a4f1212d79ba_10 x :=
  basis_iff check_a4f1212d79ba_10 x
example : tests check_a4f1212d79ba_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十九条（节选）　接受手术一方需另一方照顾的，另一方所在单位可以给予五日至七日假期。
条件许可行为
-/
def check_a4f1212d79ba_19 : Rule := ⟨.may, some "接受手术一方需另一方照顾的", some "另一方所在单位", "给予五日至七日假期"⟩
theorem rule_a4f1212d79ba_19 (x : Request) :
    basis check_a4f1212d79ba_19 x = .allowed ↔ established check_a4f1212d79ba_19 x :=
  basis_iff check_a4f1212d79ba_19 x
example : tests check_a4f1212d79ba_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十一条（节选）　已生育三个子女的夫妻，子女死亡或残疾的，可以等额再生育。
条件授权分支核对
-/
def check_a4f1212d79ba_11 : Rule := ⟨"已生育三个子女的夫妻，子女死亡或残疾的", .caseFact, "", .permission, "等额再生育"⟩
theorem rule_a4f1212d79ba_11 (e : Evidence) :
    favorable (review check_a4f1212d79ba_11 e) ↔ supported check_a4f1212d79ba_11 e :=
  review_iff check_a4f1212d79ba_11 e
example : tests check_a4f1212d79ba_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十二条（节选）　按照本条例规定
本法规的直接适用与参照
-/
def bound_a4f1212d79ba_12 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true)
theorem rule_a4f1212d79ba_12 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_a4f1212d79ba_12 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true := by simp [bound_a4f1212d79ba_12]
example : bound_a4f1212d79ba_12 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_a4f1212d79ba_12 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_a4f1212d79ba_12 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_a4f1212d79ba_12 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十三条（节选）　夫妻一方为本省居民，一方为外国公民的，参照前款规定执行。
按参照援引核对办理
-/
def check_a4f1212d79ba_13 : Rule :=
  ⟨"夫妻一方为本省居民，一方为外国公民的，", "参照", "前款规定", "执行", .analogous⟩
theorem rule_a4f1212d79ba_13 (e : Evidence) :
    review check_a4f1212d79ba_13 e = success check_a4f1212d79ba_13.mode ↔
    e.scope check_a4f1212d79ba_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4f1212d79ba_13.authority = .yes ∧ e.version check_a4f1212d79ba_13.authority = .yes ∧
    route check_a4f1212d79ba_13 e = .yes ∧ e.performed check_a4f1212d79ba_13.act = .yes ∧
    e.conformity check_a4f1212d79ba_13.authority check_a4f1212d79ba_13.act = .yes :=
  success_iff check_a4f1212d79ba_13 e
example : tests check_a4f1212d79ba_13 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十四条（节选）　实行生育登记服务制度，具体办法由省人民政府卫生健康主管部门规定。
制定编制主体
-/
def check_a4f1212d79ba_14 : Rule := ⟨"实行生育登记服务制度，具体办法", "省人民政府卫生健康主管部门", .prepare, "规定", false, false⟩
theorem rule_a4f1212d79ba_14 (e : Evidence) :
    review check_a4f1212d79ba_14 e = .missing ↔ gap check_a4f1212d79ba_14 e :=
  gap_iff check_a4f1212d79ba_14 e
example : tests check_a4f1212d79ba_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十八条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_a4f1212d79ba_18 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_a4f1212d79ba_18 (e : Evidence) :
    review check_a4f1212d79ba_18 e = .missing ↔ gap check_a4f1212d79ba_18 e :=
  gap_iff check_a4f1212d79ba_18 e
example : tests check_a4f1212d79ba_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十五条（节选）　地方各级人民政府应当结合本地实际，建立婚前保健、孕产期保健和计划生育服务制度，
结合特定情况办理
-/
def check_a4f1212d79ba_15 : Rule := ⟨"地方各级人民政府", .consider, "结合本地实际", "建立婚前保健、孕产期保健和计划生育服务制度"⟩
theorem rule_a4f1212d79ba_15 (e : Evidence) :
    review check_a4f1212d79ba_15 e = .missing ↔ gap check_a4f1212d79ba_15 e :=
  gap_iff check_a4f1212d79ba_15 e
example : tests check_a4f1212d79ba_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第十六条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务。
明示主体的整句履行义务
-/
def check_a4f1212d79ba_16 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务", .duty⟩
theorem rule_a4f1212d79ba_16 (e : Evidence) :
    review check_a4f1212d79ba_16 e = outcome check_a4f1212d79ba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4f1212d79ba_16.context = .yes ∧ e.party check_a4f1212d79ba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4f1212d79ba_16.action = .yes ∧ qualification check_a4f1212d79ba_16 e = .yes :=
  review_iff check_a4f1212d79ba_16 e
example : tests check_a4f1212d79ba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十条（节选）　计划生育手术并发症经治疗后仍不能从事正常劳动的，由所在单位或者当地人民政府按有关规定给予照顾或者救助。
分句明示条件·完整前件与指定办理分支
-/
def check_a4f1212d79ba_20 : Rule :=
  ⟨"计划生育手术并发症经治疗后仍不能从事正常劳动的", "由所在单位或者当地人民政府按有关规定给予照顾或者救助", .assignment⟩
theorem rule_a4f1212d79ba_20 (e : Evidence) :
    applyRule check_a4f1212d79ba_20 e = result check_a4f1212d79ba_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4f1212d79ba_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4f1212d79ba_20.response = .yes :=
  triggered_iff check_a4f1212d79ba_20 e
example : tests check_a4f1212d79ba_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十三条（节选）　具体办法按照国家和本省有关规定执行。
按明文援引核对办理
-/
def check_a4f1212d79ba_23 : Rule :=
  ⟨"具体办法", "按照", "国家和本省有关规定", "执行", .direct⟩
theorem rule_a4f1212d79ba_23 (e : Evidence) :
    review check_a4f1212d79ba_23 e = success check_a4f1212d79ba_23.mode ↔
    e.scope check_a4f1212d79ba_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4f1212d79ba_23.authority = .yes ∧ e.version check_a4f1212d79ba_23.authority = .yes ∧
    route check_a4f1212d79ba_23 e = .yes ∧ e.performed check_a4f1212d79ba_23.act = .yes ∧
    e.conformity check_a4f1212d79ba_23.authority check_a4f1212d79ba_23.act = .yes :=
  success_iff check_a4f1212d79ba_23 e
example : tests check_a4f1212d79ba_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十七条（节选）　本章规定的奖励费、奖励扶助金、特别扶助金，国家规定的标准高于本省标准的，按照国家规定执行。
按明文援引核对办理
-/
def check_a4f1212d79ba_37 : Rule :=
  ⟨"本章规定的奖励费、奖励扶助金、特别扶助金，国家规定的标准高于本省标准的，", "按照", "国家规定", "执行", .direct⟩
theorem rule_a4f1212d79ba_37 (e : Evidence) :
    review check_a4f1212d79ba_37 e = success check_a4f1212d79ba_37.mode ↔
    e.scope check_a4f1212d79ba_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4f1212d79ba_37.authority = .yes ∧ e.version check_a4f1212d79ba_37.authority = .yes ∧
    route check_a4f1212d79ba_37 e = .yes ∧ e.performed check_a4f1212d79ba_37.act = .yes ∧
    e.conformity check_a4f1212d79ba_37.authority check_a4f1212d79ba_37.act = .yes :=
  success_iff check_a4f1212d79ba_37 e
example : tests check_a4f1212d79ba_37 =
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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十五条（节选）　地方各级人民政府采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
工作措施与目标分列核对
-/
def check_a4f1212d79ba_25 : Rule :=
  ⟨"地方各级人民政府", ["采取"], "财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担"⟩
theorem rule_a4f1212d79ba_25 (e : Evidence) (f : String → Fact) :
    ((review check_a4f1212d79ba_25 e).1 = .recorded ↔
      check_a4f1212d79ba_25.verbs ≠ [] ∧ e.scope check_a4f1212d79ba_25.context = .yes ∧
      e.sameSubject check_a4f1212d79ba_25.subject = .yes ∧
      ∀ v ∈ check_a4f1212d79ba_25.verbs, e.measure v check_a4f1212d79ba_25.subject = .yes) ∧
    review check_a4f1212d79ba_25 {e with outcome := f} = ((review check_a4f1212d79ba_25 e).1, f check_a4f1212d79ba_25.subject) :=
  ⟨recorded_iff check_a4f1212d79ba_25 e, outcome_independent check_a4f1212d79ba_25 e f⟩
example : tests check_a4f1212d79ba_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十六条（节选）　托育机构应当向县级人民政府卫生健康主管部门备案。
登记备案要求
-/
def check_a4f1212d79ba_26 : Rule := ⟨"托育机构", none, "向县级人民政府卫生健康主管部门", none, .register, "备案", ""⟩
theorem rule_a4f1212d79ba_26 (e : Evidence) :
    review check_a4f1212d79ba_26 e = .missing ↔ gap check_a4f1212d79ba_26 e :=
  gap_iff check_a4f1212d79ba_26 e
example : tests check_a4f1212d79ba_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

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

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十七条（节选）　老城区和已建成住宅区无托育服务设施或者现有设施未达到标准的，应当通过购置、置换、租赁等方式，按照每千人不少于六个托位的标准建设托育服务设施。
分句条件义务
-/
def check_a4f1212d79ba_27 : Branch := ⟨.d, "老城区和已建成住宅区无托育服务设施或者现有设施未达到标准的", "", "通过购置、置换、租赁等方式，按照每千人不少于六个托位的标准建设托育服务设施", ""⟩
theorem rule_a4f1212d79ba_27 (e) :
    evaluate check_a4f1212d79ba_27 e = .opposed ↔ Violated check_a4f1212d79ba_27 e :=
  conflict_iff _ _
example : tests check_a4f1212d79ba_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第二十九条（节选）　县级以上地方人民政府可以根据养育未成年子女负担情况制定实施差异化租赁和购买房屋的优惠政策。
主体许可行为
-/
def check_a4f1212d79ba_29 : Rule := ⟨.may, none, some "县级以上地方人民政府", "根据养育未成年子女负担情况制定实施差异化租赁和购买房屋的优惠政策"⟩
theorem rule_a4f1212d79ba_29 (x : Request) :
    basis check_a4f1212d79ba_29 x = .allowed ↔ established check_a4f1212d79ba_29 x :=
  basis_iff check_a4f1212d79ba_29 x
example : tests check_a4f1212d79ba_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文
第三十二条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，在子女年满十四周岁以前，可以向乡（镇）人民政府、街道办事处申领独生子女父母光荣证，一次性领取不低于一千元的奖励费，并享受相关的优待与奖励。
机关、企业事业单位工作人员的奖励费，由夫妻所在单位各发一半；一方属非机关、企业事业单位工作人员的，由工作人员一方所在单位发给全数；双方均属非机关、企业事业单位工作人员的，奖励费从人口与计划生育奖励专项经费中支付。
领取独生子女父母光荣证的具体办法由省人民政府卫生健康主管、财政行政部门规定。
年满周岁 · 「年满十四周岁」
-/
def check_a4f1212d79ba_32 := floorMet 14
theorem rule_a4f1212d79ba_32 (actual : Nat) : check_a4f1212d79ba_32 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_a4f1212d79ba_32 13, check_a4f1212d79ba_32 14, check_a4f1212d79ba_32 15) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十三条（节选）　在国家提倡一对夫妻生育一个子女期间，农村领取独生子女父母光荣证或者生育两个女孩并已绝育的家庭，享受下列奖励与优惠：（一）在分配集体经济收入、享受集体福利、划分宅基地时，增加一人份额；（二）在培训、就业、就医、住房以及子女入托、入学等方面给予优惠；（三）在乡村振兴项目、资金、技术等方面予以照顾；（四）实行退休金或者生育补助费制度的地方，增加退休金或生育补助费；（五）参加城乡居民基本医疗保险、城乡居民基本养老保险的个人缴费部分，由各级财政按规定给予补助；（六）当地人民政府规定的其他优惠政策。
连续编号分项核对·列举事项的分项归属
-/
def check_a4f1212d79ba_33 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，农村领取独生子女父母光荣证或者生育两个女孩并已绝育的家庭，享受下列奖励与优惠：", .candidate, ["在分配集体经济收入、享受集体福利、划分宅基地时，增加一人份额", "在培训、就业、就医、住房以及子女入托、入学等方面给予优惠", "在乡村振兴项目、资金、技术等方面予以照顾", "实行退休金或者生育补助费制度的地方，增加退休金或生育补助费", "参加城乡居民基本医疗保险、城乡居民基本养老保险的个人缴费部分，由各级财政按规定给予补助", "当地人民政府规定的其他优惠政策"]⟩
theorem rule_a4f1212d79ba_33 (e : Evidence) :
    confirmed check_a4f1212d79ba_33 e = true ↔ e.sameCase = true ∧ e.common check_a4f1212d79ba_33.head = .yes ∧
      (∃ s ∈ check_a4f1212d79ba_33.items, matched check_a4f1212d79ba_33 e s = true) ∧
      (requiresAll check_a4f1212d79ba_33.mode = true → ∀ s ∈ check_a4f1212d79ba_33.items, accounted check_a4f1212d79ba_33 e s = true) :=
  confirmed_iff check_a4f1212d79ba_33 e
set_option maxRecDepth 4096 in
example : tests check_a4f1212d79ba_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十四条（节选）　在国家提倡一对夫妻生育一个子女期间，农村生育两个女孩并已绝育的夫妻，除享受第三十三条规定的奖励与优惠外，还领取不低于三千元的奖励费，
分项核对（奖励范围）
-/
-- 仅译指定政策期间的农村夫妻、生育两个女孩、具备原文所列附加状态等条件，状态由外部认定，金额和其他待遇另核。
def appliesTo_a4f1212d79ba_34 (coveredPeriod rural twoGirls specifiedStatus : Bool) : Bool :=
  coveredPeriod && (rural && (twoGirls && specifiedStatus))
theorem rule_a4f1212d79ba_34 (coveredPeriod rural twoGirls specifiedStatus : Bool) :
    appliesTo_a4f1212d79ba_34 coveredPeriod rural twoGirls specifiedStatus = true ↔ coveredPeriod = true ∧ (rural = true ∧ (twoGirls = true ∧ specifiedStatus = true)) := by
  simp [appliesTo_a4f1212d79ba_34]
example : appliesTo_a4f1212d79ba_34 true true true true = true := by decide
example : appliesTo_a4f1212d79ba_34 true true true false = false := by decide
example : appliesTo_a4f1212d79ba_34 true true false true = false := by decide
example : appliesTo_a4f1212d79ba_34 true true false false = false := by decide
example : appliesTo_a4f1212d79ba_34 true false true true = false := by decide
example : appliesTo_a4f1212d79ba_34 true false true false = false := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十五条（节选）　支持机关、企业事业单位、社会组织和基层群众自治组织对独生子女死亡或者伤残的计划生育特殊家庭开展社会关怀活动。
支持事项
-/
def check_a4f1212d79ba_35 : Rule := ⟨.support, "", none, "机关、企业事业单位、社会组织和基层群众自治组织对独生子女死亡或者伤残的计划生育特殊家庭开展社会关怀活动"⟩
theorem rule_a4f1212d79ba_35 (e : Evidence) (c : Claim) :
    review check_a4f1212d79ba_35 e c = .matchesText ↔ applies check_a4f1212d79ba_35 e c :=
  matches_iff check_a4f1212d79ba_35 e c
example : tests check_a4f1212d79ba_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十六条（节选）　在国家提倡一对夫妻生育一个子女期间，生育独生子女和农村生育两个女孩的家庭，购买人身意外伤害保险，或者遭遇家庭成员重大疾病的，按照本省有关规定给予补助。
分句明示条件·完整前件与适用依据分支
-/
def check_a4f1212d79ba_36 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，生育独生子女和农村生育两个女孩的家庭，购买人身意外伤害保险，或者遭遇家庭成员重大疾病的", "按照本省有关规定给予补助", .referral⟩
theorem rule_a4f1212d79ba_36 (e : Evidence) :
    applyRule check_a4f1212d79ba_36 e = result check_a4f1212d79ba_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4f1212d79ba_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4f1212d79ba_36.response = .yes :=
  triggered_iff check_a4f1212d79ba_36 e
example : tests check_a4f1212d79ba_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第三十八条（节选）　已领取独生子女父母光荣证的夫妻，生育第二个子女的，从生育登记之日起，停止享受有关优待和奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a4f1212d79ba_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已领取独生子女父母光荣证的夫妻，生育第二个子女的" && !excepted && true then some "从生育登记之日起，停止享受有关优待和奖励" else none
theorem rule_a4f1212d79ba_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a4f1212d79ba_38 s c e stage).isSome = true ↔
    s = true ∧ c "已领取独生子女父母光荣证的夫妻，生育第二个子女的" = true ∧ e = false := by
  simp [check_a4f1212d79ba_38, and_assoc, apply_ite Option.isSome]
example : check_a4f1212d79ba_38 true (fun _ => true) false 0 = some "从生育登记之日起，停止享受有关优待和奖励" := rfl
example : check_a4f1212d79ba_38 true (fun _ => false) false 0 = none := rfl
example : check_a4f1212d79ba_38 true (fun _ => true) true 0 = none := rfl
example : check_a4f1212d79ba_38 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文
第三十九条　有下列行为之一的，由县级以上地方人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_a4f1212d79ba_39 := inBand 1000000 3000000
theorem rule_a4f1212d79ba_39 (fen : Nat) :
    check_a4f1212d79ba_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a4f1212d79ba_39 999999, check_a4f1212d79ba_39 1000000, check_a4f1212d79ba_39 3000000, check_a4f1212d79ba_39 3000001) =
    (false, true, true, false) := by decide

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文
第四十条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a4f1212d79ba_40 := inBand 500000 5000000
theorem rule_a4f1212d79ba_40 (fen : Nat) :
    check_a4f1212d79ba_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a4f1212d79ba_40 499999, check_a4f1212d79ba_40 500000, check_a4f1212d79ba_40 5000000, check_a4f1212d79ba_40 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四十一条（节选）　违反本条例规定，不履行协助计划生育管理义务的，由有关地方人民政府责令改正，
责令改正事项核对
-/
def check_a4f1212d79ba_41 : Rule :=
  ⟨"违反本条例规定，不履行协助计划生育管理义务的", "有关地方人民政府", "改正", .unspecified⟩
theorem rule_a4f1212d79ba_41 (e : Evidence) :
    review check_a4f1212d79ba_41 e = .matched ↔ confirmed check_a4f1212d79ba_41 e :=
  matched_iff check_a4f1212d79ba_41 e
example : tests check_a4f1212d79ba_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四十二条（节选）　国家工作人员在计划生育工作中有下列行为之一的，由有关部门对直接责任人员以及直接负责的主管人员依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）侵犯公民人身权、财产权和其他合法权利；（二）滥用职权、玩忽职守、徇私舞弊；（三）截留、贪污、挪用、克扣计划生育经费；（四）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据；（五）索取、收受贿赂；（六）其他违法行为。
列举行为择一核对
-/
def check_a4f1212d79ba_42 : Rule := ⟨"国家工作人员在计划生育工作中有", "下列行为之一的，由有关部门对直接责任人员以及直接负责的主管人员依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任",
    "侵犯公民人身权、财产权和其他合法权利", "滥用职权、玩忽职守、徇私舞弊", ["截留、贪污、挪用、克扣计划生育经费", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据", "索取、收受贿赂", "其他违法行为"], some "其他违法行为"⟩
theorem rule_a4f1212d79ba_42 (e : Evidence) :
    review check_a4f1212d79ba_42 e = .triggered ↔ hit check_a4f1212d79ba_42 e :=
  hit_iff check_a4f1212d79ba_42 e
example : tests check_a4f1212d79ba_42 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四十三条（节选）　本条例所称的子女数，含送养、遗弃的子女，法律法规另有规定的除外。
另有规定例外核对
-/
def check_a4f1212d79ba_43 : Rule :=
  ⟨"本条例所称的子女数，含送养、遗弃的子女，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a4f1212d79ba_43 (e : Evidence) :
    review check_a4f1212d79ba_43 e = branch check_a4f1212d79ba_43 ↔ matched check_a4f1212d79ba_43 e :=
  branch_iff check_a4f1212d79ba_43 e
example : tests check_a4f1212d79ba_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四十四条（节选）　独生子女，是指本人没有同父同母、同父异母或者同母异父的兄弟姐妹。
术语与末尾属类同一对象核对
-/
def check_a4f1212d79ba_44 : Rule :=
  ⟨"独生子女", "本人没有同父同母、同父异母或者同母异父", "兄弟姐妹", none⟩
theorem rule_a4f1212d79ba_44 (e : Evidence) :
    positive (review check_a4f1212d79ba_44 e) ↔ confirmed check_a4f1212d79ba_44 e :=
  positive_iff check_a4f1212d79ba_44 e
example : tests check_a4f1212d79ba_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《福建省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180462d050318fa
原文节选
第四十五条（节选）　本条例自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4f1212d79ba_45 := reached 20020901
theorem rule_a4f1212d79ba_45 (d : Nat) (h : check_a4f1212d79ba_45 d) (later : Nat) (le : d ≤ later) :
    check_a4f1212d79ba_45 later := reached_later h le
example : ¬ check_a4f1212d79ba_45 20020831 ∧ check_a4f1212d79ba_45 20020901 := by
  unfold check_a4f1212d79ba_45 reached
  decide

end LocalLaw.Supplement
