import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Designations
import LocalLaw.FirstTwoItems
import LocalLaw.GovernmentLevels
import LocalLaw.GuidingPrinciples
import LocalLaw.JointTasks
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.Permissions
import LocalLaw.QualifiedEvents
import LocalLaw.Referrals
import LocalLaw.ReportRights
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import LocalLaw.TerritorialBranches
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第一条（节选）　为了加强对古树名木的保护，传承优秀传统文化，推进生态文明建设，根据《中华人民共和国森林法》、国务院《古树名木保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2cb1077c533_1 : Rule :=
  ⟨"加强对古树名木的保护", "传承优秀传统文化", ["推进生态文明建设"], (some "根据《中华人民共和国森林法》、国务院《古树名木保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a2cb1077c533_1 (e : Evidence) :
    review check_a2cb1077c533_1 e = .allSupported ↔ aligned check_a2cb1077c533_1 e :=
  allSupported_iff check_a2cb1077c533_1 e
example : tests check_a2cb1077c533_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二条（节选）　本市行政区域内古树名木的保护管理，适用本条例。
地域与主事项核对
-/
def check_a2cb1077c533_2 : Rule := ⟨"本市行政区域内", "古树名木的保护管理", none⟩
theorem rule_a2cb1077c533_2 (e : Evidence) :
    matched (review check_a2cb1077c533_2 e) ↔ (e check_a2cb1077c533_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a2cb1077c533_2).excluded = .no ∧
      ((e check_a2cb1077c533_2).primary "古树名木的保护管理" = .yes ∨ extensionFact check_a2cb1077c533_2 (e check_a2cb1077c533_2) = .yes) :=
  review_iff check_a2cb1077c533_2 e
example : tests check_a2cb1077c533_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第三条（节选）　古树名木保护管理工作坚持中国共产党的领导，坚持保护第一、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_a2cb1077c533_3 : Rule :=
  ⟨"古树名木保护管理工作坚持中国共产党的领导，", "坚持", "保护第一", "合理利用", ["分级管理"]⟩
theorem rule_a2cb1077c533_3 (e : Evidence) :
    review check_a2cb1077c533_3 e = .met ↔ confirmed check_a2cb1077c533_3 e :=
  met_iff check_a2cb1077c533_3 e
example : tests check_a2cb1077c533_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第四条（节选）　市、县（区）人民政府应当加强对古树名木保护管理工作的组织领导，
加强工作
-/
def check_a2cb1077c533_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对古树名木保护管理工作的组织领导"⟩
theorem rule_a2cb1077c533_4 (e : Evidence) :
    review check_a2cb1077c533_4 e = .missing ↔ gap check_a2cb1077c533_4 e :=
  gap_iff check_a2cb1077c533_4 e
example : tests check_a2cb1077c533_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第五条（节选）　自然资源和规划、住房和城乡建设、财政、公安、生态环境、文化广电和旅游（文物）等部门按照各自职责，做好古树名木保护管理相关工作。
职责分工事项
-/
def check_a2cb1077c533_5 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、财政、公安、生态环境、文化广电和旅游（文物）等部门", "做好古树名木保护管理相关工作"⟩
theorem rule_a2cb1077c533_5 (x : Record) :
    assess check_a2cb1077c533_5 x = .missing ↔
      x.inScope check_a2cb1077c533_5.office check_a2cb1077c533_5.matter = .yes ∧
      allocation check_a2cb1077c533_5 x = .yes ∧ x.performed check_a2cb1077c533_5.office check_a2cb1077c533_5.matter = .no :=
  missing_iff _ _
example : tests check_a2cb1077c533_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第六条（节选）　市、县（区）人民政府以及有关部门、单位应当宣传普及古树名木保护知识，支持古树名木科学保护研究，推广应用先进技术，提高保护管理水平。
并列四项任务
-/
def check_a2cb1077c533_6 : Rule := ⟨"市、县（区）人民政府以及有关部门、单位", "宣传普及古树名木保护知识", "支持古树名木科学保护研究", ["推广应用先进技术", "提高保护管理水平"]⟩
theorem rule_a2cb1077c533_6 (x : Record) :
    review check_a2cb1077c533_6 x = .missing ↔ gap check_a2cb1077c533_6 x :=
  missing_iff check_a2cb1077c533_6 x
example : tests check_a2cb1077c533_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第七条（节选）　任何单位和个人都有权举报、制止损害古树名木及其生长环境的行为。
单位及个人监督权核对
-/
def check_a2cb1077c533_7 : Rule := ⟨.unit, "任何单位和个人都", "举报、制止损害古树名木及其生长环境的行为",
    .report, [.stop], none⟩
theorem rule_a2cb1077c533_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_a2cb1077c533_7 e h a = .listed ↔ covered check_a2cb1077c533_7 e h a :=
  covered_iff check_a2cb1077c533_7 e h a
example : tests check_a2cb1077c533_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第九条（节选）　符合下列条件之一的树木可以申请认定为名木：（一）国家领袖人物、外国元首或者著名政治人物所植的树木；（二）国内外著名历史文化名人、知名科学家所植或者咏题的树木；（三）分布在名胜古迹、历史园林、宗教活动场所、名人故居等，且与著名历史文化名人或者重大历史事件有关的树木；（四）列入世界文化遗产保护内涵的标志性树木；（五）树木分类中作为模式标本来源的具有重要科学价值的树木；（六）其他具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
择一事由和适用性核对
-/
def check_a2cb1077c533_9 : Rule :=
  ⟨"符合下列条件之一的树木可以申请认定为名木：", .trigger, "国家领袖人物、外国元首或者著名政治人物所植的树木", "国内外著名历史文化名人、知名科学家所植或者咏题的树木", ["分布在名胜古迹、历史园林、宗教活动场所、名人故居等，且与著名历史文化名人或者重大历史事件有关的树木",
   "列入世界文化遗产保护内涵的标志性树木",
   "树木分类中作为模式标本来源的具有重要科学价值的树木",
   "其他具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木"]⟩
theorem rule_a2cb1077c533_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a2cb1077c533_9 s xs = hit check_a2cb1077c533_9.mode ↔
      s = .yes ∧ xs.length = count check_a2cb1077c533_9 ∧ witness check_a2cb1077c533_9.mode ∈ xs :=
  hit_iff check_a2cb1077c533_9 s xs
example : tests check_a2cb1077c533_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十条（节选）　在普查、补充调查以及古树名木认定等工作中，古树名木主管部门可以通过文献追踪、访谈估测、技术测定等方式组织开展古树名木鉴定。
条件许可行为
-/
def check_a2cb1077c533_10 : Rule := ⟨.may, some "在普查、补充调查以及古树名木认定等工作中", some "古树名木主管部门", "通过文献追踪、访谈估测、技术测定等方式组织开展古树名木鉴定"⟩
theorem rule_a2cb1077c533_10 (x : Request) :
    basis check_a2cb1077c533_10 x = .allowed ↔ established check_a2cb1077c533_10 x :=
  basis_iff check_a2cb1077c533_10 x
example : tests check_a2cb1077c533_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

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

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十一条（节选）　古树名木发生重大变化的，应当重新调整保护范围。
条件义务
-/
def check_a2cb1077c533_11 : Clause := .duty "古树名木发生重大变化的" "" "重新调整保护范围"
theorem rule_a2cb1077c533_11 (f : Key → Fact) :
    evaluate check_a2cb1077c533_11 f = .opposed ↔ Opposed check_a2cb1077c533_11 f :=
  opposed_iff _ _
example : probes check_a2cb1077c533_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十六条（节选）　日常养护责任人发生变更的，应当重新签订日常养护协议。
条件义务
-/
def check_a2cb1077c533_16 : Clause := .duty "日常养护责任人发生变更的" "" "重新签订日常养护协议"
theorem rule_a2cb1077c533_16 (f : Key → Fact) :
    evaluate check_a2cb1077c533_16 f = .opposed ↔ Opposed check_a2cb1077c533_16 f :=
  opposed_iff _ _
example : probes check_a2cb1077c533_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十三条（节选）　古树名木疑似死亡的，日常养护责任人应当及时报告县（区）古树名木主管部门。
条件义务
-/
def check_a2cb1077c533_23 : Clause := .duty "古树名木疑似死亡的" "日常养护责任人" "及时报告县（区）古树名木主管部门"
theorem rule_a2cb1077c533_23 (f : Key → Fact) :
    evaluate check_a2cb1077c533_23 f = .opposed ↔ Opposed check_a2cb1077c533_23 f :=
  opposed_iff _ _
example : probes check_a2cb1077c533_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十二条（节选）　市古树名木主管部门应当建立全市古树名木名录，
建立或设立事项
-/
def check_a2cb1077c533_12 : Rule := ⟨.establish, "市古树名木主管部门", "全市古树名木名录"⟩
theorem rule_a2cb1077c533_12 (e : Evidence) :
    review check_a2cb1077c533_12 e = .missing ↔ gap check_a2cb1077c533_12 e :=
  gap_iff check_a2cb1077c533_12 e
example : tests check_a2cb1077c533_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十三条（节选）　古树名木主管部门应当按照有关规范和要求，对古树名木设立保护标志，
遵照依据核对
-/
def check_a2cb1077c533_13 : Rule := ⟨"古树名木主管部门", .source, "按照", "有关规范和要求", "对古树名木设立保护标志"⟩
theorem rule_a2cb1077c533_13 (e : Evidence) :
    review check_a2cb1077c533_13 e = .met ↔ fulfilled check_a2cb1077c533_13 e :=
  met_iff check_a2cb1077c533_13 e
example : tests check_a2cb1077c533_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十四条（节选）　日常养护责任人应当做好日常看护、浇水、除草等工作，在古树名木出现确需修剪、生长异常、遭受损害等情形时，及时报告县（区）古树名木主管部门。
明示主体的整句履行义务
-/
def check_a2cb1077c533_14 : Rule :=
  ⟨"日常养护责任人", "日常养护责任人", "", "做好日常看护、浇水、除草等工作，在古树名木出现确需修剪、生长异常、遭受损害等情形时，及时报告县（区）古树名木主管部门", .duty⟩
theorem rule_a2cb1077c533_14 (e : Evidence) :
    review check_a2cb1077c533_14 e = outcome check_a2cb1077c533_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2cb1077c533_14.context = .yes ∧ e.party check_a2cb1077c533_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2cb1077c533_14.action = .yes ∧ qualification check_a2cb1077c533_14 e = .yes :=
  review_iff check_a2cb1077c533_14 e
example : tests check_a2cb1077c533_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十五条（节选）　协调不成的，由县（区）古树名木主管部门负责组织养护。
办理管理主体
-/
def check_a2cb1077c533_15 : Rule := ⟨"协调不成的，", "县（区）古树名木主管部门", .administer, "负责组织养护", false, false⟩
theorem rule_a2cb1077c533_15 (e : Evidence) :
    review check_a2cb1077c533_15 e = .missing ↔ gap check_a2cb1077c533_15 e :=
  gap_iff check_a2cb1077c533_15 e
example : tests check_a2cb1077c533_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十七条（节选）　县（区）人民政府应当按照古树名木保护等级、养护状况给予履行养护责任的日常养护责任人适当养护补助。
层级履行核对
-/
def check_a2cb1077c533_17 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], none, false, .duty, "按照古树名木保护等级、养护状况给予履行养护责任的日常养护责任人适当养护补助"⟩
theorem rule_a2cb1077c533_17 (e : Evidence) :
    review check_a2cb1077c533_17 e = .differentLevel ↔
    (e check_a2cb1077c533_17).area = .yes ∧ ∃ k, (e check_a2cb1077c533_17).category = some k ∧
      k ∉ check_a2cb1077c533_17.named := other_level_iff check_a2cb1077c533_17 e
