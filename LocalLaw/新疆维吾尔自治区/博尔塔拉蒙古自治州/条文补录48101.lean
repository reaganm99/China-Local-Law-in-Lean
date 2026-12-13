import LocalLaw.AfterApproval
import LocalLaw.ApplicationRoutes
import LocalLaw.Authorizations
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.ChoiceRoutes
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.DraftingContext
import LocalLaw.DutyEvidence
import LocalLaw.JointTasks
import LocalLaw.Linked
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyMeasures
import LocalLaw.Qualifiers
import LocalLaw.RecordSets
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.TwinClauses
import LocalLaw.VersionTerms

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第一条（节选）　为加强机动车停车场的规划、建设和管理，调节停车车位供需关系，规范停车秩序，改善道路交通环境，引导绿色出行，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律法规，结合自治州实际，制定本条例。
制定目的与混合依据核对
-/
def check_8d1f59bf566a_1 : Rule :=
  ⟨"加强机动车停车场的规划、建设和管理，调节停车车位供需关系，规范停车秩序，改善道路交通环境，引导绿色出行", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法"], some "等有关法律法规", "结合自治州实际"⟩
theorem rule_8d1f59bf566a_1 (e : Point → Fact) :
    review check_8d1f59bf566a_1 e = .consistent ↔
    e (.aim check_8d1f59bf566a_1.purpose) = .yes ∧ e (.localFacts check_8d1f59bf566a_1.locality) = .yes ∧
    (∀ s ∈ check_8d1f59bf566a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d1f59bf566a_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d1f59bf566a_1 e
example : tests check_8d1f59bf566a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二条（节选）　公共汽车、道路旅客运输车辆、道路货物运输车辆等专用停车场的规划、建设、使用和管理等活动，不适用本条例的规定。
排除适用与事项核对
-/
def check_8d1f59bf566a_2 : Rule :=
  ⟨none, "公共汽车、道路旅客运输车辆、道路货物运输车辆等专用停车场的规划、建设、使用和管理等活动", .exclude, "本条例的规定", false⟩
theorem rule_8d1f59bf566a_2 (e : Evidence) :
    review check_8d1f59bf566a_2 e = expected check_8d1f59bf566a_2 ↔ applies check_8d1f59bf566a_2 e :=
  conclusion_iff check_8d1f59bf566a_2 e
example : tests check_8d1f59bf566a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第三条（节选）　道路临时停车泊位，是指在机动车道、非机动车道及人行道沿线区域等地设置的机动车临时停放场所。
同版术语与属类核对
-/
def check_8d1f59bf566a_3 : Rule :=
  ⟨"8d1f59bf566a_3", "道路临时停车泊位", none, "在机动车道、非机动车道及人行道沿线区域等地设置", "机动车临时停放场所"⟩
theorem rule_8d1f59bf566a_3 (e : Evidence) :
    review check_8d1f59bf566a_3 e = .fits ↔ e.key = check_8d1f59bf566a_3.key ∧ validName check_8d1f59bf566a_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8d1f59bf566a_3.category = .yes ∧
      e.testFact e.objectId check_8d1f59bf566a_3.qualifier = .yes :=
  fits_iff check_8d1f59bf566a_3 e
example : tests check_8d1f59bf566a_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第四条（节选）　县（市）人民政府负责本行政区域内的机动车停车场规划、建设和管理工作。
直接负责事项
-/
def check_8d1f59bf566a_4 : Rule := ⟨.direct, "县（市）人民政府", "本行政区域内的机动车停车场规划、建设和管理工作"⟩
theorem rule_8d1f59bf566a_4 (x : Record) :
    assess check_8d1f59bf566a_4 x = .missing ↔
      x.inScope check_8d1f59bf566a_4.office check_8d1f59bf566a_4.matter = .yes ∧
      allocation check_8d1f59bf566a_4 x = .yes ∧ x.performed check_8d1f59bf566a_4.office check_8d1f59bf566a_4.matter = .no :=
  missing_iff _ _
example : tests check_8d1f59bf566a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第五条（节选）　州、县（市）住房和城乡建设部门负责统筹、协调、监督、指导机动车停车场的建设和使用管理工作。
直接负责事项
-/
def check_8d1f59bf566a_5 : Rule := ⟨.direct, "州、县（市）住房和城乡建设部门", "统筹、协调、监督、指导机动车停车场的建设和使用管理工作"⟩
theorem rule_8d1f59bf566a_5 (x : Record) :
    assess check_8d1f59bf566a_5 x = .missing ↔
      x.inScope check_8d1f59bf566a_5.office check_8d1f59bf566a_5.matter = .yes ∧
      allocation check_8d1f59bf566a_5 x = .yes ∧ x.performed check_8d1f59bf566a_5.office check_8d1f59bf566a_5.matter = .no :=
  missing_iff _ _
example : tests check_8d1f59bf566a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第六条（节选）　鼓励社会资金投资建设机动车停车场；
鼓励事项
-/
def check_8d1f59bf566a_6 : Rule := ⟨.encourage, "", none, "社会资金投资建设机动车停车场"⟩
theorem rule_8d1f59bf566a_6 (e : Evidence) (c : Claim) :
    review check_8d1f59bf566a_6 e c = .matchesText ↔ applies check_8d1f59bf566a_6 e c :=
  matches_iff check_8d1f59bf566a_6 e c
example : tests check_8d1f59bf566a_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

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

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第七条（节选）　确需变更的，应当报原审批机关批准。
条件义务
-/
def check_8d1f59bf566a_7 : Clause := .duty "确需变更的" "" "报原审批机关批准"
theorem rule_8d1f59bf566a_7 (f : Key → Fact) :
    evaluate check_8d1f59bf566a_7 f = .opposed ↔ Opposed check_8d1f59bf566a_7 f :=
  opposed_iff _ _
example : probes check_8d1f59bf566a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十五条（节选）　确需改变的，应当报原审批机关批准。
条件义务
-/
def check_8d1f59bf566a_15 : Clause := .duty "确需改变的" "" "报原审批机关批准"
theorem rule_8d1f59bf566a_15 (f : Key → Fact) :
    evaluate check_8d1f59bf566a_15 f = .opposed ↔ Opposed check_8d1f59bf566a_15 f :=
  opposed_iff _ _
example : probes check_8d1f59bf566a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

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

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第八条（节选）　州、县（市）自然资源部门在编制国土空间规划时，应当预留机动车停车场建设用地，并纳入国有建设用地供应计划。
条件下的两项义务
-/
def check_8d1f59bf566a_8 : Branch := ⟨.dd, "州、县（市）自然资源部门在编制国土空间规划时", "", "预留机动车停车场建设用地", "纳入国有建设用地供应计划"⟩
theorem rule_8d1f59bf566a_8 (e) :
    evaluate check_8d1f59bf566a_8 e = .opposed ↔ Violated check_8d1f59bf566a_8 e :=
  conflict_iff _ _
example : tests check_8d1f59bf566a_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第九条（节选）　县（市）住房和城乡建设部门应当根据机动车停车场专项规划，会同发展和改革、公安机关交通管理等部门编制机动车停车场年度建设计划，报本级人民政府批准后实施。
明示主体的整句履行义务
-/
def check_8d1f59bf566a_9 : Rule :=
  ⟨"县（市）住房和城乡建设部门", "县（市）住房和城乡建设部门", "", "根据机动车停车场专项规划，会同发展和改革、公安机关交通管理等部门编制机动车停车场年度建设计划，报本级人民政府批准后实施", .duty⟩
theorem rule_8d1f59bf566a_9 (e : Evidence) :
    review check_8d1f59bf566a_9 e = outcome check_8d1f59bf566a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d1f59bf566a_9.context = .yes ∧ e.party check_8d1f59bf566a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d1f59bf566a_9.action = .yes ∧ qualification check_8d1f59bf566a_9 e = .yes :=
  review_iff check_8d1f59bf566a_9 e
example : tests check_8d1f59bf566a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，应当配建、补建机动车停车场。
主语或事项与履行记录
-/
def check_8d1f59bf566a_10 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，", .subject, "应当配建、补建机动车停车场"⟩
theorem rule_8d1f59bf566a_10 (e : Evidence) :
    review check_8d1f59bf566a_10 e = .supports ↔ e.scope check_8d1f59bf566a_10.lead = .yes ∧
      e.subject check_8d1f59bf566a_10.lead = .yes ∧ frameMatches check_8d1f59bf566a_10 e = .yes ∧ e.excepted = .no ∧
      found check_8d1f59bf566a_10 e true = true ∧ found check_8d1f59bf566a_10 e false = false :=
  support_iff check_8d1f59bf566a_10 e
example : tests check_8d1f59bf566a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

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

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十一条（节选）　建设城市绿地、广场、道路时，应当充分利用地下空间建设机动车地下停车场。
阶段义务
-/
def check_8d1f59bf566a_11 : Clause := .duty "建设城市绿地、广场、道路时" "" "充分利用地下空间建设机动车地下停车场"
theorem rule_8d1f59bf566a_11 (f : Key → Fact) :
    evaluate check_8d1f59bf566a_11 f = .opposed ↔ Opposed check_8d1f59bf566a_11 f :=
  opposed_iff _ _
example : probes check_8d1f59bf566a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十二条（节选）　在城市综合客运枢纽及其他可以实现社会车辆与公共交通换乘的地段，应当建设公共停车场，方便市民停车和换乘。
选项和义务分句分别核对
-/
def check_8d1f59bf566a_12 : Rule :=
  ⟨⟨"在城市综合客运枢纽及其他", .option, "实现社会车辆与公共交通换乘的地段"⟩, ⟨"", .duty, "建设公共停车场，方便市民停车和换乘"⟩⟩
theorem rule_8d1f59bf566a_12 (a b : Evidence) :
    verified check_8d1f59bf566a_12.first a (review check_8d1f59bf566a_12 a b).1 ∧
    verified check_8d1f59bf566a_12.second b (review check_8d1f59bf566a_12 a b).2 :=
  verified_pair check_8d1f59bf566a_12 a b
example : tests check_8d1f59bf566a_12 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十三条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，可以由所在地人民政府组织协调设置短期内供机动车停放的场所。
许可条件与完整事项
-/
def check_8d1f59bf566a_13 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地等场所闲置的", none, .none, "由所在地人民政府组织协调设置短期内供机动车停放的场所"⟩
theorem rule_8d1f59bf566a_13 (e : Evidence) :
    review check_8d1f59bf566a_13 e = .allowed ↔ established check_8d1f59bf566a_13 e :=
  established_iff check_8d1f59bf566a_13 e
example : tests check_8d1f59bf566a_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十四条（节选）　县（市）公安机关交通管理部门会同住房和城乡建设部门根据道路条件、交通流量、停车需求变化等情形，结合社会公众意见，科学设置道路临时停车泊位，确定停放时间，适时对道路临时停车泊位设置情况进行评估并作出相应调整。
明示公共机构与工作事项核对
-/
def check_8d1f59bf566a_14 : Rule :=
  ⟨"县（市）公安机关交通管理部门", "会同住房和城乡建设部门根据道路条件、交通流量、停车需求变化等情形，结合社会公众意见，科学设置道路临时停车泊位，确定停放时间，适时对道路临时停车泊位设置情况进行评估并作出相应调整", .responsible⟩
theorem rule_8d1f59bf566a_14 (e : Evidence) :
    review check_8d1f59bf566a_14 e = finding check_8d1f59bf566a_14.role true ↔ e.sameCase = true ∧
    e.identity check_8d1f59bf566a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d1f59bf566a_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d1f59bf566a_14.office check_8d1f59bf566a_14.remit = .yes :=
  seen_iff check_8d1f59bf566a_14 e
example : tests check_8d1f59bf566a_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十六条（节选）　开发建设单位应当按照批准的机动车停车场设计方案进行施工，配套建设照明、通讯、供排水、通风、消防、监控等设施，并按照机动车停车场设置标准和设计规范设置标志、标线及交通安全设施。
并列行为核对
-/
def check_8d1f59bf566a_16 : Rule := ⟨"开发建设单位", "按照批准的机动车停车场设计方案进行施工，配套建设照明、通讯、供排水、通风、消防、监控等设施", .none, "按照机动车停车场设置标准和设计规范设置标志、标线及交通安全设施"⟩
theorem rule_8d1f59bf566a_16 (e : Evidence) :
    review check_8d1f59bf566a_16 e = .met ↔ fulfilled check_8d1f59bf566a_16 e :=
  met_iff check_8d1f59bf566a_16 e
example : tests check_8d1f59bf566a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十七条（节选）　县（市）自然资源部门应当在核发的建设工程规划设计条件中明确配建机动车充电设施配置要求。
义务履行逐份记录核对
-/
def check_8d1f59bf566a_17 : Rule :=
  ⟨"县（市）自然资源部门", .duty, "在核发的建设工程规划设计条件中明确配建机动车充电设施配置要求"⟩
theorem rule_8d1f59bf566a_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d1f59bf566a_17 s allSeen xs = positive check_8d1f59bf566a_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d1f59bf566a_17 x) ∧
    (review check_8d1f59bf566a_17 s allSeen xs = negative check_8d1f59bf566a_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d1f59bf566a_17 xs = .no) :=
  ⟨positive_iff check_8d1f59bf566a_17 s allSeen xs, negative_iff check_8d1f59bf566a_17 s allSeen xs⟩
