import LocalLaw.ActionRecords
import LocalLaw.ApplicationRoutes
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.Criteria
import LocalLaw.DutyEvidence
import LocalLaw.EventCriteria
import LocalLaw.EventWindows
import LocalLaw.ItemReviews
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.LocalDefinitions
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Permissions
import LocalLaw.PolicyScope
import LocalLaw.Procedure
import LocalLaw.QualifiedConduct
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Referrals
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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第一条（节选）　为了促进轨道交通事业发展，规范轨道交通管理，保障轨道交通安全，维护乘客合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_708fc5de0bb9_1 : Rule :=
  ⟨"促进轨道交通事业发展", "规范轨道交通管理", ["保障轨道交通安全", "维护乘客合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_708fc5de0bb9_1 (e : Evidence) :
    review check_708fc5de0bb9_1 e = .allSupported ↔ aligned check_708fc5de0bb9_1 e :=
  allSupported_iff check_708fc5de0bb9_1 e
example : tests check_708fc5de0bb9_1 =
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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第二条　本条例适用于本市行政区域内轨道交通的规划、建设、运营以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内轨道交通的规划、建设、运营以及相关管理活动。」
-/
def domain_708fc5de0bb9_2 : Domain := ⟨"江苏省", "无锡市", "轨道交通的规划、建设、运营以及相关管理活动", false⟩
def check_708fc5de0bb9_2 := route domain_708fc5de0bb9_2
theorem rule_708fc5de0bb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_708fc5de0bb9_2 p c fact other = .included ↔ territory domain_708fc5de0bb9_2 p c ∧
    fact domain_708fc5de0bb9_2.subject = .yes ∧ (domain_708fc5de0bb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_708fc5de0bb9_2 p c fact other
example : check_708fc5de0bb9_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_708fc5de0bb9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_708fc5de0bb9_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三条（节选）　本条例所称轨道交通，是指地铁、轻轨等轨道公共客运系统。
本法规术语与完整定义的双向比对
-/
def check_708fc5de0bb9_3 : Rule :=
  ⟨"轨道交通", "地铁、轻轨等轨道公共客运系统"⟩
theorem rule_708fc5de0bb9_3 (e : Review) :
    assess check_708fc5de0bb9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_708fc5de0bb9_3.term = .yes ∧
      ((e.description check_708fc5de0bb9_3.meaning = .yes ∧ e.usage check_708fc5de0bb9_3.term = .no) ∨
       (e.description check_708fc5de0bb9_3.meaning = .no ∧ e.usage check_708fc5de0bb9_3.term = .yes)) :=
  conflict_iff check_708fc5de0bb9_3 e
example : tests check_708fc5de0bb9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四条（节选）　轨道交通应当遵循政府主导、统一规划、多元投资、安全运营、规范服务的原则。
并列原则核对
-/
def check_708fc5de0bb9_4 : Rule := ⟨.principles, "轨道交通", "遵循", "政府主导", ["统一规划", "多元投资", "安全运营", "规范服务"]⟩
theorem rule_708fc5de0bb9_4 (e : Evidence) :
    review check_708fc5de0bb9_4 e = .unmet ↔ gap check_708fc5de0bb9_4 e :=
  gap_iff check_708fc5de0bb9_4 e
example : tests check_708fc5de0bb9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第五条（节选）　市住房城乡建设部门负责轨道交通建设的监督管理工作。
直接负责事项
-/
def check_708fc5de0bb9_5 : Rule := ⟨.direct, "市住房城乡建设部门", "轨道交通建设的监督管理工作"⟩
theorem rule_708fc5de0bb9_5 (x : Record) :
    assess check_708fc5de0bb9_5 x = .missing ↔
      x.inScope check_708fc5de0bb9_5.office check_708fc5de0bb9_5.matter = .yes ∧
      allocation check_708fc5de0bb9_5 x = .yes ∧ x.performed check_708fc5de0bb9_5.office check_708fc5de0bb9_5.matter = .no :=
  missing_iff _ _
example : tests check_708fc5de0bb9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第六条（节选）　市人民政府确定的轨道交通经营单位负责轨道交通建设、运营以及相关管理活动的日常工作，并依照本条例规定实施行政处罚。
职责主体与前置条件
-/
def check_708fc5de0bb9_6 : Rule :=
  ⟨"市人民政府确定的轨道交通经营单位", "轨道交通建设、运营以及相关管理活动的日常工作", .responsible⟩
def applies_708fc5de0bb9_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_708fc5de0bb9_6 e == .carriedOut
theorem rule_708fc5de0bb9_6 (s : String → Bool) (e : Evidence) :
    applies_708fc5de0bb9_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府确定的轨道交通经营单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "轨道交通建设、运营以及相关管理活动的日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府确定的轨道交通经营单位" "轨道交通建设、运营以及相关管理活动的日常工作" = .yes := by
  unfold applies_708fc5de0bb9_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_708fc5de0bb9_6 e
example : tests check_708fc5de0bb9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_708fc5de0bb9_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第七条（节选）　鼓励社会力量依法投资轨道交通建设、参与轨道交通运营，其合法权益受法律保护。
政策表述与事项
-/
def check_708fc5de0bb9_7 : Rule := ⟨"", [.encourage], .none, "社会力量依法投资轨道交通建设、参与轨道交通运营，其合法权益受法律保护"⟩
theorem rule_708fc5de0bb9_7 (e : Evidence) (cs : List Claim) :
    review check_708fc5de0bb9_7 e cs = .matchesText ↔ applies check_708fc5de0bb9_7 e cs :=
  matches_iff check_708fc5de0bb9_7 e cs
example : tests check_708fc5de0bb9_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第八条（节选）　任何单位和个人都应当保护轨道交通设施，维护轨道交通安全运营。
普遍义务
-/
def check_708fc5de0bb9_8 : Rule := ⟨.publicActors, "任何单位和个人都", "保护轨道交通设施，维护轨道交通安全运营", false⟩
theorem rule_708fc5de0bb9_8 (xs : List Entry) :
    review check_708fc5de0bb9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_708fc5de0bb9_8 x :=
  witness _ _
example : tests check_708fc5de0bb9_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第九条（节选）　轨道交通规划应当纳入国土空间规划，并与城市道路、铁路、公路、航空、港口和其他公共交通专项规划相衔接。
同案两步履行核对
-/
def check_708fc5de0bb9_9 : Rule :=
  ⟨"轨道交通规划应当", "纳入国土空间规划", "并", "与城市道路、铁路、公路、航空、港口和其他公共交通专项规划相衔接", .must⟩
theorem rule_708fc5de0bb9_9 (e : Evidence) :
    review check_708fc5de0bb9_9 e = .met ↔ complete check_708fc5de0bb9_9 e :=
  met_iff check_708fc5de0bb9_9 e
example : tests check_708fc5de0bb9_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十条（节选）　确需变更的，应当依法办理。
分句条件义务
-/
def check_708fc5de0bb9_10 : Branch := ⟨.d, "确需变更的", "", "依法办理", ""⟩
theorem rule_708fc5de0bb9_10 (e) :
    evaluate check_708fc5de0bb9_10 e = .opposed ↔ Violated check_708fc5de0bb9_10 e :=
  conflict_iff _ _
example : tests check_708fc5de0bb9_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十条（节选）　造成沿线建筑物、构筑物、管线以及其他设施损坏的，应当依法承担民事责任。
分句条件义务
-/
def check_708fc5de0bb9_20 : Branch := ⟨.d, "造成沿线建筑物、构筑物、管线以及其他设施损坏的", "", "依法承担民事责任", ""⟩
theorem rule_708fc5de0bb9_20 (e) :
    evaluate check_708fc5de0bb9_20 e = .opposed ↔ Violated check_708fc5de0bb9_20 e :=
  conflict_iff _ _
example : tests check_708fc5de0bb9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十二条（节选）　轨道交通线网规划批准后，应当设立规划线路安全保护区；
分句条件义务
-/
def check_708fc5de0bb9_22 : Branch := ⟨.d, "轨道交通线网规划批准后", "", "设立规划线路安全保护区", ""⟩
theorem rule_708fc5de0bb9_22 (e) :
    evaluate check_708fc5de0bb9_22 e = .opposed ↔ Violated check_708fc5de0bb9_22 e :=
  conflict_iff _ _
example : tests check_708fc5de0bb9_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三十四条（节选）　不知道的，应当及时发布招领公告。
分句条件义务
-/
def check_708fc5de0bb9_34 : Branch := ⟨.d, "不知道的", "", "及时发布招领公告", ""⟩
theorem rule_708fc5de0bb9_34 (e) :
    evaluate check_708fc5de0bb9_34 e = .opposed ↔ Violated check_708fc5de0bb9_34 e :=
  conflict_iff _ _
example : tests check_708fc5de0bb9_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十一条（节选）　编制轨道交通规划应当根据客流量、乘客换乘需要和用地条件等因素，预留换乘枢纽、机动车和非机动车停车场、消防设施等公共设施用地以及紧急疏散用地。
同一事项的主体范围与履行义务
-/
def check_708fc5de0bb9_11 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "编制轨道交通规划", "", "根据客流量、乘客换乘需要和用地条件等因素，预留换乘枢纽、机动车和非机动车停车场、消防设施等公共设施用地以及紧急疏散用地", .duty⟩
theorem rule_708fc5de0bb9_11 (e : Evidence) :
    review check_708fc5de0bb9_11 e = outcome check_708fc5de0bb9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_11.context = .yes ∧ e.party check_708fc5de0bb9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_11.action = .yes ∧ qualification check_708fc5de0bb9_11 e = .yes :=
  review_iff check_708fc5de0bb9_11 e
example : tests check_708fc5de0bb9_11 =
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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十二条（节选）　轨道交通周边地块的建设工程需要与轨道交通通道、出入口、通风亭和冷却塔等设施连接的，相关规划应当预留必要的衔接空间。
前件与履行记录
-/
def check_708fc5de0bb9_12 : Rule :=
  ⟨"轨道交通周边地块的建设工程需要与轨道交通通道、出入口、通风亭和冷却塔等设施连接的，相关规划", .condition, "应当预留必要的衔接空间"⟩
theorem rule_708fc5de0bb9_12 (e : Evidence) :
    review check_708fc5de0bb9_12 e = .supports ↔ e.scope check_708fc5de0bb9_12.lead = .yes ∧
      e.subject check_708fc5de0bb9_12.lead = .yes ∧ frameMatches check_708fc5de0bb9_12 e = .yes ∧ e.excepted = .no ∧
      found check_708fc5de0bb9_12 e true = true ∧ found check_708fc5de0bb9_12 e false = false :=
  support_iff check_708fc5de0bb9_12 e
example : tests check_708fc5de0bb9_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十三条（节选）　市人民政府应当将轨道交通及其配套设施用地纳入轨道交通建设用地的土地征收范围。
纳入或列入事项
-/
def check_708fc5de0bb9_13 : Rule := ⟨.includeIn "轨道交通建设用地的土地征收范围", "市人民政府", "轨道交通及其配套设施用地"⟩
theorem rule_708fc5de0bb9_13 (e : Evidence) :
    review check_708fc5de0bb9_13 e = .missing ↔ gap check_708fc5de0bb9_13 e :=
  gap_iff check_708fc5de0bb9_13 e
example : tests check_708fc5de0bb9_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十四条（节选）　轨道交通土地综合开发、商业和广告等经营活动应当遵守国土空间规划和国有土地出让转让的相关规定。
规定要求核对
-/
def check_708fc5de0bb9_14 : Rule := ⟨.provisions, "轨道交通土地综合开发、商业和广告等经营活动", "遵守", "国土空间规划和国有土地出让转让的相关规定", []⟩
theorem rule_708fc5de0bb9_14 (e : Evidence) :
    review check_708fc5de0bb9_14 e = .unmet ↔ gap check_708fc5de0bb9_14 e :=
  gap_iff check_708fc5de0bb9_14 e
example : tests check_708fc5de0bb9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十五条（节选）　轨道交通建设需要使用地下、地上空间的，相邻建筑物、构筑物和土地的所有权人、使用权人应当提供必要的便利。
同一记录办理事项核对
-/
def check_708fc5de0bb9_15 : Rule :=
  ⟨"轨道交通建设需要使用地下、地上空间的，相邻建筑物、构筑物和土地的所有权人、使用权人应当", false, .actSupply, "必要的便利"⟩
theorem rule_708fc5de0bb9_15 (e : Evidence) :
    review check_708fc5de0bb9_15 e = .matched ↔ backed check_708fc5de0bb9_15 e :=
  matched_iff check_708fc5de0bb9_15 e
example : tests check_708fc5de0bb9_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十六条（节选）　轨道交通通道、出入口、通风亭和冷却塔等设施需要与周边物业结合建设的，轨道交通经营单位应当与周边物业的所有权人、使用权人协商解决。
触发事实下的义务记录
-/
def check_708fc5de0bb9_16 : Rule :=
  ⟨"轨道交通通道、出入口、通风亭和冷却塔等设施需要与周边物业结合建设的", "轨道交通经营单位", "与周边物业的所有权人、使用权人协商解决", .condition, .duty⟩
theorem rule_708fc5de0bb9_16 (e : Evidence) :
    review check_708fc5de0bb9_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_708fc5de0bb9_16.condition = .yes ∧
      e.sameSubject check_708fc5de0bb9_16.subject = .yes ∧ stageFact check_708fc5de0bb9_16 e = .yes ∧
      e.occurrence check_708fc5de0bb9_16.action = .yes :=
  positive_iff check_708fc5de0bb9_16 e
example : tests check_708fc5de0bb9_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十七条（节选）　轨道交通站点周边建筑物、构筑物需要与轨道交通连通的，其所有权人应当征得轨道交通经营单位同意，承担相关费用，并依法办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_708fc5de0bb9_17 : Rule :=
  ⟨"轨道交通站点周边建筑物、构筑物需要与轨道交通连通的", "其所有权人", "", "征得轨道交通经营单位同意，承担相关费用，并依法办理相关手续", .duty⟩
theorem rule_708fc5de0bb9_17 (e : Evidence) :
    review check_708fc5de0bb9_17 e = outcome check_708fc5de0bb9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_17.context = .yes ∧ e.party check_708fc5de0bb9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_17.action = .yes ∧ qualification check_708fc5de0bb9_17 e = .yes :=
  review_iff check_708fc5de0bb9_17 e
example : tests check_708fc5de0bb9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第十八条（节选）　轨道交通建设应当按照国家规定的基本建设程序和建设规划进行。
应为事项正反记录核对
-/
def check_708fc5de0bb9_18 : Rule :=
  ⟨"轨道交通建设", .duty, "按照国家规定的基本建设程序和建设规划进行"⟩
theorem rule_708fc5de0bb9_18 (e : Evidence) :
    (review check_708fc5de0bb9_18 e = present check_708fc5de0bb9_18.mode ↔ eligible check_708fc5de0bb9_18 e ∧
      e.confirms check_708fc5de0bb9_18.conduct = .yes ∧ e.refutes check_708fc5de0bb9_18.conduct = .no) ∧
    (review check_708fc5de0bb9_18 e = absent check_708fc5de0bb9_18.mode ↔ eligible check_708fc5de0bb9_18 e ∧
      e.confirms check_708fc5de0bb9_18.conduct = .no ∧ e.refutes check_708fc5de0bb9_18.conduct = .yes) ∧
    (review check_708fc5de0bb9_18 e = .conflict ↔ eligible check_708fc5de0bb9_18 e ∧
      e.confirms check_708fc5de0bb9_18.conduct = .yes ∧ e.refutes check_708fc5de0bb9_18.conduct = .yes) :=
  outcomes check_708fc5de0bb9_18 e
example : tests check_708fc5de0bb9_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第十九条　轨道交通建设期间，轨道交通经营单位应当履行下列职责：
（一）承担工程质量、安全生产和文明施工主体责任；
（二）提出交通疏解、绿化迁移及管线迁改方案，报有关部门批准后组织实施；
（三）做好道路及其附属设施维护、文物保护、市容和环境卫生工作，并负责建成后道路和相关设施的恢复；
（四）做好控制噪声、扬尘污染等环境保护工作。
分项义务 · 「轨道交通建设期间，轨道交通经营单位应当履行下列职责：」
-/
def check_708fc5de0bb9_19 := review .obligation 4
theorem rule_708fc5de0bb9_19 (xs : List Item) :
    check_708fc5de0bb9_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_708fc5de0bb9_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_708fc5de0bb9_19 (List.replicate 4 .yes) = .clear := by decide
example : check_708fc5de0bb9_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_708fc5de0bb9_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第三十一条　轨道交通经营单位应当建立健全安全运营规范，落实安全生产责任，保障轨道交通安全、有序、规范运营，并履行下列职责：
（一）向乘客作出服务承诺；
（二）对轨道交通设施进行维护、保养和定期检查；
（三）对工作人员进行安全教育和培训，驾驶、调度、行车值班等岗位的工作人员应当经考核合格后上岗；
（四）按照规定设置安全、消防、疏散等引导标识，保持出入口、通道畅通；
（五）落实卫生管理措施，保持车站、车厢等公共场所整洁卫生；
（六）保持售票、检票、自动扶梯、空调等设施正常运转；
（七）维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为；
（八）使用安全监控设施的，应当保护乘客隐私；
（九）法律、法规规定的其他职责。
分项义务 · 「轨道交通经营单位应当建立健全安全运营规范，落实安全生产责任，保障轨道交通安全、有序、规范运营，并履行下列职责：」
-/
def check_708fc5de0bb9_31 := review .obligation 9
theorem rule_708fc5de0bb9_31 (xs : List Item) :
    check_708fc5de0bb9_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_708fc5de0bb9_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_708fc5de0bb9_31 (List.replicate 9 .yes) = .clear := by decide
example : check_708fc5de0bb9_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_708fc5de0bb9_31 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十一条（节选）　轨道交通经营单位应当按照档案管理相关规定移交轨道交通建设档案资料。
行动与明示依据核对
-/
def check_708fc5de0bb9_21 : Rule := ⟨"轨道交通经营单位", .reference, "按照档案管理相关规定", "移交轨道交通建设档案资料"⟩
theorem rule_708fc5de0bb9_21 (e : Evidence) :
    review check_708fc5de0bb9_21 e = .met ↔ fulfilled check_708fc5de0bb9_21 e :=
  met_iff check_708fc5de0bb9_21 e
example : tests check_708fc5de0bb9_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十三条（节选）　出让、划拨土地涉及轨道交通安全保护区的，市自然资源规划部门应当在土地出让、划拨前，征求轨道交通经营单位的意见，确保轨道交通规划线路的实施和轨道交通建设、运营的安全。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_708fc5de0bb9_23 : Rule :=
  ⟨"出让、划拨土地涉及轨道交通安全保护区的", "市自然资源规划部门", "", "在土地出让、划拨前，征求轨道交通经营单位的意见，确保轨道交通规划线路的实施和轨道交通建设、运营的安全", .duty⟩
theorem rule_708fc5de0bb9_23 (e : Evidence) :
    review check_708fc5de0bb9_23 e = outcome check_708fc5de0bb9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_23.context = .yes ∧ e.party check_708fc5de0bb9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_23.action = .yes ∧ qualification check_708fc5de0bb9_23 e = .yes :=
  review_iff check_708fc5de0bb9_23 e
example : tests check_708fc5de0bb9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十四条（节选）　在安全保护区内从事下列活动的，建设单位应当事先书面征求轨道交通经营单位的意见，并依法办理有关手续：（一）新建、改建、扩建或者拆卸建筑物、构筑物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_708fc5de0bb9_24 : Rule :=
  ⟨"在安全保护区内从事下列活动的，建设单位应当事先书面征求轨道交通经营单位的意见，并依法办理有关手续", .duty, ["新建、改建、扩建或者拆卸建筑物、构筑物"]⟩
theorem rule_708fc5de0bb9_24 (e : Evidence) :
    review check_708fc5de0bb9_24 1 e = positive check_708fc5de0bb9_24.mode ↔
    e.scope check_708fc5de0bb9_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_708fc5de0bb9_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_708fc5de0bb9_24 1 e
set_option maxRecDepth 4096 in
example : tests check_708fc5de0bb9_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_708fc5de0bb9_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十五条（节选）　（五）焚烧秸秆、废弃物
分项核对（禁烧事项）
-/
-- 限特别保护区，仅译第五项明列的焚烧秸秆、废弃物两个行为。
def appliesTo_708fc5de0bb9_25 (protectedArea burnsStraw burnsWaste : Bool) : Bool :=
  protectedArea && (burnsStraw || burnsWaste)
theorem rule_708fc5de0bb9_25 (protectedArea burnsStraw burnsWaste : Bool) :
    appliesTo_708fc5de0bb9_25 protectedArea burnsStraw burnsWaste = true ↔ protectedArea = true ∧ (burnsStraw = true ∨ burnsWaste = true) := by
  simp [appliesTo_708fc5de0bb9_25]
example : appliesTo_708fc5de0bb9_25 true true true = true := by decide
example : appliesTo_708fc5de0bb9_25 true true false = true := by decide
example : appliesTo_708fc5de0bb9_25 true false true = true := by decide
example : appliesTo_708fc5de0bb9_25 true false false = false := by decide
example : appliesTo_708fc5de0bb9_25 false true true = false := by decide
example : appliesTo_708fc5de0bb9_25 false true false = false := by decide
example : appliesTo_708fc5de0bb9_25 false false true = false := by decide
example : appliesTo_708fc5de0bb9_25 false false false = false := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十六条（节选）　施工活动应当接受轨道交通经营单位安全监督。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_708fc5de0bb9_26 : Rule :=
  ⟨"本条适用范围与共同条件", "施工活动", "", "接受轨道交通经营单位安全监督", .duty⟩
theorem rule_708fc5de0bb9_26 (e : Evidence) :
    review check_708fc5de0bb9_26 e = outcome check_708fc5de0bb9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_26.context = .yes ∧ e.party check_708fc5de0bb9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_26.action = .yes ∧ qualification check_708fc5de0bb9_26 e = .yes :=
  review_iff check_708fc5de0bb9_26 e
example : tests check_708fc5de0bb9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十七条（节选）　在安全保护区内施工的建设单位应当分析、论证施工活动对轨道交通设施的影响，制定轨道交通设施安全保护方案，并经轨道交通经营单位同意后，按照方案进行施工。
指定事件之后的办理记录
-/
def check_708fc5de0bb9_27 : Rule :=
  ⟨"在安全保护区内施工的建设单位应当分析、论证施工活动对轨道交通设施的影响，制定轨道交通设施安全保护方案，并经轨道交通经营单位同意", "按照方案进行施工", .after⟩
theorem rule_708fc5de0bb9_27 (e : Evidence) :
    recordedInPhase check_708fc5de0bb9_27 e = true ↔ e.sameCase = true ∧
    e.context check_708fc5de0bb9_27.anchor = .yes ∧ e.occurrence check_708fc5de0bb9_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_708fc5de0bb9_27.mode e = true :=
  timing_iff check_708fc5de0bb9_27 e
example : tests check_708fc5de0bb9_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十八条（节选）　轨道交通经营单位应当对安全保护区内可能影响轨道交通设施安全的施工活动进行日常巡查。
对字限定与同案行为核对
-/
def check_708fc5de0bb9_28 : Rule :=
  ⟨"轨道交通经营单位", false, .regarding, "安全保护区内可能影响轨道交通设施安全的施工活动", "进行", "日常巡查"⟩
theorem rule_708fc5de0bb9_28 (e : Evidence) :
    review check_708fc5de0bb9_28 e = .matched ↔ confirmed check_708fc5de0bb9_28 e :=
  matched_iff check_708fc5de0bb9_28 e
example : tests check_708fc5de0bb9_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第二十九条（节选）　施工活动或者相关作业可能危及轨道交通高压电缆管沟安全的，应当征求轨道交通经营单位的意见。
条件义务
-/
def check_708fc5de0bb9_29 : Clause := .duty "施工活动或者相关作业可能危及轨道交通高压电缆管沟安全的" "" "征求轨道交通经营单位的意见"
theorem rule_708fc5de0bb9_29 (f : Key → Fact) :
    evaluate check_708fc5de0bb9_29 f = .opposed ↔ Opposed check_708fc5de0bb9_29 f :=
  opposed_iff _ _
example : probes check_708fc5de0bb9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三十二条（节选）　列车因故延误或者需要调整行车时间的，应当通过车站、列车广播系统或者媒体等及时告知乘客和公众。
条件义务
-/
def check_708fc5de0bb9_32 : Clause := .duty "列车因故延误或者需要调整行车时间的" "" "通过车站、列车广播系统或者媒体等及时告知乘客和公众"
theorem rule_708fc5de0bb9_32 (f : Key → Fact) :
    evaluate check_708fc5de0bb9_32 f = .opposed ↔ Opposed check_708fc5de0bb9_32 f :=
  opposed_iff _ _
example : probes check_708fc5de0bb9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十五条（节选）　因节假日、大型群众活动等原因造成客流量上升的，轨道交通经营单位应当及时增加运力。
条件义务
-/
def check_708fc5de0bb9_45 : Clause := .duty "因节假日、大型群众活动等原因造成客流量上升的" "轨道交通经营单位" "及时增加运力"
theorem rule_708fc5de0bb9_45 (f : Key → Fact) :
    evaluate check_708fc5de0bb9_45 f = .opposed ↔ Opposed check_708fc5de0bb9_45 f :=
  opposed_iff _ _
example : probes check_708fc5de0bb9_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十八条（节选）　轨道交通建设或者运营发生安全事故的，轨道交通经营单位应当配合相关部门对现场进行勘查、检验、依法进行事故的认定和处理。
条件义务
-/
def check_708fc5de0bb9_48 : Clause := .duty "轨道交通建设或者运营发生安全事故的" "轨道交通经营单位" "配合相关部门对现场进行勘查、检验、依法进行事故的认定和处理"
theorem rule_708fc5de0bb9_48 (f : Key → Fact) :
    evaluate check_708fc5de0bb9_48 f = .opposed ↔ Opposed check_708fc5de0bb9_48 f :=
  opposed_iff _ _
example : probes check_708fc5de0bb9_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第五十条（节选）　轨道交通建设或者运营发生人身伤亡事故的，应当按照抢救伤者、排除障碍、恢复运行、处理事故的顺序处理。
条件义务
-/
def check_708fc5de0bb9_50 : Clause := .duty "轨道交通建设或者运营发生人身伤亡事故的" "" "按照抢救伤者、排除障碍、恢复运行、处理事故的顺序处理"
theorem rule_708fc5de0bb9_50 (f : Key → Fact) :
    evaluate check_708fc5de0bb9_50 f = .opposed ↔ Opposed check_708fc5de0bb9_50 f :=
  opposed_iff _ _
example : probes check_708fc5de0bb9_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三十条（节选）　市交通运输部门应当会同相关部门制定轨道交通乘车规则和运营服务规范，
会同办理
-/
def check_708fc5de0bb9_30 : Rule := ⟨.joint, "市交通运输部门", "会同相关部门", "制定轨道交通乘车规则和运营服务规范"⟩
theorem rule_708fc5de0bb9_30 (e : Evidence) :
    review check_708fc5de0bb9_30 e = .complete ↔ fulfilled check_708fc5de0bb9_30 e :=
  complete_iff check_708fc5de0bb9_30 e
example : tests check_708fc5de0bb9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三十三条（节选）　情节严重的，报告公安机关依法处理。
分项核对（报告义务）
-/
-- 仅核对本句所指情形达到严重程度时是否欠缺向公安机关报告，具体事由和程度均由外部核实。
def appliesTo_708fc5de0bb9_33 (specifiedConduct serious reported : Bool) : Bool :=
  specifiedConduct && (serious && !reported)
theorem rule_708fc5de0bb9_33 (specifiedConduct serious reported : Bool) :
    appliesTo_708fc5de0bb9_33 specifiedConduct serious reported = true ↔ specifiedConduct = true ∧ (serious = true ∧ reported = false) := by
  simp [appliesTo_708fc5de0bb9_33]
example : appliesTo_708fc5de0bb9_33 true true false = true := by decide
example : appliesTo_708fc5de0bb9_33 true true true = false := by decide
example : appliesTo_708fc5de0bb9_33 true false true = false := by decide
example : appliesTo_708fc5de0bb9_33 true false false = false := by decide
example : appliesTo_708fc5de0bb9_33 false true true = false := by decide
example : appliesTo_708fc5de0bb9_33 false true false = false := by decide

end LocalLaw.Supplement

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第三十五条（节选）　制定和调整轨道交通票价应当依法进行，广泛听取社会各方面的意见。
义务限定核对·依据或标准
-/
def check_708fc5de0bb9_35 : Rule :=
  ⟨"制定和调整轨道交通票价应当", .basis, "依法进行，广泛听取社会各方面的意见"⟩
theorem rule_708fc5de0bb9_35 (e : Evidence) :
    (review check_708fc5de0bb9_35 e = .matched ↔
      e.scope check_708fc5de0bb9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_708fc5de0bb9_35.conduct = .yes ∧ e.qualification check_708fc5de0bb9_35.aspect check_708fc5de0bb9_35.conduct = .yes) ∧
    (review check_708fc5de0bb9_35 e = .wrongQualification ↔
      e.scope check_708fc5de0bb9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_708fc5de0bb9_35.conduct = .yes ∧ e.qualification check_708fc5de0bb9_35.aspect check_708fc5de0bb9_35.conduct = .no) :=
  outcomes check_708fc5de0bb9_35 e
example : tests check_708fc5de0bb9_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第三十六条　乘客应当持有效乘车票证乘车，验票进出站。不得有下列行为：
（一）无票乘车；
（二）越站乘车；
（三）使用假票、废票等无效车票；
（四）持伪造、变造的优惠乘车票证或者冒用他人优惠乘车票证乘车。
乘客越站乘车的，应当补交超过部分的票款；乘客无票乘车或者使用假票、废票等无效车票乘车的，以及持伪造、变造的优惠乘车票证或者冒用他人优惠乘车票证乘车的应当补交票款，轨道交通经营单位可以按照乘坐线网最高票价加收票款。
分项禁止 · 「不得有下列行为：」
-/
def check_708fc5de0bb9_36 := review .prohibition 4
theorem rule_708fc5de0bb9_36 (xs : List Item) :
    check_708fc5de0bb9_36 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_708fc5de0bb9_36 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_708fc5de0bb9_36 (List.replicate 4 .no) = .clear := by decide
example : check_708fc5de0bb9_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_708fc5de0bb9_36 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第三十九条　禁止下列损害轨道交通设施的行为：
（一）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置；
（二）损坏车辆、隧道、轨道、路基、车站等设施设备；
（三）损坏和干扰机电设备、电缆、通信信号系统；
（四）毁损、遮盖或者移动安全、消防、疏散导向、站牌等标志以及防护监视等设备；
（五）在轨道上放置、丢弃障碍物；
（六）向轨道线路、车辆及其他设施投掷物品；
（七）其他损害轨道交通设施的行为。
禁止行为 · 「禁止下列损害轨道交通设施的行为：」
-/
def check_708fc5de0bb9_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_708fc5de0bb9_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_708fc5de0bb9_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_708fc5de0bb9_39, and_assoc]
example : (check_708fc5de0bb9_39 false false false false false false false, check_708fc5de0bb9_39 false false false false false false true, check_708fc5de0bb9_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第四十一条　禁止下列影响轨道交通设施内容貌和环境卫生的行为：
（一）擅自堆放杂物、停放车辆、广告宣传、兜售商品或者派发印刷品；
（二）吸烟，随地吐痰、吐口香糖、便溺，乱扔果皮、纸屑等废弃物；
（三）随意涂写、刻画、张贴或者悬挂物品；
（四）乞讨、拾荒、卖艺、大声喧哗吵闹、使用电子设备外放声音、躺卧、踩踏坐席；
（五）在车站付费区、列车内饮食，或者携带严重异味、易污损设施的物品乘车；
（六）损坏灯箱、多媒体屏、墙贴、玻璃贴、看板等广告宣传设施；
（七）其他影响轨道交通设施内容貌和环境卫生的行为。
禁止行为 · 「禁止下列影响轨道交通设施内容貌和环境卫生的行为：」
-/
def check_708fc5de0bb9_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_708fc5de0bb9_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_708fc5de0bb9_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_708fc5de0bb9_41, and_assoc]
example : (check_708fc5de0bb9_41 false false false false false false false, check_708fc5de0bb9_41 false false false false false false true, check_708fc5de0bb9_41 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十条（节选）　（四）强行上下车；
分项核对（乘车秩序）
-/
-- 仅译第四项强行上车或强行下车两类禁止行为。
def appliesTo_708fc5de0bb9_40 (forceBoard forceAlight : Bool) : Bool :=
  forceBoard || forceAlight
theorem rule_708fc5de0bb9_40 (forceBoard forceAlight : Bool) :
    appliesTo_708fc5de0bb9_40 forceBoard forceAlight = true ↔ forceBoard = true ∨ forceAlight = true := by
  simp [appliesTo_708fc5de0bb9_40]
example : appliesTo_708fc5de0bb9_40 true true = true := by decide
example : appliesTo_708fc5de0bb9_40 true false = true := by decide
example : appliesTo_708fc5de0bb9_40 false true = true := by decide
example : appliesTo_708fc5de0bb9_40 false false = false := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十二条（节选）　禁止在轨道交通车站出入口周围堆放杂物、摆设摊点、乱停车辆、揽客拉客，或者从事其他妨碍乘客通行和救援疏散的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_708fc5de0bb9_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在轨道交通车站出入口周围堆放杂物、摆设摊点、乱停车辆、揽客拉客，或者从事其他妨碍乘客通行和救援疏散的活动", .ban⟩
theorem rule_708fc5de0bb9_42 (e : Evidence) :
    review check_708fc5de0bb9_42 e = outcome check_708fc5de0bb9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_42.context = .yes ∧ e.party check_708fc5de0bb9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_42.action = .yes ∧ qualification check_708fc5de0bb9_42 e = .yes :=
  review_iff check_708fc5de0bb9_42 e
example : tests check_708fc5de0bb9_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十三条（节选）　在轨道交通设施内从事拍摄电影、电视剧及广告宣传片活动的，应当征得轨道交通经营单位同意，并不得影响轨道交通运营秩序。
条件下的义务与禁止
-/
def check_708fc5de0bb9_43 : Branch := ⟨.db, "在轨道交通设施内从事拍摄电影、电视剧及广告宣传片活动的", "", "征得轨道交通经营单位同意", "影响轨道交通运营秩序"⟩
theorem rule_708fc5de0bb9_43 (e) :
    evaluate check_708fc5de0bb9_43 e = .opposed ↔ Violated check_708fc5de0bb9_43 e :=
  conflict_iff _ _
example : tests check_708fc5de0bb9_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十四条（节选）　市人民政府应当制定轨道交通突发事件应急预案，建立应急处置联动机制。
并列两项任务
-/
def check_708fc5de0bb9_44 : Rule := ⟨"市人民政府", "制定轨道交通突发事件应急预案", "建立应急处置联动机制", []⟩
theorem rule_708fc5de0bb9_44 (x : Record) :
    review check_708fc5de0bb9_44 x = .missing ↔ gap check_708fc5de0bb9_44 x :=
  missing_iff check_708fc5de0bb9_44 x
example : tests check_708fc5de0bb9_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十六条（节选）　因突发事件等严重影响轨道交通安全，采取其他措施难以保证轨道交通安全运营的，轨道交通经营单位可以停止线路运营或者部分路段运营，及时向社会公告，并报告市交通运输、公安等部门。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_708fc5de0bb9_46 : Rule :=
  ⟨"因突发事件等严重影响轨道交通安全，采取其他措施难以保证轨道交通安全运营的", "轨道交通经营单位", "", "停止线路运营或者部分路段运营，及时向社会公告，并报告市交通运输、公安等部门", .choice⟩
theorem rule_708fc5de0bb9_46 (e : Evidence) :
    review check_708fc5de0bb9_46 e = outcome check_708fc5de0bb9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_708fc5de0bb9_46.context = .yes ∧ e.party check_708fc5de0bb9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_708fc5de0bb9_46.action = .yes ∧ qualification check_708fc5de0bb9_46 e = .yes :=
  review_iff check_708fc5de0bb9_46 e
example : tests check_708fc5de0bb9_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十七条（节选）　轨道交通建设或者运营发生突发事件的，轨道交通经营单位应当立即启动应急处置方案，
立即办理
-/
def check_708fc5de0bb9_47 : Rule := ⟨.time, "轨道交通建设或者运营发生突发事件的，轨道交通经营单位", "立即", "启动应急处置方案"⟩
theorem rule_708fc5de0bb9_47 (e : Evidence) :
    review check_708fc5de0bb9_47 e = .complete ↔ fulfilled check_708fc5de0bb9_47 e :=
  complete_iff check_708fc5de0bb9_47 e
example : tests check_708fc5de0bb9_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第四十九条（节选）　轨道交通运营发生安全事故，乘客应当服从轨道交通经营单位的指挥，不得在车厢或者车站滞留。
同案履行及禁止核对
-/
def check_708fc5de0bb9_49 : Rule :=
  ⟨"轨道交通运营发生安全事故，乘客应当", "服从轨道交通经营单位的指挥", "不得", "在车厢或者车站滞留", .mustNot⟩
theorem rule_708fc5de0bb9_49 (e : Evidence) :
    review check_708fc5de0bb9_49 e = .met ↔ complete check_708fc5de0bb9_49 e :=
  met_iff check_708fc5de0bb9_49 e
example : tests check_708fc5de0bb9_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第五十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_708fc5de0bb9_51 : Rule := ⟨"708fc5de0bb9_51", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_708fc5de0bb9_51 (x : Evidence) :
    review check_708fc5de0bb9_51 x = .follow ↔ supported check_708fc5de0bb9_51 x :=
  supported_iff check_708fc5de0bb9_51 x
example : tests check_708fc5de0bb9_51 =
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

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十二条　自然资源规划、住房城乡建设、交通运输等相关部门及其工作人员违反本条例规定，有下列行为之一的，依法追究直接负责的主管人员和其他直接责任人员的行政责任：
（一）擅自变更轨道交通规划、改变轨道交通用地性质的；
（二）未依法履行轨道交通建设工程安全、质量监督管理职责的；
（三）未根据要求审查安全保护区内施工活动相关文件的；
（四）未依法履行轨道交通运营安全监督职责的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「自然资源规划、住房城乡建设、交通运输等相关部门及其工作人员违反本条例规定，有下列行为之一的，依法追究直接负责的主管人员和其他直接责任人员的行政责任：」
-/
def check_708fc5de0bb9_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_708fc5de0bb9_52 (x1 x2 x3 x4 x5 : Bool) :
    check_708fc5de0bb9_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_708fc5de0bb9_52, and_assoc]
example : (check_708fc5de0bb9_52 false false false false false, check_708fc5de0bb9_52 false false false false true, check_708fc5de0bb9_52 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十三条　轨道交通经营单位违反本条例规定，有下列行为之一的，由相关部门依法追究责任：
（一）轨道交通建设未按照国家规定的基本建设程序和建设规划进行的；
（二）轨道交通建设期间未履行工程管理、文物保护、市容和环境卫生、环境保护等相关职责的；
（三）未对轨道交通沿线建筑物、构筑物、管线以及其他设施进行调查和监测，造成损失的。
任一情形 · 「轨道交通经营单位违反本条例规定，有下列行为之一的，由相关部门依法追究责任：」
-/
def check_708fc5de0bb9_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_708fc5de0bb9_53 (x1 x2 x3 : Bool) :
    check_708fc5de0bb9_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_708fc5de0bb9_53, and_assoc]
example : (check_708fc5de0bb9_53 false false false, check_708fc5de0bb9_53 false false true, check_708fc5de0bb9_53 true false false) =
    (false, true, true) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十四条　轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输部门责令限期改正;逾期未改正的，处以五千元以上三万元以下罚款，并可对其主要负责人处以一万元以下的罚款：
（一）未对安全保护区内可能影响轨道交通设施安全的施工活动进行日常巡查的；
（二）未对轨道交通设施进行维护、保养和定期检查的；
（三）驾驶、调度、行车值班等岗位的工作人员未经考核合格上岗的；
（四）未落实轨道交通运营突发事件应急处置方案的。
任一情形 · 「轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输部门责令限期改正;逾期未改正的，处以五千元以上三万元以下罚款，并可对其主要负责人处以一万元以下的罚款：」
-/
def check_708fc5de0bb9_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_708fc5de0bb9_54 (x1 x2 x3 x4 : Bool) :
    check_708fc5de0bb9_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_708fc5de0bb9_54, and_assoc]