example : tests check_a2cb1077c533_17 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十八条（节选）　古树名木主管部门可以利用大数据、卫星遥感、无人机等技术手段开展动态监控。
主体许可行为
-/
def check_a2cb1077c533_18 : Rule := ⟨.may, none, some "古树名木主管部门", "利用大数据、卫星遥感、无人机等技术手段开展动态监控"⟩
theorem rule_a2cb1077c533_18 (x : Request) :
    basis check_a2cb1077c533_18 x = .allowed ↔ established check_a2cb1077c533_18 x :=
  basis_iff check_a2cb1077c533_18 x
example : tests check_a2cb1077c533_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第十九条（节选）　出让、划拨的土地上有古树名木的，自然资源和规划部门在核发建设项目用地预审与选址意见书、明确规划条件阶段，应当征求本级古树名木主管部门意见，并将其提出的保护要求纳入土地出让、划拨条件。
并列行为核对
-/
def check_a2cb1077c533_19 : Rule := ⟨"出让、划拨的土地上有古树名木的，自然资源和规划部门在核发建设项目用地预审与选址意见书、明确规划条件阶段，", "征求本级古树名木主管部门意见", .none, "将其提出的保护要求纳入土地出让、划拨条件"⟩
theorem rule_a2cb1077c533_19 (e : Evidence) :
    review check_a2cb1077c533_19 e = .met ↔ fulfilled check_a2cb1077c533_19 e :=
  met_iff check_a2cb1077c533_19 e