example : tests check_8d1f59bf566a_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十八条（节选）　安装机械式立体停车设备，应当符合相关要求和技术标准，
标准规范核对
-/
def check_8d1f59bf566a_18 : Rule := ⟨.technical, "安装机械式立体停车设备，", "符合", "相关要求和技术标准", []⟩
theorem rule_8d1f59bf566a_18 (e : Evidence) :
    review check_8d1f59bf566a_18 e = .unmet ↔ gap check_8d1f59bf566a_18 e :=
  gap_iff check_8d1f59bf566a_18 e
example : tests check_8d1f59bf566a_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第十九条（节选）　州住房和城乡建设部门应当建立统一的机动车停车场信息管理和服务系统，支持和推广智能化停车服务，提高机动车停车场管理的信息化水平，促进智慧交通城市建设。
并列四项任务
-/
def check_8d1f59bf566a_19 : Rule := ⟨"州住房和城乡建设部门", "建立统一的机动车停车场信息管理和服务系统", "支持和推广智能化停车服务", ["提高机动车停车场管理的信息化水平", "促进智慧交通城市建设"]⟩
theorem rule_8d1f59bf566a_19 (x : Record) :
    review check_8d1f59bf566a_19 x = .missing ↔ gap check_8d1f59bf566a_19 x :=
  missing_iff check_8d1f59bf566a_19 x
