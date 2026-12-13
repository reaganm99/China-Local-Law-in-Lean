import LocalLaw.Activities
import LocalLaw.AssignedOffices
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.ConsequenceChecks
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.DraftingContext
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.ItemReviews
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.ScopedActs
import LocalLaw.TwinClauses
import Std

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益，根据《中华人民共和国人口与计划生育法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_213d3a933594_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益", ["中华人民共和国人口与计划生育法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_213d3a933594_1 (e : Point → Fact) :
    review check_213d3a933594_1 e = .consistent ↔
    e (.aim check_213d3a933594_1.purpose) = .yes ∧ e (.localFacts check_213d3a933594_1.locality) = .yes ∧
    (∀ s ∈ check_213d3a933594_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_213d3a933594_1.general, e (.general s) = .yes) :=
  consistent_iff check_213d3a933594_1 e
example : tests check_213d3a933594_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二条（节选）　居住在本省行政区域内和户籍在本省而居住在省外的公民，以及本省行政区域内的机关、社会团体、企业事业组织，应当遵守本条例。
遵守执行核对
-/
def check_213d3a933594_2 : Rule := ⟨"居住在本省行政区域内和户籍在本省而居住在省外的公民，以及本省行政区域内的机关、社会团体、企业事业组织，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_213d3a933594_2 (e : Evidence) :
    review check_213d3a933594_2 e = .unmet ↔ gap check_213d3a933594_2 e :=
  gap_iff check_213d3a933594_2 e
example : tests check_213d3a933594_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三条（节选）　实行计划生育是国家的基本国策，公民有生育的权利，也有依法实行计划生育的义务。
地方行动与政策成效分开记录
-/
def check_213d3a933594_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是国家的基本国策，公民有生育的权利，也有依法实行计划生育的义务"⟩
theorem rule_213d3a933594_3 (e : Evidence) (f : String → Fact) :
    ((review check_213d3a933594_3 e).1 = .recorded ↔
      check_213d3a933594_3.verbs ≠ [] ∧ e.scope check_213d3a933594_3.context = .yes ∧
      e.sameSubject check_213d3a933594_3.subject = .yes ∧
      ∀ v ∈ check_213d3a933594_3.verbs, e.measure v check_213d3a933594_3.subject = .yes) ∧
    review check_213d3a933594_3 {e with outcome := f} = ((review check_213d3a933594_3 e).1, f check_213d3a933594_3.subject) :=
  ⟨recorded_iff check_213d3a933594_3 e, outcome_independent check_213d3a933594_3 e f⟩
example : tests check_213d3a933594_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四条（节选）　人口与计划生育工作，应当以宣传教育为主、经常性工作为主，应当与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合，与发展经济、帮助育龄夫妻勤劳致富、建设文明幸福家庭相结合。
义务和义务分句分别核对
-/
def check_213d3a933594_4 : Rule :=
  ⟨⟨"人口与计划生育工作，", .duty, "以宣传教育为主、经常性工作为主"⟩, ⟨"", .duty, "与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合，与发展经济、帮助育龄夫妻勤劳致富、建设文明幸福家庭相结合"⟩⟩
theorem rule_213d3a933594_4 (a b : Evidence) :
    verified check_213d3a933594_4.first a (review check_213d3a933594_4 a b).1 ∧
    verified check_213d3a933594_4.second b (review check_213d3a933594_4 a b).2 :=
  verified_pair check_213d3a933594_4 a b
example : tests check_213d3a933594_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育和与计划生育有关的人口工作。
直接负责事项
-/
def check_213d3a933594_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育和与计划生育有关的人口工作"⟩
theorem rule_213d3a933594_5 (x : Record) :
    assess check_213d3a933594_5 x = .missing ↔
      x.inScope check_213d3a933594_5.office check_213d3a933594_5.matter = .yes ∧
      allocation check_213d3a933594_5 x = .yes ∧ x.performed check_213d3a933594_5.office check_213d3a933594_5.matter = .no :=
  missing_iff _ _
example : tests check_213d3a933594_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第六条（节选）　人口与计划生育工作，实行由地方各级人民政府、部门主要领导负责的目标管理责任制。
事项与原文指定办理方
-/
def check_213d3a933594_6 : Rule :=
  ⟨"人口与计划生育工作，实行", "由地方各级人民政府、部门主要领导负责的目标管理责任制", .assignment⟩
