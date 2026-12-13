import LocalLaw.AssignedOffices
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.DraftingContext
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OptionRoutes
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.Procedure
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.SeparateClauses
import Std

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第一条（节选）　为了满足人民群众托育服务需求，完善托育服务体系，规范托育服务行为，促进托育服务健康发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f9b70926bf3f_1 : Rule :=
  ⟨"满足人民群众托育服务需求，完善托育服务体系，规范托育服务行为，促进托育服务健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f9b70926bf3f_1 (e : Point → Fact) :
    review check_f9b70926bf3f_1 e = .consistent ↔
    e (.aim check_f9b70926bf3f_1.purpose) = .yes ∧ e (.localFacts check_f9b70926bf3f_1.locality) = .yes ∧
    (∀ s ∈ check_f9b70926bf3f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9b70926bf3f_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9b70926bf3f_1 e
example : tests check_f9b70926bf3f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二条（节选）　法律、法规和国家有关规定对举办家庭托育点提供托育服务另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_f9b70926bf3f_2 : Rule :=
  ⟨"法律、法规和国家有关规定对举办家庭托育点提供托育服务另有规定的", "从其规定", .referral⟩
theorem rule_f9b70926bf3f_2 (e : Evidence) :
    applyRule check_f9b70926bf3f_2 e = result check_f9b70926bf3f_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9b70926bf3f_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9b70926bf3f_2.response = .yes :=
  triggered_iff check_f9b70926bf3f_2 e
example : tests check_f9b70926bf3f_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三条（节选）　托育服务坚持政府主导、社会参与、普惠多元、安全优质、方便可及的原则，遵循婴幼儿身心发展规律，促进婴幼儿健康成长。
制度和政策行动的记录与成效分核
-/
def check_f9b70926bf3f_3 : Rule :=
  ⟨"托育服务", ["坚持"], "政府主导、社会参与、普惠多元、安全优质、方便可及的原则，遵循婴幼儿身心发展规律，促进婴幼儿健康成长"⟩
theorem rule_f9b70926bf3f_3 (e : Evidence) (f : String → Fact) :
    ((review check_f9b70926bf3f_3 e).1 = .recorded ↔
      check_f9b70926bf3f_3.verbs ≠ [] ∧ e.scope check_f9b70926bf3f_3.context = .yes ∧
      e.sameSubject check_f9b70926bf3f_3.subject = .yes ∧
      ∀ v ∈ check_f9b70926bf3f_3.verbs, e.measure v check_f9b70926bf3f_3.subject = .yes) ∧
    review check_f9b70926bf3f_3 {e with outcome := f} = ((review check_f9b70926bf3f_3 e).1, f check_f9b70926bf3f_3.subject) :=
  ⟨recorded_iff check_f9b70926bf3f_3 e, outcome_independent check_f9b70926bf3f_3 e f⟩
example : tests check_f9b70926bf3f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四条（节选）　鼓励和引导社会力量兴办托育机构。
政策表述与事项
-/
def check_f9b70926bf3f_4 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量兴办托育机构"⟩
theorem rule_f9b70926bf3f_4 (e : Evidence) (cs : List Claim) :
    review check_f9b70926bf3f_4 e cs = .matchesText ↔ applies check_f9b70926bf3f_4 e cs :=
  matches_iff check_f9b70926bf3f_4 e cs
example : tests check_f9b70926bf3f_4 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十八条（节选）　鼓励本市各级人民政府通过发放托育服务消费券等方式，降低婴幼儿家庭托育服务成本。
政策表述与事项
-/
def check_f9b70926bf3f_28 : Rule := ⟨"", [.encourage], .none, "本市各级人民政府通过发放托育服务消费券等方式，降低婴幼儿家庭托育服务成本"⟩
theorem rule_f9b70926bf3f_28 (e : Evidence) (cs : List Claim) :
    review check_f9b70926bf3f_28 e cs = .matchesText ↔ applies check_f9b70926bf3f_28 e cs :=
  matches_iff check_f9b70926bf3f_28 e cs
example : tests check_f9b70926bf3f_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十一条（节选）　鼓励并支持医疗卫生机构提供医育结合托育服务，指导托育机构开展膳食营养、体格锻炼、疾病预防等方面的卫生保健工作。
政策表述与事项
-/
def check_f9b70926bf3f_31 : Rule := ⟨"", [.encourage, .support], .none, "医疗卫生机构提供医育结合托育服务，指导托育机构开展膳食营养、体格锻炼、疾病预防等方面的卫生保健工作"⟩
theorem rule_f9b70926bf3f_31 (e : Evidence) (cs : List Claim) :
    review check_f9b70926bf3f_31 e cs = .matchesText ↔ applies check_f9b70926bf3f_31 e cs :=
  matches_iff check_f9b70926bf3f_31 e cs
example : tests check_f9b70926bf3f_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当组织推进辖区内托育服务工作。
乡镇和街道职责
-/
def check_f9b70926bf3f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织推进辖区内托育服务工作", false⟩
theorem rule_f9b70926bf3f_5 (xs : List Entry) :
    review check_f9b70926bf3f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9b70926bf3f_5 x :=
  witness _ _
example : tests check_f9b70926bf3f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当根据辖区人口结构、托育服务需求以及社区公共服务设施等资源配置情况，合理设置托育机构。
乡镇和街道职责
-/
def check_f9b70926bf3f_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据辖区人口结构、托育服务需求以及社区公共服务设施等资源配置情况，合理设置托育机构", false⟩
theorem rule_f9b70926bf3f_11 (xs : List Entry) :
    review check_f9b70926bf3f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9b70926bf3f_11 x :=
  witness _ _
example : tests check_f9b70926bf3f_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第六条（节选）　教育、机构编制、发展改革、公安、民政、财政、人力资源社会保障、自然资源规划、住房城乡建设、生态环境、应急管理、市场监督管理、数据、税务、消防救援等部门和单位应当按照各自职责，共同做好托育服务相关工作。
依明示要求办理
-/
def check_f9b70926bf3f_6 : Rule := ⟨"教育、机构编制、发展改革、公安、民政、财政、人力资源社会保障、自然资源规划、住房城乡建设、生态环境、应急管理、市场监督管理、数据、税务、消防救援等部门和单位", .instruction, "按照各自职责", "共同做好托育服务相关工作"⟩
theorem rule_f9b70926bf3f_6 (e : Evidence) :
    review check_f9b70926bf3f_6 e = .missing ↔ gap check_f9b70926bf3f_6 e :=
  gap_iff check_f9b70926bf3f_6 e
example : tests check_f9b70926bf3f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第七条（节选）　共产主义青年团、妇女联合会、残疾人联合会等群团组织应当结合自身职责，支持和参与托育服务工作。
结合情形核对
-/
def check_f9b70926bf3f_7 : Rule := ⟨"共产主义青年团、妇女联合会、残疾人联合会等群团组织", .circumstance, "结合", "自身职责", "支持和参与托育服务工作"⟩
theorem rule_f9b70926bf3f_7 (e : Evidence) :
    review check_f9b70926bf3f_7 e = .met ↔ fulfilled check_f9b70926bf3f_7 e :=
  met_iff check_f9b70926bf3f_7 e
example : tests check_f9b70926bf3f_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第八条（节选）　卫生健康部门、其他有关部门和单位应当加强托育服务宣传教育，并在托育服务宣传月组织开展形式多样的宣传活动。
并列义务
-/
def check_f9b70926bf3f_8 : Clause := .both "卫生健康部门、其他有关部门和单位" "加强托育服务宣传教育" "在托育服务宣传月组织开展形式多样的宣传活动"
theorem rule_f9b70926bf3f_8 (f : Key → Fact) :
    evaluate check_f9b70926bf3f_8 f = .opposed ↔ Opposed check_f9b70926bf3f_8 f :=
  opposed_iff _ _
example : probes check_f9b70926bf3f_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十一条（节选）　市卫生健康部门应当会同市市场监督管理部门制定托育服务合同示范文本，并向社会公布。
并列义务
-/
def check_f9b70926bf3f_21 : Clause := .both "市卫生健康部门" "会同市市场监督管理部门制定托育服务合同示范文本" "向社会公布"
theorem rule_f9b70926bf3f_21 (f : Key → Fact) :
    evaluate check_f9b70926bf3f_21 f = .opposed ↔ Opposed check_f9b70926bf3f_21 f :=
  opposed_iff _ _
example : probes check_f9b70926bf3f_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第九条（节选）　托育服务行业协会应当加强行业自律，规范行业行为，维护会员和行业合法权益；
并列三项任务
-/
def check_f9b70926bf3f_9 : Rule := ⟨"托育服务行业协会", "加强行业自律", "规范行业行为", ["维护会员和行业合法权益"]⟩
theorem rule_f9b70926bf3f_9 (x : Record) :
    review check_f9b70926bf3f_9 x = .missing ↔ gap check_f9b70926bf3f_9 x :=
  missing_iff check_f9b70926bf3f_9 x
example : tests check_f9b70926bf3f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十条（节选）　市、县级市（区）人民政府应当制定托育服务发展专项规划，
制定文件
-/
def check_f9b70926bf3f_10 : Rule := ⟨.formulate, "市、县级市（区）人民政府", "托育服务发展专项规划"⟩
theorem rule_f9b70926bf3f_10 (e : Evidence) :
    review check_f9b70926bf3f_10 e = .missing ↔ gap check_f9b70926bf3f_10 e :=
  gap_iff check_f9b70926bf3f_10 e
example : tests check_f9b70926bf3f_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十二条（节选）　已建成居民住宅区的托育服务设施不能满足本区域内婴幼儿入托需求的，所在地的县级市（区）人民政府应当通过改建、购置、置换、租赁等方式予以补充完善。
条件义务
-/
def check_f9b70926bf3f_12 : Clause := .duty "已建成居民住宅区的托育服务设施不能满足本区域内婴幼儿入托需求的" "所在地的县级市（区）人民政府" "通过改建、购置、置换、租赁等方式予以补充完善"
theorem rule_f9b70926bf3f_12 (f : Key → Fact) :
    evaluate check_f9b70926bf3f_12 f = .opposed ↔ Opposed check_f9b70926bf3f_12 f :=
  opposed_iff _ _
example : probes check_f9b70926bf3f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十五条（节选）　依托社区公共服务设施设置的，应当有相对独立区隔的空间。
条件义务
-/
def check_f9b70926bf3f_15 : Clause := .duty "依托社区公共服务设施设置的" "" "有相对独立区隔的空间"
theorem rule_f9b70926bf3f_15 (f : Key → Fact) :
    evaluate check_f9b70926bf3f_15 f = .opposed ↔ Opposed check_f9b70926bf3f_15 f :=
  opposed_iff _ _
example : probes check_f9b70926bf3f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十六条（节选）　备案事项发生变化的，应当及时办理变更备案。
条件义务
-/
def check_f9b70926bf3f_16 : Clause := .duty "备案事项发生变化的" "" "及时办理变更备案"
theorem rule_f9b70926bf3f_16 (f : Key → Fact) :
    evaluate check_f9b70926bf3f_16 f = .opposed ↔ Opposed check_f9b70926bf3f_16 f :=
  opposed_iff _ _
example : probes check_f9b70926bf3f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十三条（节选）　利用国家机关、事业单位、国有企业和社区现有用房的，可以开展普惠托育服务。
条件许可行为
-/
def check_f9b70926bf3f_13 : Rule := ⟨.may, some "利用国家机关、事业单位、国有企业和社区现有用房的", none, "开展普惠托育服务"⟩
theorem rule_f9b70926bf3f_13 (x : Request) :
    basis check_f9b70926bf3f_13 x = .allowed ↔ established check_f9b70926bf3f_13 x :=
  basis_iff check_f9b70926bf3f_13 x
example : tests check_f9b70926bf3f_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十四条（节选）　县级市（区）人民政府应当根据本行政区域内残疾婴幼儿数量、类型和分布情况，统筹安排托育服务设施，
根据实际情况办理
-/
def check_f9b70926bf3f_14 : Rule := ⟨"县级市（区）人民政府", .circumstance, "根据本行政区域内残疾婴幼儿数量、类型和分布情况", "统筹安排托育服务设施"⟩
theorem rule_f9b70926bf3f_14 (e : Evidence) :
    review check_f9b70926bf3f_14 e = .missing ↔ gap check_f9b70926bf3f_14 e :=
  gap_iff check_f9b70926bf3f_14 e
example : tests check_f9b70926bf3f_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十七条（节选）　托育机构应当根据场地条件，合理确定收托婴幼儿规模，
根据实际情况办理
-/
def check_f9b70926bf3f_17 : Rule := ⟨"托育机构", .circumstance, "根据场地条件", "合理确定收托婴幼儿规模"⟩
theorem rule_f9b70926bf3f_17 (e : Evidence) :
    review check_f9b70926bf3f_17 e = .missing ↔ gap check_f9b70926bf3f_17 e :=
  gap_iff check_f9b70926bf3f_17 e
example : tests check_f9b70926bf3f_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文
第十八条　托育机构聘用工作人员时，应当进行入职查询和健康检查。有下列情形之一的，不得聘用：
（一）有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录的；
（二）有吸毒、酗酒、赌博等违法或者不良行为的；
（三）患有不适合从事托育服务工作的传染病、精神病等疾病的；
（四）有其他可能危害婴幼儿身心安全，不宜从事托育服务工作情形的。
托育机构应当每年定期对工作人员是否具有本条第一款第一项规定的违法犯罪记录进行查询；通过查询或者其他方式发现工作人员具有违法犯罪记录的，应当依法及时解聘。
托育机构应当每年定期对工作人员进行健康检查；工作人员在岗期间患有本条第一款第三项规定的疾病的，应当立即离岗治疗。
有本条第一款规定可能危害婴幼儿身心安全情形的个人不得举办托育机构。
公安机关、人民检察院等应当为托育机构查询违法犯罪记录提供支持。
列举情形之一 · 「有下列情形之一的，不得聘用：」
-/
def check_f9b70926bf3f_18 := review .alternative 4
theorem rule_f9b70926bf3f_18 (xs : List Item) :
    check_f9b70926bf3f_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f9b70926bf3f_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f9b70926bf3f_18 (List.replicate 4 .no) = .clear := by decide
example : check_f9b70926bf3f_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_f9b70926bf3f_18 (List.replicate 3 .yes) = .wrongCount := by decide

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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第十九条（节选）　托育机构及其工作人员不得体罚或者变相体罚婴幼儿，不得实施歧视、侮辱、虐待等损害婴幼儿身心健康以及其他违反职业道德规范的行为。
两项禁止
-/
def check_f9b70926bf3f_19 : Branch := ⟨.bb, "", "托育机构及其工作人员", "体罚或者变相体罚婴幼儿", "实施歧视、侮辱、虐待等损害婴幼儿身心健康以及其他违反职业道德规范的行为"⟩
theorem rule_f9b70926bf3f_19 (e) :
    evaluate check_f9b70926bf3f_19 e = .opposed ↔ Violated check_f9b70926bf3f_19 e :=
  conflict_iff _ _
example : tests check_f9b70926bf3f_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十条（节选）　托育机构应当建立工作人员岗前培训和定期培训制度，提高工作人员职业道德水平和专业能力。
并列两项任务
-/
def check_f9b70926bf3f_20 : Rule := ⟨"托育机构", "建立工作人员岗前培训和定期培训制度", "提高工作人员职业道德水平和专业能力", []⟩
theorem rule_f9b70926bf3f_20 (x : Record) :
    review check_f9b70926bf3f_20 x = .missing ↔ gap check_f9b70926bf3f_20 x :=
  missing_iff check_f9b70926bf3f_20 x
example : tests check_f9b70926bf3f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当推动发展规模化、品牌化、连锁化的托育机构，培育发展示范性托育机构。
并列两项任务
-/
def check_f9b70926bf3f_36 : Rule := ⟨"市、县级市（区）人民政府", "推动发展规模化、品牌化、连锁化的托育机构", "培育发展示范性托育机构", []⟩
theorem rule_f9b70926bf3f_36 (x : Record) :
    review check_f9b70926bf3f_36 x = .missing ↔ gap check_f9b70926bf3f_36 x :=
  missing_iff check_f9b70926bf3f_36 x
example : tests check_f9b70926bf3f_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十三条（节选）　托育机构应当在其经营场所显著位置公示收费项目和标准、登记备案、人员信息、一日生活安排、膳食营养、卫生保健和安全保卫等情况，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9b70926bf3f_23 : Rule :=
  ⟨"托育机构", "托育机构", "", "在其经营场所显著位置公示收费项目和标准、登记备案、人员信息、一日生活安排、膳食营养、卫生保健和安全保卫等情况，接受社会监督", .duty⟩
theorem rule_f9b70926bf3f_23 (e : Evidence) :
    review check_f9b70926bf3f_23 e = outcome check_f9b70926bf3f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9b70926bf3f_23.context = .yes ∧ e.party check_f9b70926bf3f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9b70926bf3f_23.action = .yes ∧ qualification check_f9b70926bf3f_23 e = .yes :=
  review_iff check_f9b70926bf3f_23 e
example : tests check_f9b70926bf3f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十四条（节选）　托育机构提供托育服务，应当符合国家和省有关标准、规范，
首项明确行为的履行义务
-/
def check_f9b70926bf3f_24 : Rule :=
  ⟨"托育机构提供托育服务，", "本分句依上下文确定的适用主体", "", "符合国家和省有关标准、规范", .duty⟩
theorem rule_f9b70926bf3f_24 (e : Evidence) :
    review check_f9b70926bf3f_24 e = outcome check_f9b70926bf3f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9b70926bf3f_24.context = .yes ∧ e.party check_f9b70926bf3f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9b70926bf3f_24.action = .yes ∧ qualification check_f9b70926bf3f_24 e = .yes :=
  review_iff check_f9b70926bf3f_24 e
example : tests check_f9b70926bf3f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十五条（节选）　托育机构应当履行安全管理主体责任，建立健全安全保卫、消防、设施设备、食品药品等安全管理和安全责任制度，
分项核对（托育机构职责）
-/
-- 仅核对是否建立健全条文要求的安全管理制度和安全责任制度。
def appliesTo_f9b70926bf3f_25 (childcare safetyManagement accountability : Bool) : Bool :=
  childcare && (!safetyManagement || !accountability)
theorem rule_f9b70926bf3f_25 (childcare safetyManagement accountability : Bool) :
    appliesTo_f9b70926bf3f_25 childcare safetyManagement accountability = true ↔ childcare = true ∧ (safetyManagement = false ∨ accountability = false) := by
  simp [appliesTo_f9b70926bf3f_25]
example : appliesTo_f9b70926bf3f_25 true true false = true := by decide
example : appliesTo_f9b70926bf3f_25 true false true = true := by decide
example : appliesTo_f9b70926bf3f_25 true false false = true := by decide
example : appliesTo_f9b70926bf3f_25 true true true = false := by decide
example : appliesTo_f9b70926bf3f_25 false true true = false := by decide
example : appliesTo_f9b70926bf3f_25 false true false = false := by decide
example : appliesTo_f9b70926bf3f_25 false false true = false := by decide
example : appliesTo_f9b70926bf3f_25 false false false = false := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文
第二十六条　托育机构暂停、终止提供托育服务的，除不可抗力或者其他突发情况外，应当提前三十日书面告知婴幼儿父母或者其他监护人，并向所在地的县级市（区）卫生健康部门报告。托育机构终止提供托育服务的，应当按照规定办理注销手续。幼儿园暂停、终止提供托育服务的，还应当向教育部门报告。
托育机构暂停、终止提供托育服务的，应当妥善安置收托的婴幼儿。
卫生健康部门应当为托育机构妥善安置婴幼儿提供帮助，并全程进行监管。
提前量 · 「提前三十日」
-/
def check_f9b70926bf3f_26 := leadDifference 30
theorem rule_f9b70926bf3f_26 (actual : Nat) : check_f9b70926bf3f_26 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_f9b70926bf3f_26 29, check_f9b70926bf3f_26 30, check_f9b70926bf3f_26 31) = (-1, 0, 1) := by decide

