import LocalLaw.Activities
import LocalLaw.AssignedOffices
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.Directions
import LocalLaw.EnactmentPurpose
import LocalLaw.Guidance
import LocalLaw.GuidingPrinciples
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NoUnilateral
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.PairedNorms
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.Rectifications
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import Std

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第一条（节选）　为了加强租赁住房的安全管理，规范住房租赁活动，保护人身和财产安全，提升居住品质，维护社会秩序和公共安全，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《江苏省城市房地产交易管理条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3ec27bf677fb_1 : Rule :=
  ⟨["加强租赁住房的安全管理，规范住房租赁活动，保护人身和财产安全，提升居住品质，维护社会秩序和公共安全"], some "根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《江苏省城市房地产交易管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_3ec27bf677fb_1 (e : Review) :
    linked check_3ec27bf677fb_1 e = true ↔ e.sameVersion = true ∧ check_3ec27bf677fb_1.goals ≠ [] ∧
      (∀ g ∈ check_3ec27bf677fb_1.goals, e.supported g = true) ∧
      (∀ s, check_3ec27bf677fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3ec27bf677fb_1.background = some s → e.identified s = true) :=
  linked_iff check_3ec27bf677fb_1 e
set_option maxRecDepth 4096 in
example : tests check_3ec27bf677fb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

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

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文
第二条　本市行政区域内租赁住房安全管理，适用本条例。
地域和事项 · 「本市行政区域内租赁住房安全管理，适用本条例。」
-/
def domain_3ec27bf677fb_2 : Domain := ⟨"江苏省", "常州市", "租赁住房安全管理", false⟩
def check_3ec27bf677fb_2 := route domain_3ec27bf677fb_2
theorem rule_3ec27bf677fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ec27bf677fb_2 p c fact other = .included ↔ territory domain_3ec27bf677fb_2 p c ∧
    fact domain_3ec27bf677fb_2.subject = .yes ∧ (domain_3ec27bf677fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ec27bf677fb_2 p c fact other
example : check_3ec27bf677fb_2 "江苏省" "常州市" (fun _ => .yes) .no = .included := by decide
example : check_3ec27bf677fb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ec27bf677fb_2 "江苏省" "常州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三条（节选）　租赁住房安全管理应当以人为本，坚持安全第一、源头预防、部门协同、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_3ec27bf677fb_3 : Rule :=
  ⟨"租赁住房安全管理应当以人为本，", "坚持", "安全第一", "源头预防", ["部门协同", "属地管理", "综合治理"]⟩
theorem rule_3ec27bf677fb_3 (e : Evidence) :
    review check_3ec27bf677fb_3 e = .met ↔ confirmed check_3ec27bf677fb_3 e :=
  met_iff check_3ec27bf677fb_3 e
example : tests check_3ec27bf677fb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四条（节选）　租赁住房的出租人是租赁住房安全的第一责任人，应当保障租赁住房建筑结构、供电、燃气、消防设施和室内空气质量等方面符合安全要求，依法依规明确租赁住房使用中的安全责任。
同一事项的主体范围与履行义务
-/
def check_3ec27bf677fb_4 : Rule :=
  ⟨"租赁住房的出租人是租赁住房安全的第一责任人", "依原条核实的行为主体或事项", "", "保障租赁住房建筑结构、供电、燃气、消防设施和室内空气质量等方面符合安全要求，依法依规明确租赁住房使用中的安全责任", .duty⟩
theorem rule_3ec27bf677fb_4 (e : Evidence) :
    review check_3ec27bf677fb_4 e = outcome check_3ec27bf677fb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec27bf677fb_4.context = .yes ∧ e.party check_3ec27bf677fb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec27bf677fb_4.action = .yes ∧ qualification check_3ec27bf677fb_4 e = .yes :=
  review_iff check_3ec27bf677fb_4 e
example : tests check_3ec27bf677fb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第五条（节选）　本市各级人民政府负责本行政区域内的租赁住房安全工作。
直接负责事项
-/
def check_3ec27bf677fb_5 : Rule := ⟨.direct, "本市各级人民政府", "本行政区域内的租赁住房安全工作"⟩
theorem rule_3ec27bf677fb_5 (x : Record) :
    assess check_3ec27bf677fb_5 x = .missing ↔
      x.inScope check_3ec27bf677fb_5.office check_3ec27bf677fb_5.matter = .yes ∧
      allocation check_3ec27bf677fb_5 x = .yes ∧ x.performed check_3ec27bf677fb_5.office check_3ec27bf677fb_5.matter = .no :=
  missing_iff _ _
example : tests check_3ec27bf677fb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第六条（节选）　市公安机关牵头组织实施本条例。公安机关负责租赁住房居住登记、治安管理工作，
条款中的公民权益与法定事项
-/
-- 仅核对本条公安机关的两项管理职责。第一项取「公安机关」这类主体或条件，第二项取「租赁住房居住登记」这类对应事项。
def listedPair_3ec27bf677fb_6 (scope item : String) : Bool :=
  (["公安机关"] : List String).contains scope && (["租赁住房居住登记", "治安管理工作"] : List String).contains item
theorem rule_3ec27bf677fb_6 (s i : String) :
    listedPair_3ec27bf677fb_6 s i = true ↔ s ∈ (["公安机关"] : List String) ∧ i ∈ (["租赁住房居住登记", "治安管理工作"] : List String) := by
  simp only [listedPair_3ec27bf677fb_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3ec27bf677fb_6 "公安机关" "租赁住房居住登记" = true := by decide
example : listedPair_3ec27bf677fb_6 "公安机关" "治安管理工作" = true := by decide
example : listedPair_3ec27bf677fb_6 "公安机关" "未列事项" = false := by decide
example : listedPair_3ec27bf677fb_6 "未列对象" "治安管理工作" = false := by decide

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第七条（节选）　住房租赁相关行业协会应当建立健全行业服务标准和从业规范，督促会员单位依法经营和管理，开展从业人员专业技能培训，加强租赁纠纷的行业调解。
并列四项任务
-/
def check_3ec27bf677fb_7 : Rule := ⟨"住房租赁相关行业协会", "建立健全行业服务标准和从业规范", "督促会员单位依法经营和管理", ["开展从业人员专业技能培训", "加强租赁纠纷的行业调解"]⟩
theorem rule_3ec27bf677fb_7 (x : Record) :
    review check_3ec27bf677fb_7 x = .missing ↔ gap check_3ec27bf677fb_7 x :=
  missing_iff check_3ec27bf677fb_7 x
example : tests check_3ec27bf677fb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第八条（节选）　公安、住房城乡建设、消防救援等部门和单位应当建立租赁住房安全培训制度，
建立或设立事项
-/
def check_3ec27bf677fb_8 : Rule := ⟨.establish, "公安、住房城乡建设、消防救援等部门和单位", "租赁住房安全培训制度"⟩
theorem rule_3ec27bf677fb_8 (e : Evidence) :
    review check_3ec27bf677fb_8 e = .missing ↔ gap check_3ec27bf677fb_8 e :=
  gap_iff check_3ec27bf677fb_8 e
example : tests check_3ec27bf677fb_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十三条（节选）　公安、住房城乡建设、消防救援、市场监督管理、自然资源和规划、城市管理、电力管理等部门和单位，以及镇人民政府（街道办事处）应当建立执法联动工作机制，
建立或设立事项
-/
def check_3ec27bf677fb_33 : Rule := ⟨.establish, "公安、住房城乡建设、消防救援、市场监督管理、自然资源和规划、城市管理、电力管理等部门和单位，以及镇人民政府（街道办事处）", "执法联动工作机制"⟩
theorem rule_3ec27bf677fb_33 (e : Evidence) :
    review check_3ec27bf677fb_33 e = .missing ↔ gap check_3ec27bf677fb_33 e :=
  gap_iff check_3ec27bf677fb_33 e
example : tests check_3ec27bf677fb_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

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

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第九条（节选）　相关部门和单位受理投诉、举报后，应当按照规定处理，并及时反馈处置情况。
条件下的两项义务
-/
def check_3ec27bf677fb_9 : Branch := ⟨.dd, "相关部门和单位受理投诉、举报后", "", "按照规定处理", "及时反馈处置情况"⟩
theorem rule_3ec27bf677fb_9 (e) :
    evaluate check_3ec27bf677fb_9 e = .opposed ↔ Violated check_3ec27bf677fb_9 e :=
  conflict_iff _ _
example : tests check_3ec27bf677fb_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十五条（节选）　承租人转租住房的，应当经出租人书面同意，并依法分别履行承租人和出租人的安全责任。
条件下的两项义务
-/
def check_3ec27bf677fb_15 : Branch := ⟨.dd, "承租人转租住房的", "", "经出租人书面同意", "依法分别履行承租人和出租人的安全责任"⟩
theorem rule_3ec27bf677fb_15 (e) :
    evaluate check_3ec27bf677fb_15 e = .opposed ↔ Violated check_3ec27bf677fb_15 e :=
  conflict_iff _ _
example : tests check_3ec27bf677fb_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十条（节选）　任何单位和个人对在租赁住房安全管理过程中获悉的相关住房及个人信息，应当依法予以保密，不得泄露、出售或者非法提供给他人。
并列分句核对义务与禁止
-/
def check_3ec27bf677fb_10 : Rule :=
  ⟨⟨"任何单位和个人对在租赁住房安全管理过程中获悉的相关住房及个人信息，", .duty, "依法予以保密"⟩, ⟨"", .ban, "泄露、出售或者非法提供给他人"⟩⟩
theorem rule_3ec27bf677fb_10 (a b : Evidence) :
    review check_3ec27bf677fb_10 a b =
      (interpret check_3ec27bf677fb_10.first.mode .yes, interpret check_3ec27bf677fb_10.second.mode .yes) ↔
      (a.applies check_3ec27bf677fb_10.first = .yes ∧ a.occurrence check_3ec27bf677fb_10.first = .yes) ∧
      (b.applies check_3ec27bf677fb_10.second = .yes ∧ b.occurrence check_3ec27bf677fb_10.second = .yes) :=
  review_iff check_3ec27bf677fb_10 a b
example : tests check_3ec27bf677fb_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十一条（节选）　有下列情形之一的房屋，不得出租：（一）属于违法建筑的；（二）违反规定改变房屋使用性质的；（三）不符合安全、防灾等工程建设强制性标准的；（四）经鉴定属于危险房屋不能用于居住的；（五）法律、法规禁止出租的其他情形。
择一事由和适用性核对
-/
def check_3ec27bf677fb_11 : Rule :=
  ⟨"有下列情形之一的房屋，不得出租：", .trigger, "属于违法建筑的", "违反规定改变房屋使用性质的", ["不符合安全、防灾等工程建设强制性标准的",
   "经鉴定属于危险房屋不能用于居住的",
   "法律、法规禁止出租的其他情形"]⟩
theorem rule_3ec27bf677fb_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3ec27bf677fb_11 s xs = hit check_3ec27bf677fb_11.mode ↔
      s = .yes ∧ xs.length = count check_3ec27bf677fb_11 ∧ witness check_3ec27bf677fb_11.mode ∈ xs :=
  hit_iff check_3ec27bf677fb_11 s xs
example : tests check_3ec27bf677fb_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十二条（节选）　租赁住房当事人不得擅自改变住房原有建筑主体和承重结构，
擅自行为禁止核对
-/
def check_3ec27bf677fb_12 : Rule :=
  ⟨"租赁住房当事人不得擅自", "", none, true, "改变住房原有建筑主体和承重结构"⟩
theorem rule_3ec27bf677fb_12 (e : Evidence) :
    review check_3ec27bf677fb_12 e = .triggered ↔ triggered check_3ec27bf677fb_12 e :=
  triggered_iff check_3ec27bf677fb_12 e
example : tests check_3ec27bf677fb_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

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

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十三条（节选）　原始设计为厨房、卫生间、阳台、储藏室、车库等非居住空间的，不得出租用于居住。
条件禁止
-/
def check_3ec27bf677fb_13 : Clause := .ban "原始设计为厨房、卫生间、阳台、储藏室、车库等非居住空间的" "" "出租用于居住"
theorem rule_3ec27bf677fb_13 (f : Key → Fact) :
    evaluate check_3ec27bf677fb_13 f = .opposed ↔ Opposed check_3ec27bf677fb_13 f :=
  opposed_iff _ _
example : probes check_3ec27bf677fb_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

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

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十六条（节选）　自然人转租住房五套（间）以上的，应当依法办理市场主体登记。
条件义务
-/
def check_3ec27bf677fb_16 : Clause := .duty "自然人转租住房五套（间）以上的" "" "依法办理市场主体登记"
theorem rule_3ec27bf677fb_16 (f : Key → Fact) :
    evaluate check_3ec27bf677fb_16 f = .opposed ↔ Opposed check_3ec27bf677fb_16 f :=
  opposed_iff _ _
example : probes check_3ec27bf677fb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文
第十七条　本市实行住房租赁备案制度。
出租人应当自签订、变更或者终止住房租赁合同之日起三十日内，按照规定到住房所在地的住房城乡建设主管部门办理备案。住房租赁备案可以通过住房租赁综合管理服务平台，也可以到住房城乡建设主管部门委托的住房所在地镇人民政府（街道办事处）办理。住房租赁备案具体办法由市住房城乡建设主管部门制定。
鼓励出租人、承租人通过住房租赁综合管理服务平台完成住房租赁合同在线签约，自动提交备案。住房租赁企业租赁住房或者房地产经纪机构促成住房租赁的，由住房租赁企业或者房地产经纪机构通过住房租赁综合管理服务平台办理住房租赁合同网签备案。住房城乡建设主管部门应当提供住房租赁综合管理服务平台数据接口，并与相关企业业务系统联网，实现住房租赁合同即时网签备案。
公安机关在办理流动人口居住登记时，应当告知出租人、承租人及时办理住房租赁备案。
日数余量 · 「自签订、变更或者终止住房租赁合同之日起三十日内」
-/
def check_3ec27bf677fb_17 := remaining .day 30
theorem rule_3ec27bf677fb_17 (used : Nat) :
    (∃ r : Int, check_3ec27bf677fb_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3ec27bf677fb_17 .day 29, check_3ec27bf677fb_17 .day 30, check_3ec27bf677fb_17 .day 31, check_3ec27bf677fb_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十八条（节选）　市人民政府应当组织公安、住房城乡建设、消防救援等部门和单位建立住房租赁综合管理服务平台，整合住房租赁相关的各类行政管理和公共服务信息资源。
并列两项任务
-/
def check_3ec27bf677fb_18 : Rule := ⟨"市人民政府", "组织公安、住房城乡建设、消防救援等部门和单位建立住房租赁综合管理服务平台", "整合住房租赁相关的各类行政管理和公共服务信息资源", []⟩
theorem rule_3ec27bf677fb_18 (x : Record) :
    review check_3ec27bf677fb_18 x = .missing ↔ gap check_3ec27bf677fb_18 x :=
  missing_iff check_3ec27bf677fb_18 x
example : tests check_3ec27bf677fb_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十条（节选）　市、辖市（区）人民政府应当采取多种措施，培育和发展住房租赁市场。
并列两项任务
-/
def check_3ec27bf677fb_20 : Rule := ⟨"市、辖市（区）人民政府", "采取多种措施", "培育和发展住房租赁市场", []⟩
theorem rule_3ec27bf677fb_20 (x : Record) :
    review check_3ec27bf677fb_20 x = .missing ↔ gap check_3ec27bf677fb_20 x :=
  missing_iff check_3ec27bf677fb_20 x
example : tests check_3ec27bf677fb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第十九条（节选）　市、辖市（区）人民政府相关部门和单位应当加强对租赁住房装修、使用方面的指导。
加强工作
-/
def check_3ec27bf677fb_19 : Rule := ⟨"市、辖市（区）人民政府相关部门和单位", .strengthen, "对租赁住房装修、使用方面的指导"⟩
theorem rule_3ec27bf677fb_19 (e : Evidence) :
    review check_3ec27bf677fb_19 e = .missing ↔ gap check_3ec27bf677fb_19 e :=
  gap_iff check_3ec27bf677fb_19 e
example : tests check_3ec27bf677fb_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十一条（节选）　不得向无法提供合法有效身份证明的个人，或者未经监护人同意向不满十六周岁的未成年人出租房屋。
分项核对（出租限制）
-/
-- 出租给个人时，核对无法提供合法有效身份证明或未满十六周岁且未经监护人同意的两个分支。
def appliesTo_3ec27bf677fb_21 (renting identityUnavailable underSixteen guardianConsent : Bool) : Bool :=
  renting && (identityUnavailable || (underSixteen && !guardianConsent))
theorem rule_3ec27bf677fb_21 (renting identityUnavailable underSixteen guardianConsent : Bool) :
    appliesTo_3ec27bf677fb_21 renting identityUnavailable underSixteen guardianConsent = true ↔ renting = true ∧ (identityUnavailable = true ∨ (underSixteen = true ∧ guardianConsent = false)) := by
  simp [appliesTo_3ec27bf677fb_21]
example : appliesTo_3ec27bf677fb_21 true true true true = true := by decide
example : appliesTo_3ec27bf677fb_21 true true true false = true := by decide
example : appliesTo_3ec27bf677fb_21 true true false true = true := by decide
example : appliesTo_3ec27bf677fb_21 true true false false = true := by decide
example : appliesTo_3ec27bf677fb_21 true false true false = true := by decide
example : appliesTo_3ec27bf677fb_21 true false true true = false := by decide
example : appliesTo_3ec27bf677fb_21 true false false true = false := by decide
example : appliesTo_3ec27bf677fb_21 true false false false = false := by decide
example : appliesTo_3ec27bf677fb_21 false true true true = false := by decide
example : appliesTo_3ec27bf677fb_21 false true true false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十二条（节选）　住房按间出租的，出租人除应当遵守本条例第二十一条规定外，还应当确定联络人员，并向物业服务企业或者业主委员会提供联络人员的联系方式；未委托物业服务企业实施物业管理且未成立业主委员会的，向村（居）民委员会提供联系方式。
分项核对（联络方式）
-/
-- 只核对按间出租且未委托物业服务企业管理、未成立业主委员会时，欠缺向村居民委员会提供联络方式的情形。
def appliesTo_3ec27bf677fb_22 (rentedByRoom serviceEntrusted ownersCommittee sentToResidents : Bool) : Bool :=
  rentedByRoom && (!serviceEntrusted && (!ownersCommittee && !sentToResidents))
theorem rule_3ec27bf677fb_22 (rentedByRoom serviceEntrusted ownersCommittee sentToResidents : Bool) :
    appliesTo_3ec27bf677fb_22 rentedByRoom serviceEntrusted ownersCommittee sentToResidents = true ↔ rentedByRoom = true ∧ (serviceEntrusted = false ∧ (ownersCommittee = false ∧ sentToResidents = false)) := by
  simp [appliesTo_3ec27bf677fb_22]
example : appliesTo_3ec27bf677fb_22 true false false false = true := by decide
example : appliesTo_3ec27bf677fb_22 true true true true = false := by decide
example : appliesTo_3ec27bf677fb_22 true true true false = false := by decide
example : appliesTo_3ec27bf677fb_22 true true false true = false := by decide
example : appliesTo_3ec27bf677fb_22 true true false false = false := by decide
example : appliesTo_3ec27bf677fb_22 true false true true = false := by decide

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

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十三条（节选）　留宿他人居住超过七日或者增加实际居住人员的，应当及时向公安机关申报变更登记居住信息。
分句条件义务
-/
def check_3ec27bf677fb_23 : Branch := ⟨.d, "留宿他人居住超过七日或者增加实际居住人员的", "", "及时向公安机关申报变更登记居住信息", ""⟩
theorem rule_3ec27bf677fb_23 (e) :
    evaluate check_3ec27bf677fb_23 e = .opposed ↔ Violated check_3ec27bf677fb_23 e :=
  conflict_iff _ _
example : tests check_3ec27bf677fb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十四条（节选）　确需安装金属栅栏等设施的，应当便于从内部开启。
分句条件义务
-/
def check_3ec27bf677fb_24 : Branch := ⟨.d, "确需安装金属栅栏等设施的", "", "便于从内部开启", ""⟩
theorem rule_3ec27bf677fb_24 (e) :
    evaluate check_3ec27bf677fb_24 e = .opposed ↔ Violated check_3ec27bf677fb_24 e :=
  conflict_iff _ _
example : tests check_3ec27bf677fb_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十五条（节选）　鼓励在租赁住房安装简易消防设施，配备防烟面罩、强光手电筒、救生缓降器、自救呼吸器等逃生辅助装置。
政策表述与事项
-/
def check_3ec27bf677fb_25 : Rule := ⟨"", [.encourage], .none, "在租赁住房安装简易消防设施，配备防烟面罩、强光手电筒、救生缓降器、自救呼吸器等逃生辅助装置"⟩
theorem rule_3ec27bf677fb_25 (e : Evidence) (cs : List Claim) :
    review check_3ec27bf677fb_25 e cs = .matchesText ↔ applies check_3ec27bf677fb_25 e cs :=
  matches_iff check_3ec27bf677fb_25 e cs
example : tests check_3ec27bf677fb_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十六条（节选）　出租人、承租人和实际居住人不得占用、堵塞、封闭疏散通道、安全出口、消防车通道等区域，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3ec27bf677fb_26 : Rule :=
  ⟨"出租人、承租人和实际居住人", "本分句依上下文确定的适用主体", "", "占用、堵塞、封闭疏散通道、安全出口、消防车通道等区域", .ban⟩
theorem rule_3ec27bf677fb_26 (e : Evidence) :
    review check_3ec27bf677fb_26 e = outcome check_3ec27bf677fb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec27bf677fb_26.context = .yes ∧ e.party check_3ec27bf677fb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec27bf677fb_26.action = .yes ∧ qualification check_3ec27bf677fb_26 e = .yes :=
  review_iff check_3ec27bf677fb_26 e
example : tests check_3ec27bf677fb_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十七条（节选）　禁止电动车进入住宅小区电梯。
直接禁止行为
-/
def check_3ec27bf677fb_27 : Rule := ⟨.direct, "", "", "电动车进入住宅小区电梯"⟩
theorem rule_3ec27bf677fb_27 (e : Evidence) :
    review check_3ec27bf677fb_27 e = .conflict ↔ conflictFacts check_3ec27bf677fb_27 e :=
  conflict_iff check_3ec27bf677fb_27 e
example : tests check_3ec27bf677fb_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十八条（节选）　出租人、承租人和实际居住人应当依法安全用电，不得违规拉线接电、超负荷用电、违规使用大功率用电设备或者实施其他危害用电安全的行为。
同案履行及禁止核对
-/
def check_3ec27bf677fb_28 : Rule :=
  ⟨"出租人、承租人和实际居住人应当", "依法安全用电", "不得", "违规拉线接电、超负荷用电、违规使用大功率用电设备或者实施其他危害用电安全的行为", .mustNot⟩
theorem rule_3ec27bf677fb_28 (e : Evidence) :
    review check_3ec27bf677fb_28 e = .met ↔ complete check_3ec27bf677fb_28 e :=
  met_iff check_3ec27bf677fb_28 e
example : tests check_3ec27bf677fb_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第二十九条（节选）　租赁住房内安装、使用燃气燃烧器具，应当符合法律、法规以及相关技术标准和消防安全规定。
规定要求核对
-/
def check_3ec27bf677fb_29 : Rule := ⟨.provisions, "租赁住房内安装、使用燃气燃烧器具，", "符合", "法律、法规以及相关技术标准和消防安全规定", []⟩
theorem rule_3ec27bf677fb_29 (e : Evidence) :
    review check_3ec27bf677fb_29 e = .unmet ↔ gap check_3ec27bf677fb_29 e :=
  gap_iff check_3ec27bf677fb_29 e
example : tests check_3ec27bf677fb_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十条（节选）　鼓励保险机构提供符合租赁住房消防安全管理需要的保险产品和服务。
鼓励事项
-/
def check_3ec27bf677fb_30 : Rule := ⟨.encourage, "", none, "保险机构提供符合租赁住房消防安全管理需要的保险产品和服务"⟩
theorem rule_3ec27bf677fb_30 (e : Evidence) (c : Claim) :
    review check_3ec27bf677fb_30 e c = .matchesText ↔ applies check_3ec27bf677fb_30 e c :=
  matches_iff check_3ec27bf677fb_30 e c
example : tests check_3ec27bf677fb_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十一条（节选）　辖市（区）人民政府应当结合区域实际，统筹组织相关部门和单位开展租赁住房安全隐患排查，
结合特定情况办理
-/
def check_3ec27bf677fb_31 : Rule := ⟨"辖市（区）人民政府", .consider, "结合区域实际", "统筹组织相关部门和单位开展租赁住房安全隐患排查"⟩
theorem rule_3ec27bf677fb_31 (e : Evidence) :
    review check_3ec27bf677fb_31 e = .missing ↔ gap check_3ec27bf677fb_31 e :=
  gap_iff check_3ec27bf677fb_31 e
example : tests check_3ec27bf677fb_31 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十二条（节选）　推行租赁住房安全分级分类管理。
地方行动与政策成效分开记录
-/
def check_3ec27bf677fb_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "租赁住房安全分级分类管理"⟩
theorem rule_3ec27bf677fb_32 (e : Evidence) (f : String → Fact) :
    ((review check_3ec27bf677fb_32 e).1 = .recorded ↔
      check_3ec27bf677fb_32.verbs ≠ [] ∧ e.scope check_3ec27bf677fb_32.context = .yes ∧
      e.sameSubject check_3ec27bf677fb_32.subject = .yes ∧
      ∀ v ∈ check_3ec27bf677fb_32.verbs, e.measure v check_3ec27bf677fb_32.subject = .yes) ∧
    review check_3ec27bf677fb_32 {e with outcome := f} = ((review check_3ec27bf677fb_32 e).1, f check_3ec27bf677fb_32.subject) :=
  ⟨recorded_iff check_3ec27bf677fb_32 e, outcome_independent check_3ec27bf677fb_32 e f⟩
example : tests check_3ec27bf677fb_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十四条（节选）　村（居）民委员会和物业服务企业，应当依法落实安全责任，按照网格化服务管理要求，协助做好租赁住房信息采集、安全隐患排查等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ec27bf677fb_34 : Rule :=
  ⟨"村（居）民委员会和物业服务企业，", "本分句依上下文确定的适用主体", "依法", "落实安全责任，按照网格化服务管理要求，协助做好租赁住房信息采集、安全隐患排查等工作", .duty⟩
theorem rule_3ec27bf677fb_34 (e : Evidence) :
    review check_3ec27bf677fb_34 e = outcome check_3ec27bf677fb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec27bf677fb_34.context = .yes ∧ e.party check_3ec27bf677fb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec27bf677fb_34.action = .yes ∧ qualification check_3ec27bf677fb_34 e = .yes :=
  review_iff check_3ec27bf677fb_34 e
example : tests check_3ec27bf677fb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十五条（节选）　相关公用事业经营企业发现租赁当事人违规使用电气、燃气设施存在安全隐患的，应当书面告知其及时采取措施消除隐患。
分项核对（书面告知）
-/
-- 限本条相关公用事业经营企业，核对发现租赁当事人违规使用设施存在隐患后未按原文书面告知的情形。
def appliesTo_3ec27bf677fb_35 (irregularUse hazardDiscovered writtenNotice : Bool) : Bool :=
  irregularUse && (hazardDiscovered && !writtenNotice)
theorem rule_3ec27bf677fb_35 (irregularUse hazardDiscovered writtenNotice : Bool) :
    appliesTo_3ec27bf677fb_35 irregularUse hazardDiscovered writtenNotice = true ↔ irregularUse = true ∧ (hazardDiscovered = true ∧ writtenNotice = false) := by
  simp [appliesTo_3ec27bf677fb_35]
example : appliesTo_3ec27bf677fb_35 true true false = true := by decide
example : appliesTo_3ec27bf677fb_35 true true true = false := by decide
example : appliesTo_3ec27bf677fb_35 true false true = false := by decide
example : appliesTo_3ec27bf677fb_35 true false false = false := by decide
example : appliesTo_3ec27bf677fb_35 false true true = false := by decide
example : appliesTo_3ec27bf677fb_35 false true false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文
第三十六条　违反本条例第十三条，第十四条第二款、第三款规定，由住房城乡建设主管部门责令限期改正；逾期未改正的，可以处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3ec27bf677fb_36 := inBand 500000 3000000
theorem rule_3ec27bf677fb_36 (fen : Nat) :
    check_3ec27bf677fb_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3ec27bf677fb_36 499999, check_3ec27bf677fb_36 500000, check_3ec27bf677fb_36 3000000, check_3ec27bf677fb_36 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十七条（节选）　房地产经纪机构为本条例第十一条、第十三条规定的不符合出租条件的房屋提供租赁中介、代理服务的，由住房城乡建设主管部门责令限期改正，
限期指令核对
-/
def check_3ec27bf677fb_37 : Rule := ⟨"房地产经纪机构为本条例第十一条、第十三条规定的不符合出租条件的房屋提供租赁中介、代理服务的", "住房城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_3ec27bf677fb_37 (e : Evidence) :
    review check_3ec27bf677fb_37 e = .matched ↔ matched check_3ec27bf677fb_37 e :=
  matched_iff check_3ec27bf677fb_37 e
example : tests check_3ec27bf677fb_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十八条（节选）　违反本条例第十七条第二款、第三款规定，出租人、住房租赁企业、房地产经纪机构未办理租赁备案的，由住房城乡建设主管部门责令限期办理。
明示承办与办理环节
-/
def check_3ec27bf677fb_38 : Rule :=
  ⟨"违反本条例第十七条第二款、第三款规定，出租人、住房租赁企业、房地产经纪机构未办理租赁备案的，", false, .department, "住房城乡建设主管部门", .order, "责令限期办理"⟩
theorem rule_3ec27bf677fb_38 (e : Evidence) :
    review check_3ec27bf677fb_38 e = .matched ↔ confirmed check_3ec27bf677fb_38 e :=
  matched_iff check_3ec27bf677fb_38 e
example : tests check_3ec27bf677fb_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第三十九条（节选）　违反本条例第二十二条第一款规定，出租人未向物业服务企业、业主委员会或者村（居）民委员会提供联络人员联系方式的，由公安机关责令限期改正；逾期未改正的，处二百元以上五百元以下罚款。
分项核对（联系方式罚款的前提）
-/
-- 仅限第一款未提供联络人联系方式、已被责令限期改正且逾期未改正的分支，金额另核。
def appliesTo_3ec27bf677fb_39 (missingContact correctionOrdered overdue : Bool) : Bool :=
  missingContact && (correctionOrdered && overdue)
theorem rule_3ec27bf677fb_39 (missingContact correctionOrdered overdue : Bool) :
    appliesTo_3ec27bf677fb_39 missingContact correctionOrdered overdue = true ↔ missingContact = true ∧ (correctionOrdered = true ∧ overdue = true) := by
  simp [appliesTo_3ec27bf677fb_39]
example : appliesTo_3ec27bf677fb_39 true true true = true := by decide
example : appliesTo_3ec27bf677fb_39 true true false = false := by decide
example : appliesTo_3ec27bf677fb_39 true false true = false := by decide
example : appliesTo_3ec27bf677fb_39 true false false = false := by decide
example : appliesTo_3ec27bf677fb_39 false true true = false := by decide
example : appliesTo_3ec27bf677fb_39 false true false = false := by decide

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四十条（节选）　违反本条例第二十七条第一款、第二款规定，停放电动车或者为电动车（蓄电池）充电不符合要求的，由公安派出所、消防救援机构责令改正；
明示条件分句·责令事项及前提核对
-/
def check_3ec27bf677fb_40 : Rule :=
  ⟨"违反本条例第二十七条第一款、第二款规定，停放电动车或者为电动车（蓄电池）充电不符合要求的", "由公安派出所、消防救援机构责令改正", .rectify⟩
theorem rule_3ec27bf677fb_40 (e : Evidence) :
    inspectCase check_3ec27bf677fb_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ec27bf677fb_40.situation = .yes ∧ e.responseScope check_3ec27bf677fb_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ec27bf677fb_40.branch e = .yes ∧
    e.record check_3ec27bf677fb_40.branch check_3ec27bf677fb_40.response = .yes :=
  documented_iff check_3ec27bf677fb_40 e
example : tests check_3ec27bf677fb_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四十一条（节选）　违反本条例规定的行为，相关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3ec27bf677fb_41 : Rule := ⟨"违反本条例规定的行为，", "相关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_3ec27bf677fb_41 (e : Evidence) :
    review check_3ec27bf677fb_41 e = .refer ↔ directs check_3ec27bf677fb_41 e :=
  refer_iff check_3ec27bf677fb_41 e
example : tests check_3ec27bf677fb_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ec27bf677fb_42 : Rule := ⟨"3ec27bf677fb_42", .criminal, "构成犯罪的"⟩
theorem rule_3ec27bf677fb_42 (x : Evidence) :
    review check_3ec27bf677fb_42 x = .criminal ↔ supported check_3ec27bf677fb_42 x :=
  supported_iff check_3ec27bf677fb_42 x
example : tests check_3ec27bf677fb_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四十三条（节选）　以标准租金租赁的公有住房的承租人转租房屋的，按照本条例规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_3ec27bf677fb_43 : Rule :=
  ⟨"以标准租金租赁的公有住房的承租人转租房屋的", "按照本条例规定执行", .referral⟩
theorem rule_3ec27bf677fb_43 (e : Evidence) :
    applyRule check_3ec27bf677fb_43 e = result check_3ec27bf677fb_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ec27bf677fb_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ec27bf677fb_43.response = .yes :=
  triggered_iff check_3ec27bf677fb_43 e
example : tests check_3ec27bf677fb_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《常州市租赁住房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018432a92e301550
原文节选
第四十四条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ec27bf677fb_44 := reached 20230701
theorem rule_3ec27bf677fb_44 (d : Nat) (h : check_3ec27bf677fb_44 d) (later : Nat) (le : d ≤ later) :
    check_3ec27bf677fb_44 later := reached_later h le
example : ¬ check_3ec27bf677fb_44 20230630 ∧ check_3ec27bf677fb_44 20230701 := by
  unfold check_3ec27bf677fb_44 reached
  decide

end LocalLaw.Supplement
