import LocalLaw.Activities
import LocalLaw.ApplicationRoutes
import LocalLaw.Authorizations
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.DutyEvidence
import LocalLaw.EnumeratedTests
import LocalLaw.EventClauses
import LocalLaw.ExternalChoices
import LocalLaw.LinkedDuties
import LocalLaw.Measures
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.ParallelWorks
import LocalLaw.PolicyMeasures
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.Rectifications
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.VersionTerms
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第一条（节选）　为了加强机动车停车场的规划与建设，规范机动车停车场的使用与管理，改善停车环境和道路交通状况，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2cfee6a5b03e_1 : Rule :=
  ⟨"加强机动车停车场的规划与建设", "规范机动车停车场的使用与管理", ["改善停车环境和道路交通状况"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2cfee6a5b03e_1 (e : Evidence) :
    review check_2cfee6a5b03e_1 e = .allSupported ↔ aligned check_2cfee6a5b03e_1 e :=
  allSupported_iff check_2cfee6a5b03e_1 e
example : tests check_2cfee6a5b03e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二条（节选）　公共交通、道路旅客运输车辆、道路货物运输车辆等停车场的规划、建设、使用与管理等活动，不适用本条例。
排除适用与事项核对
-/
def check_2cfee6a5b03e_2 : Rule :=
  ⟨none, "公共交通、道路旅客运输车辆、道路货物运输车辆等停车场的规划、建设、使用与管理等活动", .exclude, "本条例", false⟩
theorem rule_2cfee6a5b03e_2 (e : Evidence) :
    review check_2cfee6a5b03e_2 e = expected check_2cfee6a5b03e_2 ↔ applies check_2cfee6a5b03e_2 e :=
  conclusion_iff check_2cfee6a5b03e_2 e
example : tests check_2cfee6a5b03e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三条（节选）　道路临时停车泊位是指依法在城市道路范围内统一施划、供社会公众机动车临时停放的场所。
同版术语与属类核对
-/
def check_2cfee6a5b03e_3 : Rule :=
  ⟨"2cfee6a5b03e_3", "道路临时停车泊位", none, "依法在城市道路范围内统一施划、供社会公众机动车临时停放", "场所"⟩
theorem rule_2cfee6a5b03e_3 (e : Evidence) :
    review check_2cfee6a5b03e_3 e = .fits ↔ e.key = check_2cfee6a5b03e_3.key ∧ validName check_2cfee6a5b03e_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2cfee6a5b03e_3.category = .yes ∧
      e.testFact e.objectId check_2cfee6a5b03e_3.qualifier = .yes :=
  fits_iff check_2cfee6a5b03e_3 e
example : tests check_2cfee6a5b03e_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四条（节选）　停车场的规划、建设、使用与管理，应当遵循政府主导、统筹规划、配套建设、有效管理、方便群众和谁投资、谁受益的原则。
并列原则核对
-/
def check_2cfee6a5b03e_4 : Rule := ⟨.principles, "停车场的规划、建设、使用与管理，", "遵循", "政府主导", ["统筹规划", "配套建设", "有效管理", "方便群众和谁投资", "谁受益"]⟩
theorem rule_2cfee6a5b03e_4 (e : Evidence) :
    review check_2cfee6a5b03e_4 e = .unmet ↔ gap check_2cfee6a5b03e_4 e :=
  gap_iff check_2cfee6a5b03e_4 e
example : tests check_2cfee6a5b03e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第五条（节选）　市、县（区）人民政府应当制定停车产业的发展、扶持及鼓励相关措施，
制定文件
-/
def check_2cfee6a5b03e_5 : Rule := ⟨.formulate, "市、县（区）人民政府", "停车产业的发展、扶持及鼓励相关措施"⟩
theorem rule_2cfee6a5b03e_5 (e : Evidence) :
    review check_2cfee6a5b03e_5 e = .missing ↔ gap check_2cfee6a5b03e_5 e :=
  gap_iff check_2cfee6a5b03e_5 e
example : tests check_2cfee6a5b03e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县（区）人民政府规定的职责，做好本区域内的机动车停车场管理工作。
乡镇和街道职责
-/
def check_2cfee6a5b03e_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）人民政府规定的职责，做好本区域内的机动车停车场管理工作", false⟩
theorem rule_2cfee6a5b03e_6 (xs : List Entry) :
    review check_2cfee6a5b03e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cfee6a5b03e_6 x :=
  witness _ _
example : tests check_2cfee6a5b03e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第七条（节选）　城市管理主管部门可以依据国家和省有关信用评价的标准以及信用档案，采取信用积分管理方式，对公共停车场经营管理者、机动车停放者的信用状况进行评价。
许可条件与完整事项
-/
def check_2cfee6a5b03e_7 : Rule := ⟨.may, none, some "城市管理主管部门", .none, "依据国家和省有关信用评价的标准以及信用档案，采取信用积分管理方式，对公共停车场经营管理者、机动车停放者的信用状况进行评价"⟩
theorem rule_2cfee6a5b03e_7 (e : Evidence) :
    review check_2cfee6a5b03e_7 e = .allowed ↔ established check_2cfee6a5b03e_7 e :=
  established_iff check_2cfee6a5b03e_7 e
example : tests check_2cfee6a5b03e_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第八条（节选）　确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_2cfee6a5b03e_8 : Clause := .duty "确需变更的" "" "按照原审批程序报批"
theorem rule_2cfee6a5b03e_8 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_8 f = .opposed ↔ Opposed check_2cfee6a5b03e_8 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十条（节选）　新建、改建、扩建建筑物的，应当按照建设工程项目停车配建标准配建、增建停车场。
条件义务
-/
def check_2cfee6a5b03e_10 : Clause := .duty "新建、改建、扩建建筑物的" "" "按照建设工程项目停车配建标准配建、增建停车场"
theorem rule_2cfee6a5b03e_10 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_10 f = .opposed ↔ Opposed check_2cfee6a5b03e_10 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十三条（节选）　利用人防工程设置停车场的，应当符合人民防空相关法律、法规规定。
条件义务
-/
def check_2cfee6a5b03e_13 : Clause := .duty "利用人防工程设置停车场的" "" "符合人民防空相关法律、法规规定"
theorem rule_2cfee6a5b03e_13 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_13 f = .opposed ↔ Opposed check_2cfee6a5b03e_13 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十六条（节选）　安装机械式立体停车设备的，应当符合用地、建筑、安全、消防、环保等相关要求和技术标准。
条件义务
-/
def check_2cfee6a5b03e_16 : Clause := .duty "安装机械式立体停车设备的" "" "符合用地、建筑、安全、消防、环保等相关要求和技术标准"
theorem rule_2cfee6a5b03e_16 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_16 f = .opposed ↔ Opposed check_2cfee6a5b03e_16 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十条（节选）　因特殊情况确需改动的，应当按照原审批程序报批。
条件义务
-/
def check_2cfee6a5b03e_20 : Clause := .duty "因特殊情况确需改动的" "" "按照原审批程序报批"
theorem rule_2cfee6a5b03e_20 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_20 f = .opposed ↔ Opposed check_2cfee6a5b03e_20 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第九条（节选）　建设工程项目停车配建标准应当根据经济社会和静态交通环境发展情况每三年评估一次，并根据评估情况进行调整。
适用语境与履行义务
-/
def check_2cfee6a5b03e_9 : Rule :=
  ⟨"建设工程项目停车配建标准", "建设工程项目停车配建标准", "", "根据经济社会和静态交通环境发展情况每三年评估一次，并根据评估情况进行调整", .duty⟩
theorem rule_2cfee6a5b03e_9 (e : Evidence) :
    review check_2cfee6a5b03e_9 e = outcome check_2cfee6a5b03e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_9.context = .yes ∧ e.party check_2cfee6a5b03e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_9.action = .yes ∧ qualification check_2cfee6a5b03e_9 e = .yes :=
  review_iff check_2cfee6a5b03e_9 e
example : tests check_2cfee6a5b03e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十二条（节选）　施划方案应当经过论证，并公开征求社会意见。
适用语境与履行义务
-/
def check_2cfee6a5b03e_12 : Rule :=
  ⟨"施划方案", "施划方案", "", "经过论证，并公开征求社会意见", .duty⟩
theorem rule_2cfee6a5b03e_12 (e : Evidence) :
    review check_2cfee6a5b03e_12 e = outcome check_2cfee6a5b03e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_12.context = .yes ∧ e.party check_2cfee6a5b03e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_12.action = .yes ∧ qualification check_2cfee6a5b03e_12 e = .yes :=
  review_iff check_2cfee6a5b03e_12 e
example : tests check_2cfee6a5b03e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十六条（节选）　公共停车场的收费应当根据不同性质、不同类型，分别实行政府定价、政府指导价和市场调节价。
适用语境与履行义务
-/
def check_2cfee6a5b03e_26 : Rule :=
  ⟨"公共停车场的收费", "公共停车场的收费", "", "根据不同性质、不同类型，分别实行政府定价、政府指导价和市场调节价", .duty⟩
theorem rule_2cfee6a5b03e_26 (e : Evidence) :
    review check_2cfee6a5b03e_26 e = outcome check_2cfee6a5b03e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_26.context = .yes ∧ e.party check_2cfee6a5b03e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_26.action = .yes ∧ qualification check_2cfee6a5b03e_26 e = .yes :=
  review_iff check_2cfee6a5b03e_26 e
example : tests check_2cfee6a5b03e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十一条（节选）　建筑物的功能改变为餐饮、娱乐、商场等的，应当按照改变后对应的建设工程项目停车配建标准，配建停车场或者增设停车泊位。
分句条件义务
-/
def check_2cfee6a5b03e_11 : Branch := ⟨.d, "建筑物的功能改变为餐饮、娱乐、商场等的", "", "按照改变后对应的建设工程项目停车配建标准，配建停车场或者增设停车泊位", ""⟩
theorem rule_2cfee6a5b03e_11 (e) :
    evaluate check_2cfee6a5b03e_11 e = .opposed ↔ Violated check_2cfee6a5b03e_11 e :=
  conflict_iff _ _
example : tests check_2cfee6a5b03e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十四条（节选）　市、县（区）住房和城乡建设主管部门应当会同城市管理主管部门、公安机关交通管理部门，根据停车场专项规划，制定公共停车场建设年度计划，经本级人民政府批准后实施。
明确要求的主语或事项与履行记录
-/
def check_2cfee6a5b03e_14 : Rule :=
  ⟨"市、县（区）住房和城乡建设主管部门", .subject, "应当会同城市管理主管部门、公安机关交通管理部门，根据停车场专项规划，制定公共停车场建设年度计划，经本级人民政府批准后实施"⟩
theorem rule_2cfee6a5b03e_14 (e : Evidence) :
    review check_2cfee6a5b03e_14 e = .supports ↔ e.scope check_2cfee6a5b03e_14.lead = .yes ∧
      e.subject check_2cfee6a5b03e_14.lead = .yes ∧ frameMatches check_2cfee6a5b03e_14 e = .yes ∧ e.excepted = .no ∧
      found check_2cfee6a5b03e_14 e true = true ∧ found check_2cfee6a5b03e_14 e false = false :=
  support_iff check_2cfee6a5b03e_14 e
example : tests check_2cfee6a5b03e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十五条（节选）　市、县（区）人民政府应当加强政府投资的公共停车场建设的经费保障。
加强工作
-/
def check_2cfee6a5b03e_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "政府投资的公共停车场建设的经费保障"⟩
theorem rule_2cfee6a5b03e_15 (e : Evidence) :
    review check_2cfee6a5b03e_15 e = .missing ↔ gap check_2cfee6a5b03e_15 e :=
  gap_iff check_2cfee6a5b03e_15 e
example : tests check_2cfee6a5b03e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十七条（节选）　鼓励依法利用待建土地、空闲厂区、桥下空间、边角空地等闲置场地设置临时停放车辆的停车场。
鼓励事项
-/
def check_2cfee6a5b03e_17 : Rule := ⟨.encourage, "", none, "依法利用待建土地、空闲厂区、桥下空间、边角空地等闲置场地设置临时停放车辆的停车场"⟩
theorem rule_2cfee6a5b03e_17 (e : Evidence) (c : Claim) :
    review check_2cfee6a5b03e_17 e c = .matchesText ↔ applies check_2cfee6a5b03e_17 e c :=
  matches_iff check_2cfee6a5b03e_17 e c
example : tests check_2cfee6a5b03e_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十八条（节选）　利用地下空间资源建设公共停车场的，建设单位应当进行安全论证，并依法办理规划、土地、消防等审批手续。
条件下的两项义务
-/
def check_2cfee6a5b03e_18 : Branch := ⟨.dd, "利用地下空间资源建设公共停车场的", "建设单位", "进行安全论证", "依法办理规划、土地、消防等审批手续"⟩
theorem rule_2cfee6a5b03e_18 (e) :
    evaluate check_2cfee6a5b03e_18 e = .opposed ↔ Violated check_2cfee6a5b03e_18 e :=
  conflict_iff _ _
example : tests check_2cfee6a5b03e_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第十九条（节选）　建设工程项目配建停车场应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_2cfee6a5b03e_19 : Rule := ⟨"建设工程项目配建停车场", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_2cfee6a5b03e_19 (e : Evidence) :
    review check_2cfee6a5b03e_19 e = .met ↔ coordinated check_2cfee6a5b03e_19 e :=
  coordinated_iff check_2cfee6a5b03e_19 e
example : tests check_2cfee6a5b03e_19 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十一条（节选）　符合国家相关标准
本地事项的依据条件与匹配结果
-/
def linked_2cfee6a5b03e_21 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_2cfee6a5b03e_21 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_2cfee6a5b03e_21 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_2cfee6a5b03e_21]
example : linked_2cfee6a5b03e_21 true true (fun _ _ _ => some true) = true := by decide
example : linked_2cfee6a5b03e_21 true true (fun _ _ _ => some false) = false := by decide
example : linked_2cfee6a5b03e_21 true true (fun _ _ _ => none) = false := by decide
example : linked_2cfee6a5b03e_21 false true (fun _ _ _ => some true) = false := by decide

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十二条（节选）　停车场竣工后，建设单位应当及时组织设计、施工、工程监理等有关单位进行竣工验收。
阶段义务
-/
def check_2cfee6a5b03e_22 : Clause := .duty "停车场竣工后" "建设单位" "及时组织设计、施工、工程监理等有关单位进行竣工验收"
theorem rule_2cfee6a5b03e_22 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_22 f = .opposed ↔ Opposed check_2cfee6a5b03e_22 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十六条（节选）　开展道路临时停车泊位评估时，应当充分听取相关单位和社会公众的意见。
阶段义务
-/
def check_2cfee6a5b03e_36 : Clause := .duty "开展道路临时停车泊位评估时" "" "充分听取相关单位和社会公众的意见"
theorem rule_2cfee6a5b03e_36 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_36 f = .opposed ↔ Opposed check_2cfee6a5b03e_36 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十条（节选）　停放者在道路临时停车泊位停放车辆时，应当按照标志、标线有序停放。
阶段义务
-/
def check_2cfee6a5b03e_40 : Clause := .duty "停放者在道路临时停车泊位停放车辆时" "" "按照标志、标线有序停放"
theorem rule_2cfee6a5b03e_40 (f : Key → Fact) :
    evaluate check_2cfee6a5b03e_40 f = .opposed ↔ Opposed check_2cfee6a5b03e_40 f :=
  opposed_iff _ _
