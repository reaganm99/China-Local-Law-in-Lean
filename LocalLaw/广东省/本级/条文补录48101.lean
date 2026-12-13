import LocalLaw.ActionBasis
import LocalLaw.ActionRecords
import LocalLaw.Alternatives
import LocalLaw.AssignedOffices
import LocalLaw.BanRecords
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.Criteria
import LocalLaw.DraftingContext
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.Rectifications
import LocalLaw.ReferencedActs
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import Std

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，积极应对人口老龄化，维护公民的合法权益，促进人口长期均衡发展和社会进步，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0b95d224fbd4_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，积极应对人口老龄化，维护公民的合法权益，促进人口长期均衡发展和社会进步", ["中华人民共和国人口与计划生育法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_0b95d224fbd4_1 (e : Point → Fact) :
    review check_0b95d224fbd4_1 e = .consistent ↔
    e (.aim check_0b95d224fbd4_1.purpose) = .yes ∧ e (.localFacts check_0b95d224fbd4_1.locality) = .yes ∧
    (∀ s ∈ check_0b95d224fbd4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b95d224fbd4_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b95d224fbd4_1 e
example : tests check_0b95d224fbd4_1 =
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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二条（节选）　居住在本省行政区域内的中国公民和户籍在本省而居住在省外的公民，以及本省行政区域内的一切国家机关、社会团体、企业事业单位和群众自治组织应当遵守本条例。
遵守执行核对
-/
def check_0b95d224fbd4_2 : Rule := ⟨"居住在本省行政区域内的中国公民和户籍在本省而居住在省外的公民，以及本省行政区域内的一切国家机关、社会团体、企业事业单位和群众自治组织", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0b95d224fbd4_2 (e : Evidence) :
    review check_0b95d224fbd4_2 e = .unmet ↔ gap check_0b95d224fbd4_2 e :=
  gap_iff check_0b95d224fbd4_2 e
example : tests check_0b95d224fbd4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三条（节选）　人口与计划生育工作应当与增加妇女受教育和就业机会、增进妇女健康、提高妇女地位相结合。
结合关系核对
-/
def check_0b95d224fbd4_3 : Rule := ⟨"人口与计划生育工作", .relation, "与", "增加妇女受教育和就业机会、增进妇女健康、提高妇女地位", "相结合"⟩
theorem rule_0b95d224fbd4_3 (e : Evidence) :
    review check_0b95d224fbd4_3 e = .met ↔ fulfilled check_0b95d224fbd4_3 e :=
  met_iff check_0b95d224fbd4_3 e
example : tests check_0b95d224fbd4_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四条（节选）　夫妻双方有依法实行计划生育的义务，实行计划生育的合法权益受法律保护。
制度和政策行动的记录与成效分核
-/
def check_0b95d224fbd4_4 : Rule :=
  ⟨"夫妻双方有依法", ["实行"], "计划生育的义务，实行计划生育的合法权益受法律保护"⟩
theorem rule_0b95d224fbd4_4 (e : Evidence) (f : String → Fact) :
    ((review check_0b95d224fbd4_4 e).1 = .recorded ↔
      check_0b95d224fbd4_4.verbs ≠ [] ∧ e.scope check_0b95d224fbd4_4.context = .yes ∧
      e.sameSubject check_0b95d224fbd4_4.subject = .yes ∧
      ∀ v ∈ check_0b95d224fbd4_4.verbs, e.measure v check_0b95d224fbd4_4.subject = .yes) ∧
    review check_0b95d224fbd4_4 {e with outcome := f} = ((review check_0b95d224fbd4_4 e).1, f check_0b95d224fbd4_4.subject) :=
  ⟨recorded_iff check_0b95d224fbd4_4 e, outcome_independent check_0b95d224fbd4_4 e f⟩
example : tests check_0b95d224fbd4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十九条（节选）　对模范实行计划生育和在计划生育工作中做出显著成绩的单位和在职人员，给予表彰和物质奖励。
制度和政策行动的记录与成效分核
-/
def check_0b95d224fbd4_39 : Rule :=
  ⟨"对模范", ["实行"], "计划生育和在计划生育工作中做出显著成绩的单位和在职人员，给予表彰和物质奖励"⟩
theorem rule_0b95d224fbd4_39 (e : Evidence) (f : String → Fact) :
    ((review check_0b95d224fbd4_39 e).1 = .recorded ↔
      check_0b95d224fbd4_39.verbs ≠ [] ∧ e.scope check_0b95d224fbd4_39.context = .yes ∧
      e.sameSubject check_0b95d224fbd4_39.subject = .yes ∧
      ∀ v ∈ check_0b95d224fbd4_39.verbs, e.measure v check_0b95d224fbd4_39.subject = .yes) ∧
    review check_0b95d224fbd4_39 {e with outcome := f} = ((review check_0b95d224fbd4_39 e).1, f check_0b95d224fbd4_39.subject) :=
  ⟨recorded_iff check_0b95d224fbd4_39 e, outcome_independent check_0b95d224fbd4_39 e f⟩
example : tests check_0b95d224fbd4_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第五条（节选）　各级人民政府领导本行政区域内人口与计划生育工作，坚持和完善目标管理责任制。
指定主体实际经办的核对
-/
def check_0b95d224fbd4_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内人口与计划生育工作，坚持和完善目标管理责任制", .routine⟩
theorem rule_0b95d224fbd4_5 (e : Evidence) :
    completed check_0b95d224fbd4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b95d224fbd4_5.scope = .yes ∧
    e.identity check_0b95d224fbd4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b95d224fbd4_5.office check_0b95d224fbd4_5.task = .yes ∧
    e.recorded check_0b95d224fbd4_5.office check_0b95d224fbd4_5.task = .yes ∧ routeCheck check_0b95d224fbd4_5.route e = .yes :=
  completed_iff check_0b95d224fbd4_5 e
example : tests check_0b95d224fbd4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当结合各自的职责，做好有关人口与计划生育工作。
县级以上职责
-/
def check_0b95d224fbd4_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "结合各自的职责，做好有关人口与计划生育工作", false⟩
theorem rule_0b95d224fbd4_6 (xs : List Entry) :
    review check_0b95d224fbd4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_6 x :=
  witness _ _
example : tests check_0b95d224fbd4_6 .county .province .township =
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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第七条（节选）　村民委员会、居民委员会应当依法做好人口与计划生育工作。
村居委员会职责
-/
def check_0b95d224fbd4_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法做好人口与计划生育工作", false⟩
theorem rule_0b95d224fbd4_7 (xs : List Entry) :
    review check_0b95d224fbd4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_7 x :=
  witness _ _
example : tests check_0b95d224fbd4_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十五条（节选）　村（居）民委员会应当依法制定计划生育自治章程，报乡镇人民政府或者街道办事处备案。
村居委员会职责
-/
def check_0b95d224fbd4_15 : Rule := ⟨.committees, "村（居）民委员会", "依法制定计划生育自治章程，报乡镇人民政府或者街道办事处备案", false⟩
theorem rule_0b95d224fbd4_15 (xs : List Entry) :
    review check_0b95d224fbd4_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_15 x :=
  witness _ _
example : tests check_0b95d224fbd4_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、个体劳动者协会、私营企业协会、计划生育协会、人口学会等社会团体、企业事业单位和公民应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_0b95d224fbd4_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会、个体劳动者协会、私营企业协会、计划生育协会、人口学会等社会团体、企业事业单位和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_0b95d224fbd4_8 (e : Evidence) :
    review check_0b95d224fbd4_8 e = .met ↔ fulfilled check_0b95d224fbd4_8 e :=
  met_iff check_0b95d224fbd4_8 e
example : tests check_0b95d224fbd4_8 =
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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第九条（节选）　各级人民政府应当将人口与计划生育经费列入财政预算，保障人口与计划生育工作必要的经费，逐年提高人口与计划生育经费投入的总体水平。
各级职责
-/
def check_0b95d224fbd4_9 : Rule := ⟨.localLevels, "各级人民政府", "将人口与计划生育经费列入财政预算，保障人口与计划生育工作必要的经费，逐年提高人口与计划生育经费投入的总体水平", false⟩
theorem rule_0b95d224fbd4_9 (xs : List Entry) :
    review check_0b95d224fbd4_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_9 x :=
  witness _ _
example : tests check_0b95d224fbd4_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十七条（节选）　各级人民政府应当加强对适龄婚育、优生优育的宣传，引导社会各界尊重生育的社会价值，推动构建新型婚育文化。
各级职责
-/
def check_0b95d224fbd4_17 : Rule := ⟨.localLevels, "各级人民政府", "加强对适龄婚育、优生优育的宣传，引导社会各界尊重生育的社会价值，推动构建新型婚育文化", false⟩
theorem rule_0b95d224fbd4_17 (xs : List Entry) :
    review check_0b95d224fbd4_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_17 x :=
  witness _ _
example : tests check_0b95d224fbd4_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十四条（节选）　各级人民政府应当采取措施，保障公民享有计划生育服务的权利，提高公民的生殖健康水平。
各级职责
-/
def check_0b95d224fbd4_24 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，保障公民享有计划生育服务的权利，提高公民的生殖健康水平", false⟩
theorem rule_0b95d224fbd4_24 (xs : List Entry) :
    review check_0b95d224fbd4_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_24 x :=
  witness _ _
example : tests check_0b95d224fbd4_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十二条（节选）　各级人民政府应当采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
各级职责
-/
def check_0b95d224fbd4_32 : Rule := ⟨.localLevels, "各级人民政府", "采取财政、税收、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_0b95d224fbd4_32 (xs : List Entry) :
    review check_0b95d224fbd4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_32 x :=
  witness _ _
example : tests check_0b95d224fbd4_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十五条（节选）　各级人民政府应当推进优生优育全程服务，增强家庭科学育儿能力，提升婴幼儿预防接种和疾病防控服务质量，为婴幼儿的安全和健康提供保障。
各级职责
-/
def check_0b95d224fbd4_35 : Rule := ⟨.localLevels, "各级人民政府", "推进优生优育全程服务，增强家庭科学育儿能力，提升婴幼儿预防接种和疾病防控服务质量，为婴幼儿的安全和健康提供保障", false⟩
theorem rule_0b95d224fbd4_35 (xs : List Entry) :
    review check_0b95d224fbd4_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b95d224fbd4_35 x :=
  witness _ _
example : tests check_0b95d224fbd4_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十条（节选）　县级以上人民政府根据全国人口发展规划及上一级人民政府人口发展规划，结合当地实际情况，编制本行政区域的人口发展规划，将其纳入国民经济和社会发展计划，根据人口发展规划，制定人口与计划生育实施方案并组织实施。
明示公共机构与工作事项核对
-/
def check_0b95d224fbd4_10 : Rule :=
  ⟨"县级以上人民政府", "根据全国人口发展规划及上一级人民政府人口发展规划，结合当地实际情况，编制本行政区域的人口发展规划，将其纳入国民经济和社会发展计划，根据人口发展规划，制定人口与计划生育实施方案并组织实施", .responsible⟩
theorem rule_0b95d224fbd4_10 (e : Evidence) :
    review check_0b95d224fbd4_10 e = finding check_0b95d224fbd4_10.role true ↔ e.sameCase = true ∧
    e.identity check_0b95d224fbd4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b95d224fbd4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b95d224fbd4_10.office check_0b95d224fbd4_10.remit = .yes :=
  seen_iff check_0b95d224fbd4_10 e
example : tests check_0b95d224fbd4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十一条（节选）　兼职委员单位和兼职单位应当根据人口与计划生育职责分工，制定实施的具体措施。
依明示要求办理
-/
def check_0b95d224fbd4_11 : Rule := ⟨"兼职委员单位和兼职单位", .instruction, "根据人口与计划生育职责分工", "制定实施的具体措施"⟩
theorem rule_0b95d224fbd4_11 (e : Evidence) :
    review check_0b95d224fbd4_11 e = .missing ↔ gap check_0b95d224fbd4_11 e :=
  gap_iff check_0b95d224fbd4_11 e
example : tests check_0b95d224fbd4_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十二条（节选）　国家机关、社会团体、企业事业单位应当根据需要，设立计划生育工作机构或者配备计划生育工作人员，
实际情况和需要核对
-/
def check_0b95d224fbd4_12 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, .need, "根据需要", "设立计划生育工作机构或者配备计划生育工作人员"⟩
theorem rule_0b95d224fbd4_12 (e : Evidence) :
    review check_0b95d224fbd4_12 e = .matched ↔ confirmed check_0b95d224fbd4_12 e :=
  matched_iff check_0b95d224fbd4_12 e
example : tests check_0b95d224fbd4_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位应当做好本单位的人口与计划生育工作，接受所在地乡镇、街道卫生健康工作机构的业务指导和监督检查。
并列两项任务
-/
def check_0b95d224fbd4_13 : Rule := ⟨"国家机关、社会团体、企业事业单位", "做好本单位的人口与计划生育工作", "接受所在地乡镇、街道卫生健康工作机构的业务指导和监督检查", []⟩
theorem rule_0b95d224fbd4_13 (x : Record) :
    review check_0b95d224fbd4_13 x = .missing ↔ gap check_0b95d224fbd4_13 x :=
  missing_iff check_0b95d224fbd4_13 x
example : tests check_0b95d224fbd4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十四条（节选）　村（居）民委员会、大型厂矿、企业事业单位及流动人口聚居的地方可以建立计划生育协会，
同一记录可选事项核对
-/
def check_0b95d224fbd4_14 : Rule :=
  ⟨"村（居）民委员会、大型厂矿、企业事业单位及流动人口聚居的地方可以", true, .actBuild, "计划生育协会"⟩
theorem rule_0b95d224fbd4_14 (e : Evidence) :
    review check_0b95d224fbd4_14 e = .matched ↔ backed check_0b95d224fbd4_14 e :=
  matched_iff check_0b95d224fbd4_14 e
example : tests check_0b95d224fbd4_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十六条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地的卫生健康工作机构共同负责，以现居住地为主，纳入现居住地的日常管理。
事项与原文指定办理方
-/
def check_0b95d224fbd4_16 : Rule :=
  ⟨"流动人口的计划生育工作", "由其户籍所在地和现居住地的卫生健康工作机构共同负责，以现居住地为主，纳入现居住地的日常管理", .assignment⟩
theorem rule_0b95d224fbd4_16 (e : Evidence) :
    applyRule check_0b95d224fbd4_16 e = result check_0b95d224fbd4_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b95d224fbd4_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b95d224fbd4_16.response = .yes :=
  triggered_iff check_0b95d224fbd4_16 e
example : tests check_0b95d224fbd4_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第十八条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_0b95d224fbd4_18 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_0b95d224fbd4_18 (e : Evidence) (t : Term) :
    review check_0b95d224fbd4_18 e t = .stated ↔
    e.applies check_0b95d224fbd4_18 = .yes ∧ e.matchesTopic check_0b95d224fbd4_18 = .yes ∧
    (t = check_0b95d224fbd4_18.main ∨ check_0b95d224fbd4_18.paired = some t) :=
  stated_iff check_0b95d224fbd4_18 e t
example : tests check_0b95d224fbd4_18 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文
第十九条　有下列情形之一的，可以再生育：
（一）已生育三个子女的夫妻，经有关部门依法鉴定，其中有子女残疾，不能成长为正常劳动力，且医学上认为适宜再生育的，可以再生育一胎子女；
（二）子女死亡的，可以再生育至三个子女。
夫妻一方为本省户籍，另一方为其他省、自治区、直辖市户籍，有关再生育子女的规定不一致的，按照有利于当事人的原则适用。
列举情形之一 · 「有下列情形之一的，可以再生育：」
-/
def check_0b95d224fbd4_19 := review .alternative 2
theorem rule_0b95d224fbd4_19 (xs : List Item) :
    check_0b95d224fbd4_19 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_0b95d224fbd4_19 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_0b95d224fbd4_19 (List.replicate 2 .no) = .clear := by decide
example : check_0b95d224fbd4_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_0b95d224fbd4_19 (List.replicate 1 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十条（节选）　乡镇、街道卫生健康工作机构或者县级以上直属农林场负责生育登记工作，并通过加强政务数据共享、优化办事业务流程等方式推进生育登记服务便利化，具体办法由省人民政府卫生健康主管部门另行制定。
明示承办与办理环节
-/
def check_0b95d224fbd4_20 : Rule :=
  ⟨"乡镇、街道卫生健康工作机构或者县级以上直属农林场负责生育登记工作，并通过加强政务数据共享、优化办事业务流程等方式推进生育登记服务便利化，具体办法", false, .department, "省人民政府卫生健康主管部门", .drafting, "另行制定"⟩
theorem rule_0b95d224fbd4_20 (e : Evidence) :
    review check_0b95d224fbd4_20 e = .matched ↔ confirmed check_0b95d224fbd4_20 e :=
  matched_iff check_0b95d224fbd4_20 e
example : tests check_0b95d224fbd4_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十一条（节选）　归侨、侨眷的生育，户籍在本省但居住在境外的公民的生育，以及配偶是香港特别行政区居民、澳门特别行政区居民、台湾同胞、外国人在本省生育的，按照国家有关规定执行。
按明文援引核对办理
-/
def check_0b95d224fbd4_21 : Rule :=
  ⟨"归侨、侨眷的生育，户籍在本省但居住在境外的公民的生育，以及配偶是香港特别行政区居民、澳门特别行政区居民、台湾同胞、外国人在本省生育的，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_0b95d224fbd4_21 (e : Evidence) :
    review check_0b95d224fbd4_21 e = success check_0b95d224fbd4_21.mode ↔
    e.scope check_0b95d224fbd4_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b95d224fbd4_21.authority = .yes ∧ e.version check_0b95d224fbd4_21.authority = .yes ∧
    route check_0b95d224fbd4_21 e = .yes ∧ e.performed check_0b95d224fbd4_21.act = .yes ∧
    e.conformity check_0b95d224fbd4_21.authority check_0b95d224fbd4_21.act = .yes :=
  success_iff check_0b95d224fbd4_21 e
example : tests check_0b95d224fbd4_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十二条（节选）　实施避孕节育手术，应当保证受术者的安全。
正向行为及其限定核对
-/
def check_0b95d224fbd4_22 : Rule :=
  ⟨"实施避孕节育手术，", .duty, none, "保证", "受术者的安全"⟩
theorem rule_0b95d224fbd4_22 (e : Evidence) :
    review check_0b95d224fbd4_22 e = .fulfilled ∨ review check_0b95d224fbd4_22 e = .exercised ∨
      review check_0b95d224fbd4_22 e = .prohibited ↔ occurred check_0b95d224fbd4_22 e :=
  event_iff check_0b95d224fbd4_22 e
example : tests check_0b95d224fbd4_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十三条（节选）　禁止歧视、虐待生育女婴的妇女和不育的妇女。
直接禁止行为
-/
def check_0b95d224fbd4_23 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_0b95d224fbd4_23 (e : Evidence) :
    review check_0b95d224fbd4_23 e = .conflict ↔ conflictFacts check_0b95d224fbd4_23 e :=
  conflict_iff check_0b95d224fbd4_23 e
example : tests check_0b95d224fbd4_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十五条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、出生缺陷筛查、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b95d224fbd4_25 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、出生缺陷筛查、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_0b95d224fbd4_25 (e : Evidence) :
    review check_0b95d224fbd4_25 e = outcome check_0b95d224fbd4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b95d224fbd4_25.context = .yes ∧ e.party check_0b95d224fbd4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b95d224fbd4_25.action = .yes ∧ qualification check_0b95d224fbd4_25 e = .yes :=
  review_iff check_0b95d224fbd4_25 e
example : tests check_0b95d224fbd4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十九条（节选）　县级以上人民政府卫生健康、药品监督管理等主管部门，应当按照各自职责，制定胚胎、胎儿性别鉴定，终止妊娠手术和终止妊娠药品的管理制度，并对本行政区域内胚胎、胎儿性别鉴定，终止妊娠手术和终止妊娠药品等实施监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b95d224fbd4_29 : Rule :=
  ⟨"县级以上人民政府卫生健康、药品监督管理等主管部门，", "本分句依上下文确定的适用主体", "", "按照各自职责，制定胚胎、胎儿性别鉴定，终止妊娠手术和终止妊娠药品的管理制度，并对本行政区域内胚胎、胎儿性别鉴定，终止妊娠手术和终止妊娠药品等实施监督管理", .duty⟩
theorem rule_0b95d224fbd4_29 (e : Evidence) :
    review check_0b95d224fbd4_29 e = outcome check_0b95d224fbd4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b95d224fbd4_29.context = .yes ∧ e.party check_0b95d224fbd4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b95d224fbd4_29.action = .yes ∧ qualification check_0b95d224fbd4_29 e = .yes :=
  review_iff check_0b95d224fbd4_29 e
example : tests check_0b95d224fbd4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十六条（节选）　具体办法按省有关规定执行。
明列依据与办理记录核对
-/
def check_0b95d224fbd4_26 : Rule :=
  ⟨"具体办法", .record, .rule, "按省有关规定", "执行"⟩
theorem rule_0b95d224fbd4_26 (e : Evidence) :
    review check_0b95d224fbd4_26 e = .matched ↔ confirmed check_0b95d224fbd4_26 e :=
  matched_iff check_0b95d224fbd4_26 e
example : tests check_0b95d224fbd4_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十七条（节选）　县级以上人民政府成立节育手术并发症医学鉴定组织，负责节育手术并发症鉴定工作。
同一办理主体的机构身份与职责记录
-/
def check_0b95d224fbd4_27 : Rule :=
  ⟨"县级以上人民政府成立节育手术并发症医学鉴定组织", "节育手术并发症鉴定工作", .responsible⟩
theorem rule_0b95d224fbd4_27 (e : Evidence) :
    review check_0b95d224fbd4_27 e = finding check_0b95d224fbd4_27.role true ↔ e.sameCase = true ∧
    e.identity check_0b95d224fbd4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b95d224fbd4_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b95d224fbd4_27.office check_0b95d224fbd4_27.remit = .yes :=
  seen_iff check_0b95d224fbd4_27 e
example : tests check_0b95d224fbd4_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第二十八条（节选）　因接受国家规定基本项目的节育手术出现并发症的，由县级以上节育手术并发症医学鉴定组织鉴定，并由县级以上人民政府卫生健康主管部门审核确定后，指定医疗卫生机构治疗。
分句明示条件·完整前件与指定办理分支
-/
def check_0b95d224fbd4_28 : Rule :=
  ⟨"因接受国家规定基本项目的节育手术出现并发症的", "由县级以上节育手术并发症医学鉴定组织鉴定，并由县级以上人民政府卫生健康主管部门审核确定后，指定医疗卫生机构治疗", .assignment⟩
theorem rule_0b95d224fbd4_28 (e : Evidence) :
    applyRule check_0b95d224fbd4_28 e = result check_0b95d224fbd4_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b95d224fbd4_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b95d224fbd4_28.response = .yes :=
  triggered_iff check_0b95d224fbd4_28 e
example : tests check_0b95d224fbd4_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十一条（节选）　在规定假期内照发工资，不影响福利待遇和全勤评奖。
分项核对（假期待遇）
-/
-- 只核对法定假期内照发工资、福利待遇和全勤评奖不受影响的缺项。
def appliesTo_0b95d224fbd4_31 (inLeave wages welfare attendanceAward : Bool) : Bool :=
  inLeave && (!wages || (!welfare || !attendanceAward))
theorem rule_0b95d224fbd4_31 (inLeave wages welfare attendanceAward : Bool) :
    appliesTo_0b95d224fbd4_31 inLeave wages welfare attendanceAward = true ↔ inLeave = true ∧ (wages = false ∨ (welfare = false ∨ attendanceAward = false)) := by
  simp [appliesTo_0b95d224fbd4_31]
example : appliesTo_0b95d224fbd4_31 true true true false = true := by decide
example : appliesTo_0b95d224fbd4_31 true true false true = true := by decide
example : appliesTo_0b95d224fbd4_31 true true false false = true := by decide
example : appliesTo_0b95d224fbd4_31 true false true true = true := by decide
example : appliesTo_0b95d224fbd4_31 true false true false = true := by decide
example : appliesTo_0b95d224fbd4_31 true true true true = false := by decide
example : appliesTo_0b95d224fbd4_31 false true true true = false := by decide
example : appliesTo_0b95d224fbd4_31 false true true false = false := by decide
example : appliesTo_0b95d224fbd4_31 false true false true = false := by decide
example : appliesTo_0b95d224fbd4_31 false true false false = false := by decide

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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十三条（节选）　在幼儿园规划与建设时，应当统筹规划托班学位建设。
阶段义务
-/
def check_0b95d224fbd4_33 : Clause := .duty "在幼儿园规划与建设时" "" "统筹规划托班学位建设"
theorem rule_0b95d224fbd4_33 (f : Key → Fact) :
    evaluate check_0b95d224fbd4_33 f = .opposed ↔ Opposed check_0b95d224fbd4_33 f :=
  opposed_iff _ _
example : probes check_0b95d224fbd4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十四条（节选）　已建成的城镇小区没有规划配套，或者已规划配套但不能满足实际需求的，县级以上人民政府应当通过补建、改建或者就近新建、置换、购置、租赁等方式解决。
条件履责分支核对
-/
def check_0b95d224fbd4_34 : Rule := ⟨"已建成的城镇小区没有规划配套，或者已规划配套但不能满足实际需求的", .caseFact, "县级以上人民政府", .duty, "通过补建、改建或者就近新建、置换、购置、租赁等方式解决"⟩
theorem rule_0b95d224fbd4_34 (e : Evidence) :
    favorable (review check_0b95d224fbd4_34 e) ↔ supported check_0b95d224fbd4_34 e :=
  review_iff check_0b95d224fbd4_34 e
example : tests check_0b95d224fbd4_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文
第三十六条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的本省户籍夫妻，享受以下优待奖励补助：
（一）属于职工和城镇居民的，从领取独生子女父母光荣证之日起至子女十四周岁止，每月发给独生子女保健费十元，并可以给予适当奖励。独生子女保健费和奖励金由夫妻双方所在单位各负担百分之五十。职工以外的其他人员由当地人民政府统筹解决。对于城镇居民中的独生子女父母，男性满六十周岁、女性满五十五周岁始，按一定标准发放计划生育奖励金；
（二）属于农村居民的，由当地人民政府给予奖励或者办理养老保险；
（三）独生子女死亡、伤残后未再生育的夫妻，由人民政府给予一定的扶助金；
（四）就业、住房、救助及子女教育、医疗等方面，在同等条件下优先照顾；
（五）年满六十周岁，用人单位应当给予其子女每年五日的护理假；患病住院治疗的，给予其子女每年累计不超过十五日的护理假。
年满周岁 · 「年满六十周岁」
-/
def check_0b95d224fbd4_36 := floorMet 60
theorem rule_0b95d224fbd4_36 (actual : Nat) : check_0b95d224fbd4_36 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_0b95d224fbd4_36 59, check_0b95d224fbd4_36 60, check_0b95d224fbd4_36 61) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十七条（节选）　各级人民政府对在国家提倡一对夫妻生育一个子女期间的农村独生子女户和纯生二女结扎户，应当根据本地实际情况制定优待奖励补助办法。
遵照依据核对
-/
def check_0b95d224fbd4_37 : Rule := ⟨"各级人民政府对在国家提倡一对夫妻生育一个子女期间的农村独生子女户和纯生二女结扎户，", .source, "根据", "本地实际情况", "制定优待奖励补助办法"⟩
theorem rule_0b95d224fbd4_37 (e : Evidence) :
    review check_0b95d224fbd4_37 e = .met ↔ fulfilled check_0b95d224fbd4_37 e :=
  met_iff check_0b95d224fbd4_37 e
example : tests check_0b95d224fbd4_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第三十八条（节选）　农村男方到独生女方家结婚落户，以及独生女户、纯生二女结扎户的夫妻户籍随女儿迁入女婿所在村并居住的，享有与所在村居民同等待遇，任何人不得阻挠和歧视。
单项禁止记录核对
-/
def check_0b95d224fbd4_38 : Rule :=
  ⟨"农村男方到独生女方家结婚落户，以及独生女户、纯生二女结扎户的夫妻户籍随女儿迁入女婿所在村并居住的，享有与所在村居民同等待遇，任何人", ["不得阻挠和歧视"]⟩
theorem rule_0b95d224fbd4_38 (e : Evidence) :
    (review check_0b95d224fbd4_38 e = .noneOccurred ↔
      check_0b95d224fbd4_38.prohibitions ≠ [] ∧ e.scope check_0b95d224fbd4_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0b95d224fbd4_38.prohibitions, e.occurred s = .no) ∧
    (review check_0b95d224fbd4_38 e = .prohibitedSeen ↔
      check_0b95d224fbd4_38.prohibitions ≠ [] ∧ e.scope check_0b95d224fbd4_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0b95d224fbd4_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_0b95d224fbd4_38 e
example : tests check_0b95d224fbd4_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文
第四十条　有下列行为之一的，由县级以上人民政府卫生健康主管部门依据职权责令改正，给予警告，没收违法所得；属国家工作人员的，给予开除处分；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胚胎、胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_0b95d224fbd4_40 := inBand 1000000 3000000
theorem rule_0b95d224fbd4_40 (fen : Nat) :
    check_0b95d224fbd4_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b95d224fbd4_40 999999, check_0b95d224fbd4_40 1000000, check_0b95d224fbd4_40 3000000, check_0b95d224fbd4_40 3000001) =
    (false, true, true, false) := by decide

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文
第四十一条　组织进行非医学需要的胚胎、胎儿性别鉴定或者选择性别的人工终止妊娠的，由县级以上人民政府卫生健康主管部门没收违法所得，并处二万元以上三万元以下罚款；属国家工作人员的，给予开除处分。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_0b95d224fbd4_41 := inBand 2000000 3000000
theorem rule_0b95d224fbd4_41 (fen : Nat) :
    check_0b95d224fbd4_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_0b95d224fbd4_41 1999999, check_0b95d224fbd4_41 2000000, check_0b95d224fbd4_41 3000000, check_0b95d224fbd4_41 3000001) =
    (false, true, true, false) := by decide

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文
第四十二条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0b95d224fbd4_42 := inBand 500000 5000000
theorem rule_0b95d224fbd4_42 (fen : Nat) :
    check_0b95d224fbd4_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0b95d224fbd4_42 499999, check_0b95d224fbd4_42 500000, check_0b95d224fbd4_42 5000000, check_0b95d224fbd4_42 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四十三条（节选）　计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，依照有关法律、法规的规定承担相应的法律责任。