theorem rule_213d3a933594_6 (e : Evidence) :
    applyRule check_213d3a933594_6 e = result check_213d3a933594_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213d3a933594_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213d3a933594_6.response = .yes :=
  triggered_iff check_213d3a933594_6 e
example : tests check_213d3a933594_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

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

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第七条（节选）　各级人民政府应当将人口与计划生育经费纳入预算，并根据国民经济和社会发展状况逐步提高经费投入的总体水平。
并列义务
-/
def check_213d3a933594_7 : Clause := .both "各级人民政府" "将人口与计划生育经费纳入预算" "根据国民经济和社会发展状况逐步提高经费投入的总体水平"
theorem rule_213d3a933594_7 (f : Key → Fact) :
    evaluate check_213d3a933594_7 f = .opposed ↔ Opposed check_213d3a933594_7 f :=
  opposed_iff _ _
example : probes check_213d3a933594_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会以及计划生育协会等社会团体、企业事业组织和公民应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_213d3a933594_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会以及计划生育协会等社会团体、企业事业组织和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_213d3a933594_8 (e : Evidence) :
    review check_213d3a933594_8 e = .met ↔ fulfilled check_213d3a933594_8 e :=
  met_iff check_213d3a933594_8 e
example : tests check_213d3a933594_8 =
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

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第九条（节选）　县级以上人民政府应当根据上一级人民政府人口发展规划，结合当地实际情况编制本行政区域人口发展规划，将其纳入国民经济和社会发展计划，并根据人口发展规划，制定人口与计划生育实施方案并组织实施。
县级以上职责
-/
def check_213d3a933594_9 : Rule := ⟨.countyUp, "县级以上人民政府", "根据上一级人民政府人口发展规划，结合当地实际情况编制本行政区域人口发展规划，将其纳入国民经济和社会发展计划，并根据人口发展规划，制定人口与计划生育实施方案并组织实施", false⟩
theorem rule_213d3a933594_9 (xs : List Entry) :
    review check_213d3a933594_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_9 x :=
  witness _ _
example : tests check_213d3a933594_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十九条（节选）　县级以上人民政府应当按照国家规定，采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_213d3a933594_29 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家规定，采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_213d3a933594_29 (xs : List Entry) :
    review check_213d3a933594_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_29 x :=
  witness _ _
example : tests check_213d3a933594_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十条（节选）　县级以上人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_213d3a933594_30 : Rule := ⟨.countyUp, "县级以上人民政府", "综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_213d3a933594_30 (xs : List Entry) :
    review check_213d3a933594_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_30 x :=
  witness _ _
example : tests check_213d3a933594_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十一条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。
县级以上职责
-/
def check_213d3a933594_31 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施", false⟩
theorem rule_213d3a933594_31 (xs : List Entry) :
    review check_213d3a933594_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_31 x :=
  witness _ _
example : tests check_213d3a933594_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十二条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_213d3a933594_32 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_213d3a933594_32 (xs : List Entry) :
    review check_213d3a933594_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_32 x :=
  witness _ _
example : tests check_213d3a933594_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十条（节选）　乡镇人民政府或者街道办事处应当指导村（居）民委员会做好人口与计划生育的宣传、教育、咨询、服务、统计等工作。
正向行为及其限定核对
-/
def check_213d3a933594_10 : Rule :=
  ⟨"乡镇人民政府或者街道办事处", .duty, none, "指导", "村（居）民委员会做好人口与计划生育的宣传、教育、咨询、服务、统计等工作"⟩
theorem rule_213d3a933594_10 (e : Evidence) :
    review check_213d3a933594_10 e = .fulfilled ∨ review check_213d3a933594_10 e = .exercised ∨
      review check_213d3a933594_10 e = .prohibited ↔ occurred check_213d3a933594_10 e :=
  event_iff check_213d3a933594_10 e
example : tests check_213d3a933594_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十三条（节选）　机关、社会团体、企业事业组织和其他组织应当做好本单位的人口与计划生育工作，
正向行为及其限定核对
-/
def check_213d3a933594_13 : Rule :=
  ⟨"机关、社会团体、企业事业组织和其他组织", .duty, none, "做好", "本单位的人口与计划生育工作"⟩