end LocalLaw.Supplement

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十七条（节选）　市、县级市（区）人民政府应当完善土地、住房、财政、金融、人才等政策措施，通过财政补贴、购买服务、提供场地、减免租金、税费优惠等方式，支持托育服务事业发展。市、县级市（区）人民政府应当按照规定对符合条件的托育机构给予建设运营补贴。
两项义务分句核对
-/
def check_f9b70926bf3f_27 : Rule :=
  ⟨⟨"市、县级市（区）人民政府", .must, "完善土地、住房、财政、金融、人才等政策措施，通过财政补贴、购买服务、提供场地、减免租金、税费优惠等方式，支持托育服务事业发展"⟩, ⟨"市、县级市（区）人民政府", .must, "按照规定对符合条件的托育机构给予建设运营补贴"⟩⟩
theorem rule_f9b70926bf3f_27 (e : Evidence) :
    review check_f9b70926bf3f_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9b70926bf3f_27.first = .yes ∧ e.happened true check_f9b70926bf3f_27.first = desired .must) ∧
      (e.applies false check_f9b70926bf3f_27.second = .yes ∧ e.happened false check_f9b70926bf3f_27.second = desired .must) :=
  both_iff check_f9b70926bf3f_27 e
example : tests check_f9b70926bf3f_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第二十九条（节选）　符合条件的托育机构依法享受国家规定的税费优惠政策，用水、用电、用气收费按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f9b70926bf3f_29 : Rule :=
  ⟨"符合条件的托育机构依法享受国家规定的税费优惠政策，用水、用电、用气收费", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f9b70926bf3f_29 (e : Evidence) :
    review check_f9b70926bf3f_29 e = .conforms ↔ aligned check_f9b70926bf3f_29 e :=
  aligned_iff check_f9b70926bf3f_29 e