两类引用要求核对
-/
def check_0b95d224fbd4_43 : Rule :=
  ⟨"计划生育技术服务人员违章操作或者延误抢救、诊治，造成严重后果的，", "依照有关法律、法规的规定", .laws, (some .regulations), "承担相应的法律责任"⟩
theorem rule_0b95d224fbd4_43 (e : Evidence) :
    review check_0b95d224fbd4_43 e = .conforms ↔ aligned check_0b95d224fbd4_43 e :=
  aligned_iff check_0b95d224fbd4_43 e
example : tests check_0b95d224fbd4_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四十四条（节选）　国家机关工作人员在计划生育工作中，有下列行为之一的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）侵犯公民人身权、财产权和其他合法权益的；（二）滥用职权、玩忽职守、徇私舞弊的；（三）索取、收受贿赂的；（四）截留、克扣、挪用、贪污计划生育经费的。
列举行为择一核对
-/
def check_0b95d224fbd4_44 : Rule := ⟨"国家机关工作人员在计划生育工作中，有", "下列行为之一的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任",
    "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的", ["索取、收受贿赂的", "截留、克扣、挪用、贪污计划生育经费的"], none⟩
theorem rule_0b95d224fbd4_44 (e : Evidence) :
    review check_0b95d224fbd4_44 e = .triggered ↔ hit check_0b95d224fbd4_44 e :=
  hit_iff check_0b95d224fbd4_44 e