theorem rule_213d3a933594_13 (e : Evidence) :
    review check_213d3a933594_13 e = .fulfilled ∨ review check_213d3a933594_13 e = .exercised ∨
      review check_213d3a933594_13 e = .prohibited ↔ occurred check_213d3a933594_13 e :=
  event_iff check_213d3a933594_13 e
example : tests check_213d3a933594_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十一条（节选）　人力资源社会保障、医疗保障、公安、民政、统计等主管部门应当结合各自的工作特点，与卫生健康主管部门相互通报有关人口与计划生育信息，实现信息资源共享。
明示主体的整句履行义务
-/
def check_213d3a933594_11 : Rule :=
  ⟨"人力资源社会保障、医疗保障、公安、民政、统计等主管部门", "人力资源社会保障、医疗保障、公安、民政、统计等主管部门", "", "结合各自的工作特点，与卫生健康主管部门相互通报有关人口与计划生育信息，实现信息资源共享", .duty⟩
theorem rule_213d3a933594_11 (e : Evidence) :
    review check_213d3a933594_11 e = outcome check_213d3a933594_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_213d3a933594_11.context = .yes ∧ e.party check_213d3a933594_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213d3a933594_11.action = .yes ∧ qualification check_213d3a933594_11 e = .yes :=
  review_iff check_213d3a933594_11 e
example : tests check_213d3a933594_11 =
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

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十二条（节选）　卫生健康、教育、科技、文化广电、民政、医疗保障、民族、新闻出版等主管部门应当结合各自的特点，组织开展人口与计划生育宣传教育，
结合特定情况办理
-/
def check_213d3a933594_12 : Rule := ⟨"卫生健康、教育、科技、文化广电、民政、医疗保障、民族、新闻出版等主管部门", .consider, "结合各自的特点", "组织开展人口与计划生育宣传教育"⟩
theorem rule_213d3a933594_12 (e : Evidence) :
    review check_213d3a933594_12 e = .missing ↔ gap check_213d3a933594_12 e :=
  gap_iff check_213d3a933594_12 e
example : tests check_213d3a933594_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十四条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主，纳入现居住地的日常管理。
指定主体共同办理的核对
-/
def check_213d3a933594_14 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地的人民政府", "共同负责管理，以现居住地为主，纳入现居住地的日常管理", .coordination⟩
theorem rule_213d3a933594_14 (e : Evidence) :
    completed check_213d3a933594_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_213d3a933594_14.scope = .yes ∧
    e.identity check_213d3a933594_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_213d3a933594_14.office check_213d3a933594_14.task = .yes ∧
    e.recorded check_213d3a933594_14.office check_213d3a933594_14.task = .yes ∧ routeCheck check_213d3a933594_14.route e = .yes :=
  completed_iff check_213d3a933594_14 e
example : tests check_213d3a933594_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十五条（节选）　符合下列情形之一的，可以再生育子女：（一）有子女死亡的；（二）有子女经鉴定为残疾，医学上认为适宜再生育的。
择一事由和适用性核对
-/
def check_213d3a933594_15 : Rule :=
  ⟨"符合下列情形之一的，可以再生育子女：", .trigger, "有子女死亡的", "有子女经鉴定为残疾，医学上认为适宜再生育的", []⟩
theorem rule_213d3a933594_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_213d3a933594_15 s xs = hit check_213d3a933594_15.mode ↔
      s = .yes ∧ xs.length = count check_213d3a933594_15 ∧ witness check_213d3a933594_15.mode ∈ xs :=
  hit_iff check_213d3a933594_15 s xs
example : tests check_213d3a933594_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十六条（节选）　归侨、侨眷的生育，夫妻一方为香港特别行政区居民、澳门特别行政区居民、台湾地区居民的生育，外国公民的生育，以及户籍在本省但居住在境外的公民的生育，依照国家的有关规定执行。
按明文援引核对办理
-/
def check_213d3a933594_16 : Rule :=
  ⟨"归侨、侨眷的生育，夫妻一方为香港特别行政区居民、澳门特别行政区居民、台湾地区居民的生育，外国公民的生育，以及户籍在本省但居住在境外的公民的生育，", "依照", "国家的有关规定", "执行", .direct⟩