example : tests check_a2cb1077c533_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十四条（节选）　市、县（区）古树名木主管部门在古树名木资源普查和补充调查中，应当同步开展古树名木后备资源调查，建立古树名木后备资源档案，并实行动态管理。
并列行为核对
-/
def check_a2cb1077c533_24 : Rule := ⟨"市、县（区）古树名木主管部门在古树名木资源普查和补充调查中，", "同步开展古树名木后备资源调查，建立古树名木后备资源档案", .none, "实行动态管理"⟩
theorem rule_a2cb1077c533_24 (e : Evidence) :
    review check_a2cb1077c533_24 e = .met ↔ fulfilled check_a2cb1077c533_24 e :=
  met_iff check_a2cb1077c533_24 e
example : tests check_a2cb1077c533_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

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

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十条（节选）　建设项目涉及古树名木的，建设单位应当在规划、设计、施工等环节采取避让措施，避开古树名木保护范围；
分句条件义务
-/
def check_a2cb1077c533_20 : Branch := ⟨.d, "建设项目涉及古树名木的", "建设单位", "在规划、设计、施工等环节采取避让措施，避开古树名木保护范围", ""⟩
theorem rule_a2cb1077c533_20 (e) :
    evaluate check_a2cb1077c533_20 e = .opposed ↔ Violated check_a2cb1077c533_20 e :=
  conflict_iff _ _