example : tests check_0b95d224fbd4_44 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四十五条（节选）　用人单位不落实本条例规定假期的，由县级以上人民政府人力资源社会保障主管部门责令改正。
责令事项核对
-/
def check_0b95d224fbd4_45 : Rule := ⟨"用人单位不落实本条例规定假期的", "县级以上人民政府人力资源社会保障主管部门", "", .unmarked, "改正"⟩
theorem rule_0b95d224fbd4_45 (e : Evidence) :
    review check_0b95d224fbd4_45 e = .matched ↔ matched check_0b95d224fbd4_45 e :=
  matched_iff check_0b95d224fbd4_45 e
example : tests check_0b95d224fbd4_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四十六条（节选）　公民、法人和其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0b95d224fbd4_46 : Rule := ⟨.may, some "公民、法人和其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0b95d224fbd4_46 (x : Request) :
    basis check_0b95d224fbd4_46 x = .allowed ↔ established check_0b95d224fbd4_46 x :=
  basis_iff check_0b95d224fbd4_46 x
example : tests check_0b95d224fbd4_46 =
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

/- 《广东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c92e623844
原文节选
第四十七条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b95d224fbd4_47 := reached 20160101
theorem rule_0b95d224fbd4_47 (d : Nat) (h : check_0b95d224fbd4_47 d) (later : Nat) (le : d ≤ later) :
    check_0b95d224fbd4_47 later := reached_later h le
example : ¬ check_0b95d224fbd4_47 20151231 ∧ check_0b95d224fbd4_47 20160101 := by
  unfold check_0b95d224fbd4_47 reached
  decide

end LocalLaw.Supplement
