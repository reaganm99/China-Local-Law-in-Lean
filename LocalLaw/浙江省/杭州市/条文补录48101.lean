import LocalLaw.Accountability
import LocalLaw.Activities
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.EnumeratedTests
import LocalLaw.ExternalChoices
import LocalLaw.FirstTwoItems
import LocalLaw.GovernmentLevels
import LocalLaw.Guidance
import LocalLaw.ItemReviews
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NumberedItems
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.StatedProcedure
import LocalLaw.TermCases
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第一条（节选）　为了规范城市轨道交通管理，促进城市轨道交通建设,保障运营安全，维护各方合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_408be9c9a756_1 : Rule :=
  ⟨"规范城市轨道交通管理", "促进城市轨道交通建设,保障运营安全", ["维护各方合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_408be9c9a756_1 (e : Evidence) :
    review check_408be9c9a756_1 e = .allSupported ↔ aligned check_408be9c9a756_1 e :=
  allSupported_iff check_408be9c9a756_1 e
example : tests check_408be9c9a756_1 =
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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第二条　本市行政区域内城市轨道交通的规划、建设、运营以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市轨道交通的规划、建设、运营以及相关监督管理活动，适用本条例。」
-/
def domain_408be9c9a756_2 : Domain := ⟨"浙江省", "杭州市", "城市轨道交通的规划、建设、运营以及相关监督管理活动", false⟩
def check_408be9c9a756_2 := route domain_408be9c9a756_2
theorem rule_408be9c9a756_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_408be9c9a756_2 p c fact other = .included ↔ territory domain_408be9c9a756_2 p c ∧
    fact domain_408be9c9a756_2.subject = .yes ∧ (domain_408be9c9a756_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_408be9c9a756_2 p c fact other
example : check_408be9c9a756_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_408be9c9a756_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_408be9c9a756_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨、市域快速轨道等采用专用轨道导向运行的城市公共客运系统。
术语与末尾属类同一对象核对
-/
def check_408be9c9a756_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨、市域快速轨道等采用专用轨道导向运行", "城市公共客运系统", none⟩
theorem rule_408be9c9a756_3 (e : Evidence) :
    positive (review check_408be9c9a756_3 e) ↔ confirmed check_408be9c9a756_3 e :=
  positive_iff check_408be9c9a756_3 e
example : tests check_408be9c9a756_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四条（节选）　城市轨道交通应当遵循科学规划、持续发展、安全运营、规范服务、区域协同的原则。
并列原则核对
-/
def check_408be9c9a756_4 : Rule := ⟨.principles, "城市轨道交通", "遵循", "科学规划", ["持续发展", "安全运营", "规范服务", "区域协同"]⟩
theorem rule_408be9c9a756_4 (e : Evidence) :
    review check_408be9c9a756_4 e = .unmet ↔ gap check_408be9c9a756_4 e :=
  gap_iff check_408be9c9a756_4 e
example : tests check_408be9c9a756_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五条（节选）　市人民政府应当加强对城市轨道交通工作的领导，
加强工作
-/
def check_408be9c9a756_5 : Rule := ⟨"市人民政府", .strengthen, "对城市轨道交通工作的领导"⟩
theorem rule_408be9c9a756_5 (e : Evidence) :
    review check_408be9c9a756_5 e = .missing ↔ gap check_408be9c9a756_5 e :=
  gap_iff check_408be9c9a756_5 e
example : tests check_408be9c9a756_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第六条（节选）　市城乡规划主管部门负责城市轨道交通规划管理工作；
直接负责事项
-/
def check_408be9c9a756_6 : Rule := ⟨.direct, "市城乡规划主管部门", "城市轨道交通规划管理工作"⟩
theorem rule_408be9c9a756_6 (x : Record) :
    assess check_408be9c9a756_6 x = .missing ↔
      x.inScope check_408be9c9a756_6.office check_408be9c9a756_6.matter = .yes ∧
      allocation check_408be9c9a756_6 x = .yes ∧ x.performed check_408be9c9a756_6.office check_408be9c9a756_6.matter = .no :=
  missing_iff _ _
example : tests check_408be9c9a756_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第七条（节选）　城市轨道交通运营单位执法人员应当按照有关规定取得执法证件。
明示办理依据核对
-/
def check_408be9c9a756_7 : Rule :=
  ⟨"城市轨道交通运营单位执法人员应当", false, "按照有关规定", "取得执法证件", .rules, false⟩
theorem rule_408be9c9a756_7 (e : Evidence) :
    review check_408be9c9a756_7 e = .met ↔ observed check_408be9c9a756_7 e :=
  met_iff check_408be9c9a756_7 e
example : tests check_408be9c9a756_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第八条（节选）　城市轨道交通管理应当运用现代信息技术,推动城市轨道交通现代化、智能化发展。
应为事项正反记录核对
-/
def check_408be9c9a756_8 : Rule :=
  ⟨"城市轨道交通管理", .duty, "运用现代信息技术,推动城市轨道交通现代化、智能化发展"⟩
theorem rule_408be9c9a756_8 (e : Evidence) :
    (review check_408be9c9a756_8 e = present check_408be9c9a756_8.mode ↔ eligible check_408be9c9a756_8 e ∧
      e.confirms check_408be9c9a756_8.conduct = .yes ∧ e.refutes check_408be9c9a756_8.conduct = .no) ∧
    (review check_408be9c9a756_8 e = absent check_408be9c9a756_8.mode ↔ eligible check_408be9c9a756_8 e ∧
      e.confirms check_408be9c9a756_8.conduct = .no ∧ e.refutes check_408be9c9a756_8.conduct = .yes) ∧
    (review check_408be9c9a756_8 e = .conflict ↔ eligible check_408be9c9a756_8 e ∧
      e.confirms check_408be9c9a756_8.conduct = .yes ∧ e.refutes check_408be9c9a756_8.conduct = .yes) :=
  outcomes check_408be9c9a756_8 e
example : tests check_408be9c9a756_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十三条（节选）　城市轨道交通建设单位应当在工程竣工验收合格后三个月内向市城市建设档案管理机构移交城市轨道交通建设工程档案。
应为事项正反记录核对
-/
def check_408be9c9a756_23 : Rule :=
  ⟨"城市轨道交通建设单位", .duty, "在工程竣工验收合格后三个月内向市城市建设档案管理机构移交城市轨道交通建设工程档案"⟩
theorem rule_408be9c9a756_23 (e : Evidence) :
    (review check_408be9c9a756_23 e = present check_408be9c9a756_23.mode ↔ eligible check_408be9c9a756_23 e ∧
      e.confirms check_408be9c9a756_23.conduct = .yes ∧ e.refutes check_408be9c9a756_23.conduct = .no) ∧
    (review check_408be9c9a756_23 e = absent check_408be9c9a756_23.mode ↔ eligible check_408be9c9a756_23 e ∧
      e.confirms check_408be9c9a756_23.conduct = .no ∧ e.refutes check_408be9c9a756_23.conduct = .yes) ∧
    (review check_408be9c9a756_23 e = .conflict ↔ eligible check_408be9c9a756_23 e ∧
      e.confirms check_408be9c9a756_23.conduct = .yes ∧ e.refutes check_408be9c9a756_23.conduct = .yes) :=
  outcomes check_408be9c9a756_23 e
example : tests check_408be9c9a756_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第九条（节选）　鼓励、支持志愿服务组织、志愿者参与城市轨道交通安全宣传和文明引导等活动。
鼓励与支持事项
-/
def check_408be9c9a756_9 : Rule := ⟨.both, "", none, "志愿服务组织、志愿者参与城市轨道交通安全宣传和文明引导等活动"⟩
theorem rule_408be9c9a756_9 (e : Evidence) (c : Claim) :
    review check_408be9c9a756_9 e c = .matchesText ↔ applies check_408be9c9a756_9 e c :=
  matches_iff check_408be9c9a756_9 e c
example : tests check_408be9c9a756_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十条（节选）　公民、法人和其他组织应当支持城市轨道交通建设，
正向行为及其限定核对
-/
def check_408be9c9a756_10 : Rule :=
  ⟨"公民、法人和其他组织", .duty, none, "支持", "城市轨道交通建设"⟩
theorem rule_408be9c9a756_10 (e : Evidence) :
    review check_408be9c9a756_10 e = .fulfilled ∨ review check_408be9c9a756_10 e = .exercised ∨
      review check_408be9c9a756_10 e = .prohibited ↔ occurred check_408be9c9a756_10 e :=
  event_iff check_408be9c9a756_10 e
example : tests check_408be9c9a756_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十一条（节选）　城市轨道交通规划应当合理安排城市轨道交通与铁路、航空、公路和其他交通方式之间，
办理程度核对
-/
def check_408be9c9a756_11 : Rule := ⟨"城市轨道交通规划", .quality, "合理", "安排城市轨道交通与铁路、航空、公路和其他交通方式之间"⟩
theorem rule_408be9c9a756_11 (e : Evidence) :
    review check_408be9c9a756_11 e = .met ↔ fulfilled check_408be9c9a756_11 e :=
  met_iff check_408be9c9a756_11 e
example : tests check_408be9c9a756_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十二条（节选）　在确定城市轨道交通车站用地范围时，应当根据城市轨道交通规划及综合交通规划预留换乘场站、公共汽车站点、停车场等公共交通和公共服务设施用地。
阶段义务
-/
def check_408be9c9a756_12 : Clause := .duty "在确定城市轨道交通车站用地范围时" "" "根据城市轨道交通规划及综合交通规划预留换乘场站、公共汽车站点、停车场等公共交通和公共服务设施用地"
theorem rule_408be9c9a756_12 (f : Key → Fact) :
    evaluate check_408be9c9a756_12 f = .opposed ↔ Opposed check_408be9c9a756_12 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十八条（节选）　城市轨道交通建设期间，公安机关交通管理部门应当会同城市轨道交通建设单位制定交通疏解方案、交通堵塞应急处置方案。
阶段义务
-/
def check_408be9c9a756_18 : Clause := .duty "城市轨道交通建设期间" "公安机关交通管理部门" "会同城市轨道交通建设单位制定交通疏解方案、交通堵塞应急处置方案"
theorem rule_408be9c9a756_18 (f : Key → Fact) :
    evaluate check_408be9c9a756_18 f = .opposed ↔ Opposed check_408be9c9a756_18 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十二条（节选）　城市轨道交通建设工程完工后，应当按照国家有关规定进行验收、试运行和初期运营。
阶段义务
-/
def check_408be9c9a756_22 : Clause := .duty "城市轨道交通建设工程完工后" "" "按照国家有关规定进行验收、试运行和初期运营"
theorem rule_408be9c9a756_22 (f : Key → Fact) :
    evaluate check_408be9c9a756_22 f = .opposed ↔ Opposed check_408be9c9a756_22 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十三条（节选）　城市轨道交通规划涉及公共安全方面的设施设备和场地、用房等，应当与城市轨道交通设施同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理。
同案两步履行核对
-/
def check_408be9c9a756_13 : Rule :=
  ⟨"城市轨道交通规划涉及公共安全方面的设施设备和场地、用房等，应当", "与城市轨道交通设施同步规划、同步设计、同步施工、同步验收、同步投入使用", "并", "加强运行维护管理", .must⟩
theorem rule_408be9c9a756_13 (e : Evidence) :
    review check_408be9c9a756_13 e = .met ↔ complete check_408be9c9a756_13 e :=
  met_iff check_408be9c9a756_13 e
example : tests check_408be9c9a756_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十四条（节选）　市人民政府可以根据国家有关规定，在规划确定的城市轨道交通及其配套设施用地范围内实行地上地下空间综合开发利用，具体办法由市人民政府另行制定。
层级权限核对
-/
def check_408be9c9a756_14 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据国家有关规定，在规划确定的城市轨道交通及其配套设施用地范围内实行地上地下空间综合开发利用，具体办法由市人民政府另行制定"⟩
theorem rule_408be9c9a756_14 (e : Evidence) :
    review check_408be9c9a756_14 e = .differentLevel ↔
    (e check_408be9c9a756_14).area = .yes ∧ ∃ k, (e check_408be9c9a756_14).category = some k ∧
      k ∉ check_408be9c9a756_14.named := other_level_iff check_408be9c9a756_14 e
example : tests check_408be9c9a756_14 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十五条（节选）　由此对其造成财产损失的，城市轨道交通建设单位应当依法予以补偿。
分句条件义务
-/
def check_408be9c9a756_15 : Branch := ⟨.d, "由此对其造成财产损失的", "城市轨道交通建设单位", "依法予以补偿", ""⟩
theorem rule_408be9c9a756_15 (e) :
    evaluate check_408be9c9a756_15 e = .opposed ↔ Violated check_408be9c9a756_15 e :=
  conflict_iff _ _
example : tests check_408be9c9a756_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十九条（节选）　作业活动对城市轨道交通安全有较大影响的，应当由专业机构对作业影响区域进行动态监测。
分句条件义务
-/
def check_408be9c9a756_29 : Branch := ⟨.d, "作业活动对城市轨道交通安全有较大影响的", "", "由专业机构对作业影响区域进行动态监测", ""⟩
theorem rule_408be9c9a756_29 (e) :
    evaluate check_408be9c9a756_29 e = .opposed ↔ Violated check_408be9c9a756_29 e :=
  conflict_iff _ _
example : tests check_408be9c9a756_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十一条（节选）　建设、城市管理等部门接到有关危及或者可能危及城市轨道交通安全行为的报告后，应当及时会同有关部门调查处理；
分句条件义务
-/
def check_408be9c9a756_31 : Branch := ⟨.d, "建设、城市管理等部门接到有关危及或者可能危及城市轨道交通安全行为的报告后", "", "及时会同有关部门调查处理", ""⟩
theorem rule_408be9c9a756_31 (e) :
    evaluate check_408be9c9a756_31 e = .opposed ↔ Violated check_408be9c9a756_31 e :=
  conflict_iff _ _
example : tests check_408be9c9a756_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十六条（节选）　城市轨道交通建设依法使用地下空间或者临时占用相邻土地地表、地下、地上空间的，有关单位和个人应当提供必要的便利。
条件义务
-/
def check_408be9c9a756_16 : Clause := .duty "城市轨道交通建设依法使用地下空间或者临时占用相邻土地地表、地下、地上空间的" "有关单位和个人" "提供必要的便利"
theorem rule_408be9c9a756_16 (f : Key → Fact) :
    evaluate check_408be9c9a756_16 f = .opposed ↔ Opposed check_408be9c9a756_16 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十四条（节选）　已有国际通用标识的，应当使用国际通用标识。
条件义务
-/
def check_408be9c9a756_34 : Clause := .duty "已有国际通用标识的" "" "使用国际通用标识"
theorem rule_408be9c9a756_34 (f : Key → Fact) :
    evaluate check_408be9c9a756_34 f = .opposed ↔ Opposed check_408be9c9a756_34 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十七条（节选）　城市轨道交通建设单位应当对城市轨道交通沿线地质状况、临近建筑物、构筑物及各种管线进行查勘、检测和监测，并采取必要的安全防护措施。
并列义务
-/
def check_408be9c9a756_17 : Clause := .both "城市轨道交通建设单位" "对城市轨道交通沿线地质状况、临近建筑物、构筑物及各种管线进行查勘、检测和监测" "采取必要的安全防护措施"
theorem rule_408be9c9a756_17 (f : Key → Fact) :
    evaluate check_408be9c9a756_17 f = .opposed ↔ Opposed check_408be9c9a756_17 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十三条（节选）　市交通运输主管部门应当依法制定城市轨道交通运营服务规范和文明乘车规则，并向社会公布。
并列义务
-/
def check_408be9c9a756_33 : Clause := .both "市交通运输主管部门" "依法制定城市轨道交通运营服务规范和文明乘车规则" "向社会公布"
theorem rule_408be9c9a756_33 (f : Key → Fact) :
    evaluate check_408be9c9a756_33 f = .opposed ↔ Opposed check_408be9c9a756_33 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第十九条（节选）　城市轨道交通建设应当遵守有关法律、法规规定，
规定要求核对
-/
def check_408be9c9a756_19 : Rule := ⟨.provisions, "城市轨道交通建设", "遵守", "有关法律、法规规定", []⟩
theorem rule_408be9c9a756_19 (e : Evidence) :
    review check_408be9c9a756_19 e = .unmet ↔ gap check_408be9c9a756_19 e :=
  gap_iff check_408be9c9a756_19 e
example : tests check_408be9c9a756_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十条（节选）　城市轨道交通建设单位、施工单位应当根据文明施工相关规定和行业管理标准，负责做好施工区域现场管理。
依明示要求办理
-/
def check_408be9c9a756_20 : Rule := ⟨"城市轨道交通建设单位、施工单位", .instruction, "根据文明施工相关规定和行业管理标准", "负责做好施工区域现场管理"⟩
theorem rule_408be9c9a756_20 (e : Evidence) :
    review check_408be9c9a756_20 e = .missing ↔ gap check_408be9c9a756_20 e :=
  gap_iff check_408be9c9a756_20 e
example : tests check_408be9c9a756_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十一条（节选）　城市轨道交通建设单位不得任意压缩合理工期。
直接禁止行为
-/
def check_408be9c9a756_21 : Rule := ⟨.direct, "城市轨道交通建设单位", "", "任意压缩合理工期"⟩
theorem rule_408be9c9a756_21 (e : Evidence) :
    review check_408be9c9a756_21 e = .conflict ↔ conflictFacts check_408be9c9a756_21 e :=
  conflict_iff check_408be9c9a756_21 e
example : tests check_408be9c9a756_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十四条（节选）　控制保护区范围如下：（一）地下车站、隧道结构外边线外侧五十米内；（二）地面车站、高架车站以及线路轨道结构外边线外侧三十米内；（三）车辆段、出入口、通风亭、变电所等建筑物、构筑物结构外边线外侧十米内；（四）过江、过河隧道结构外边线外侧一百米内。
连续编号分项核对·列举事项的分项归属
-/
def check_408be9c9a756_24 : Rule :=
  ⟨"控制保护区范围如下：", .candidate, ["地下车站、隧道结构外边线外侧五十米内", "地面车站、高架车站以及线路轨道结构外边线外侧三十米内", "车辆段、出入口、通风亭、变电所等建筑物、构筑物结构外边线外侧十米内", "过江、过河隧道结构外边线外侧一百米内"]⟩
theorem rule_408be9c9a756_24 (e : Evidence) :
    confirmed check_408be9c9a756_24 e = true ↔ e.sameCase = true ∧ e.common check_408be9c9a756_24.head = .yes ∧
      (∃ s ∈ check_408be9c9a756_24.items, matched check_408be9c9a756_24 e s = true) ∧
      (requiresAll check_408be9c9a756_24.mode = true → ∀ s ∈ check_408be9c9a756_24.items, accounted check_408be9c9a756_24 e s = true) :=
  confirmed_iff check_408be9c9a756_24 e
set_option maxRecDepth 4096 in
example : tests check_408be9c9a756_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十五条（节选）　保护区的范围应当向社会公布，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_408be9c9a756_25 : Rule :=
  ⟨"保护区的范围应当向社会公布，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_408be9c9a756_25 (e : Evidence) :
    review check_408be9c9a756_25 e = branch check_408be9c9a756_25 ↔ matched check_408be9c9a756_25 e :=
  branch_iff check_408be9c9a756_25 e
example : tests check_408be9c9a756_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十六条（节选）　除下列工程外，特别保护区内不得进行其他建设活动：（一）交通设施、市政公用设施、城市绿化、环卫设施、人防设施的新建、改建、扩建工程；（二）特别保护区划定前已经取得规划许可的建设工程；
按引导语核对前两项的归属
-/
def check_408be9c9a756_26 : Rule :=
  ⟨"除下列工程外，特别保护区内不得进行其他建设活动", .member, "交通设施、市政公用设施、城市绿化、环卫设施、人防设施的新建、改建、扩建工程", "特别保护区划定前已经取得规划许可的建设工程"⟩
theorem rule_408be9c9a756_26 (e : Evidence) (i : Position) :
    review check_408be9c9a756_26 e i = .listed ↔
    e.applies check_408be9c9a756_26 i (words check_408be9c9a756_26 i) = .yes ∧
    e.fact check_408be9c9a756_26 i (words check_408be9c9a756_26 i) = .yes :=
  positive_iff check_408be9c9a756_26 e i
example : tests check_408be9c9a756_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十七条（节选）　城市轨道交通建设单位、运营单位应当在规定期限内给予答复，并根据保护区监督管理职责将相关信息报告建设、城市管理等部门。
明示主体的整句履行义务
-/
def check_408be9c9a756_27 : Rule :=
  ⟨"城市轨道交通建设单位、运营单位", "城市轨道交通建设单位、运营单位", "", "在规定期限内给予答复，并根据保护区监督管理职责将相关信息报告建设、城市管理等部门", .duty⟩
theorem rule_408be9c9a756_27 (e : Evidence) :
    review check_408be9c9a756_27 e = outcome check_408be9c9a756_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_408be9c9a756_27.context = .yes ∧ e.party check_408be9c9a756_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408be9c9a756_27.action = .yes ∧ qualification check_408be9c9a756_27 e = .yes :=
  review_iff check_408be9c9a756_27 e
example : tests check_408be9c9a756_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十八条（节选）　城市轨道交通运营单位应当对从业人员进行安全生产教育和培训。
明示主体的整句履行义务
-/
def check_408be9c9a756_48 : Rule :=
  ⟨"城市轨道交通运营单位", "城市轨道交通运营单位", "", "对从业人员进行安全生产教育和培训", .duty⟩
theorem rule_408be9c9a756_48 (e : Evidence) :
    review check_408be9c9a756_48 e = outcome check_408be9c9a756_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_408be9c9a756_48.context = .yes ∧ e.party check_408be9c9a756_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408be9c9a756_48.action = .yes ∧ qualification check_408be9c9a756_48 e = .yes :=
  review_iff check_408be9c9a756_48 e
example : tests check_408be9c9a756_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十二条（节选）　市交通运输主管部门应当会同市公安、安全生产、应急管理、城市管理等部门，在城市轨道交通投入试运营前，制定城市轨道交通突发事件应急预案，报市人民政府批准后实施。
明示主体的整句履行义务
-/
def check_408be9c9a756_52 : Rule :=
  ⟨"市交通运输主管部门", "市交通运输主管部门", "", "会同市公安、安全生产、应急管理、城市管理等部门，在城市轨道交通投入试运营前，制定城市轨道交通突发事件应急预案，报市人民政府批准后实施", .duty⟩
theorem rule_408be9c9a756_52 (e : Evidence) :
    review check_408be9c9a756_52 e = outcome check_408be9c9a756_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_408be9c9a756_52.context = .yes ∧ e.party check_408be9c9a756_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408be9c9a756_52.action = .yes ∧ qualification check_408be9c9a756_52 e = .yes :=
  review_iff check_408be9c9a756_52 e
example : tests check_408be9c9a756_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第二十八条（节选）　作业活动对城市轨道交通安全有较大影响的，作业单位和个人还应当组织专家对城市轨道交通安全防护方案进行审查论证。
组织职责核对
-/
def check_408be9c9a756_28 : Rule := ⟨"作业活动对城市轨道交通安全有较大影响的，作业单位和个人还", .coordination, "组织", "专家对城市轨道交通安全防护方案进行审查论证"⟩
theorem rule_408be9c9a756_28 (e : Evidence) :
    review check_408be9c9a756_28 e = .met ↔ fulfilled check_408be9c9a756_28 e :=
  met_iff check_408be9c9a756_28 e
example : tests check_408be9c9a756_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十条（节选）　城市轨道交通建设单位、运营单位应当按照有关规定开展保护区的日常巡查，
依指定依据办理
-/
def check_408be9c9a756_30 : Rule := ⟨.basis, "城市轨道交通建设单位、运营单位", "按照有关规定", "开展保护区的日常巡查"⟩
theorem rule_408be9c9a756_30 (e : Evidence) :
    review check_408be9c9a756_30 e = .complete ↔ fulfilled check_408be9c9a756_30 e :=
  complete_iff check_408be9c9a756_30 e
example : tests check_408be9c9a756_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十二条（节选）　因公共利益需要使用高架线路下部空间的，不得影响城市轨道交通运营安全。
条件禁止
-/
def check_408be9c9a756_32 : Clause := .ban "因公共利益需要使用高架线路下部空间的" "" "影响城市轨道交通运营安全"
theorem rule_408be9c9a756_32 (f : Key → Fact) :
    evaluate check_408be9c9a756_32 f = .opposed ↔ Opposed check_408be9c9a756_32 f :=
  opposed_iff _ _
example : probes check_408be9c9a756_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十五条（节选）　城市轨道交通运营单位应当按照下列规定设置相应设施，建立管理制度，为乘客出行提供便利:（一）保持无障碍设施完好、畅通；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_408be9c9a756_35 : Rule :=
  ⟨"城市轨道交通运营单位应当按照下列规定设置相应设施，建立管理制度，为乘客出行提供便利", .duty, ["保持无障碍设施完好、畅通"]⟩
theorem rule_408be9c9a756_35 (e : Evidence) :
    review check_408be9c9a756_35 1 e = positive check_408be9c9a756_35.mode ↔
    e.scope check_408be9c9a756_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_408be9c9a756_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_408be9c9a756_35 1 e
set_option maxRecDepth 4096 in
example : tests check_408be9c9a756_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_408be9c9a756_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第三十六条（节选）　市价格主管部门应当对城市轨道交通票价的执行情况进行监督检查。
对字限定与同案行为核对
-/
def check_408be9c9a756_36 : Rule :=
  ⟨"市价格主管部门", false, .regarding, "城市轨道交通票价的执行情况", "进行", "监督检查"⟩
theorem rule_408be9c9a756_36 (e : Evidence) :
    review check_408be9c9a756_36 e = .matched ↔ confirmed check_408be9c9a756_36 e :=
  matched_iff check_408be9c9a756_36 e
example : tests check_408be9c9a756_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第三十九条　禁止下列危害城市轨道交通设施安全的行为：
（一）损坏轨道、路基、车站、隧道、桥梁、高架线路、车辆、排水沟、护栏护网等设施；
（二）损坏、盗用、侵入或者干扰机电、通信、信号、自动售检票、视频监控等设施、设备或者损坏、盗窃电缆；
（三）擅自移动、遮盖、损坏消防警示标志、疏散导向标志、测量设施以及安全防护等设施；
（四）其他危害城市轨道交通设施安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施安全的行为：」
-/
def check_408be9c9a756_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_408be9c9a756_39 (x1 x2 x3 x4 : Bool) :
    check_408be9c9a756_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_408be9c9a756_39, and_assoc]
example : (check_408be9c9a756_39 false false false false, check_408be9c9a756_39 false false false true, check_408be9c9a756_39 true false false false) =
    (false, true, true) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第四十条　禁止下列影响城市轨道交通运营安全的行为：
（一）拦截列车、阻断列车运行；
（二）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置；
（三）妨碍或者破坏车门、屏蔽门、安全门功能；
（四）在轨道上放置、丢弃障碍物，翻越列车，向列车、工程车、轨道、通风亭、接触网等城市轨道交通设施投掷物品；
（五）在城市轨道交通线路弯道内侧修建影响行车视线的建筑物、构筑物或者种植有碍行车视线的植物；
（六）在高架线路沿线施放无人机、航空模型、风筝、气球等小型航空器和空飘物；
（七）擅自进入控制室、车辆驾驶室、轨道、桥梁、隧道、通风亭或者其他有警示标志的区域；
（八）翻越或者毁坏隔离围墙、护栏、护网、闸机、安全门、屏蔽门等城市轨道交通设施；
（九）在车站、列车、通风亭等城市轨道交通设施内吸烟、用火；
（十）强行上下车；
（十一）在运行的自动扶梯上逆行；
（十二）其他影响城市轨道交通运营安全的行为。
禁止行为 · 「禁止下列影响城市轨道交通运营安全的行为：」
-/
def check_408be9c9a756_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_408be9c9a756_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_408be9c9a756_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_408be9c9a756_40, and_assoc]
example : (check_408be9c9a756_40 false false false false false false false false false false false false, check_408be9c9a756_40 false false false false false false false false false false false true, check_408be9c9a756_40 true false false false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十一条（节选）　禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为：（一）擅自在车站内摆摊设点；（二）擅自在车站或者列车内兜售或者派发物品、报纸、广告、宣传品等；（三）在车站或者列车内随地吐痰、便溺，乱扔果皮、纸屑、包装物等废弃物；（四）在车站、列车或者其他城市轨道交通设施上任意涂写、刻画、张贴、悬挂物品等；（五）在车站或者列车内躺卧、乞讨、卖艺及歌舞表演等；（六）在车站或者列车内使用滑板、溜冰鞋、平衡车；（七）其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。
逐项禁令核对
-/
def check_408be9c9a756_41 : Rule := ⟨.prohibition, "禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为：", ["擅自在车站内摆摊设点", "擅自在车站或者列车内兜售或者派发物品、报纸、广告、宣传品等", "在车站或者列车内随地吐痰、便溺，乱扔果皮、纸屑、包装物等废弃物", "在车站、列车或者其他城市轨道交通设施上任意涂写、刻画、张贴、悬挂物品等", "在车站或者列车内躺卧、乞讨、卖艺及歌舞表演等", "在车站或者列车内使用滑板、溜冰鞋、平衡车", "其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为"]⟩
theorem rule_408be9c9a756_41 (e : Evidence) (k : Nat) (s : String) (h : check_408be9c9a756_41.items[k]? = some s) :
    (review check_408be9c9a756_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_408be9c9a756_41 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_408be9c9a756_41 e k s h, applicable check_408be9c9a756_41 e k s h⟩
example : probes check_408be9c9a756_41 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十二条（节选）　禁止携带进站乘车的物品目录，由市公安机关会同市交通运输主管部门制定并公告。
分项核对（市级目录职责）
-/
-- 仅核对市公安机关会同市交通运输主管部门制定并公告两项职责。
def appliesTo_408be9c9a756_42 (jointlyDrafted announced : Bool) : Bool :=
  jointlyDrafted && announced
theorem rule_408be9c9a756_42 (jointlyDrafted announced : Bool) :
    appliesTo_408be9c9a756_42 jointlyDrafted announced = true ↔ jointlyDrafted = true ∧ announced = true := by
  simp [appliesTo_408be9c9a756_42]
example : appliesTo_408be9c9a756_42 true true = true := by decide
example : appliesTo_408be9c9a756_42 true false = false := by decide
example : appliesTo_408be9c9a756_42 false true = false := by decide
example : appliesTo_408be9c9a756_42 false false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十三条（节选）　公安机关应当加强对安全检查工作的指导、检查和监督，
分项核对（行政监督职责）
-/
-- 仅核对公安机关加强指导、检查和监督三项职责。
def appliesTo_408be9c9a756_43 (guidance inspection oversight : Bool) : Bool :=
  guidance && (inspection && oversight)
theorem rule_408be9c9a756_43 (guidance inspection oversight : Bool) :
    appliesTo_408be9c9a756_43 guidance inspection oversight = true ↔ guidance = true ∧ (inspection = true ∧ oversight = true) := by
  simp [appliesTo_408be9c9a756_43]
example : appliesTo_408be9c9a756_43 true true true = true := by decide
example : appliesTo_408be9c9a756_43 true true false = false := by decide
example : appliesTo_408be9c9a756_43 true false true = false := by decide
example : appliesTo_408be9c9a756_43 true false false = false := by decide
example : appliesTo_408be9c9a756_43 false true true = false := by decide
example : appliesTo_408be9c9a756_43 false true false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十四条（节选）　禁止在城市轨道交通车站站前广场、出入口周围五米范围内堆放杂物、摆摊设点、发放传单、乱停车辆、揽客拉客
分项核对（通行秩序）
-/
-- 只译第二句五类明列行为，限定范围由外部结合条文认定。
def appliesTo_408be9c9a756_44 (listedArea clutter stall flyers badParking soliciting : Bool) : Bool :=
  listedArea && (clutter || (stall || (flyers || (badParking || soliciting))))
theorem rule_408be9c9a756_44 (listedArea clutter stall flyers badParking soliciting : Bool) :
    appliesTo_408be9c9a756_44 listedArea clutter stall flyers badParking soliciting = true ↔ listedArea = true ∧ (clutter = true ∨ (stall = true ∨ (flyers = true ∨ (badParking = true ∨ soliciting = true)))) := by
  simp [appliesTo_408be9c9a756_44]
example : appliesTo_408be9c9a756_44 true true true true true true = true := by decide
example : appliesTo_408be9c9a756_44 true true true true true false = true := by decide
example : appliesTo_408be9c9a756_44 true true true true false true = true := by decide
example : appliesTo_408be9c9a756_44 true true true true false false = true := by decide
example : appliesTo_408be9c9a756_44 true true true false true true = true := by decide
example : appliesTo_408be9c9a756_44 true false false false false false = false := by decide
example : appliesTo_408be9c9a756_44 false true true true true true = false := by decide
example : appliesTo_408be9c9a756_44 false true true true true false = false := by decide
example : appliesTo_408be9c9a756_44 false true true true false true = false := by decide
example : appliesTo_408be9c9a756_44 false true true true false false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十五条（节选）　在城市轨道交通运营区域内设置广告设施或者商业网点，应当符合城市轨道交通车站规划布局方案和消防要求，不得影响城市轨道交通运营安全。
分项核对（设施设置）
-/
-- 限运营区域内广告设施或商业网点，核对未满足规划布局、消防要求或影响运营安全的分支。
def appliesTo_408be9c9a756_45 (inArea ad shop layout fireCode harmsSafety : Bool) : Bool :=
  inArea && ((ad || shop) && (!layout || (!fireCode || harmsSafety)))
theorem rule_408be9c9a756_45 (inArea ad shop layout fireCode harmsSafety : Bool) :
    appliesTo_408be9c9a756_45 inArea ad shop layout fireCode harmsSafety = true ↔ inArea = true ∧ ((ad = true ∨ shop = true) ∧ (layout = false ∨ (fireCode = false ∨ harmsSafety = true))) := by
  simp [appliesTo_408be9c9a756_45]
example : appliesTo_408be9c9a756_45 true true true true true true = true := by decide
example : appliesTo_408be9c9a756_45 true true true true false true = true := by decide
example : appliesTo_408be9c9a756_45 true true true true false false = true := by decide
example : appliesTo_408be9c9a756_45 true true true false true true = true := by decide
example : appliesTo_408be9c9a756_45 true true true false true false = true := by decide
example : appliesTo_408be9c9a756_45 true true true true true false = false := by decide
example : appliesTo_408be9c9a756_45 true true false true true false = false := by decide
example : appliesTo_408be9c9a756_45 true false true true true false = false := by decide
example : appliesTo_408be9c9a756_45 true false false true true true = false := by decide
example : appliesTo_408be9c9a756_45 true false false true true false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第四十六条　城市轨道交通运营单位应当建立投诉受理制度，公开投诉电话等投诉方式，接受乘客投诉。
城市轨道交通运营单位对乘客投诉应当自受理之日起十个工作日内作出答复。投诉人对答复有异议的，可以向市交通运输主管部门投诉。市交通运输主管部门应当自受理乘客投诉之日起十个工作日内作出答复。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_408be9c9a756_46 := remaining .workday 10
theorem rule_408be9c9a756_46 (used : Nat) :
    (∃ r : Int, check_408be9c9a756_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_408be9c9a756_46 .workday 9, check_408be9c9a756_46 .workday 10, check_408be9c9a756_46 .workday 11, check_408be9c9a756_46 .day 10) =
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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十七条（节选）　市交通运输主管部门应当加强对城市轨道交通运营服务的监督，建立投诉受理制度，定期组织对城市轨道交通运营单位的服务质量进行考核。
并列三项任务
-/
def check_408be9c9a756_47 : Rule := ⟨"市交通运输主管部门", "加强对城市轨道交通运营服务的监督", "建立投诉受理制度", ["定期组织对城市轨道交通运营单位的服务质量进行考核"]⟩
theorem rule_408be9c9a756_47 (x : Record) :
    review check_408be9c9a756_47 x = .missing ↔ gap check_408be9c9a756_47 x :=
  missing_iff check_408be9c9a756_47 x
example : tests check_408be9c9a756_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第四十九条（节选）　城市轨道交通建设单位、运营单位应当建立安全风险分级管控和隐患排查治理双重预防机制，定期对城市轨道交通设施进行安全检查，并建立隐患排查、安全检查记录。
分项核对（记录管理）
-/
-- 限建设单位或运营单位，核对隐患排查和安全检查记录有无缺项，其他职责另核。
def appliesTo_408be9c9a756_49 (builder operator hazardRecords inspectionRecords : Bool) : Bool :=
  (builder || operator) && (!hazardRecords || !inspectionRecords)
theorem rule_408be9c9a756_49 (builder operator hazardRecords inspectionRecords : Bool) :
    appliesTo_408be9c9a756_49 builder operator hazardRecords inspectionRecords = true ↔ (builder = true ∨ operator = true) ∧ (hazardRecords = false ∨ inspectionRecords = false) := by
  simp [appliesTo_408be9c9a756_49]
example : appliesTo_408be9c9a756_49 true true true false = true := by decide
example : appliesTo_408be9c9a756_49 true true false true = true := by decide
example : appliesTo_408be9c9a756_49 true true false false = true := by decide
example : appliesTo_408be9c9a756_49 true false true false = true := by decide
example : appliesTo_408be9c9a756_49 true false false true = true := by decide
example : appliesTo_408be9c9a756_49 true true true true = false := by decide
example : appliesTo_408be9c9a756_49 true false true true = false := by decide
example : appliesTo_408be9c9a756_49 false true true true = false := by decide
example : appliesTo_408be9c9a756_49 false false true true = false := by decide
example : appliesTo_408be9c9a756_49 false false true false = false := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十条（节选）　市交通运输主管部门应当定期开展轨道交通运营安全评价，
周期办理
-/
def check_408be9c9a756_50 : Rule := ⟨.period, "市交通运输主管部门", "定期", "开展轨道交通运营安全评价"⟩
theorem rule_408be9c9a756_50 (e : Evidence) :
    review check_408be9c9a756_50 e = .complete ↔ fulfilled check_408be9c9a756_50 e :=
  complete_iff check_408be9c9a756_50 e
example : tests check_408be9c9a756_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十一条（节选）　市建设、交通运输、城市管理、公安、安全生产和应急管理等部门应当将城市轨道交通建设、运营安全纳入重点指导、监督和检查范围，
纳入或列入事项
-/
def check_408be9c9a756_51 : Rule := ⟨.includeIn "重点指导、监督和检查范围", "市建设、交通运输、城市管理、公安、安全生产和应急管理等部门", "城市轨道交通建设、运营安全"⟩
theorem rule_408be9c9a756_51 (e : Evidence) :
    review check_408be9c9a756_51 e = .missing ↔ gap check_408be9c9a756_51 e :=
  gap_iff check_408be9c9a756_51 e
example : tests check_408be9c9a756_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十三条（节选）　城市轨道交通建设单位、运营单位应当建立应急救援队伍，配备救援设备，储备救援物资，完善应急值守和报告制度，开展应急救援培训，定期组织应急演练。
同一主体整组行为的履行义务
-/
def check_408be9c9a756_53 : Rule :=
  ⟨"本条适用范围与共同条件", "城市轨道交通建设单位、运营单位", "", "建立应急救援队伍，配备救援设备，储备救援物资，完善应急值守和报告制度，开展应急救援培训，定期组织应急演练", .duty⟩
theorem rule_408be9c9a756_53 (e : Evidence) :
    review check_408be9c9a756_53 e = outcome check_408be9c9a756_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_408be9c9a756_53.context = .yes ∧ e.party check_408be9c9a756_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408be9c9a756_53.action = .yes ∧ qualification check_408be9c9a756_53 e = .yes :=
  review_iff check_408be9c9a756_53 e
example : tests check_408be9c9a756_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十四条（节选）　因节假日、大型活动等原因造成客流量上升的，城市轨道交通运营单位应当及时增加运力，
及时办理
-/
def check_408be9c9a756_54 : Rule := ⟨.time, "因节假日、大型活动等原因造成客流量上升的，城市轨道交通运营单位", "及时", "增加运力"⟩
theorem rule_408be9c9a756_54 (e : Evidence) :
    review check_408be9c9a756_54 e = .complete ↔ fulfilled check_408be9c9a756_54 e :=
  complete_iff check_408be9c9a756_54 e
example : tests check_408be9c9a756_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十五条（节选）　暂停部分车站、部分区段或者全线运营的，城市轨道交通运营单位应当及时向社会公告，
及时办理
-/
def check_408be9c9a756_55 : Rule := ⟨.time, "暂停部分车站、部分区段或者全线运营的，城市轨道交通运营单位", "及时", "向社会公告"⟩
theorem rule_408be9c9a756_55 (e : Evidence) :
    review check_408be9c9a756_55 e = .complete ↔ fulfilled check_408be9c9a756_55 e :=
  complete_iff check_408be9c9a756_55 e
example : tests check_408be9c9a756_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十六条（节选）　城市轨道交通运营中发生人员伤亡事故时，城市轨道交通运营单位应当先行抢救人员，及时排除故障，维持现场秩序，尽快恢复正常运营，并按照有关规定及时向有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_408be9c9a756_56 : Rule :=
  ⟨"城市轨道交通运营中发生人员伤亡事故时", "城市轨道交通运营单位", "", "先行抢救人员，及时排除故障，维持现场秩序，尽快恢复正常运营，并按照有关规定及时向有关部门报告", .duty⟩
theorem rule_408be9c9a756_56 (e : Evidence) :
    review check_408be9c9a756_56 e = outcome check_408be9c9a756_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_408be9c9a756_56.context = .yes ∧ e.party check_408be9c9a756_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408be9c9a756_56.action = .yes ∧ qualification check_408be9c9a756_56 e = .yes :=
  review_iff check_408be9c9a756_56 e
example : tests check_408be9c9a756_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_408be9c9a756_57 : Rule := ⟨"408be9c9a756_57", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_408be9c9a756_57 (x : Evidence) :
    review check_408be9c9a756_57 x = .follow ↔ supported check_408be9c9a756_57 x :=
  supported_iff check_408be9c9a756_57 x
example : tests check_408be9c9a756_57 =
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

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第五十八条　城市轨道交通建设单位违反本条例规定，有下列行为之一的，由建设主管部门责令改正，处一万元以上十万元以下罚款：
（一）未按照规定对保护区进行日常巡查的；
（二）发现有危及或者可能危及城市轨道交通安全的行为，未按照规定及时报告建设主管部门的；
（三）未建立安全生产预警和应急协调机制、事故预防和报告处理制度或者动态安全监控制度的。
任一情形 · 「城市轨道交通建设单位违反本条例规定，有下列行为之一的，由建设主管部门责令改正，处一万元以上十万元以下罚款：」
-/
def check_408be9c9a756_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_408be9c9a756_58 (x1 x2 x3 : Bool) :
    check_408be9c9a756_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_408be9c9a756_58, and_assoc]
example : (check_408be9c9a756_58 false false false, check_408be9c9a756_58 false false true, check_408be9c9a756_58 true false false) =
    (false, true, true) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第五十九条　城市轨道交通运营单位违反本条例规定，有下列行为之一的，由市交通运输主管部门责令改正，处一千元以上一万元以下罚款：
（一）未按照规定提供运营服务信息的；
（二）广告设施或者商业网点的设置不符合城市轨道交通车站规划布局方案，影响城市轨道交通运营安全的；
（三）未按照规定建立投诉受理制度的。
任一情形 · 「城市轨道交通运营单位违反本条例规定，有下列行为之一的，由市交通运输主管部门责令改正，处一千元以上一万元以下罚款：」
-/
def check_408be9c9a756_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_408be9c9a756_59 (x1 x2 x3 : Bool) :
    check_408be9c9a756_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_408be9c9a756_59, and_assoc]