example : probes check_2cfee6a5b03e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十三条（节选）　已投入使用的公共、专用停车场，任何单位和个人不得擅自停止使用或者改变用途，
禁止行为明示修饰语核对
-/
def check_2cfee6a5b03e_23 : Rule :=
  ⟨"已投入使用的公共、专用停车场，任何单位和个人", .ban, (some "擅自"), "停止", "使用或者改变用途"⟩
theorem rule_2cfee6a5b03e_23 (e : Evidence) :
    review check_2cfee6a5b03e_23 e = .fulfilled ∨ review check_2cfee6a5b03e_23 e = .exercised ∨
      review check_2cfee6a5b03e_23 e = .prohibited ↔ occurred check_2cfee6a5b03e_23 e :=
  event_iff check_2cfee6a5b03e_23 e
example : tests check_2cfee6a5b03e_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十四条（节选）　鼓励公共、专用停车场建设单位按照有关技术规定和标准，配建无人值守、车辆号牌自动识别、车位占用状态识别和显示、剩余泊位统计、停车引导、智能计时、计费、付费等智能化管理设施，并实时将停车信息上传至城市智慧停车管理系统。
指定主体实际经办的核对
-/
def check_2cfee6a5b03e_24 : Rule :=
  ⟨"鼓励公共、专用停车场建设单位", "鼓励公共、专用停车场建设单位", "按照有关技术规定和标准，配建无人值守、车辆号牌自动识别、车位占用状态识别和显示、剩余泊位统计、停车引导、智能计时、计费、付费等智能化管理设施，并实时将停车信息上传至城市智慧停车管理系统", .routine⟩