example : tests check_f9b70926bf3f_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十条（节选）　支持国家机关、企业事业单位、园区等通过单独或者联合举办托育机构等方式，为职工提供福利性托育服务，有条件的可以向社会开放。
可选行为记录
-/
def check_f9b70926bf3f_30 : Rule :=
  ⟨"支持国家机关、企业事业单位、园区等通过单独或者联合举办托育机构等方式，为职工提供福利性托育服务，有条件的", "向社会开放", .ordinary⟩
theorem rule_f9b70926bf3f_30 (e : Evidence) :
    (review check_f9b70926bf3f_30 e = success check_f9b70926bf3f_30.mode ↔
      e.scope check_f9b70926bf3f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f9b70926bf3f_30 e = .yes ∧ e.actionRecord check_f9b70926bf3f_30.action = .yes) ∧
    (review check_f9b70926bf3f_30 e = .unused ↔
      e.scope check_f9b70926bf3f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f9b70926bf3f_30 e, unused_iff check_f9b70926bf3f_30 e⟩
example : tests check_f9b70926bf3f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十二条（节选）　鼓励保险机构开发与托育服务相关的保险业务。
鼓励事项
-/
def check_f9b70926bf3f_32 : Rule := ⟨.encourage, "", none, "保险机构开发与托育服务相关的保险业务"⟩
theorem rule_f9b70926bf3f_32 (e : Evidence) (c : Claim) :
    review check_f9b70926bf3f_32 e c = .matchesText ↔ applies check_f9b70926bf3f_32 e c :=
  matches_iff check_f9b70926bf3f_32 e c
example : tests check_f9b70926bf3f_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十三条（节选）　市卫生健康部门应当会同市发展改革、财政、教育等部门制定普惠托育机构支持政策。
会同办理
-/
def check_f9b70926bf3f_33 : Rule := ⟨.joint, "市卫生健康部门", "会同市发展改革、财政、教育等部门", "制定普惠托育机构支持政策"⟩
theorem rule_f9b70926bf3f_33 (e : Evidence) :
    review check_f9b70926bf3f_33 e = .complete ↔ fulfilled check_f9b70926bf3f_33 e :=
  complete_iff check_f9b70926bf3f_33 e
example : tests check_f9b70926bf3f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十四条（节选）　卫生健康、教育、人力资源社会保障等部门应当建立健全托育服务人才培养、管理和评价机制，
建立与健全事项
-/
def check_f9b70926bf3f_34 : Rule := ⟨.both, "卫生健康、教育、人力资源社会保障等部门", "托育服务人才培养、管理和评价机制"⟩
theorem rule_f9b70926bf3f_34 (e : Evidence) :
    review check_f9b70926bf3f_34 e = .missing ↔ gap check_f9b70926bf3f_34 e :=
  gap_iff check_f9b70926bf3f_34 e
example : tests check_f9b70926bf3f_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十九条（节选）　卫生健康部门应当建立健全托育服务质量评估制度，
建立与健全事项
-/
def check_f9b70926bf3f_39 : Rule := ⟨.both, "卫生健康部门", "托育服务质量评估制度"⟩
theorem rule_f9b70926bf3f_39 (e : Evidence) :
    review check_f9b70926bf3f_39 e = .missing ↔ gap check_f9b70926bf3f_39 e :=
  gap_iff check_f9b70926bf3f_39 e
example : tests check_f9b70926bf3f_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十五条（节选）　市、县级市（区）人民政府应当统筹整合托育服务信息资源，
统筹职责核对
-/
def check_f9b70926bf3f_35 : Rule := ⟨"市、县级市（区）人民政府", .coordination, "统筹", "整合托育服务信息资源"⟩
theorem rule_f9b70926bf3f_35 (e : Evidence) :
    review check_f9b70926bf3f_35 e = .met ↔ fulfilled check_f9b70926bf3f_35 e :=
  met_iff check_f9b70926bf3f_35 e
example : tests check_f9b70926bf3f_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十七条（节选）　市市场监督管理部门应当将托育服务标准纳入地方标准编制立项范围，
纳入或列入事项
-/
def check_f9b70926bf3f_37 : Rule := ⟨.includeIn "地方标准编制立项范围", "市市场监督管理部门", "托育服务标准"⟩
theorem rule_f9b70926bf3f_37 (e : Evidence) :
    review check_f9b70926bf3f_37 e = .missing ↔ gap check_f9b70926bf3f_37 e :=
  gap_iff check_f9b70926bf3f_37 e
example : tests check_f9b70926bf3f_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第三十八条（节选）　市卫生健康部门应当建立托育服务综合信息平台，
建立或设立事项
-/
def check_f9b70926bf3f_38 : Rule := ⟨.establish, "市卫生健康部门", "托育服务综合信息平台"⟩
theorem rule_f9b70926bf3f_38 (e : Evidence) :
    review check_f9b70926bf3f_38 e = .missing ↔ gap check_f9b70926bf3f_38 e :=
  gap_iff check_f9b70926bf3f_38 e
example : tests check_f9b70926bf3f_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十条（节选）　卫生健康部门应当建立托育服务投诉举报制度，
建立或设立事项
-/
def check_f9b70926bf3f_40 : Rule := ⟨.establish, "卫生健康部门", "托育服务投诉举报制度"⟩
theorem rule_f9b70926bf3f_40 (e : Evidence) :
    review check_f9b70926bf3f_40 e = .missing ↔ gap check_f9b70926bf3f_40 e :=
  gap_iff check_f9b70926bf3f_40 e
example : tests check_f9b70926bf3f_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十一条（节选）　市、县级市（区）人民政府应当定期向本级人民代表大会常务委员会报告托育服务工作情况。
周期办理
-/
def check_f9b70926bf3f_41 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "向本级人民代表大会常务委员会报告托育服务工作情况"⟩
theorem rule_f9b70926bf3f_41 (e : Evidence) :
    review check_f9b70926bf3f_41 e = .complete ↔ fulfilled check_f9b70926bf3f_41 e :=
  complete_iff check_f9b70926bf3f_41 e
example : tests check_f9b70926bf3f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f9b70926bf3f_42 : Rule := ⟨"f9b70926bf3f_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f9b70926bf3f_42 (x : Evidence) :
    review check_f9b70926bf3f_42 x = .follow ↔ supported check_f9b70926bf3f_42 x :=
  supported_iff check_f9b70926bf3f_42 x
example : tests check_f9b70926bf3f_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文
第四十三条　托育机构有下列情形之一的，由所在地的县级市（区）卫生健康部门按照下列规定予以处罚：
（一）违反本条例第十六条第一款规定，未按照要求进行备案或者办理变更备案的，责令限期改正，给予警告；逾期不改正的，处一千元以上五千元以下罚款。
（二）违反本条例第二十一条第一款规定，未与婴幼儿父母或者其他监护人签订托育服务合同的，责令限期改正，给予警告；逾期不改正的，处五百元以上二千元以下罚款。
（三）违反本条例第二十三条规定，未在经营场所显著位置公示相关情况的，责令限期改正，给予警告；逾期不改正的，处五百元以上二千元以下罚款。
（四）违反本条例第二十六条第二款规定，暂停或者终止提供托育服务，未妥善安置收托的婴幼儿的，责令限期改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f9b70926bf3f_43 := inBand 100000 500000
theorem rule_f9b70926bf3f_43 (fen : Nat) :
    check_f9b70926bf3f_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f9b70926bf3f_43 99999, check_f9b70926bf3f_43 100000, check_f9b70926bf3f_43 500000, check_f9b70926bf3f_43 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十四条（节选）　违反本条例第十九条规定，托育机构及其工作人员体罚或者变相体罚婴幼儿，实施歧视、侮辱、虐待等损害婴幼儿身心健康以及其他违反职业道德规范的行为的，由有关部门依法处理。
明示承办与办理环节
-/
def check_f9b70926bf3f_44 : Rule :=
  ⟨"违反本条例第十九条规定，托育机构及其工作人员体罚或者变相体罚婴幼儿，实施歧视、侮辱、虐待等损害婴幼儿身心健康以及其他违反职业道德规范的行为的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_f9b70926bf3f_44 (e : Evidence) :
    review check_f9b70926bf3f_44 e = .matched ↔ confirmed check_f9b70926bf3f_44 e :=
  matched_iff check_f9b70926bf3f_44 e
example : tests check_f9b70926bf3f_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9b70926bf3f_45 : Rule := ⟨"f9b70926bf3f_45", .criminal, "构成犯罪的"⟩
theorem rule_f9b70926bf3f_45 (x : Evidence) :
    review check_f9b70926bf3f_45 x = .criminal ↔ supported check_f9b70926bf3f_45 x :=
  supported_iff check_f9b70926bf3f_45 x
example : tests check_f9b70926bf3f_45 =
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

/- 《泰州市托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b9dbb317c56
原文节选
第四十六条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9b70926bf3f_46 := reached 20250101
theorem rule_f9b70926bf3f_46 (d : Nat) (h : check_f9b70926bf3f_46 d) (later : Nat) (le : d ≤ later) :
    check_f9b70926bf3f_46 later := reached_later h le
example : ¬ check_f9b70926bf3f_46 20241231 ∧ check_f9b70926bf3f_46 20250101 := by
  unfold check_f9b70926bf3f_46 reached
  decide

end LocalLaw.Supplement
