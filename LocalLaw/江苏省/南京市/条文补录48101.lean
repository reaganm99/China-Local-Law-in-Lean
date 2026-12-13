import LocalLaw.Accountability
import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.Discretion
import LocalLaw.ExpressExceptions
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.GuidingPrinciples
import LocalLaw.ItemReviews
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OptionRoutes
import LocalLaw.ParallelWorks
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyScope
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.SeparateClauses
import LocalLaw.Standards
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第一条（节选）　为了规范轨道交通管理，保障轨道交通建设和安全运营，维护乘客合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_638402819604_1 : Rule :=
  ⟨"规范轨道交通管理", "保障轨道交通建设和安全运营", ["维护乘客合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_638402819604_1 (e : Evidence) :
    review check_638402819604_1 e = .allSupported ↔ aligned check_638402819604_1 e :=
  allSupported_iff check_638402819604_1 e
example : tests check_638402819604_1 =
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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第二条　本市行政区域内轨道交通的规划建设、综合开发、运营服务、安全保障和应急处置等，适用本条例。
本条例所称轨道交通，是指地铁、轻轨等城市轨道公共客运系统。
地域和事项 · 「本市行政区域内轨道交通的规划建设、综合开发、运营服务、安全保障和应急处置等，适用本条例。」
-/
def domain_638402819604_2 : Domain := ⟨"江苏省", "南京市", "轨道交通的规划建设、综合开发、运营服务、安全保障和应急处置等", false⟩
def check_638402819604_2 := route domain_638402819604_2
theorem rule_638402819604_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_638402819604_2 p c fact other = .included ↔ territory domain_638402819604_2 p c ∧
    fact domain_638402819604_2.subject = .yes ∧ (domain_638402819604_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_638402819604_2 p c fact other
example : check_638402819604_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_638402819604_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_638402819604_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三条（节选）　轨道交通工作应当坚持以人民为中心，坚持城市公共交通公益属性，遵循统筹规划、优先发展、安全运营、规范服务、绿色集约的原则。
多项原则分项复核
-/
def check_638402819604_3 : Rule :=
  ⟨"轨道交通工作应当坚持以人民为中心，坚持城市公共交通公益属性，", "遵循", "统筹规划", "优先发展", ["安全运营", "规范服务", "绿色集约"]⟩
theorem rule_638402819604_3 (e : Evidence) :
    review check_638402819604_3 e = .met ↔ confirmed check_638402819604_3 e :=
  met_iff check_638402819604_3 e
example : tests check_638402819604_3 =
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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四条（节选）　市人民政府应当加强对轨道交通工作的领导，
加强工作
-/
def check_638402819604_4 : Rule := ⟨"市人民政府", .strengthen, "对轨道交通工作的领导"⟩
theorem rule_638402819604_4 (e : Evidence) :
    review check_638402819604_4 e = .missing ↔ gap check_638402819604_4 e :=
  gap_iff check_638402819604_4 e
example : tests check_638402819604_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五条（节选）　市交通运输行政主管部门可以委托轨道交通设施保护机构实施行政处罚。
主体许可行为
-/
def check_638402819604_5 : Rule := ⟨.may, none, some "市交通运输行政主管部门", "委托轨道交通设施保护机构实施行政处罚"⟩
theorem rule_638402819604_5 (x : Request) :
    basis check_638402819604_5 x = .allowed ↔ established check_638402819604_5 x :=
  basis_iff check_638402819604_5 x
example : tests check_638402819604_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六条（节选）　市人民政府及其有关部门应当与南京都市圈有关地区加强轨道交通区域协同，
与字限定与同案行为核对
-/
def check_638402819604_6 : Rule :=
  ⟨"市人民政府及其有关部门", false, .withParty, "南京都市圈有关地区", "加强", "轨道交通区域协同"⟩
theorem rule_638402819604_6 (e : Evidence) :
    review check_638402819604_6 e = .matched ↔ confirmed check_638402819604_6 e :=
  matched_iff check_638402819604_6 e
example : tests check_638402819604_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第七条（节选）　财政、审计行政主管部门应当按照各自职责对轨道交通资金实施监督管理。
职责分工事项
-/
def check_638402819604_7 : Rule := ⟨.allocated, "财政、审计行政主管部门", "对轨道交通资金实施监督管理"⟩
theorem rule_638402819604_7 (x : Record) :
    assess check_638402819604_7 x = .missing ↔
      x.inScope check_638402819604_7.office check_638402819604_7.matter = .yes ∧
      allocation check_638402819604_7 x = .yes ∧ x.performed check_638402819604_7.office check_638402819604_7.matter = .no :=
  missing_iff _ _
example : tests check_638402819604_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第八条（节选）　鼓励和支持新技术、新能源、新装备在本市轨道交通中的推广应用，提高轨道交通信息化、智能化水平，推动轨道交通绿色低碳发展，提升运营效率、服务水平和突发事件应对能力。
政策表述与事项
-/
def check_638402819604_8 : Rule := ⟨"", [.encourage, .support], .none, "新技术、新能源、新装备在本市轨道交通中的推广应用，提高轨道交通信息化、智能化水平，推动轨道交通绿色低碳发展，提升运营效率、服务水平和突发事件应对能力"⟩
theorem rule_638402819604_8 (e : Evidence) (cs : List Claim) :
    review check_638402819604_8 e cs = .matchesText ↔ applies check_638402819604_8 e cs :=
  matches_iff check_638402819604_8 e cs
example : tests check_638402819604_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第九条（节选）　供电、供水、排水、供气、通信等有关单位，应当优先保证轨道交通用电、用水、排水、用气、通信等需要，
行动优先性核对
-/
def check_638402819604_9 : Rule := ⟨"供电、供水、排水、供气、通信等有关单位，", .priority, "优先", "保证轨道交通用电、用水、排水、用气、通信等需要"⟩
theorem rule_638402819604_9 (e : Evidence) :
    review check_638402819604_9 e = .met ↔ fulfilled check_638402819604_9 e :=
  met_iff check_638402819604_9 e
example : tests check_638402819604_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十条（节选）　轨道交通规划应当符合国民经济和社会发展规划、国土空间规划。
规划方案核对
-/
def check_638402819604_10 : Rule := ⟨.planning, "轨道交通规划", "符合", "国民经济和社会发展规划、国土空间规划", []⟩
theorem rule_638402819604_10 (e : Evidence) :
    review check_638402819604_10 e = .unmet ↔ gap check_638402819604_10 e :=
  gap_iff check_638402819604_10 e
example : tests check_638402819604_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十一条（节选）　轨道交通建设规划由市人民政府组织编制，
组织实施主体
-/
def check_638402819604_11 : Rule := ⟨"轨道交通建设规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_638402819604_11 (e : Evidence) :
    review check_638402819604_11 e = .missing ↔ gap check_638402819604_11 e :=
  gap_iff check_638402819604_11 e
example : tests check_638402819604_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十二条（节选）　规划和自然资源行政主管部门应当按照国家有关规定、轨道交通用地控制详细规划，做好轨道交通沿线用地用途的控制管理。
依明示要求办理
-/
def check_638402819604_12 : Rule := ⟨"规划和自然资源行政主管部门", .instruction, "按照国家有关规定、轨道交通用地控制详细规划", "做好轨道交通沿线用地用途的控制管理"⟩
theorem rule_638402819604_12 (e : Evidence) :
    review check_638402819604_12 e = .missing ↔ gap check_638402819604_12 e :=
  gap_iff check_638402819604_12 e
example : tests check_638402819604_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十六条（节选）　因自然灾害、恶劣气象条件、重大安全事故以及其他突发事件严重影响轨道交通安全的，市人民政府有关部门、所在地的区人民政府以及供电、供水、排水、供气、通信等单位，应当按照轨道交通突发事件应急预案的规定，进行应急保障和抢险救援，
依明示要求办理
-/
def check_638402819604_56 : Rule := ⟨"因自然灾害、恶劣气象条件、重大安全事故以及其他突发事件严重影响轨道交通安全的，市人民政府有关部门、所在地的区人民政府以及供电、供水、排水、供气、通信等单位，", .instruction, "按照轨道交通突发事件应急预案的规定", "进行应急保障和抢险救援"⟩
theorem rule_638402819604_56 (e : Evidence) :
    review check_638402819604_56 e = .missing ↔ gap check_638402819604_56 e :=
  gap_iff check_638402819604_56 e
example : tests check_638402819604_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十三条（节选）　轨道交通建设用地由市人民政府依法批准供应。
决定审批主体
-/
def check_638402819604_13 : Rule := ⟨"轨道交通建设用地", "市人民政府", .decide, "批准供应", true, false⟩
theorem rule_638402819604_13 (e : Evidence) :
    review check_638402819604_13 e = .missing ↔ gap check_638402819604_13 e :=
  gap_iff check_638402819604_13 e
example : tests check_638402819604_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十四条（节选）　市规划和自然资源行政主管部门应当做好轨道交通沿线及车站周边用地的控制管理，
正向行为及其限定核对
-/
def check_638402819604_14 : Rule :=
  ⟨"市规划和自然资源行政主管部门", .duty, none, "做好", "轨道交通沿线及车站周边用地的控制管理"⟩
theorem rule_638402819604_14 (e : Evidence) :
    review check_638402819604_14 e = .fulfilled ∨ review check_638402819604_14 e = .exercised ∨
      review check_638402819604_14 e = .prohibited ↔ occurred check_638402819604_14 e :=
  event_iff check_638402819604_14 e
example : tests check_638402819604_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十五条（节选）　轨道交通建设用地使用权可以在土地的地表、地上或者地下分别设立，按照土地使用情况依法办理用地手续和权属登记。
可选行为记录
-/
def check_638402819604_15 : Rule :=
  ⟨"轨道交通建设用地使用权", "在土地的地表、地上或者地下分别设立，按照土地使用情况依法办理用地手续和权属登记", .ordinary⟩
theorem rule_638402819604_15 (e : Evidence) :
    (review check_638402819604_15 e = success check_638402819604_15.mode ↔
      e.scope check_638402819604_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_638402819604_15 e = .yes ∧ e.actionRecord check_638402819604_15.action = .yes) ∧
    (review check_638402819604_15 e = .unused ↔
      e.scope check_638402819604_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_638402819604_15 e, unused_iff check_638402819604_15 e⟩
example : tests check_638402819604_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十六条（节选）　建（构）筑物与出入口、通风亭等轨道交通设施结合建设的，应当与轨道交通建设工程时序相匹配；
分句条件义务
-/
def check_638402819604_16 : Branch := ⟨.d, "建（构）筑物与出入口、通风亭等轨道交通设施结合建设的", "", "与轨道交通建设工程时序相匹配", ""⟩
theorem rule_638402819604_16 (e) :
    evaluate check_638402819604_16 e = .opposed ↔ Violated check_638402819604_16 e :=
  conflict_iff _ _
example : tests check_638402819604_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第十七条　轨道交通建设使用地表、地上、地下空间的，相邻建（构）筑物、管线（廊）和土地的所有权人、使用权人应当提供必要的便利。
轨道交通建设下穿、上跨或者邻近江河湖泊、铁路、道路、管线（廊）、加油加气站、不可移动文物和历史建筑、学校等应当征求意见的，由轨道交通经营单位书面提出，相关产权人（管理人）应当在收到征求意见之日起十个工作日内书面向轨道交通经营单位反馈意见，协助完善实施方案。
轨道交通建设需要迁改管线（廊）和其他设施设备的，产权人（管理人）应当配合，迁改所需费用由轨道交通经营单位承担；管线（廊）产权人（管理人）要求提高现行设施设备标准或者增加相关管线（廊）容量、数量的，增加的费用由产权人（管理人）承担。
轨道交通经营单位应当对轨道交通沿线已有建（构）筑物进行必要的调查、记录和跟踪监测，并采取措施防止或者减少施工对沿线已有建（构）筑物以及其他设施的影响。
工作日数余量 · 「十个工作日内」
-/
def check_638402819604_17 := remaining .workday 10
theorem rule_638402819604_17 (used : Nat) :
    (∃ r : Int, check_638402819604_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_638402819604_17 .workday 9, check_638402819604_17 .workday 10, check_638402819604_17 .workday 11, check_638402819604_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第十八条（节选）　轨道交通建设工程应当符合有关法律、法规关于建设工程管理的规定。
规定要求核对
-/
def check_638402819604_18 : Rule := ⟨.provisions, "轨道交通建设工程", "符合", "有关法律、法规关于建设工程管理的规定", []⟩
theorem rule_638402819604_18 (e : Evidence) :
    review check_638402819604_18 e = .unmet ↔ gap check_638402819604_18 e :=
  gap_iff check_638402819604_18 e
example : tests check_638402819604_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第十九条　轨道交通建设影响道路交通安全的，轨道交通经营单位应当制定交通疏解方案，并征得公安机关交通管理部门的同意。需要采取限制通行、禁止通行等措施的，由公安机关交通管理部门提前五个工作日向社会公告。
轨道交通建设施工结束后，轨道交通经营单位应当会同城乡建设、交通运输、公安机关交通管理等部门制定道路恢复方案，及时恢复道路通行条件。
提前量 · 「提前五个工作日」
-/
def check_638402819604_19 := leadDifference 5
theorem rule_638402819604_19 (actual : Nat) : check_638402819604_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_638402819604_19 4, check_638402819604_19 5, check_638402819604_19 6) = (-1, 0, 1) := by decide

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第五十五条　因节假日、大型群众活动等原因造成客流量上升的，轨道交通经营单位应当及时增加运力。
发生轨道交通客流量激增等可能危及运营安全的情况时，轨道交通经营单位可以采取限流、封站、甩站等措施，确保运营安全。
采取限流、封站、甩站等措施无法保证运营安全时，轨道交通经营单位可以停止轨道交通部分区段、全线或者全线网运营，向市人民政府报告，并及时向社会公告。
组织运动会、演出等大型活动，需要提前或者延迟轨道交通运营的，主办单位应当提前十日与轨道交通经营单位协商，并配合轨道交通经营单位做好相关工作。
提前量 · 「提前十日」
-/
def check_638402819604_55 := leadDifference 10
theorem rule_638402819604_55 (actual : Nat) : check_638402819604_55 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_638402819604_55 9, check_638402819604_55 10, check_638402819604_55 11) = (-1, 0, 1) := by decide

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十条（节选）　市人民政府应当统筹协调轨道交通建设所产生的工程渣土等建筑垃圾的处理。
统筹协调职责核对
-/
def check_638402819604_20 : Rule := ⟨"市人民政府", .coordination, "统筹协调", "轨道交通建设所产生的工程渣土等建筑垃圾的处理"⟩
theorem rule_638402819604_20 (e : Evidence) :
    review check_638402819604_20 e = .met ↔ fulfilled check_638402819604_20 e :=
  met_iff check_638402819604_20 e
example : tests check_638402819604_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十一条（节选）　轨道交通建设工程完工后，应当按照国家有关规定和标准进行验收、试运行和初期运营。
阶段义务
-/
def check_638402819604_21 : Clause := .duty "轨道交通建设工程完工后" "" "按照国家有关规定和标准进行验收、试运行和初期运营"
theorem rule_638402819604_21 (f : Key → Fact) :
    evaluate check_638402819604_21 f = .opposed ↔ Opposed check_638402819604_21 f :=
  opposed_iff _ _
example : probes check_638402819604_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十二条（节选）　轨道交通建设工程可行性研究报告获得批复后，在轨道交通沿线相邻宗地立项新建、改建、扩建噪声和振动敏感建筑的，建设单位应当采取降低噪声、减少振动的措施，使其满足建筑性质的隔声、减振要求。
明示途径核对
-/
def check_638402819604_22 : Rule := ⟨"轨道交通建设工程可行性研究报告获得批复后，在轨道交通沿线相邻宗地立项新建、改建、扩建噪声和振动敏感建筑的，建设单位", .means, "采取", "降低噪声、减少振动的措施", "使其满足建筑性质的隔声、减振要求"⟩
theorem rule_638402819604_22 (e : Evidence) :
    review check_638402819604_22 e = .met ↔ fulfilled check_638402819604_22 e :=
  met_iff check_638402819604_22 e
example : tests check_638402819604_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十三条（节选）　鼓励对轨道交通场站及周边土地实施综合开发。
鼓励事项
-/
def check_638402819604_23 : Rule := ⟨.encourage, "", none, "对轨道交通场站及周边土地实施综合开发"⟩
theorem rule_638402819604_23 (e : Evidence) (c : Claim) :
    review check_638402819604_23 e c = .matchesText ↔ applies check_638402819604_23 e c :=
  matches_iff check_638402819604_23 e c
example : tests check_638402819604_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十四条（节选）　综合开发收益应当用于轨道交通建设和运营，并接受财政、国有资产监督管理、审计等部门监督。
并列行为核对
-/
def check_638402819604_24 : Rule := ⟨"综合开发收益", "用于轨道交通建设和运营", .none, "接受财政、国有资产监督管理、审计等部门监督"⟩
theorem rule_638402819604_24 (e : Evidence) :
    review check_638402819604_24 e = .met ↔ fulfilled check_638402819604_24 e :=
  met_iff check_638402819604_24 e
example : tests check_638402819604_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十七条（节选）　轨道交通建设、运营发生安全事故，轨道交通经营单位应当按照轨道交通突发事件应急处置方案迅速采取有效措施、组织抢救，并告知相关单位、公众和乘客，
并列行为核对
-/
def check_638402819604_57 : Rule := ⟨"轨道交通建设、运营发生安全事故，轨道交通经营单位", "按照轨道交通突发事件应急处置方案迅速采取有效措施、组织抢救", .none, "告知相关单位、公众和乘客"⟩
theorem rule_638402819604_57 (e : Evidence) :
    review check_638402819604_57 e = .met ↔ fulfilled check_638402819604_57 e :=
  met_iff check_638402819604_57 e
example : tests check_638402819604_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十五条（节选）　市规划和自然资源行政主管部门应当按照土地集约利用、高效开发的原则，
并列原则分项复核
-/
def check_638402819604_25 : Rule :=
  ⟨"市规划和自然资源行政主管部门应当", "按照", "土地集约利用", "高效开发", []⟩
theorem rule_638402819604_25 (e : Evidence) :
    review check_638402819604_25 e = .met ↔ confirmed check_638402819604_25 e :=
  met_iff check_638402819604_25 e
example : tests check_638402819604_25 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十六条（节选）　在规划确定的轨道交通及其配套设施用地范围内进行轨道交通综合开发，符合作价出资条件的，轨道交通经营单位可以按照作价出资方式取得土地使用权，
可选办理方式
-/
def check_638402819604_26 : Rule := ⟨"在规划确定的轨道交通及其配套设施用地范围内进行轨道交通综合开发，符合作价出资条件的，轨道交通经营单位", none, some "按照作价出资方式", .method, "取得", "土地使用权"⟩
theorem rule_638402819604_26 (e : Evidence) (c : Claim) :
    review check_638402819604_26 e c = .supported ↔ supported check_638402819604_26 e c :=
  supported_iff check_638402819604_26 e c
example : tests check_638402819604_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十七条（节选）　轨道交通场站及周边土地综合开发应当与轨道交通建设工程同步规划、同步设计；
配套多阶段核对
-/
def check_638402819604_27 : Rule := ⟨"轨道交通场站及周边土地综合开发", "轨道交通建设工程", .plan, [.design]⟩
theorem rule_638402819604_27 (e : Evidence) :
    review check_638402819604_27 e = .met ↔ coordinated check_638402819604_27 e :=
  coordinated_iff check_638402819604_27 e
example : tests check_638402819604_27 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十八条（节选）　除紧急情况外，应当在轨道交通非运营期间进行设置或者维护。
义务事项明示除外核对
-/
def check_638402819604_28 : Rule :=
  ⟨"", .duty, "在轨道交通非运营期间进行设置或者维护", "紧急情况"⟩
theorem rule_638402819604_28 (e : Evidence) :
    (review check_638402819604_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_638402819604_28.exception = .yes) ∧
    (review check_638402819604_28 e = ordinary check_638402819604_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_638402819604_28.exception = .no ∧ e.happened check_638402819604_28.action = .yes) :=
  ⟨exception_iff check_638402819604_28 e, main_iff check_638402819604_28 e⟩
example : tests check_638402819604_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第二十九条（节选）　秦淮河等漫滩地区经科学论证后，可以适当缩小特别保护区范围。
条件许可行为
-/
def check_638402819604_29 : Rule := ⟨.may, some "秦淮河等漫滩地区经科学论证后", none, "适当缩小特别保护区范围"⟩
theorem rule_638402819604_29 (x : Request) :
    basis check_638402819604_29 x = .allowed ↔ established check_638402819604_29 x :=
  basis_iff check_638402819604_29 x
example : tests check_638402819604_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十条（节选）　城乡建设、规划和自然资源、城市管理、水务等有关行政主管部门对控制保护区内的下列活动依法实施行政许可前，应当书面征求轨道交通经营单位的意见，轨道交通经营单位应当在有关行政主管部门规定的期限内给予书面答复：（一）新建、改建、扩建或者拆除建（构）筑物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_638402819604_30 : Rule :=
  ⟨"城乡建设、规划和自然资源、城市管理、水务等有关行政主管部门对控制保护区内的下列活动依法实施行政许可前，应当书面征求轨道交通经营单位的意见，轨道交通经营单位应当在有关行政主管部门规定的期限内给予书面答复", .duty, ["新建、改建、扩建或者拆除建（构）筑物"]⟩
theorem rule_638402819604_30 (e : Evidence) :
    review check_638402819604_30 1 e = positive check_638402819604_30.mode ↔
    e.scope check_638402819604_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_638402819604_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_638402819604_30 1 e
set_option maxRecDepth 4096 in
example : tests check_638402819604_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_638402819604_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十一条（节选）　评估认为影响轨道交通设施、运营安全的，作业单位应当立即采取措施消除影响。
条件义务
-/
def check_638402819604_31 : Clause := .duty "评估认为影响轨道交通设施、运营安全的" "作业单位" "立即采取措施消除影响"
theorem rule_638402819604_31 (f : Key → Fact) :
    evaluate check_638402819604_31 f = .opposed ↔ Opposed check_638402819604_31 f :=
  opposed_iff _ _
example : probes check_638402819604_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十三条（节选）　作业单位拒不停止作业、不采取相应措施的，轨道交通经营单位应当报告有关部门依法处理。
条件义务
-/
def check_638402819604_33 : Clause := .duty "作业单位拒不停止作业、不采取相应措施的" "轨道交通经营单位" "报告有关部门依法处理"
theorem rule_638402819604_33 (f : Key → Fact) :
    evaluate check_638402819604_33 f = .opposed ↔ Opposed check_638402819604_33 f :=
  opposed_iff _ _
example : probes check_638402819604_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十四条（节选）　涉及道路交通安全的，区人民政府、江北新区管理机构应当事先征求公安机关交通管理部门的意见。
条件义务
-/
def check_638402819604_54 : Clause := .duty "涉及道路交通安全的" "区人民政府、江北新区管理机构" "事先征求公安机关交通管理部门的意见"
theorem rule_638402819604_54 (f : Key → Fact) :
    evaluate check_638402819604_54 f = .opposed ↔ Opposed check_638402819604_54 f :=
  opposed_iff _ _
example : probes check_638402819604_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十二条（节选）　特别保护区内，除必需的市政、交通、绿化园林、环卫、人防、水利和与轨道交通设施结合建设的工程，以及经规划批准的或者对现有建（构）筑物进行改建、扩建并依法办理许可手续的建设工程外，不得进行其他建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_638402819604_32 : Rule :=
  ⟨"特别保护区内，除必需的市政、交通、绿化园林、环卫、人防、水利和与轨道交通设施结合建设的工程，以及经规划批准的或者对现有建（构）筑物进行改建、扩建并依法办理许可手续的建设工程外，", "本分句依上下文确定的适用主体", "", "进行其他建设活动", .ban⟩
theorem rule_638402819604_32 (e : Evidence) :
    review check_638402819604_32 e = outcome check_638402819604_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_638402819604_32.context = .yes ∧ e.party check_638402819604_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638402819604_32.action = .yes ∧ qualification check_638402819604_32 e = .yes :=
  review_iff check_638402819604_32 e
example : tests check_638402819604_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十四条（节选）　有关行政主管部门在审批控制保护区和特别保护区内的建设工程项目时，应当统筹考虑轨道交通设施保护，
统筹职责核对
-/
def check_638402819604_34 : Rule := ⟨"有关行政主管部门在审批控制保护区和特别保护区内的建设工程项目时，", .coordination, "统筹", "考虑轨道交通设施保护"⟩
theorem rule_638402819604_34 (e : Evidence) :
    review check_638402819604_34 e = .met ↔ fulfilled check_638402819604_34 e :=
  met_iff check_638402819604_34 e
example : tests check_638402819604_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第三十五条　轨道交通经营单位应当履行下列职责：
（一）建立健全运营管理制度，规范提供服务；
（二）建立公共卫生管理制度，健全卫生档案，落实卫生管理措施，保持车站和车厢整洁、卫生；
（三）按照规定落实污染防治措施，减轻车辆运行时的噪声污染，并符合国家标准；
（四）维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为；
（五）使用安全监控设施的，依法保护乘客个人信息；
（六）制定运营应急预案和处置方案，及时处置、如实报告运营事故；
（七）建立投诉举报制度，及时对投诉举报作出处理；
（八）法律、法规、规章和市人民政府规定的其他职责。
分项义务 · 「轨道交通经营单位应当履行下列职责：」
-/
def check_638402819604_35 := review .obligation 8
theorem rule_638402819604_35 (xs : List Item) :
    check_638402819604_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_638402819604_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_638402819604_35 (List.replicate 8 .yes) = .clear := by decide
example : check_638402819604_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_638402819604_35 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十六条（节选）　市交通运输行政主管部门应当制定轨道交通服务规范，
制定文件
-/
def check_638402819604_36 : Rule := ⟨.formulate, "市交通运输行政主管部门", "轨道交通服务规范"⟩
theorem rule_638402819604_36 (e : Evidence) :
    review check_638402819604_36 e = .missing ↔ gap check_638402819604_36 e :=
  gap_iff check_638402819604_36 e
example : tests check_638402819604_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十八条（节选）　轨道交通经营单位应当制定轨道交通建设、运营突发事件应急处置方案，
制定文件
-/
def check_638402819604_48 : Rule := ⟨.formulate, "轨道交通经营单位", "轨道交通建设、运营突发事件应急处置方案"⟩
theorem rule_638402819604_48 (e : Evidence) :
    review check_638402819604_48 e = .missing ↔ gap check_638402819604_48 e :=
  gap_iff check_638402819604_48 e
example : tests check_638402819604_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十七条（节选）　区人民政府和江北新区管理机构、轨道交通经营单位应当做好各自责任区域的市容和环境卫生管理工作。轨道交通经营单位应当保持车站主体建筑物内的安全和畅通，并根据国家有关标准，设置和管理安全、消防、疏散等各类指引导向标志，保持垂直电梯、自动扶梯、空调等设施正常运转。
两项义务分句核对
-/
def check_638402819604_37 : Rule :=
  ⟨⟨"区人民政府和江北新区管理机构、轨道交通经营单位", .must, "做好各自责任区域的市容和环境卫生管理工作"⟩, ⟨"轨道交通经营单位", .must, "保持车站主体建筑物内的安全和畅通，并根据国家有关标准，设置和管理安全、消防、疏散等各类指引导向标志，保持垂直电梯、自动扶梯、空调等设施正常运转"⟩⟩
theorem rule_638402819604_37 (e : Evidence) :
    review check_638402819604_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_638402819604_37.first = .yes ∧ e.happened true check_638402819604_37.first = desired .must) ∧
      (e.applies false check_638402819604_37.second = .yes ∧ e.happened false check_638402819604_37.second = desired .must) :=
  both_iff check_638402819604_37 e
example : tests check_638402819604_37 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十八条（节选）　轨道交通车站周边、车站出入口以及车站内应当按照规定设置轨道交通导向标志、公交换乘信息、安全标志等运营服务标志，
行动与明示依据核对
-/
def check_638402819604_38 : Rule := ⟨"轨道交通车站周边、车站出入口以及车站内", .reference, "按照规定", "设置轨道交通导向标志、公交换乘信息、安全标志等运营服务标志"⟩
theorem rule_638402819604_38 (e : Evidence) :
    review check_638402819604_38 e = .met ↔ fulfilled check_638402819604_38 e :=
  met_iff check_638402819604_38 e
example : tests check_638402819604_38 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第三十九条（节选）　轨道交通经营单位应当按照国家、省、市有关规定
明示依据与义务适用事项
-/
def check_638402819604_39 : Rule :=
  ⟨"轨道交通经营单位", "国家、省、市有关规定", "应当按照", .direct⟩
theorem rule_638402819604_39 (e : Evidence) :
    documented check_638402819604_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_638402819604_39.matter = .yes ∧
      e.identified check_638402819604_39.basis = .yes ∧ e.fits check_638402819604_39.matter check_638402819604_39.basis = .yes ∧
      condition check_638402819604_39.mode e = true ∧ e.performed check_638402819604_39.basis check_638402819604_39.action = .yes :=
  documented_iff check_638402819604_39 e
example : tests check_638402819604_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十条（节选）　市交通运输行政主管部门应当广泛征求社会各方面的意见，制定轨道交通乘客守则，并向社会公布。
并列公开核对
-/
def check_638402819604_40 : Rule := ⟨"市交通运输行政主管部门", "广泛征求社会各方面的意见，制定轨道交通乘客守则", .audience "向社会", "公布"⟩
theorem rule_638402819604_40 (e : Evidence) :
    review check_638402819604_40 e = .met ↔ fulfilled check_638402819604_40 e :=
  met_iff check_638402819604_40 e
example : tests check_638402819604_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十二条（节选）　市市场监督管理行政主管部门负责对价格活动的监督检查和价格违法行为的查处。
直接负责事项
-/
def check_638402819604_42 : Rule := ⟨.direct, "市市场监督管理行政主管部门", "对价格活动的监督检查和价格违法行为的查处"⟩
theorem rule_638402819604_42 (x : Record) :
    assess check_638402819604_42 x = .missing ↔
      x.inScope check_638402819604_42.office check_638402819604_42.matter = .yes ∧
      allocation check_638402819604_42 x = .yes ∧ x.performed check_638402819604_42.office check_638402819604_42.matter = .no :=
  missing_iff _ _
example : tests check_638402819604_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十四条（节选）　在车站以及其他轨道交通设施内，禁止下列影响轨道交通公共场所和设施容貌、环境卫生的行为：（一）擅自派发印刷品或者从事销售活动；（二）随意涂写、刻画、张贴或者悬挂物品；
按引导语核对前两项禁止事项
-/
def check_638402819604_44 : Rule :=
  ⟨"在车站以及其他轨道交通设施内，禁止下列影响轨道交通公共场所和设施容貌、环境卫生的行为", .ban, "擅自派发印刷品或者从事销售活动", "随意涂写、刻画、张贴或者悬挂物品"⟩
theorem rule_638402819604_44 (e : Evidence) (i : Position) :
    review check_638402819604_44 e i = .prohibited ↔
    e.applies check_638402819604_44 i (words check_638402819604_44 i) = .yes ∧
    e.fact check_638402819604_44 i (words check_638402819604_44 i) = .yes :=
  positive_iff check_638402819604_44 e i
example : tests check_638402819604_44 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第四十五条　乘客对违反运营服务承诺行为投诉、举报的，轨道交通经营单位应当自受理之日起五日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门投诉。市交通运输行政主管部门应当自受理乘客投诉之日起十日内作出答复。
日数余量 · 「自受理之日起五日内」
-/
def check_638402819604_45 := remaining .day 5
theorem rule_638402819604_45 (used : Nat) :
    (∃ r : Int, check_638402819604_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_638402819604_45 .day 4, check_638402819604_45 .day 5, check_638402819604_45 .day 6, check_638402819604_45 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十六条（节选）　市、区人民政府和江北新区管理机构以及有关部门应当将轨道交通建设安全和运营安全纳入重点指导、监督和检查范围，
纳入或列入事项
-/
def check_638402819604_46 : Rule := ⟨.includeIn "重点指导、监督和检查范围", "市、区人民政府和江北新区管理机构以及有关部门", "轨道交通建设安全和运营安全"⟩
theorem rule_638402819604_46 (e : Evidence) :
    review check_638402819604_46 e = .missing ↔ gap check_638402819604_46 e :=
  gap_iff check_638402819604_46 e
example : tests check_638402819604_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十七条（节选）　市人民政府应当将轨道交通纳入城市防灾减灾规划，
纳入或列入事项
-/
def check_638402819604_47 : Rule := ⟨.includeIn "城市防灾减灾规划", "市人民政府", "轨道交通"⟩
theorem rule_638402819604_47 (e : Evidence) :
    review check_638402819604_47 e = .missing ↔ gap check_638402819604_47 e :=
  gap_iff check_638402819604_47 e
example : tests check_638402819604_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第四十九条（节选）　对监督检查中发现的问题，市交通运输行政主管部门应当提出整改意见，轨道交通经营单位应当按照要求予以落实。
分项核对（整改分工）
-/
-- 监督检查发现问题后，分别核对市交通运输主管部门提出整改意见和经营单位按要求落实的职责。
def appliesTo_638402819604_49 (issue advice implementation : Bool) : Bool :=
  issue && (!advice || !implementation)
theorem rule_638402819604_49 (issue advice implementation : Bool) :
    appliesTo_638402819604_49 issue advice implementation = true ↔ issue = true ∧ (advice = false ∨ implementation = false) := by
  simp [appliesTo_638402819604_49]
example : appliesTo_638402819604_49 true true false = true := by decide
example : appliesTo_638402819604_49 true false true = true := by decide
example : appliesTo_638402819604_49 true false false = true := by decide
example : appliesTo_638402819604_49 true true true = false := by decide
example : appliesTo_638402819604_49 false true true = false := by decide
example : appliesTo_638402819604_49 false true false = false := by decide
example : appliesTo_638402819604_49 false false true = false := by decide
example : appliesTo_638402819604_49 false false false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十条（节选）　自行车（妥善包装且符合携带行李规定的折叠自行车除外）
分项核对（自行车例外）
-/
-- 仅译自行车分支的例外，须为折叠自行车、妥善包装并符合携带行李规定。其他要求另核。
def appliesTo_638402819604_50 (folding packed baggageRules : Bool) : Bool :=
  folding && (packed && baggageRules)
theorem rule_638402819604_50 (folding packed baggageRules : Bool) :
    appliesTo_638402819604_50 folding packed baggageRules = true ↔ folding = true ∧ (packed = true ∧ baggageRules = true) := by
  simp [appliesTo_638402819604_50]
example : appliesTo_638402819604_50 true true true = true := by decide
example : appliesTo_638402819604_50 true true false = false := by decide
example : appliesTo_638402819604_50 true false true = false := by decide
example : appliesTo_638402819604_50 true false false = false := by decide
example : appliesTo_638402819604_50 false true true = false := by decide
example : appliesTo_638402819604_50 false true false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十一条（节选）　公安机关应当对轨道交通安全检查工作进行指导、检查和监督，
分项核对（公安机关职责）
-/
-- 仅核对指导、检查和监督三项行政职责，不涉及具体实施方式。
def appliesTo_638402819604_51 (guidance inspection oversight : Bool) : Bool :=
  guidance && (inspection && oversight)
theorem rule_638402819604_51 (guidance inspection oversight : Bool) :
    appliesTo_638402819604_51 guidance inspection oversight = true ↔ guidance = true ∧ (inspection = true ∧ oversight = true) := by
  simp [appliesTo_638402819604_51]
example : appliesTo_638402819604_51 true true true = true := by decide
example : appliesTo_638402819604_51 true true false = false := by decide
example : appliesTo_638402819604_51 true false true = false := by decide
example : appliesTo_638402819604_51 true false false = false := by decide
example : appliesTo_638402819604_51 false true true = false := by decide
example : appliesTo_638402819604_51 false true false = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第五十二条　禁止下列危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏、移动、遮盖安全和保护标志标识、消防警示标志标识和疏散导向标志标识以及安全监测防护设施设备；
（五）其他危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施设备安全的行为：」
-/
def check_638402819604_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_638402819604_52 (x1 x2 x3 x4 x5 : Bool) :
    check_638402819604_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_638402819604_52, and_assoc]
example : (check_638402819604_52 false false false false false, check_638402819604_52 false false false false true, check_638402819604_52 true false false false false) =
    (false, true, true) := by decide

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第五十三条　禁止下列危害或者可能危害轨道交通运营安全的行为：
（一）拦截列车；
（二）阻碍站台门、车门关闭，强行上下车；
（三）擅自进入隧道、轨道或者其他有禁止进入标志标识的区域；
（四）攀爬或者翻越围栏、护栏、护网、闸机、站台门、机车等；
（五）擅自操作有警示标志的按钮、开关、盖板、解锁手柄等装置，在非紧急状态下动用紧急或者安全装置；
（六）在出入口、通风亭、风井、冷却塔外侧五十米内以及高架线路桥下空间范围存放有毒、有害、易燃、易爆等物品；
（七）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（八）在轨道上放置、丢弃障碍物，向列车、工程车、轨道、通风亭、风井、接触网等设施设备投掷物品；
（九）吊机等施工机械作业半径侵入轨道交通限界；
（十）其他危害或者可能危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害或者可能危害轨道交通运营安全的行为：」
-/
def check_638402819604_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_638402819604_53 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_638402819604_53 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_638402819604_53, and_assoc]
example : (check_638402819604_53 false false false false false false false false false false, check_638402819604_53 false false false false false false false false false true, check_638402819604_53 true false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十八条（节选）　轨道交通建设、运营发生生产安全事故，有关部门接到报告后应当立即派员赶赴现场，
立即办理
-/
def check_638402819604_58 : Rule := ⟨.time, "轨道交通建设、运营发生生产安全事故，有关部门接到报告后", "立即", "派员赶赴现场"⟩
theorem rule_638402819604_58 (e : Evidence) :
    review check_638402819604_58 e = .complete ↔ fulfilled check_638402819604_58 e :=
  complete_iff check_638402819604_58 e
example : tests check_638402819604_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第五十九条（节选）　有关部门应当予以协助配合。
适用语境与履行义务
-/
def check_638402819604_59 : Rule :=
  ⟨"有关部门", "有关部门", "", "予以协助配合", .duty⟩
theorem rule_638402819604_59 (e : Evidence) :
    review check_638402819604_59 e = outcome check_638402819604_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_638402819604_59.context = .yes ∧ e.party check_638402819604_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638402819604_59.action = .yes ∧ qualification check_638402819604_59 e = .yes :=
  review_iff check_638402819604_59 e
example : tests check_638402819604_59 =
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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_638402819604_60 : Rule := ⟨"638402819604_60", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_638402819604_60 (x : Evidence) :
    review check_638402819604_60 x = .follow ↔ supported check_638402819604_60 x :=
  supported_iff check_638402819604_60 x
example : tests check_638402819604_60 =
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

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第六十一条　作业单位违反本条例第三十一条第一项规定，有下列行为之一的，由市交通运输行政主管部门责令改正，暂时停止作业，可以处五万元以下罚款；拒不改正的，责令停止作业，并处五万元以上二十万元以下罚款；造成轨道交通设施损坏或者影响运营安全的，并处二十万元以上一百万元以下罚款：
（一）未征得轨道交通经营单位同意进行作业；
（二）未制定、落实安全防护方案；
（三）未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_638402819604_61 := inBand 5000000 20000000
theorem rule_638402819604_61 (fen : Nat) :
    check_638402819604_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_638402819604_61 4999999, check_638402819604_61 5000000, check_638402819604_61 20000000, check_638402819604_61 20000001) =
    (false, true, true, false) := by decide

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第六十四条　违反本条例第四十四条第一项至第七项规定的，由轨道交通经营单位责令改正，可以处警告或者二十元以上五十元以下罚款；情节严重的，可以处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_638402819604_64 := inBand 2000 5000
theorem rule_638402819604_64 (fen : Nat) :
    check_638402819604_64 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_638402819604_64 1999, check_638402819604_64 2000, check_638402819604_64 5000, check_638402819604_64 5001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文