example : (check_708fc5de0bb9_54 false false false false, check_708fc5de0bb9_54 false false false true, check_708fc5de0bb9_54 true false false false) =
    (false, true, true) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十六条　有下列情形之一的，轨道交通经营单位应当及时制止，相关部门按照规定依法予以行政处罚：
（一）违反本条例第二十二条第四款规定，毁坏或者擅自移动轨道交通安全保护区边界标志的，由市交通运输部门依法予以行政处罚；
（二）违反本条例第二十五条第一项、第四项、第六项规定，在特别保护区内从事相关禁止行为的，由市交通运输部门依法予以行政处罚；
（三）违反本条例第二十五条第三项规定，在轨道交通线路上擅自铺设平、立交道口的，由城市管理部门依法予以行政处罚；
（四）违反本条例第二十五条第五项规定，焚烧废弃物，排放污水，倾倒垃圾、渣土及其他有害物质的，由城市管理部门依法予以行政处罚；
（五）违反本条例第二十八条第三款规定，施工活动危及或者可能危及轨道交通安全的，由市住房城乡建设、城市管理等部门依法予以行政处罚；
（六）违反本条例第四十二条规定，在轨道交通车站出入口周围堆放杂物、摆设摊点、乱停车辆、揽客拉客，或者从事其他妨碍乘客通行和救援疏散活动的，由城市管理、公安等部门依法予以行政处罚。
任一情形 · 「有下列情形之一的，轨道交通经营单位应当及时制止，相关部门按照规定依法予以行政处罚：」
-/
def check_708fc5de0bb9_56 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_708fc5de0bb9_56 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_708fc5de0bb9_56 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_708fc5de0bb9_56, and_assoc]
example : (check_708fc5de0bb9_56 false false false false false false, check_708fc5de0bb9_56 false false false false false true, check_708fc5de0bb9_56 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十五条　轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输部门责令限期改正；逾期未改正的，处以一万元以下罚款：
（一）未按照轨道交通运营服务规范提供服务的；
（二）未依法处理乘客投诉的；
（三）不符合规定条件，擅自停止线路运营、部分路段运营，或者经批准停止运营但未向社会公告的。
罚款上限 · 「一万元以下罚款」
-/
def check_708fc5de0bb9_55 := ceilingMet 1000000
theorem rule_708fc5de0bb9_55 (actual : Nat) : check_708fc5de0bb9_55 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_708fc5de0bb9_55 999999, check_708fc5de0bb9_55 1000000, check_708fc5de0bb9_55 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第五十七条　违反本条例第二十六条第二款、第二十七条规定，拒绝轨道交通经营单位进行安全监督，或者未按照安全保护方案进行施工的，由住房城乡建设等部门予以警告，责令限期改正，并处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_708fc5de0bb9_57 := inBand 3000000 5000000
theorem rule_708fc5de0bb9_57 (fen : Nat) :
    check_708fc5de0bb9_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_708fc5de0bb9_57 2999999, check_708fc5de0bb9_57 3000000, check_708fc5de0bb9_57 5000000, check_708fc5de0bb9_57 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文
第六十条　违反本条例第四十一条规定，有下列影响轨道交通设施内容貌和环境卫生行为之一的，由轨道交通经营单位责令改正，予以警告，并依照下列规定处以罚款：
（一）擅自堆放杂物、停放车辆、广告宣传、兜售商品或者派发印刷品的，处以五十元以上一千元以下罚款；
（二）吸烟，随地吐痰、吐口香糖、便溺，乱扔果皮、纸屑等废弃物，在车站付费区、列车内饮食，或者携带严重异味、易污损设施物品乘车的，处以五十元以上二百元以下罚款；
（三）随意涂写、刻画、张贴或者悬挂物品的，处以一百元以上五百元以下罚款；
（四）拾荒、卖艺及大声喧哗吵闹、使用电子设备时外放声音、躺卧、踩踏坐席的，处以五十元罚款；
（五）损坏灯箱、多媒体屏、墙贴、玻璃贴、看板等广告宣传设施的，处以五百元以上一千元以下罚款。
轨道交通经营单位执法人员应当依法取得行政执法资格，并根据《中华人民共和国行政处罚法》以及省、市有关规定实施行政处罚。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def check_708fc5de0bb9_60 := inBand 5000 100000
theorem rule_708fc5de0bb9_60 (fen : Nat) :
    check_708fc5de0bb9_60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_708fc5de0bb9_60 4999, check_708fc5de0bb9_60 5000, check_708fc5de0bb9_60 100000, check_708fc5de0bb9_60 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第五十八条（节选）　违反本条例第三十九条规定，有损害轨道交通设施行为的，由轨道交通经营单位对行为人进行制止；
分句明示条件·完整前件与指定办理分支
-/
def check_708fc5de0bb9_58 : Rule :=
  ⟨"违反本条例第三十九条规定，有损害轨道交通设施行为的", "由轨道交通经营单位对行为人进行制止", .assignment⟩
theorem rule_708fc5de0bb9_58 (e : Evidence) :
    applyRule check_708fc5de0bb9_58 e = result check_708fc5de0bb9_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_708fc5de0bb9_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_708fc5de0bb9_58.response = .yes :=
  triggered_iff check_708fc5de0bb9_58 e
example : tests check_708fc5de0bb9_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第五十九条（节选）　拒不改正的，轨道交通经营单位有权拒绝行为人乘车；
条件权利行使
-/
def check_708fc5de0bb9_59 : Rule := ⟨.right, some "拒不改正的", some "轨道交通经营单位", "拒绝行为人乘车"⟩
theorem rule_708fc5de0bb9_59 (x : Request) :
    basis check_708fc5de0bb9_59 x = .entitled ↔ established check_708fc5de0bb9_59 x :=
  basis_iff check_708fc5de0bb9_59 x
example : tests check_708fc5de0bb9_59 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第六十一条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任；造成损失的，应当依法承担相应的民事责任。
追责前提及认定核对
-/
def check_708fc5de0bb9_61 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_708fc5de0bb9_61 (e : Evidence) :
    inspectCase check_708fc5de0bb9_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_708fc5de0bb9_61.situation = .yes ∧ e.responseScope check_708fc5de0bb9_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_708fc5de0bb9_61.branch e = .yes ∧
    e.record check_708fc5de0bb9_61.branch check_708fc5de0bb9_61.response = .yes :=
  documented_iff check_708fc5de0bb9_61 e
example : tests check_708fc5de0bb9_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第六十二条（节选）　本市属地运营的其他采用专用轨道导向运行的城市公共客运系统的管理，参照本条例执行。
参照执行与事项核对
-/
def check_708fc5de0bb9_62 : Rule :=
  ⟨none, "本市属地运营的其他采用专用轨道导向运行的城市公共客运系统的管理", .byReference, "本条例执行", false⟩
theorem rule_708fc5de0bb9_62 (e : Evidence) :
    review check_708fc5de0bb9_62 e = expected check_708fc5de0bb9_62 ↔ applies check_708fc5de0bb9_62 e :=
  conclusion_iff check_708fc5de0bb9_62 e
example : tests check_708fc5de0bb9_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《无锡市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588128cbe510b
原文节选
第六十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_708fc5de0bb9_63 := reached 20140101
theorem rule_708fc5de0bb9_63 (d : Nat) (h : check_708fc5de0bb9_63 d) (later : Nat) (le : d ≤ later) :
    check_708fc5de0bb9_63 later := reached_later h le
example : ¬ check_708fc5de0bb9_63 20131231 ∧ check_708fc5de0bb9_63 20140101 := by
  unfold check_708fc5de0bb9_63 reached
  decide

end LocalLaw.Supplement