theorem rule_213d3a933594_16 (e : Evidence) :
    review check_213d3a933594_16 e = success check_213d3a933594_16.mode ↔
    e.scope check_213d3a933594_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_213d3a933594_16.authority = .yes ∧ e.version check_213d3a933594_16.authority = .yes ∧
    route check_213d3a933594_16 e = .yes ∧ e.performed check_213d3a933594_16.act = .yes ∧
    e.conformity check_213d3a933594_16.authority check_213d3a933594_16.act = .yes :=
  success_iff check_213d3a933594_16 e
example : tests check_213d3a933594_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十一条（节选）　城镇从业人员已参加生育保险的，依照生育保险的有关规定执行。
按明文援引核对办理
-/
def check_213d3a933594_21 : Rule :=
  ⟨"城镇从业人员已参加生育保险的，", "依照", "生育保险的有关规定", "执行", .direct⟩
theorem rule_213d3a933594_21 (e : Evidence) :
    review check_213d3a933594_21 e = success check_213d3a933594_21.mode ↔
    e.scope check_213d3a933594_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_213d3a933594_21.authority = .yes ∧ e.version check_213d3a933594_21.authority = .yes ∧
    route check_213d3a933594_21 e = .yes ∧ e.performed check_213d3a933594_21.act = .yes ∧
    e.conformity check_213d3a933594_21.authority check_213d3a933594_21.act = .yes :=
  success_iff check_213d3a933594_21 e
example : tests check_213d3a933594_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十四条（节选）　外省流动人口的独生子女父母奖励费，按照国家有关规定办理。
按明文援引核对办理
-/
def check_213d3a933594_34 : Rule :=
  ⟨"外省流动人口的独生子女父母奖励费，", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_213d3a933594_34 (e : Evidence) :
    review check_213d3a933594_34 e = success check_213d3a933594_34.mode ↔
    e.scope check_213d3a933594_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_213d3a933594_34.authority = .yes ∧ e.version check_213d3a933594_34.authority = .yes ∧
    route check_213d3a933594_34 e = .yes ∧ e.performed check_213d3a933594_34.act = .yes ∧
    e.conformity check_213d3a933594_34.authority check_213d3a933594_34.act = .yes :=
  success_iff check_213d3a933594_34 e
example : tests check_213d3a933594_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十七条（节选）　生育登记管理办法，依照本省有关规定执行。
单类引用要求核对
-/
def check_213d3a933594_17 : Rule :=
  ⟨"生育登记管理办法，", "依照本省有关规定", .provincial, none, "执行"⟩
theorem rule_213d3a933594_17 (e : Evidence) :
    review check_213d3a933594_17 e = .conforms ↔ aligned check_213d3a933594_17 e :=
  aligned_iff check_213d3a933594_17 e
example : tests check_213d3a933594_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十八条（节选）　医疗卫生机构为新生儿出具出生医学证明，应当同时填写生育登记报告，并定期向所在地市、县(区)、自治县人民政府卫生健康主管部门报告。
并列时效核对
-/
def check_213d3a933594_18 : Rule := ⟨"医疗卫生机构为新生儿出具出生医学证明，", "同时填写生育登记报告", .timing "定期", "向所在地市、县(区)、自治县人民政府卫生健康主管部门报告"⟩
theorem rule_213d3a933594_18 (e : Evidence) :
    review check_213d3a933594_18 e = .met ↔ fulfilled check_213d3a933594_18 e :=
  met_iff check_213d3a933594_18 e
example : tests check_213d3a933594_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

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

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第十九条（节选）　各级人民政府应当采取措施，建立健全计划生育服务网络，并纳入区域卫生规划，提高计划生育服务水平，保障公民的生殖健康。
各级职责
-/
def check_213d3a933594_19 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，建立健全计划生育服务网络，并纳入区域卫生规划，提高计划生育服务水平，保障公民的生殖健康", false⟩
theorem rule_213d3a933594_19 (xs : List Entry) :
    review check_213d3a933594_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213d3a933594_19 x :=
  witness _ _
example : tests check_213d3a933594_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十条（节选）　医疗卫生机构应当针对育龄人群开展生殖健康服务和优生优育宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担优生优育、病残筛查、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_213d3a933594_20 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展生殖健康服务和优生优育宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担优生优育、病残筛查、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_213d3a933594_20 (e : Evidence) :
    review check_213d3a933594_20 e = outcome check_213d3a933594_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_213d3a933594_20.context = .yes ∧ e.party check_213d3a933594_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213d3a933594_20.action = .yes ∧ qualification check_213d3a933594_20 e = .yes :=
  review_iff check_213d3a933594_20 e