example : tests check_a2cb1077c533_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十一条（节选）　任何单位、个人不得实施下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_a2cb1077c533_21 : Rule :=
  ⟨"任何单位、个人不得实施下列损害古树名木及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古树名木", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_a2cb1077c533_21 (e : Evidence) (i : Position) :
    review check_a2cb1077c533_21 e i = .prohibited ↔
    e.applies check_a2cb1077c533_21 i (words check_a2cb1077c533_21 i) = .yes ∧
    e.fact check_a2cb1077c533_21 i (words check_a2cb1077c533_21 i) = .yes :=
  positive_iff check_a2cb1077c533_21 e i
example : tests check_a2cb1077c533_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十二条（节选）　依法开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_a2cb1077c533_22 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法" == some true
theorem rule_a2cb1077c533_22 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_a2cb1077c533_22 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_a2cb1077c533_22, and_assoc]
example : qualifiedEvent_a2cb1077c533_22 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_a2cb1077c533_22 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_a2cb1077c533_22 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十五条（节选）　古树名木保护管理情况，应当纳入领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_a2cb1077c533_25 : Rule :=
  ⟨"古树名木保护管理情况，", .duty, none, "纳入", "领导干部自然资源资产离任审计"⟩
theorem rule_a2cb1077c533_25 (e : Evidence) :
    review check_a2cb1077c533_25 e = .fulfilled ∨ review check_a2cb1077c533_25 e = .exercised ∨
      review check_a2cb1077c533_25 e = .prohibited ↔ occurred check_a2cb1077c533_25 e :=
  event_iff check_a2cb1077c533_25 e
example : tests check_a2cb1077c533_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a2cb1077c533_26 : Rule := ⟨"a2cb1077c533_26", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a2cb1077c533_26 (x : Evidence) :
    review check_a2cb1077c533_26 x = .follow ↔ supported check_a2cb1077c533_26 x :=
  supported_iff check_a2cb1077c533_26 x
example : tests check_a2cb1077c533_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2cb1077c533_27 : Rule := ⟨"a2cb1077c533_27", .criminal, "构成犯罪的"⟩
theorem rule_a2cb1077c533_27 (x : Evidence) :
    review check_a2cb1077c533_27 x = .criminal ↔ supported check_a2cb1077c533_27 x :=
  supported_iff check_a2cb1077c533_27 x
example : tests check_a2cb1077c533_27 =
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

/- 《淮安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56e759d13030
原文节选
第二十八条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2cb1077c533_28 := reached 20260101
theorem rule_a2cb1077c533_28 (d : Nat) (h : check_a2cb1077c533_28 d) (later : Nat) (le : d ≤ later) :
    check_a2cb1077c533_28 later := reached_later h le
example : ¬ check_a2cb1077c533_28 20251231 ∧ check_a2cb1077c533_28 20260101 := by
  unfold check_a2cb1077c533_28 reached
  decide

end LocalLaw.Supplement