第六十二条　轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输行政主管部门责令改正，予以警告，可以并处一万元以上五万元以下罚款，对相关责任人给予处分：
（一）违反第三十九条规定，未配置相关器材和设备，并保持其完好有效的；
（二）违反第四十条第一项规定，未做好轨道交通设施的检查维护工作，影响其正常运行和使用的；
轨道交通经营单位违反本条例第四十五条规定，未依法处理乘客投诉、举报的，由市交通运输行政主管部门责令限期改正，逾期不改正的，处以一万元以下罚款。
任一情形 · 「轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输行政主管部门责令改正，予以警告，可以并处一万元以上五万元以下罚款，对相关责任人给予处分：」
-/
def check_638402819604_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_638402819604_62 (x1 x2 : Bool) :
    check_638402819604_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_638402819604_62]
example : (check_638402819604_62 false false, check_638402819604_62 false true, check_638402819604_62 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十五条（节选）　违反本条例第五十二条、第五十三条规定的，轨道交通经营单位有权对行为人进行劝阻和制止，并报有关部门依法处理。
完整前件与行权分支
-/
def check_638402819604_65 : Rule :=
  ⟨"违反本条例第五十二条、第五十三条规定的", "轨道交通经营单位有权对行为人进行劝阻和制止，并报有关部门依法处理", .right⟩
theorem rule_638402819604_65 (e : Evidence) :
    applyRule check_638402819604_65 e = result check_638402819604_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_638402819604_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_638402819604_65.response = .yes :=
  triggered_iff check_638402819604_65 e
example : tests check_638402819604_65 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十六条（节选）　违反本条例规定，拒绝、妨碍轨道交通设施保护机构、轨道交通经营单位的工作人员依法执行职务，构成违反治安管理行为的，依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_638402819604_66 : Rule :=
  ⟨"违反本条例规定，拒绝、妨碍轨道交通设施保护机构、轨道交通经营单位的工作人员依法执行职务，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_638402819604_66 (e : Evidence) :
    inspectCase check_638402819604_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_638402819604_66.situation = .yes ∧ e.responseScope check_638402819604_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_638402819604_66.branch e = .yes ∧
    e.record check_638402819604_66.branch check_638402819604_66.response = .yes :=
  documented_iff check_638402819604_66 e
example : tests check_638402819604_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十七条（节选）　有关行政主管部门、轨道交通设施保护机构和轨道交通经营单位的工作人员不履行本条例规定的职责，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_638402819604_67 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关行政主管部门、轨道交通设施保护机构和轨道交通经营单位的工作人员不履行本条例规定的职责，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_638402819604_67 (e : Evidence) :
    review check_638402819604_67 e = .matched ↔ supported check_638402819604_67 e :=
  matched_iff check_638402819604_67 e
example : tests check_638402819604_67 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十八条（节选）　本条例所称轨道交通设施，包括轨道、路基、桥梁、隧道、车站（含出入口、通风亭、垂直电梯和冷却塔）
条款中的公民权益与法定事项
-/
-- 仅译设施定义中的五类明列对象，其他类别另核。第一项取「轨道交通设施」这类主体或条件，第二项取「轨道」这类对应事项。
def listedPair_638402819604_68 (scope item : String) : Bool :=
  (["轨道交通设施"] : List String).contains scope && (["轨道", "路基", "桥梁", "隧道", "车站"] : List String).contains item
theorem rule_638402819604_68 (s i : String) :
    listedPair_638402819604_68 s i = true ↔ s ∈ (["轨道交通设施"] : List String) ∧ i ∈ (["轨道", "路基", "桥梁", "隧道", "车站"] : List String) := by
  simp only [listedPair_638402819604_68, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_638402819604_68 "轨道交通设施" "轨道" = true := by decide
example : listedPair_638402819604_68 "轨道交通设施" "车站" = true := by decide
example : listedPair_638402819604_68 "轨道交通设施" "未列事项" = false := by decide
example : listedPair_638402819604_68 "未列对象" "车站" = false := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南京市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b8e44911989
原文节选
第六十九条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_638402819604_69 := reached 20250701
theorem rule_638402819604_69 (d : Nat) (h : check_638402819604_69 d) (later : Nat) (le : d ≤ later) :
    check_638402819604_69 later := reached_later h le
example : ¬ check_638402819604_69 20250630 ∧ check_638402819604_69 20250701 := by
  unfold check_638402819604_69 reached
  decide

end LocalLaw.Supplement