example : tests check_213d3a933594_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十二条（节选）　因计划生育技术服务事故丧失劳动能力的，由当地人民政府给予补助。
分句明示条件·完整前件与指定办理分支
-/
def check_213d3a933594_22 : Rule :=
  ⟨"因计划生育技术服务事故丧失劳动能力的", "由当地人民政府给予补助", .assignment⟩
theorem rule_213d3a933594_22 (e : Evidence) :
    applyRule check_213d3a933594_22 e = result check_213d3a933594_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213d3a933594_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213d3a933594_22.response = .yes :=
  triggered_iff check_213d3a933594_22 e
example : tests check_213d3a933594_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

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

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十三条（节选）　参加婚前医学检查和孕前优生健康检查的，用人单位应当给予一至二日的检查时间。
条件义务
-/
def check_213d3a933594_23 : Clause := .duty "参加婚前医学检查和孕前优生健康检查的" "用人单位" "给予一至二日的检查时间"
theorem rule_213d3a933594_23 (f : Key → Fact) :
    evaluate check_213d3a933594_23 f = .opposed ↔ Opposed check_213d3a933594_23 f :=
  opposed_iff _ _
example : probes check_213d3a933594_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十四条（节选）　各级卫生健康主管部门应当加强母婴保健工作，
加强工作
-/
def check_213d3a933594_24 : Rule := ⟨"各级卫生健康主管部门", .strengthen, "母婴保健工作"⟩
theorem rule_213d3a933594_24 (e : Evidence) :
    review check_213d3a933594_24 e = .missing ↔ gap check_213d3a933594_24 e :=
  gap_iff check_213d3a933594_24 e
example : tests check_213d3a933594_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十五条（节选）　禁止非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_213d3a933594_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠", .ban⟩
theorem rule_213d3a933594_25 (e : Evidence) :
    review check_213d3a933594_25 e = outcome check_213d3a933594_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_213d3a933594_25.context = .yes ∧ e.party check_213d3a933594_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213d3a933594_25.action = .yes ∧ qualification check_213d3a933594_25 e = .yes :=
  review_iff check_213d3a933594_25 e
example : tests check_213d3a933594_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十六条（节选）　依法登记
地方分句中的行为和依据核对
-/
def criteria_213d3a933594_26 : List String := ["法律依据"]
def meets_213d3a933594_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "登记" == some true &&
    (criteria_213d3a933594_26.all fun key => reviews "登记" key == some true)
theorem rule_213d3a933594_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_213d3a933594_26 a s e r = true ↔ a = true ∧ s = true ∧ e "登记" = some true ∧
    ∀ k ∈ criteria_213d3a933594_26, r "登记" k = some true := by
  simp [meets_213d3a933594_26, List.all_eq_true, and_assoc]
example : meets_213d3a933594_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_213d3a933594_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_213d3a933594_26 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_213d3a933594_26 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_213d3a933594_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第二十七条（节选）　产假期满后，女职工需要申请哺乳假的，按照国家和本省有关规定执行；
分句明示条件·完整前件与适用依据分支
-/
def check_213d3a933594_27 : Rule :=
  ⟨"产假期满后，女职工需要申请哺乳假的", "按照国家和本省有关规定执行", .referral⟩
theorem rule_213d3a933594_27 (e : Evidence) :
    applyRule check_213d3a933594_27 e = result check_213d3a933594_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213d3a933594_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213d3a933594_27.response = .yes :=
  triggered_iff check_213d3a933594_27 e