example : tests check_8d1f59bf566a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十条（节选）　政府投资建设的公共停车场和道路临时停车泊位应当纳入公共资源交易目录，通过招投标等方式确定经营主体，并向社会公开。
并列公开核对
-/
def check_8d1f59bf566a_20 : Rule := ⟨"政府投资建设的公共停车场和道路临时停车泊位", "纳入公共资源交易目录，通过招投标等方式确定经营主体", .audience "向社会", "公开"⟩
theorem rule_8d1f59bf566a_20 (e : Evidence) :
    review check_8d1f59bf566a_20 e = .met ↔ fulfilled check_8d1f59bf566a_20 e :=
  met_iff check_8d1f59bf566a_20 e
example : tests check_8d1f59bf566a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十一条（节选）　实行政府指导价的，由县（市）发展和改革部门会同市场监督管理、住房和城乡建设等部门，制定停车服务收费标准，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_8d1f59bf566a_21 : Rule := ⟨"实行政府指导价的，由县（市）发展和改革部门会同市场监督管理、住房和城乡建设等部门，制定停车服务收费标准，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_8d1f59bf566a_21 (e : Evidence) : review check_8d1f59bf566a_21 e = .met ↔ inOrder check_8d1f59bf566a_21 e :=
  ordered_iff check_8d1f59bf566a_21 e
