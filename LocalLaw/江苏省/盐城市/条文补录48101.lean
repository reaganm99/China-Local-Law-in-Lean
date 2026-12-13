import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.BanRecords
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.CitedTriggers
import LocalLaw.Clearances
import LocalLaw.Commendations
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Criteria
import LocalLaw.DistrictRemit
import LocalLaw.EnumeratedTests
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.QualifiedEvents
import LocalLaw.RecordOrder
import LocalLaw.ReferencedActs
import LocalLaw.Referrals
import LocalLaw.ReportRights
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第一条（节选）　为了加强生态文明建设，发展绿化事业，保护和改善生态环境，建设绿色宜居的生态盐城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8069039a71cf_1 : Rule :=
  ⟨"加强生态文明建设", "发展绿化事业", ["保护和改善生态环境", "建设绿色宜居的生态盐城"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8069039a71cf_1 (e : Evidence) :
    review check_8069039a71cf_1 e = .allSupported ↔ aligned check_8069039a71cf_1 e :=
  allSupported_iff check_8069039a71cf_1 e
example : tests check_8069039a71cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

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

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文
第二条　本条例适用于本市行政区域内城乡绿化的规划、建设、管护和保障。
地域和事项 · 「本条例适用于本市行政区域内城乡绿化的规划、建设、管护和保障。」
-/
def domain_8069039a71cf_2 : Domain := ⟨"江苏省", "盐城市", "城乡绿化的规划、建设、管护和保障", false⟩
def check_8069039a71cf_2 := route domain_8069039a71cf_2
theorem rule_8069039a71cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8069039a71cf_2 p c fact other = .included ↔ territory domain_8069039a71cf_2 p c ∧
    fact domain_8069039a71cf_2.subject = .yes ∧ (domain_8069039a71cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8069039a71cf_2 p c fact other
example : check_8069039a71cf_2 "江苏省" "盐城市" (fun _ => .yes) .no = .included := by decide
example : check_8069039a71cf_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8069039a71cf_2 "江苏省" "盐城市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三条（节选）　绿化应当坚持以人为本、生态优先、城乡统筹和政府组织、全民参与、共建共享的原则，依法保护耕地资源，保障绿化所有权人和管护者合法权益，促进绿化事业可持续发展。
适用语境与履行义务
-/
def check_8069039a71cf_3 : Rule :=
  ⟨"绿化", "绿化", "", "坚持以人为本、生态优先、城乡统筹和政府组织、全民参与、共建共享的原则，依法保护耕地资源，保障绿化所有权人和管护者合法权益，促进绿化事业可持续发展", .duty⟩
theorem rule_8069039a71cf_3 (e : Evidence) :
    review check_8069039a71cf_3 e = outcome check_8069039a71cf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8069039a71cf_3.context = .yes ∧ e.party check_8069039a71cf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8069039a71cf_3.action = .yes ∧ qualification check_8069039a71cf_3 e = .yes :=
  review_iff check_8069039a71cf_3 e
example : tests check_8069039a71cf_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第四条（节选）　本市推行林长制，构建属地负责、部门协同、源头治理、全域覆盖的长效机制，推进美丽盐城建设。
地方行动与政策成效分开记录
-/
def check_8069039a71cf_4 : Rule :=
  ⟨"本市", ["推行"], "林长制，构建属地负责、部门协同、源头治理、全域覆盖的长效机制，推进美丽盐城建设"⟩
theorem rule_8069039a71cf_4 (e : Evidence) (f : String → Fact) :
    ((review check_8069039a71cf_4 e).1 = .recorded ↔
      check_8069039a71cf_4.verbs ≠ [] ∧ e.scope check_8069039a71cf_4.context = .yes ∧
      e.sameSubject check_8069039a71cf_4.subject = .yes ∧
      ∀ v ∈ check_8069039a71cf_4.verbs, e.measure v check_8069039a71cf_4.subject = .yes) ∧
    review check_8069039a71cf_4 {e with outcome := f} = ((review check_8069039a71cf_4 e).1, f check_8069039a71cf_4.subject) :=
  ⟨recorded_iff check_8069039a71cf_4 e, outcome_independent check_8069039a71cf_4 e f⟩
example : tests check_8069039a71cf_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第五条（节选）　市、县（市、区）人民政府统一领导本行政区域的绿化工作，将绿化事业纳入本级国民经济和社会发展规划，确定本行政区域绿化目标，实行绿化目标责任制，保障绿化建设和管护资金的投入。
指定主体实际经办的核对
-/
def check_8069039a71cf_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "统一领导本行政区域的绿化工作，将绿化事业纳入本级国民经济和社会发展规划，确定本行政区域绿化目标，实行绿化目标责任制，保障绿化建设和管护资金的投入", .routine⟩
theorem rule_8069039a71cf_5 (e : Evidence) :
    completed check_8069039a71cf_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8069039a71cf_5.scope = .yes ∧
    e.identity check_8069039a71cf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8069039a71cf_5.office check_8069039a71cf_5.task = .yes ∧
    e.recorded check_8069039a71cf_5.office check_8069039a71cf_5.task = .yes ∧ routeCheck check_8069039a71cf_5.route e = .yes :=
  completed_iff check_8069039a71cf_5 e
example : tests check_8069039a71cf_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第六条（节选）　任何单位和个人都有享受绿化生态环境的权利，有保护绿化成果和绿化设施的义务，对破坏绿化成果和绿化设施的行为，有权依法进行制止、投诉和举报。
单位及个人监督权核对
-/
def check_8069039a71cf_6 : Rule := ⟨.unit, "任何单位和个人都有享受绿化生态环境的权利，有保护绿化成果和绿化设施的义务，对破坏绿化成果和绿化设施的行为，", "依法进行制止、投诉和举报",
    .stop, [.complain, .report], none⟩
theorem rule_8069039a71cf_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8069039a71cf_6 e h a = .listed ↔ covered check_8069039a71cf_6 e h a :=
  covered_iff check_8069039a71cf_6 e h a
example : tests check_8069039a71cf_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第七条（节选）　对在绿化工作中做出显著成绩的单位和个人，由市、县（市、区）人民政府按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8069039a71cf_7 : Rule :=
  ⟨"对", "在绿化工作中做出显著成绩的", true, true, "，由市、县（市、区）人民政府按照国家和省有关规定给予", .listed⟩
theorem rule_8069039a71cf_7 (e : Evidence) :
    review check_8069039a71cf_7 e = .listed ↔ ready check_8069039a71cf_7 e :=
  ready_iff check_8069039a71cf_7 e
example : tests check_8069039a71cf_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第八条（节选）　市、县（市、区）人民政府绿化委员会负责对本行政区域内的绿化活动进行指导、协调、检查和督促。
直接负责事项
-/
def check_8069039a71cf_8 : Rule := ⟨.direct, "市、县（市、区）人民政府绿化委员会", "对本行政区域内的绿化活动进行指导、协调、检查和督促"⟩
theorem rule_8069039a71cf_8 (x : Record) :
    assess check_8069039a71cf_8 x = .missing ↔
      x.inScope check_8069039a71cf_8.office check_8069039a71cf_8.matter = .yes ∧
      allocation check_8069039a71cf_8 x = .yes ∧ x.performed check_8069039a71cf_8.office check_8069039a71cf_8.matter = .no :=
  missing_iff _ _
example : tests check_8069039a71cf_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第九条（节选）　林业行政主管部门负责城、镇规划区外的绿化行政管理工作。
直接负责事项
-/
def check_8069039a71cf_9 : Rule := ⟨.direct, "林业行政主管部门", "城、镇规划区外的绿化行政管理工作"⟩
theorem rule_8069039a71cf_9 (x : Record) :
    assess check_8069039a71cf_9 x = .missing ↔
      x.inScope check_8069039a71cf_9.office check_8069039a71cf_9.matter = .yes ∧
      allocation check_8069039a71cf_9 x = .yes ∧ x.performed check_8069039a71cf_9.office check_8069039a71cf_9.matter = .no :=
  missing_iff _ _
example : tests check_8069039a71cf_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十三条（节选）　县（市、区）人民政府绿化委员会负责本行政区域内的义务植树工作。
直接负责事项
-/
def check_8069039a71cf_13 : Rule := ⟨.direct, "县（市、区）人民政府绿化委员会", "本行政区域内的义务植树工作"⟩
theorem rule_8069039a71cf_13 (x : Record) :
    assess check_8069039a71cf_13 x = .missing ↔
      x.inScope check_8069039a71cf_13.office check_8069039a71cf_13.matter = .yes ∧
      allocation check_8069039a71cf_13 x = .yes ∧ x.performed check_8069039a71cf_13.office check_8069039a71cf_13.matter = .no :=
  missing_iff _ _
example : tests check_8069039a71cf_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十条（节选）　镇人民政府和街道办事处负责组织、监督本辖区内的绿化建设和管护工作，处理绿化应急事件，协助调查绿化违法事件。
明示公共机构与工作事项核对
-/
def check_8069039a71cf_10 : Rule :=
  ⟨"镇人民政府和街道办事处", "负责组织、监督本辖区内的绿化建设和管护工作，处理绿化应急事件，协助调查绿化违法事件", .responsible⟩
theorem rule_8069039a71cf_10 (e : Evidence) :
    review check_8069039a71cf_10 e = finding check_8069039a71cf_10.role true ↔ e.sameCase = true ∧
    e.identity check_8069039a71cf_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8069039a71cf_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8069039a71cf_10.office check_8069039a71cf_10.remit = .yes :=
  seen_iff check_8069039a71cf_10 e
example : tests check_8069039a71cf_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十一条（节选）　绿化建设和管护责任按照下列规定确定：（一）城市公共绿地由园林绿化行政主管部门负责；（二）单位用地范围内的绿化，由本单位负责；（三）居住区内的绿化，由业主共同负责，业主可以委托物业服务人进行管护；未实行物业管理的，由镇人民政府和街道办事处负责；（四）建设工程范围内的绿化，在建设期间由建设单位负责；（五）县级以上公路用地范围内的绿化，由交通运输部门负责；乡村公路的绿化，由镇人民政府和街道办事处负责；城市道路的绿化，由园林绿化行政主管部门负责；（六）开发区、园区、港区、机场的绿化，由其主管单位负责；（七）河堤、海堤的绿化，由水利部门负责；（八）自然保护区和旅游景区的绿化，由其主管单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_8069039a71cf_11 : Rule :=
  ⟨"绿化建设和管护责任按照下列规定确定：", .candidate, ["城市公共绿地由园林绿化行政主管部门负责", "单位用地范围内的绿化，由本单位负责", "居住区内的绿化，由业主共同负责，业主可以委托物业服务人进行管护；未实行物业管理的，由镇人民政府和街道办事处负责", "建设工程范围内的绿化，在建设期间由建设单位负责", "县级以上公路用地范围内的绿化，由交通运输部门负责；乡村公路的绿化，由镇人民政府和街道办事处负责；城市道路的绿化，由园林绿化行政主管部门负责", "开发区、园区、港区、机场的绿化，由其主管单位负责", "河堤、海堤的绿化，由水利部门负责", "自然保护区和旅游景区的绿化，由其主管单位负责"]⟩
theorem rule_8069039a71cf_11 (e : Evidence) :
    confirmed check_8069039a71cf_11 e = true ↔ e.sameCase = true ∧ e.common check_8069039a71cf_11.head = .yes ∧
      (∃ s ∈ check_8069039a71cf_11.items, matched check_8069039a71cf_11 e s = true) ∧
      (requiresAll check_8069039a71cf_11.mode = true → ∀ s ∈ check_8069039a71cf_11.items, accounted check_8069039a71cf_11 e s = true) :=
  confirmed_iff check_8069039a71cf_11 e
set_option maxRecDepth 4096 in
example : tests check_8069039a71cf_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十二条（节选）　鼓励和支持农村居民在宅基地范围内种植树木，树木收益归种植者所有。
政策表述与事项
-/
def check_8069039a71cf_12 : Rule := ⟨"", [.encourage, .support], .none, "农村居民在宅基地范围内种植树木，树木收益归种植者所有"⟩
theorem rule_8069039a71cf_12 (e : Evidence) (cs : List Claim) :
    review check_8069039a71cf_12 e cs = .matchesText ↔ applies check_8069039a71cf_12 e cs :=
  matches_iff check_8069039a71cf_12 e cs
example : tests check_8069039a71cf_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十四条（节选）　本市行政区域内的单位和有劳动能力的适龄公民，应当履行植树义务。
同一记录办理事项核对
-/
def check_8069039a71cf_14 : Rule :=
  ⟨"本市行政区域内的单位和有劳动能力的适龄公民，应当", false, .actFulfill, "植树义务"⟩
theorem rule_8069039a71cf_14 (e : Evidence) :
    review check_8069039a71cf_14 e = .matched ↔ backed check_8069039a71cf_14 e :=
  matched_iff check_8069039a71cf_14 e
example : tests check_8069039a71cf_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十五条（节选）　单位和个人可以通过植树造林、认养树木、认养认建绿地等多种形式履行植树义务。
主体许可行为
-/
def check_8069039a71cf_15 : Rule := ⟨.may, none, some "单位和个人", "通过植树造林、认养树木、认养认建绿地等多种形式履行植树义务"⟩
theorem rule_8069039a71cf_15 (x : Request) :
    basis check_8069039a71cf_15 x = .allowed ↔ established check_8069039a71cf_15 x :=
  basis_iff check_8069039a71cf_15 x
example : tests check_8069039a71cf_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十六条（节选）　绿化规划应当符合国土空间总体规划，
规划方案核对
-/
def check_8069039a71cf_16 : Rule := ⟨.planning, "绿化规划", "符合", "国土空间总体规划", []⟩
theorem rule_8069039a71cf_16 (e : Evidence) :
    review check_8069039a71cf_16 e = .unmet ↔ gap check_8069039a71cf_16 e :=
  gap_iff check_8069039a71cf_16 e
example : tests check_8069039a71cf_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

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

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十七条（节选）　确需变更的，应当经原批准机关批准。
条件义务
-/
def check_8069039a71cf_17 : Clause := .duty "确需变更的" "" "经原批准机关批准"
theorem rule_8069039a71cf_17 (f : Key → Fact) :
    evaluate check_8069039a71cf_17 f = .opposed ↔ Opposed check_8069039a71cf_17 f :=
  opposed_iff _ _
example : probes check_8069039a71cf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十八条（节选）　市、县（市、区）人民政府确定的永久性绿地，经同级人民代表大会常务委员会审议决定后向社会公布。
前一环节结束后的事项时序
-/
def check_8069039a71cf_18 : Rule :=
  ⟨"市、县（市、区）人民政府确定的永久性绿地，经同级人民代表大会常务委员会审议决定后", .done, "向社会公布"⟩
theorem rule_8069039a71cf_18 (e : Evidence) :
    review check_8069039a71cf_18 e = .inOrder ↔ e.scope check_8069039a71cf_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8069039a71cf_18.before = .yes ∧ requiredOutcome check_8069039a71cf_18 e = .yes ∧
      e.secondRecorded check_8069039a71cf_18.next = .yes ∧ ∃ i j, e.position check_8069039a71cf_18.before = some i ∧
        e.position check_8069039a71cf_18.next = some j ∧ i < j :=
  order_iff check_8069039a71cf_18 e
example : tests check_8069039a71cf_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第十九条（节选）　植树造林不得擅自占用永久基本农田。
擅自行为限制
-/
def check_8069039a71cf_19 : Rule := ⟨.unilateral, "植树造林", "擅自", "占用永久基本农田"⟩
theorem rule_8069039a71cf_19 (e : Evidence) :
    review check_8069039a71cf_19 e = .conflict ↔ conflictFacts check_8069039a71cf_19 e :=
  conflict_iff check_8069039a71cf_19 e
example : tests check_8069039a71cf_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十条（节选）　城市绿化应当保持历史特征和自然风貌，
正向行为及其限定核对
-/
def check_8069039a71cf_20 : Rule :=
  ⟨"城市绿化", .duty, none, "保持", "历史特征和自然风貌"⟩
theorem rule_8069039a71cf_20 (e : Evidence) :
    review check_8069039a71cf_20 e = .fulfilled ∨ review check_8069039a71cf_20 e = .exercised ∨
      review check_8069039a71cf_20 e = .prohibited ↔ occurred check_8069039a71cf_20 e :=
  event_iff check_8069039a71cf_20 e
example : tests check_8069039a71cf_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十二条（节选）　绿化的建设和管护应当遵守技术规程，
标准规范核对
-/
def check_8069039a71cf_22 : Rule := ⟨.technical, "绿化的建设和管护", "遵守", "技术规程", []⟩
theorem rule_8069039a71cf_22 (e : Evidence) :
    review check_8069039a71cf_22 e = .unmet ↔ gap check_8069039a71cf_22 e :=
  gap_iff check_8069039a71cf_22 e
example : tests check_8069039a71cf_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十三条（节选）　绿化行政主管部门应当加强对耐盐植物的试验、示范和推广，
条款中的公民权益与法定事项
-/
-- 仅译绿化行政主管部门围绕耐盐植物的行政职责，不涉及试验方法。第一项取「绿化行政主管部门」这类主体或条件，第二项取「试验」这类对应事项。
def listedPair_8069039a71cf_23 (scope item : String) : Bool :=
  (["绿化行政主管部门"] : List String).contains scope && (["试验", "示范", "推广"] : List String).contains item
theorem rule_8069039a71cf_23 (s i : String) :
    listedPair_8069039a71cf_23 s i = true ↔ s ∈ (["绿化行政主管部门"] : List String) ∧ i ∈ (["试验", "示范", "推广"] : List String) := by
  simp only [listedPair_8069039a71cf_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8069039a71cf_23 "绿化行政主管部门" "试验" = true := by decide
example : listedPair_8069039a71cf_23 "绿化行政主管部门" "推广" = true := by decide
example : listedPair_8069039a71cf_23 "绿化行政主管部门" "未列事项" = false := by decide
example : listedPair_8069039a71cf_23 "未列对象" "推广" = false := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十四条（节选）　绿化责任单位应当加强绿化管护工作，
加强工作
-/
def check_8069039a71cf_24 : Rule := ⟨"绿化责任单位", .strengthen, "绿化管护工作"⟩
theorem rule_8069039a71cf_24 (e : Evidence) :
    review check_8069039a71cf_24 e = .missing ↔ gap check_8069039a71cf_24 e :=
  gap_iff check_8069039a71cf_24 e
example : tests check_8069039a71cf_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十五条（节选）　采伐林地上的林木应当申请采伐许可证，按照许可证的规定进行采伐，并限期更新。
按明文援引核对办理
-/
def check_8069039a71cf_25 : Rule :=
  ⟨"采伐林地上的林木应当申请采伐许可证，", "按照", "许可证的规定", "进行采伐，并限期更新", .direct⟩
theorem rule_8069039a71cf_25 (e : Evidence) :
    review check_8069039a71cf_25 e = success check_8069039a71cf_25.mode ↔
    e.scope check_8069039a71cf_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8069039a71cf_25.authority = .yes ∧ e.version check_8069039a71cf_25.authority = .yes ∧
    route check_8069039a71cf_25 e = .yes ∧ e.performed check_8069039a71cf_25.act = .yes ∧
    e.conformity check_8069039a71cf_25.authority check_8069039a71cf_25.act = .yes :=
  success_iff check_8069039a71cf_25 e
example : tests check_8069039a71cf_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十六条（节选）　禁止毁林开垦、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮以及过度修枝的毁林行为。
直接禁止行为
-/
def check_8069039a71cf_26 : Rule := ⟨.direct, "", "", "毁林开垦、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮以及过度修枝的毁林行为"⟩
theorem rule_8069039a71cf_26 (e : Evidence) :
    review check_8069039a71cf_26 e = .conflict ↔ conflictFacts check_8069039a71cf_26 e :=
  conflict_iff check_8069039a71cf_26 e
example : tests check_8069039a71cf_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十七条（节选）　树种更替和林木更新应当经其行政主管部门批准。
必经手续要求
-/
def check_8069039a71cf_27 : Rule := ⟨"树种更替和林木更新", .duty, "其行政主管部门批准", .approval, ""⟩
theorem rule_8069039a71cf_27 (e : Evidence) :
    review check_8069039a71cf_27 e = .satisfied ↔ completed check_8069039a71cf_27 e :=
  completed_iff check_8069039a71cf_27 e
example : tests check_8069039a71cf_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十八条（节选）　城市范围内的绿化树木禁止损毁和擅自砍伐、移植，确需砍伐、移植的应当经园林绿化行政主管部门批准。
必经手续要求
-/
def check_8069039a71cf_28 : Rule := ⟨"城市范围内的绿化树木禁止损毁和擅自砍伐、移植，确需砍伐、移植的", .duty, "园林绿化行政主管部门批准", .approval, ""⟩
theorem rule_8069039a71cf_28 (e : Evidence) :
    review check_8069039a71cf_28 e = .satisfied ↔ completed check_8069039a71cf_28 e :=
  completed_iff check_8069039a71cf_28 e
example : tests check_8069039a71cf_28 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第二十九条（节选）　名胜古迹、革命纪念地、自然保护区内的树木禁止采伐。
单项禁止记录核对
-/
def check_8069039a71cf_29 : Rule :=
  ⟨"名胜古迹、革命纪念地、自然保护区内的树木", ["禁止采伐"]⟩
theorem rule_8069039a71cf_29 (e : Evidence) :
    (review check_8069039a71cf_29 e = .noneOccurred ↔
      check_8069039a71cf_29.prohibitions ≠ [] ∧ e.scope check_8069039a71cf_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8069039a71cf_29.prohibitions, e.occurred s = .no) ∧
    (review check_8069039a71cf_29 e = .prohibitedSeen ↔
      check_8069039a71cf_29.prohibitions ≠ [] ∧ e.scope check_8069039a71cf_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8069039a71cf_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_8069039a71cf_29 e
example : tests check_8069039a71cf_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十条（节选）　绿化行政主管部门负责监督和技术指导，
分工和事项分别核对
-/
def check_8069039a71cf_30 : Rule :=
  ⟨"绿化行政主管部门", "", .responsible, none, "监督和技术指导"⟩
theorem rule_8069039a71cf_30 (e : Evidence) :
    review check_8069039a71cf_30 e = .matched ↔ confirmed check_8069039a71cf_30 e :=
  matched_iff check_8069039a71cf_30 e
example : tests check_8069039a71cf_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文
第三十一条　任何单位和个人不得擅自占用林地和园林绿地，不得在林地和园林绿地内开挖取土、倾倒垃圾、搭建房屋和棚架、损坏绿化设施、毁坏植被。
确需临时占用林地和园林绿地的，应当经绿化行政主管部门批准。临时占用期限一般不得超过二年。
临时占用林地和园林绿地的，占用期满后，应当恢复植被。因占用造成损失的，应当赔偿。
数量上限 · 「不得超过二年」
-/
def check_8069039a71cf_31 := ceilingMet 2
theorem rule_8069039a71cf_31 (actual : Nat) : check_8069039a71cf_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8069039a71cf_31 1, check_8069039a71cf_31 2, check_8069039a71cf_31 3) = (true, true, false) := by decide

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当根据义务植树规划和任务，每年安排专项资金用于开展义务植树活动。
遵照依据核对
-/
def check_8069039a71cf_32 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "义务植树规划和任务", "每年安排专项资金用于开展义务植树活动"⟩
theorem rule_8069039a71cf_32 (e : Evidence) :
    review check_8069039a71cf_32 e = .met ↔ fulfilled check_8069039a71cf_32 e :=
  met_iff check_8069039a71cf_32 e
example : tests check_8069039a71cf_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立永久性绿地管理和保护机制，
建立或设立事项
-/
def check_8069039a71cf_33 : Rule := ⟨.establish, "市、县（市、区）人民政府", "永久性绿地管理和保护机制"⟩
theorem rule_8069039a71cf_33 (e : Evidence) :
    review check_8069039a71cf_33 e = .missing ↔ gap check_8069039a71cf_33 e :=
  gap_iff check_8069039a71cf_33 e
example : tests check_8069039a71cf_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当设立古树名木保护专项资金。
建立或设立事项
-/
def check_8069039a71cf_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "古树名木保护专项资金"⟩
theorem rule_8069039a71cf_35 (e : Evidence) :
    review check_8069039a71cf_35 e = .missing ↔ gap check_8069039a71cf_35 e :=
  gap_iff check_8069039a71cf_35 e
example : tests check_8069039a71cf_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十四条（节选）　建立森林生态效益补偿制度，市、县（市、区）人民政府设立森林生态效益补偿基金，专项用于生态公益林的营造、抚育、保护和管理。
制度和政策行动的记录与成效分核
-/
def check_8069039a71cf_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "森林生态效益补偿制度，市、县（市、区）人民政府设立森林生态效益补偿基金，专项用于生态公益林的营造、抚育、保护和管理"⟩
theorem rule_8069039a71cf_34 (e : Evidence) (f : String → Fact) :
    ((review check_8069039a71cf_34 e).1 = .recorded ↔
      check_8069039a71cf_34.verbs ≠ [] ∧ e.scope check_8069039a71cf_34.context = .yes ∧
      e.sameSubject check_8069039a71cf_34.subject = .yes ∧
      ∀ v ∈ check_8069039a71cf_34.verbs, e.measure v check_8069039a71cf_34.subject = .yes) ∧
    review check_8069039a71cf_34 {e with outcome := f} = ((review check_8069039a71cf_34 e).1, f check_8069039a71cf_34.subject) :=
  ⟨recorded_iff check_8069039a71cf_34 e, outcome_independent check_8069039a71cf_34 e f⟩
example : tests check_8069039a71cf_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十六条（节选）　用材林、经济林、能源林及其林地使用权可以依法转让，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8069039a71cf_36 : Rule :=
  ⟨"用材林、经济林、能源林及其林地使用权", "本分句依上下文确定的适用主体", "", "依法转让", .choice⟩
theorem rule_8069039a71cf_36 (e : Evidence) :
    review check_8069039a71cf_36 e = outcome check_8069039a71cf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8069039a71cf_36.context = .yes ∧ e.party check_8069039a71cf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8069039a71cf_36.action = .yes ∧ qualification check_8069039a71cf_36 e = .yes :=
  review_iff check_8069039a71cf_36 e
example : tests check_8069039a71cf_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8069039a71cf_37 : Rule := ⟨"8069039a71cf_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8069039a71cf_37 (x : Evidence) :
    review check_8069039a71cf_37 x = .follow ↔ supported check_8069039a71cf_37 x :=
  supported_iff check_8069039a71cf_37 x
example : tests check_8069039a71cf_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第三十八条（节选）　违反本条例第二十五条第三款规定，擅自采挖移植林木的，由林业行政主管部门按照盗伐或者滥伐林木予以处罚。
同版引款前件
-/
def check_8069039a71cf_38 : Rule :=
  ⟨⟨"8069039a71cf", 25, 3, 0⟩, "擅自采挖移植林木的，由林业行政主管部门按照盗伐或者滥伐林木予以处罚"⟩
theorem rule_8069039a71cf_38 (e : Evidence) :
    review check_8069039a71cf_38 e = .triggerMatched ↔
      e.basis = check_8069039a71cf_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8069039a71cf_38.remainder = .yes :=
  trigger_iff check_8069039a71cf_38 e
example : tests check_8069039a71cf_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文
第三十九条　违反本条例第三十条规定，擅自移植古树名木的，由绿化行政主管部门责令改正，限期恢复原状；非法买卖古树名木的，没收树木和其变卖所得，可以对买卖双方分别处以交易价一倍以上三倍以下的罚款；擅自采伐或者移植致使古树名木死亡的，处以评估价三倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_8069039a71cf_39 := scaledBand 1 3
theorem rule_8069039a71cf_39 (base paid : Nat) :
    check_8069039a71cf_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8069039a71cf_39 101 100, check_8069039a71cf_39 101 101, check_8069039a71cf_39 101 303, check_8069039a71cf_39 101 304, check_8069039a71cf_39 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文
第四十条　违反本条例第三十一条第一款规定，擅自占用园林绿地的，由园林绿化行政主管部门责令限期退还、恢复原状，可以处以所占园林绿地面积每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_8069039a71cf_40 := inBand 50000 100000
theorem rule_8069039a71cf_40 (fen : Nat) :
    check_8069039a71cf_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_8069039a71cf_40 49999, check_8069039a71cf_40 50000, check_8069039a71cf_40 100000, check_8069039a71cf_40 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第四十一条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_8069039a71cf_41 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的", "从其规定", .referral⟩
theorem rule_8069039a71cf_41 (e : Evidence) :
    applyRule check_8069039a71cf_41 e = result check_8069039a71cf_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8069039a71cf_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8069039a71cf_41.response = .yes :=
  triggered_iff check_8069039a71cf_41 e
example : tests check_8069039a71cf_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8069039a71cf_42 : Rule := ⟨"8069039a71cf_42", .criminal, "构成犯罪的"⟩
theorem rule_8069039a71cf_42 (x : Evidence) :
    review check_8069039a71cf_42 x = .criminal ↔ supported check_8069039a71cf_42 x :=
  supported_iff check_8069039a71cf_42 x
example : tests check_8069039a71cf_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第四十三条（节选）　本条例所称古树为百年以上树龄的树木
分项核对（古树定义）
-/
-- 仅译树龄满一百年的古树定义，包含一百年整，树龄由外部核实。名木另核。
def appliesTo_8069039a71cf_43 (tree atLeastCentury : Bool) : Bool :=
  tree && atLeastCentury
theorem rule_8069039a71cf_43 (tree atLeastCentury : Bool) :
    appliesTo_8069039a71cf_43 tree atLeastCentury = true ↔ tree = true ∧ atLeastCentury = true := by
  simp [appliesTo_8069039a71cf_43]
example : appliesTo_8069039a71cf_43 true true = true := by decide
example : appliesTo_8069039a71cf_43 true false = false := by decide
example : appliesTo_8069039a71cf_43 false true = false := by decide
example : appliesTo_8069039a71cf_43 false false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《盐城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d78ac4b700a
原文节选
第四十四条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8069039a71cf_44 := reached 20160301
theorem rule_8069039a71cf_44 (d : Nat) (h : check_8069039a71cf_44 d) (later : Nat) (le : d ≤ later) :
    check_8069039a71cf_44 later := reached_later h le
example : ¬ check_8069039a71cf_44 20160229 ∧ check_8069039a71cf_44 20160301 := by
  unfold check_8069039a71cf_44 reached
  decide

end LocalLaw.Supplement