example : tests check_213d3a933594_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文
第三十三条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，由市、县(区)、自治县人民政府卫生健康主管部门发给《独生子女父母光荣证》。
领取《独生子女父母光荣证》的夫妻，自发证之日起每月领取不低于一百元的独生子女父母奖励费至子女年满十八周岁。
领取《独生子女父母光荣证》的夫妻，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
领取《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。各级人民政府应当建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
年满周岁 · 「年满十八周岁」
-/
def check_213d3a933594_33 := floorMet 18
theorem rule_213d3a933594_33 (actual : Nat) : check_213d3a933594_33 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_213d3a933594_33 17, check_213d3a933594_33 18, check_213d3a933594_33 19) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十五条（节选）　在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》的农村居民，享受下列奖励与优待：(一)在分配征用土地安置补助费和集体经济收入、享受集体福利、划分宅基地时增加一人份额；(二)在扶贫项目、资金、技术等方面予以照顾；(三)对报考省内普通高校、中等职业学校和普通高级中学的独生子女，给予加分照顾；(四)各级人民政府规定的其他奖励与优待。
按项核对政策支持
-/
def check_213d3a933594_35 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》的农村居民，享受下列奖励与优待：", .support, ["在分配征用土地安置补助费和集体经济收入、享受集体福利、划分宅基地时增加一人份额", "在扶贫项目、资金、技术等方面予以照顾", "对报考省内普通高校、中等职业学校和普通高级中学的独生子女，给予加分照顾", "各级人民政府规定的其他奖励与优待"]⟩
theorem rule_213d3a933594_35 (i : Nat) (e : Evidence) :
    review check_213d3a933594_35 i e = positive check_213d3a933594_35.mode ↔
    e.scope check_213d3a933594_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_213d3a933594_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_213d3a933594_35 i e
example : tests check_213d3a933594_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十六条（节选）　已领取《独生子女父母光荣证》的公民再生育子女的，终止相关待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_213d3a933594_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已领取《独生子女父母光荣证》的公民再生育子女的" && !excepted && true then some "终止相关待遇" else none
theorem rule_213d3a933594_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_213d3a933594_36 s c e stage).isSome = true ↔
    s = true ∧ c "已领取《独生子女父母光荣证》的公民再生育子女的" = true ∧ e = false := by
  simp [check_213d3a933594_36, and_assoc, apply_ite Option.isSome]
example : check_213d3a933594_36 true (fun _ => true) false 0 = some "终止相关待遇" := rfl
example : check_213d3a933594_36 true (fun _ => false) false 0 = none := rfl
example : check_213d3a933594_36 true (fun _ => true) true 0 = none := rfl
example : check_213d3a933594_36 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十七条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_213d3a933594_37 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_213d3a933594_37 (e : Evidence) :
    review check_213d3a933594_37 e = .missing ↔ gap check_213d3a933594_37 e :=
  gap_iff check_213d3a933594_37 e
example : tests check_213d3a933594_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十八条（节选）　公民实行计划生育手术，享受国家和本省规定的休假及待遇。
制度和政策行动的记录与成效分核
-/
def check_213d3a933594_38 : Rule :=
  ⟨"公民", ["实行"], "计划生育手术，享受国家和本省规定的休假及待遇"⟩
theorem rule_213d3a933594_38 (e : Evidence) (f : String → Fact) :
    ((review check_213d3a933594_38 e).1 = .recorded ↔
      check_213d3a933594_38.verbs ≠ [] ∧ e.scope check_213d3a933594_38.context = .yes ∧
      e.sameSubject check_213d3a933594_38.subject = .yes ∧
      ∀ v ∈ check_213d3a933594_38.verbs, e.measure v check_213d3a933594_38.subject = .yes) ∧
    review check_213d3a933594_38 {e with outcome := f} = ((review check_213d3a933594_38 e).1, f check_213d3a933594_38.subject) :=
  ⟨recorded_iff check_213d3a933594_38 e, outcome_independent check_213d3a933594_38 e f⟩
example : tests check_213d3a933594_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第三十九条（节选）　鼓励男方到女方家庭结婚落户。
鼓励事项
-/
def check_213d3a933594_39 : Rule := ⟨.encourage, "", none, "男方到女方家庭结婚落户"⟩
theorem rule_213d3a933594_39 (e : Evidence) (c : Claim) :
    review check_213d3a933594_39 e c = .matchesText ↔ applies check_213d3a933594_39 e c :=
  matches_iff check_213d3a933594_39 e c
example : tests check_213d3a933594_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十条（节选）　各级人民政府对在人口与计划生育工作中做出显著成绩的组织和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_213d3a933594_40 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对在人口与计划生育工作中做出显著成绩的组织和个人，给予表彰和奖励", .routine⟩
theorem rule_213d3a933594_40 (e : Evidence) :
    completed check_213d3a933594_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_213d3a933594_40.scope = .yes ∧
    e.identity check_213d3a933594_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_213d3a933594_40.office check_213d3a933594_40.task = .yes ∧
    e.recorded check_213d3a933594_40.office check_213d3a933594_40.task = .yes ∧ routeCheck check_213d3a933594_40.route e = .yes :=
  completed_iff check_213d3a933594_40 e