example : tests check_8d1f59bf566a_21 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十二条（节选）　向社会公众提供有偿服务的机动车停车场，其经营管理者应当依法办理工商、税务登记。
行动合法性核对
-/
def check_8d1f59bf566a_22 : Rule := ⟨"向社会公众提供有偿服务的机动车停车场，其经营管理者", .lawful, "依法", "办理工商、税务登记"⟩
theorem rule_8d1f59bf566a_22 (e : Evidence) :
    review check_8d1f59bf566a_22 e = .met ↔ fulfilled check_8d1f59bf566a_22 e :=
  met_iff check_8d1f59bf566a_22 e
example : tests check_8d1f59bf566a_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文
第二十三条　公共停车场经营管理者应当遵守下列规定：
（一）在显著位置设置醒目的机动车停车场标志名称、服务项目、开放时间、停车泊位数量、监督电话和收费标准等事项；
（二）配备相应工作人员，维护车辆停放和行驶秩序，保持环境卫生整洁；
（三）保证标志、标线及交通安全设施正常使用；
（四）做好机动车停车场防火、防盗、监控等安全防范工作，发生火险、盗窃、抢劫及场内交通事故等情况的，应当采取紧急措施并及时向有关部门报告；
（五）定期清点场内车辆，发现长期停放或者可疑车辆，应当及时向公安机关报告；
（六）不得在机动车停车场内从事影响车辆行驶和停放的经营活动；
（七）公共停车场提供有偿服务的，按照收费标准收费；
（八）不得擅自改变机动车停车场用途；
（九）机动车停车场管理应当遵守的其他规定。
分项义务 · 「公共停车场经营管理者应当遵守下列规定：」
-/
def check_8d1f59bf566a_23 := review .obligation 9
theorem rule_8d1f59bf566a_23 (xs : List Item) :
    check_8d1f59bf566a_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8d1f59bf566a_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8d1f59bf566a_23 (List.replicate 9 .yes) = .clear := by decide