theorem rule_2cfee6a5b03e_24 (e : Evidence) :
    completed check_2cfee6a5b03e_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cfee6a5b03e_24.scope = .yes ∧
    e.identity check_2cfee6a5b03e_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cfee6a5b03e_24.office check_2cfee6a5b03e_24.task = .yes ∧
    e.recorded check_2cfee6a5b03e_24.office check_2cfee6a5b03e_24.task = .yes ∧ routeCheck check_2cfee6a5b03e_24.route e = .yes :=
  completed_iff check_2cfee6a5b03e_24 e
example : tests check_2cfee6a5b03e_24 =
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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第二十五条　公共停车场在投入使用之日起十五日内，经营管理者应当向城市管理主管部门办理备案手续，并提供以下材料：
（一）停车场权属材料；
（二）交通组织方案；
（三）符合规定要求的停车场设施清单；
（四）安全管理制度和突发事件应急预案；
（五）消防安全管理人和环境卫生管理责任人基本信息；
（六）停车场收费方案、计时计费设施清单。
配建智能化管理设施的公共停车场，经营管理者还应当报备停车信息接入城市智慧停车管理系统的方案。
备案事项发生变更的，公共停车场经营管理者应当自变更之日起十日内将变更事项予以报备；公共停车场停业、歇业的，经营管理者应当在停业、歇业七日前予以报备，并向社会公告。
日数余量 · 「十五日内」
-/
def check_2cfee6a5b03e_25 := remaining .day 15
theorem rule_2cfee6a5b03e_25 (used : Nat) :
    (∃ r : Int, check_2cfee6a5b03e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2cfee6a5b03e_25 .day 14, check_2cfee6a5b03e_25 .day 15, check_2cfee6a5b03e_25 .day 16, check_2cfee6a5b03e_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第三十三条　鼓励专用停车场在满足本单位、本住宅区停车需求的前提下，向社会开放，实行错时共享、有偿使用。
机关、企业事业单位专用停车场对外开放、提供有偿停车服务的，参照本条例关于收费公共停车场的规定进行管理，但应当简化手续，具体管理办法由市、县城市管理主管部门制定，经本级人民政府批准后实施。
住宅区专用停车场对外开放、提供有偿停车服务的，其经营管理者应当自开放之日起十五日内书面告知城市管理主管部门，收费和服务按照物业管理的有关法律、法规执行。
日数余量 · 「自开放之日起十五日内」
-/
def check_2cfee6a5b03e_33 := remaining .day 15
theorem rule_2cfee6a5b03e_33 (used : Nat) :
    (∃ r : Int, check_2cfee6a5b03e_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2cfee6a5b03e_33 .day 14, check_2cfee6a5b03e_33 .day 15, check_2cfee6a5b03e_33 .day 16, check_2cfee6a5b03e_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十七条（节选）　鼓励对新能源汽车和残疾人驾驶的机动车停车服务收费实行减免。
工作措施与目标分列核对
-/
def check_2cfee6a5b03e_27 : Rule :=
  ⟨"", ["鼓励"], "对新能源汽车和残疾人驾驶的机动车停车服务收费实行减免"⟩
theorem rule_2cfee6a5b03e_27 (e : Evidence) (f : String → Fact) :
    ((review check_2cfee6a5b03e_27 e).1 = .recorded ↔
      check_2cfee6a5b03e_27.verbs ≠ [] ∧ e.scope check_2cfee6a5b03e_27.context = .yes ∧
      e.sameSubject check_2cfee6a5b03e_27.subject = .yes ∧
      ∀ v ∈ check_2cfee6a5b03e_27.verbs, e.measure v check_2cfee6a5b03e_27.subject = .yes) ∧
    review check_2cfee6a5b03e_27 {e with outcome := f} = ((review check_2cfee6a5b03e_27 e).1, f check_2cfee6a5b03e_27.subject) :=
  ⟨recorded_iff check_2cfee6a5b03e_27 e, outcome_independent check_2cfee6a5b03e_27 e f⟩
example : tests check_2cfee6a5b03e_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第二十八条　公共停车场经营管理者应当履行下列职责：
（一）制定完善的经营管理、车辆停放、设施维护保养、环境卫生等管理制度；
（二）保持停车场内交通标志和标线清晰、准确、完好，各种设施运行正常；
（三）管理人员配戴明显标志上岗，并负责引导车辆进出和停放，维护好停车秩序；
（四）在停车场出入口的显著位置设置公示牌，明示停车场名称、车位数量和监督电话等事项，收费停车场还应当明示收费依据、收费标准、计费方式、免费时间等信息；
（五）提供税务部门票据；
（六）做好停车场消防、防盗等安全防范工作；
（七）遵守法律、法规以及国家、省其他有关停车管理服务规定。
配建智能化管理设施的公共停车场，经营管理者还应当保持智能化停车管理设施完好，保障停车信息实时上传至城市智慧停车管理系统。
分项义务 · 「公共停车场经营管理者应当履行下列职责：」
-/
def check_2cfee6a5b03e_28 := review .obligation 7
theorem rule_2cfee6a5b03e_28 (xs : List Item) :
    check_2cfee6a5b03e_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2cfee6a5b03e_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2cfee6a5b03e_28 (List.replicate 7 .yes) = .clear := by decide
example : check_2cfee6a5b03e_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_2cfee6a5b03e_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第三十条　机动车停放者在公共停车场停车时应当遵守下列规定：
（一）遵守管理制度，服从工作人员指挥；
（二）按照停车泊位标示有序停放车辆，不得占用公共通道停车；
（三）按照实际占用泊位数支付停车费；
（四）不得损坏停车场设施、设备；
（五）非残疾人驾驶或者乘坐的机动车不得占用无障碍停车泊位；
（六）非电动汽车不得占用电动汽车充电车位；
（七）车辆不得装载易燃、易爆、有毒等危险物品；
（八）法律、法规规定的其他事项。
分项义务 · 「机动车停放者在公共停车场停车时应当遵守下列规定：」
-/
def check_2cfee6a5b03e_30 := review .obligation 8
theorem rule_2cfee6a5b03e_30 (xs : List Item) :
    check_2cfee6a5b03e_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2cfee6a5b03e_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2cfee6a5b03e_30 (List.replicate 8 .yes) = .clear := by decide
example : check_2cfee6a5b03e_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_2cfee6a5b03e_30 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第二十九条（节选）　公共停车场经营管理者不按照规定收取费用或者提供税务部门票据的，机动车停放者有权拒付停车费用。
条件与规范方向核对
-/
def check_2cfee6a5b03e_29 : Rule :=
  ⟨"公共停车场经营管理者不按照规定收取费用或者提供税务部门票据", .condition, "机动车停放者", .right, "拒付停车费用"⟩
theorem rule_2cfee6a5b03e_29 (e : Evidence) :
    (review check_2cfee6a5b03e_29 e = .missing ∨ review check_2cfee6a5b03e_29 e = .prohibited) ↔
    conflict check_2cfee6a5b03e_29 e := conflict_iff check_2cfee6a5b03e_29 e
example : tests check_2cfee6a5b03e_29 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十一条（节选）　公安机关交通管理部门应当会同消防救援机构给予施划指导。
明示主体的整句履行义务
-/
def check_2cfee6a5b03e_31 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "会同消防救援机构给予施划指导", .duty⟩
theorem rule_2cfee6a5b03e_31 (e : Evidence) :
    review check_2cfee6a5b03e_31 e = outcome check_2cfee6a5b03e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_31.context = .yes ∧ e.party check_2cfee6a5b03e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_31.action = .yes ∧ qualification check_2cfee6a5b03e_31 e = .yes :=
  review_iff check_2cfee6a5b03e_31 e
example : tests check_2cfee6a5b03e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十二条（节选）　前款规定的停车泊位，任何单位和个人不得通过设置地桩、地锁以及其他障碍物的方式侵占。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2cfee6a5b03e_32 : Rule :=
  ⟨"前款规定的停车泊位", "任何单位和个人", "", "通过设置地桩、地锁以及其他障碍物的方式侵占", .ban⟩
theorem rule_2cfee6a5b03e_32 (e : Evidence) :
    review check_2cfee6a5b03e_32 e = outcome check_2cfee6a5b03e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_32.context = .yes ∧ e.party check_2cfee6a5b03e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_32.action = .yes ∧ qualification check_2cfee6a5b03e_32 e = .yes :=
  review_iff check_2cfee6a5b03e_32 e
example : tests check_2cfee6a5b03e_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十五条（节选）　下列区域或者路段不得设置道路临时停车泊位：（一）快速路和主干路的主道；（二）公交专用道、人行道、盲道；（三）交叉口、急弯路、桥梁、陡坡以及距离上述地点不足五十米的路段；（四）距路口渠化区域起点（渐变段起点）二十米以内的路段；（五）学校、幼儿园、医院出入口以及公交站台两侧三十米范围内；（六）水、电、气等地下管道工作井以及距离上述地点一点五米以内的路段；（七）其他不宜设置的区域或者路段。
连续编号分项核对·列举禁令的行为命中
-/
def check_2cfee6a5b03e_35 : Rule :=
  ⟨"下列区域或者路段不得设置道路临时停车泊位：", .prohibited, ["快速路和主干路的主道", "公交专用道、人行道、盲道", "交叉口、急弯路、桥梁、陡坡以及距离上述地点不足五十米的路段", "距路口渠化区域起点（渐变段起点）二十米以内的路段", "学校、幼儿园、医院出入口以及公交站台两侧三十米范围内", "水、电、气等地下管道工作井以及距离上述地点一点五米以内的路段", "其他不宜设置的区域或者路段"]⟩
theorem rule_2cfee6a5b03e_35 (e : Evidence) :
    confirmed check_2cfee6a5b03e_35 e = true ↔ e.sameCase = true ∧ e.common check_2cfee6a5b03e_35.head = .yes ∧
      (∃ s ∈ check_2cfee6a5b03e_35.items, matched check_2cfee6a5b03e_35 e s = true) ∧
      (requiresAll check_2cfee6a5b03e_35.mode = true → ∀ s ∈ check_2cfee6a5b03e_35.items, accounted check_2cfee6a5b03e_35 e s = true) :=
  confirmed_iff check_2cfee6a5b03e_35 e
set_option maxRecDepth 4096 in
example : tests check_2cfee6a5b03e_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第三十七条　有下列情形之一，市、县公安机关交通管理部门应当及时调整道路临时停车泊位的停车时段或者撤除道路临时停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人正常通行的；
（二）新建、改建、扩建公共停车场投入使用并可以满足周边二百米范围内停车需求的；
（三）因城市基础设施建设或者其他公共设施建设需要的；
（四）其他需要调整或者撤除的情形。
任一情形 · 「有下列情形之一，市、县公安机关交通管理部门应当及时调整道路临时停车泊位的停车时段或者撤除道路临时停车泊位：」
-/
def check_2cfee6a5b03e_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2cfee6a5b03e_37 (x1 x2 x3 x4 : Bool) :
    check_2cfee6a5b03e_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2cfee6a5b03e_37, and_assoc]
example : (check_2cfee6a5b03e_37 false false false false, check_2cfee6a5b03e_37 false false false true, check_2cfee6a5b03e_37 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十八条（节选）　邻近政务服务大厅的道路临时停车泊位免费停放时间应当适当延长；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2cfee6a5b03e_38 : Rule :=
  ⟨"邻近政务服务大厅的道路临时停车泊位免费停放时间", "本分句依上下文确定的适用主体", "", "适当延长", .duty⟩
theorem rule_2cfee6a5b03e_38 (e : Evidence) :
    review check_2cfee6a5b03e_38 e = outcome check_2cfee6a5b03e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cfee6a5b03e_38.context = .yes ∧ e.party check_2cfee6a5b03e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cfee6a5b03e_38.action = .yes ∧ qualification check_2cfee6a5b03e_38 e = .yes :=
  review_iff check_2cfee6a5b03e_38 e
example : tests check_2cfee6a5b03e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第三十九条（节选）　管理者应当明示收费标准、配置相应的智能收费设施，并根据需要配备专业管理人员，
明示并列义务同案核对
-/
def check_2cfee6a5b03e_39 : Rule :=
  ⟨"管理者应当", "明示收费标准、配置相应的智能收费设施", "根据需要配备专业管理人员"⟩
theorem rule_2cfee6a5b03e_39 (e : Evidence) :
    review check_2cfee6a5b03e_39 e = .both ↔ e.scope = .yes ∧ e.record check_2cfee6a5b03e_39.first = .yes ∧
    e.record check_2cfee6a5b03e_39.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2cfee6a5b03e_39 e
example : tests check_2cfee6a5b03e_39 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十一条（节选）　废弃机动车不得在道路临时停车泊位内停放。
直接禁止行为
-/
def check_2cfee6a5b03e_41 : Rule := ⟨.direct, "废弃机动车", "", "在道路临时停车泊位内停放"⟩
theorem rule_2cfee6a5b03e_41 (e : Evidence) :
    review check_2cfee6a5b03e_41 e = .conflict ↔ conflictFacts check_2cfee6a5b03e_41 e :=
  conflict_iff check_2cfee6a5b03e_41 e
example : tests check_2cfee6a5b03e_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十二条（节选）　市、县（区）人民政府应当组织行政执法监督部门对停车场的规划、建设、使用和管理情况进行监督检查。
组织活动
-/
def check_2cfee6a5b03e_42 : Rule := ⟨"市、县（区）人民政府", .organize, "行政执法监督部门对停车场的规划、建设、使用和管理情况进行监督检查"⟩
theorem rule_2cfee6a5b03e_42 (e : Evidence) :
    review check_2cfee6a5b03e_42 e = .missing ↔ gap check_2cfee6a5b03e_42 e :=
  gap_iff check_2cfee6a5b03e_42 e
example : tests check_2cfee6a5b03e_42 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十三条（节选）　有关单位和个人应当配合监督检查并提供工作方便，不得妨碍与阻挠监督检查人员依法执行职务。
义务与禁止
-/
def check_2cfee6a5b03e_43 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查并提供工作方便", "妨碍与阻挠监督检查人员依法执行职务"⟩
theorem rule_2cfee6a5b03e_43 (e) :
    evaluate check_2cfee6a5b03e_43 e = .opposed ↔ Violated check_2cfee6a5b03e_43 e :=
  conflict_iff _ _
example : tests check_2cfee6a5b03e_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十四条（节选）　对不属于其职责范围内的事项，应当及时移送有关部门。
及时办理
-/
def check_2cfee6a5b03e_44 : Rule := ⟨.time, "对不属于其职责范围内的事项，", "及时", "移送有关部门"⟩
theorem rule_2cfee6a5b03e_44 (e : Evidence) :
    review check_2cfee6a5b03e_44 e = .complete ↔ fulfilled check_2cfee6a5b03e_44 e :=
  complete_iff check_2cfee6a5b03e_44 e
example : tests check_2cfee6a5b03e_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十五条（节选）　违反本条例第二十三条规定，擅自将公共停车泊位改变为专用停车泊位的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_2cfee6a5b03e_45 : Rule := ⟨"违反本条例第二十三条规定，擅自将公共停车泊位改变为专用停车泊位的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_2cfee6a5b03e_45 (e : Evidence) :
    review check_2cfee6a5b03e_45 e = .matched ↔ matched check_2cfee6a5b03e_45 e :=
  matched_iff check_2cfee6a5b03e_45 e
example : tests check_2cfee6a5b03e_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第四十六条　违反本条例第二十八条第一款第一项、第二项、第三项规定，公共停车场经营管理者未履行相应职责的，由城市管理主管部门责令限期改正；逾期未改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2cfee6a5b03e_46 := inBand 20000 50000
theorem rule_2cfee6a5b03e_46 (fen : Nat) :
    check_2cfee6a5b03e_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2cfee6a5b03e_46 19999, check_2cfee6a5b03e_46 20000, check_2cfee6a5b03e_46 50000, check_2cfee6a5b03e_46 50001) =
    (false, true, true, false) := by decide

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文
第四十七条　违反本条例第三十二条第二款规定，通过设置地桩、地锁以及其他障碍物的方式侵占城市道路规划红线与住宅区建筑物之间业主共有的开放式场地上的停车泊位的，由城市管理主管部门责令限期改正；逾期未改正的，处以五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2cfee6a5b03e_47 := inBand 5000 50000
theorem rule_2cfee6a5b03e_47 (fen : Nat) :
    check_2cfee6a5b03e_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2cfee6a5b03e_47 4999, check_2cfee6a5b03e_47 5000, check_2cfee6a5b03e_47 50000, check_2cfee6a5b03e_47 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十八条（节选）　违反本条例第四十条第二款规定，停放者在免费路段的道路临时停车泊位内持续停放机动车超过四十八小时的，由城市管理主管部门责令改正；
责令事项核对
-/
def check_2cfee6a5b03e_48 : Rule := ⟨"违反本条例第四十条第二款规定，停放者在免费路段的道路临时停车泊位内持续停放机动车超过四十八小时的", "城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_2cfee6a5b03e_48 (e : Evidence) :
    review check_2cfee6a5b03e_48 e = .matched ↔ matched check_2cfee6a5b03e_48 e :=
  matched_iff check_2cfee6a5b03e_48 e
example : tests check_2cfee6a5b03e_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，依照其规定。
另有规定援引核对
-/
def check_2cfee6a5b03e_49 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已经作出处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_2cfee6a5b03e_49 (e : Evidence) :
    review check_2cfee6a5b03e_49 e = branch check_2cfee6a5b03e_49 ↔ matched check_2cfee6a5b03e_49 e :=
  branch_iff check_2cfee6a5b03e_49 e
example : tests check_2cfee6a5b03e_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2cfee6a5b03e_50 : Rule := ⟨"2cfee6a5b03e_50", .criminal, "构成犯罪的"⟩
theorem rule_2cfee6a5b03e_50 (x : Evidence) :
    review check_2cfee6a5b03e_50 x = .criminal ↔ supported check_2cfee6a5b03e_50 x :=
  supported_iff check_2cfee6a5b03e_50 x
example : tests check_2cfee6a5b03e_50 =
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

/- 《宿迁市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175888071d65691
原文节选
第五十一条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cfee6a5b03e_51 := reached 20210501
theorem rule_2cfee6a5b03e_51 (d : Nat) (h : check_2cfee6a5b03e_51 d) (later : Nat) (le : d ≤ later) :
    check_2cfee6a5b03e_51 later := reached_later h le
example : ¬ check_2cfee6a5b03e_51 20210430 ∧ check_2cfee6a5b03e_51 20210501 := by
  unfold check_2cfee6a5b03e_51 reached
  decide

end LocalLaw.Supplement