example : tests check_213d3a933594_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文
第四十一条　违反本条例规定，有下列行为之一的，由卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_213d3a933594_41 := inBand 1000000 3000000
theorem rule_213d3a933594_41 (fen : Nat) :
    check_213d3a933594_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_213d3a933594_41 999999, check_213d3a933594_41 1000000, check_213d3a933594_41 3000000, check_213d3a933594_41 3000001) =
    (false, true, true, false) := by decide

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文
第四十二条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_213d3a933594_42 := inBand 500000 5000000
theorem rule_213d3a933594_42 (fen : Nat) :
    check_213d3a933594_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_213d3a933594_42 499999, check_213d3a933594_42 500000, check_213d3a933594_42 5000000, check_213d3a933594_42 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十三条（节选）　计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照国家有关法律、行政法规的规定承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_213d3a933594_43 : Rule :=
  ⟨"计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的", "依照国家有关法律、行政法规的规定承担相应的法律责任", .liability⟩
theorem rule_213d3a933594_43 (e : Evidence) :
    inspectCase check_213d3a933594_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213d3a933594_43.situation = .yes ∧ e.responseScope check_213d3a933594_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213d3a933594_43.branch e = .yes ∧
    e.record check_213d3a933594_43.branch check_213d3a933594_43.response = .yes :=
  documented_iff check_213d3a933594_43 e
example : tests check_213d3a933594_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十四条（节选）　国家工作人员在计划生育工作中有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得：(一)侵犯公民人身权、财产权和其他合法权益的；(二)滥用职权、玩忽职守、徇私舞弊的；
按引导语核对前两项的归属
-/
def check_213d3a933594_44 : Rule :=
  ⟨"国家工作人员在计划生育工作中有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得", .member, "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的"⟩
theorem rule_213d3a933594_44 (e : Evidence) (i : Position) :
    review check_213d3a933594_44 e i = .listed ↔
    e.applies check_213d3a933594_44 i (words check_213d3a933594_44 i) = .yes ∧
    e.fact check_213d3a933594_44 i (words check_213d3a933594_44 i) = .yes :=
  positive_iff check_213d3a933594_44 e i
example : tests check_213d3a933594_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十五条（节选）　有下列行为之一的，由卫生健康主管部门给予批评教育并予以制止，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：(一)拒绝、阻碍卫生健康主管部门及其工作人员依法执行公务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_213d3a933594_45 : Rule :=
  ⟨"有下列行为之一的，由卫生健康主管部门给予批评教育并予以制止，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["拒绝、阻碍卫生健康主管部门及其工作人员依法执行公务的"]⟩
theorem rule_213d3a933594_45 (e : Evidence) :
    review check_213d3a933594_45 1 e = positive check_213d3a933594_45.mode ↔
    e.scope check_213d3a933594_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_213d3a933594_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_213d3a933594_45 1 e
set_option maxRecDepth 4096 in
example : tests check_213d3a933594_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_213d3a933594_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十六条（节选）　公民、法人或者其他组织认为行政机关在实施人口和计划生育管理过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_213d3a933594_46 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关在实施人口和计划生育管理过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_213d3a933594_46 (x : Request) :
    basis check_213d3a933594_46 x = .allowed ↔ established check_213d3a933594_46 x :=
  basis_iff check_213d3a933594_46 x
example : tests check_213d3a933594_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十七条（节选）　本条例具体应用中的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_213d3a933594_47 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_213d3a933594_47 (e : Evidence) :
    review check_213d3a933594_47 e = .matched ↔ confirmed check_213d3a933594_47 e :=
  matched_iff check_213d3a933594_47 e
example : tests check_213d3a933594_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《海南省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e96546c667bd6
原文节选
第四十八条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_213d3a933594_48 := reached 20031201
theorem rule_213d3a933594_48 (d : Nat) (h : check_213d3a933594_48 d) (later : Nat) (le : d ≤ later) :
    check_213d3a933594_48 later := reached_later h le
example : ¬ check_213d3a933594_48 20031130 ∧ check_213d3a933594_48 20031201 := by
  unfold check_213d3a933594_48 reached
  decide

end LocalLaw.Supplement