example : check_8d1f59bf566a_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_8d1f59bf566a_23 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十四条（节选）　专用停车场属于建设单位或者业主个人所有的，建设单位、业主可以自行管理，也可以委托物业服务企业或者其他管理人管理。
两条可选路径核对
-/
def check_8d1f59bf566a_24 : Rule := ⟨"专用停车场属于建设单位或者业主个人所有的，建设单位、业主", "自行管理", "委托物业服务企业或者其他管理人管理"⟩
theorem rule_8d1f59bf566a_24 (e : Evidence) (choice : Selection) :
    review check_8d1f59bf566a_24 e choice = .available ↔ fitsOption check_8d1f59bf566a_24 e choice :=
  review_iff check_8d1f59bf566a_24 e choice
example : tests check_8d1f59bf566a_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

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

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十五条（节选）　在道路临时停车泊位停放机动车辆的，应当在划定的停车泊位或者区域内按照规定的标线、时段、时限、准停车型停放，不得妨碍其他车辆、行人通行。
条件下的义务与禁止
-/
def check_8d1f59bf566a_25 : Branch := ⟨.db, "在道路临时停车泊位停放机动车辆的", "", "在划定的停车泊位或者区域内按照规定的标线、时段、时限、准停车型停放", "妨碍其他车辆、行人通行"⟩
theorem rule_8d1f59bf566a_25 (e) :
    evaluate check_8d1f59bf566a_25 e = .opposed ↔ Violated check_8d1f59bf566a_25 e :=
  conflict_iff _ _
example : tests check_8d1f59bf566a_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十六条（节选）　鼓励群众对违法停车、违法经营停车场、违规设置障碍物等行为进行举报。
地方行动与政策成效分开记录
-/
def check_8d1f59bf566a_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "群众对违法停车、违法经营停车场、违规设置障碍物等行为进行举报"⟩
theorem rule_8d1f59bf566a_26 (e : Evidence) (f : String → Fact) :
    ((review check_8d1f59bf566a_26 e).1 = .recorded ↔
      check_8d1f59bf566a_26.verbs ≠ [] ∧ e.scope check_8d1f59bf566a_26.context = .yes ∧
      e.sameSubject check_8d1f59bf566a_26.subject = .yes ∧
      ∀ v ∈ check_8d1f59bf566a_26.verbs, e.measure v check_8d1f59bf566a_26.subject = .yes) ∧
    review check_8d1f59bf566a_26 {e with outcome := f} = ((review check_8d1f59bf566a_26 e).1, f check_8d1f59bf566a_26.subject) :=
  ⟨recorded_iff check_8d1f59bf566a_26 e, outcome_independent check_8d1f59bf566a_26 e f⟩
example : tests check_8d1f59bf566a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d1f59bf566a_27 : Rule := ⟨"8d1f59bf566a_27", .criminal, "构成犯罪的"⟩
theorem rule_8d1f59bf566a_27 (x : Evidence) :
    review check_8d1f59bf566a_27 x = .criminal ↔ supported check_8d1f59bf566a_27 x :=
  supported_iff check_8d1f59bf566a_27 x
example : tests check_8d1f59bf566a_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十八条（节选）　违反本条例规定的行为，应当承担法律责任的，依照有关法律法规执行。
转引依据与办理记录
-/
def check_8d1f59bf566a_28 : Rule :=
  ⟨"违反本条例规定的行为，应当承担法律责任的，", "有关法律法规", "执行", .direct⟩
theorem rule_8d1f59bf566a_28 (e : Evidence) :
    documented check_8d1f59bf566a_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d1f59bf566a_28.matter = .yes ∧
      e.identified check_8d1f59bf566a_28.basis = .yes ∧ e.fits check_8d1f59bf566a_28.matter check_8d1f59bf566a_28.basis = .yes ∧
      condition check_8d1f59bf566a_28.mode e = true ∧ e.performed check_8d1f59bf566a_28.basis check_8d1f59bf566a_28.action = .yes :=
  documented_iff check_8d1f59bf566a_28 e
example : tests check_8d1f59bf566a_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《博尔塔拉蒙古自治州城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7
原文节选
第二十九条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d1f59bf566a_29 := reached 20231201
theorem rule_8d1f59bf566a_29 (d : Nat) (h : check_8d1f59bf566a_29 d) (later : Nat) (le : d ≤ later) :
    check_8d1f59bf566a_29 later := reached_later h le
example : ¬ check_8d1f59bf566a_29 20231130 ∧ check_8d1f59bf566a_29 20231201 := by
  unfold check_8d1f59bf566a_29 reached
  decide

end LocalLaw.Supplement