example : (check_408be9c9a756_59 false false false, check_408be9c9a756_59 false false true, check_408be9c9a756_59 true false false) =
    (false, true, true) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第六十一条　城市轨道交通运营单位违反本条例规定，有下列行为之一的，由城市管理主管部门责令改正，处一万元以上十万元以下罚款：
（一）未按照规定对保护区进行日常巡查的；
（二）发现有危及或者可能危及城市轨道交通安全的行为，未按照规定报告城市管理部门的。
任一情形 · 「城市轨道交通运营单位违反本条例规定，有下列行为之一的，由城市管理主管部门责令改正，处一万元以上十万元以下罚款：」
-/
def check_408be9c9a756_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_408be9c9a756_61 (x1 x2 : Bool) :
    check_408be9c9a756_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_408be9c9a756_61]
example : (check_408be9c9a756_61 false false, check_408be9c9a756_61 false true, check_408be9c9a756_61 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第六十条（节选）　（二）暂停部分车站、区段或者全线运营，未及时向有关部门报告或者向社会公告的。
分项核对（停运告知）
-/
-- 只核对第二项暂停运营的三种范围，以及报告或公告不及时的情形，处罚另核。
def appliesTo_408be9c9a756_60 (station segment fullLine reportMissing noticeMissing : Bool) : Bool :=
  (station || (segment || fullLine)) && (reportMissing || noticeMissing)
theorem rule_408be9c9a756_60 (station segment fullLine reportMissing noticeMissing : Bool) :
    appliesTo_408be9c9a756_60 station segment fullLine reportMissing noticeMissing = true ↔ (station = true ∨ (segment = true ∨ fullLine = true)) ∧ (reportMissing = true ∨ noticeMissing = true) := by
  simp [appliesTo_408be9c9a756_60]
example : appliesTo_408be9c9a756_60 true true true true true = true := by decide
example : appliesTo_408be9c9a756_60 true true true true false = true := by decide
example : appliesTo_408be9c9a756_60 true true true false true = true := by decide
example : appliesTo_408be9c9a756_60 true true false true true = true := by decide
example : appliesTo_408be9c9a756_60 true true false true false = true := by decide
example : appliesTo_408be9c9a756_60 true true true false false = false := by decide
example : appliesTo_408be9c9a756_60 true true false false false = false := by decide
example : appliesTo_408be9c9a756_60 true false true false false = false := by decide
example : appliesTo_408be9c9a756_60 true false false false false = false := by decide
example : appliesTo_408be9c9a756_60 false true true false false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第六十二条　违反本条例规定，作业单位和个人有下列行为之一的，由建设、城市管理等部门按照各自职责责令改正，处二千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款：
（一）未在施工前书面征求城市轨道交通建设单位、运营单位意见的；
（二）未按照要求编制城市轨道交通安全防护方案，或者未按照经城市轨道交通建设单位或者运营单位认可的城市轨道交通安全防护方案施工的。
前款所列违法行为造成损害的，由作业单位和个人依法承担民事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_408be9c9a756_62 := inBand 200000 2000000
theorem rule_408be9c9a756_62 (fen : Nat) :
    check_408be9c9a756_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_408be9c9a756_62 199999, check_408be9c9a756_62 200000, check_408be9c9a756_62 2000000, check_408be9c9a756_62 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第六十三条　违反本条例规定，使用高架线路下部空间时危害城市轨道交通运营安全的，由城市管理主管部门责令限期改正，处二千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_408be9c9a756_63 := inBand 200000 2000000
theorem rule_408be9c9a756_63 (fen : Nat) :
    check_408be9c9a756_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_408be9c9a756_63 199999, check_408be9c9a756_63 200000, check_408be9c9a756_63 2000000, check_408be9c9a756_63 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第六十五条　违反本条例第四十一条规定的，由城市轨道交通运营单位进行劝阻、制止；对不服从劝阻、制止的，城市轨道交通运营单位可处二十元以上二百元以下罚款；构成违反治安管理行为的，由公安机关依法处罚；造成损害的，依法承担民事责任。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_408be9c9a756_65 := inBand 2000 20000
theorem rule_408be9c9a756_65 (fen : Nat) :
    check_408be9c9a756_65 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_408be9c9a756_65 1999, check_408be9c9a756_65 2000, check_408be9c9a756_65 20000, check_408be9c9a756_65 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文
第六十四条　违反本条例第三十九条、第四十条规定的，由市交通运输主管部门责令改正，处二百元以下罚款；构成违反治安管理行为的，由公安机关依法处罚；造成损害的，依法承担民事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_408be9c9a756_64 := ceilingMet 20000
theorem rule_408be9c9a756_64 (actual : Nat) : check_408be9c9a756_64 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_408be9c9a756_64 19999, check_408be9c9a756_64 20000, check_408be9c9a756_64 20001) = (true, true, false) := by decide

end LocalLaw.Supplement

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第六十六条（节选）　有关主管部门及其工作人员不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_408be9c9a756_66 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关主管部门及其工作人员不履行本条例规定的职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_408be9c9a756_66 (e : Evidence) :
    review check_408be9c9a756_66 e = .matched ↔ supported check_408be9c9a756_66 e :=
  matched_iff check_408be9c9a756_66 e
example : tests check_408be9c9a756_66 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《杭州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683c12419209b6
原文节选
第六十七条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_408be9c9a756_67 := reached 20190301
theorem rule_408be9c9a756_67 (d : Nat) (h : check_408be9c9a756_67 d) (later : Nat) (le : d ≤ later) :
    check_408be9c9a756_67 later := reached_later h le
example : ¬ check_408be9c9a756_67 20190228 ∧ check_408be9c9a756_67 20190301 := by
  unfold check_408be9c9a756_67 reached
  decide

end LocalLaw.Supplement
