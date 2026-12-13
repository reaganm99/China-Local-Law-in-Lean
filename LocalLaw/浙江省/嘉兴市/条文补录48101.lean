import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.Directions
import LocalLaw.DutyEvidence
import LocalLaw.Guidance
import LocalLaw.ItemReviews
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.ListedMethods
import LocalLaw.Measures
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.PairedNorms
import LocalLaw.PolicyScope
import LocalLaw.Procedure
import LocalLaw.Qualifiers
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第一条（节选）　为了规范和促进居家养老服务，满足老年人居家养老服务需求，提高老年人生活质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4334ab4910c_1 : Rule :=
  ⟨"规范和促进居家养老服务", "满足老年人居家养老服务需求", ["提高老年人生活质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f4334ab4910c_1 (e : Evidence) :
    review check_f4334ab4910c_1 e = .allSupported ↔ aligned check_f4334ab4910c_1 e :=
  allSupported_iff check_f4334ab4910c_1 e
example : tests check_f4334ab4910c_1 =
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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第二条　本市行政区域内的居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，由基本公共服务、市场化服务和公益互助服务等共同组成，为居家老年人提供的养老服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理，适用本条例。」
-/
def domain_f4334ab4910c_2 : Domain := ⟨"浙江省", "嘉兴市", "的居家养老服务及其监督管理", false⟩
def check_f4334ab4910c_2 := route domain_f4334ab4910c_2
theorem rule_f4334ab4910c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4334ab4910c_2 p c fact other = .included ↔ territory domain_f4334ab4910c_2 p c ∧
    fact domain_f4334ab4910c_2.subject = .yes ∧ (domain_f4334ab4910c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4334ab4910c_2 p c fact other
example : check_f4334ab4910c_2 "浙江省" "嘉兴市" (fun _ => .yes) .no = .included := by decide
example : check_f4334ab4910c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4334ab4910c_2 "浙江省" "嘉兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三条（节选）　老年人的子女以及其他依法负有赡养、扶养义务的人，应当依照《中华人民共和国民法典》《中华人民共和国老年人权益保障法》等法律、法规的规定，履行对老年人经济上供养、生活上照料和精神上慰藉的义务，
依明示要求办理
-/
def check_f4334ab4910c_3 : Rule := ⟨"老年人的子女以及其他依法负有赡养、扶养义务的人，", .instruction, "依照《中华人民共和国民法典》《中华人民共和国老年人权益保障法》等法律、法规的规定", "履行对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_f4334ab4910c_3 (e : Evidence) :
    review check_f4334ab4910c_3 e = .missing ↔ gap check_f4334ab4910c_3 e :=
  gap_iff check_f4334ab4910c_3 e
example : tests check_f4334ab4910c_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十条（节选）　镇人民政府、街道办事处应当按照养老服务设施布局专项规划要求，合理设置镇（街道）居家养老服务中心与村（社区）居家养老服务照料中心。
依明示要求办理
-/
def check_f4334ab4910c_10 : Rule := ⟨"镇人民政府、街道办事处", .instruction, "按照养老服务设施布局专项规划要求", "合理设置镇（街道）居家养老服务中心与村（社区）居家养老服务照料中心"⟩
theorem rule_f4334ab4910c_10 (e : Evidence) :
    review check_f4334ab4910c_10 e = .missing ↔ gap check_f4334ab4910c_10 e :=
  gap_iff check_f4334ab4910c_10 e
example : tests check_f4334ab4910c_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第四条　市、县（市、区）人民政府在居家养老服务工作中履行下列职责：
（一）将居家养老服务工作纳入本级国民经济和社会发展规划纲要；
（二）建立健全与经济社会发展水平、人口老龄化程度相适应的财政保障机制；
（三）完善与居家养老服务相关的社会保障制度，推进医养康养融合发展；
（四）支持建立专业化的居家养老服务队伍；
（五）引导、支持社会力量参与居家养老服务，促进居家养老服务产业发展；
（六）其他居家养老服务相关工作。
分项义务 · 「市、县（市、区）人民政府在居家养老服务工作中履行下列职责：」
-/
def check_f4334ab4910c_4 := review .obligation 6
theorem rule_f4334ab4910c_4 (xs : List Item) :
    check_f4334ab4910c_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f4334ab4910c_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f4334ab4910c_4 (List.replicate 6 .yes) = .clear := by decide
example : check_f4334ab4910c_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4334ab4910c_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第六条　镇人民政府、街道办事处应当履行下列职责：
（一）协调、落实辖区内居家养老服务工作；
（二）配置、管理居家养老服务设施；
（三）指导村（居）民委员会开展居家养老服务工作；
（四）协助有关部门做好居家养老服务监督管理等工作；
（五）其他居家养老服务工作。
分项义务 · 「镇人民政府、街道办事处应当履行下列职责：」
-/
def check_f4334ab4910c_6 := review .obligation 5
theorem rule_f4334ab4910c_6 (xs : List Item) :
    check_f4334ab4910c_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f4334ab4910c_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f4334ab4910c_6 (List.replicate 5 .yes) = .clear := by decide
example : check_f4334ab4910c_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_f4334ab4910c_6 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第五条（节选）　民政部门主管居家养老服务工作，负责居家养老服务工作的指导、监督和管理。
指定主体实际经办的核对
-/
def check_f4334ab4910c_5 : Rule :=
  ⟨"民政部门", "民政部门", "主管居家养老服务工作，负责居家养老服务工作的指导、监督和管理", .routine⟩
theorem rule_f4334ab4910c_5 (e : Evidence) :
    completed check_f4334ab4910c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f4334ab4910c_5.scope = .yes ∧
    e.identity check_f4334ab4910c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f4334ab4910c_5.office check_f4334ab4910c_5.task = .yes ∧
    e.recorded check_f4334ab4910c_5.office check_f4334ab4910c_5.task = .yes ∧ routeCheck check_f4334ab4910c_5.route e = .yes :=
  completed_iff check_f4334ab4910c_5 e
example : tests check_f4334ab4910c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第七条（节选）　村（居）民委员会做好下列工作：（一）协助登记居家老年人基本信息，调查居家老年人的服务需求；（二）宣传居家养老服务政策，提供居家养老服务信息；（三）定期探访独居、空巢、留守、失能、重残、计划生育特殊家庭等居家老年人；（四）组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动；（五）教育、引导村（居）民依法履行赡养和扶养义务；（六）其他居家养老服务工作。
按项核对列明工作
-/
def check_f4334ab4910c_7 : Rule :=
  ⟨"村（居）民委员会做好下列工作：", .task, ["协助登记居家老年人基本信息，调查居家老年人的服务需求", "宣传居家养老服务政策，提供居家养老服务信息", "定期探访独居、空巢、留守、失能、重残、计划生育特殊家庭等居家老年人", "组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动", "教育、引导村（居）民依法履行赡养和扶养义务", "其他居家养老服务工作"]⟩
theorem rule_f4334ab4910c_7 (i : Nat) (e : Evidence) :
    review check_f4334ab4910c_7 i e = positive check_f4334ab4910c_7.mode ↔
    e.scope check_f4334ab4910c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4334ab4910c_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f4334ab4910c_7 i e
example : tests check_f4334ab4910c_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第八条（节选）　鼓励各类组织和个人通过捐赠、资助、志愿服务等方式支持居家养老服务工作。
列明手段与对应事项核对
-/
def check_f4334ab4910c_8 : Rule :=
  ⟨"鼓励各类组织和个人通过", ["捐赠", "资助", "志愿服务"], "方式", "支持居家养老服务工作"⟩
theorem rule_f4334ab4910c_8 (e : Evidence) :
    review check_f4334ab4910c_8 e = .listed ↔ matched check_f4334ab4910c_8 e :=
  listed_iff check_f4334ab4910c_8 e
example : tests check_f4334ab4910c_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第九条（节选）　市、县（市）民政部门应当编制养老服务设施布局专项规划，
编制文件
-/
def check_f4334ab4910c_9 : Rule := ⟨.compile, "市、县（市）民政部门", "养老服务设施布局专项规划"⟩
theorem rule_f4334ab4910c_9 (e : Evidence) :
    review check_f4334ab4910c_9 e = .missing ↔ gap check_f4334ab4910c_9 e :=
  gap_iff check_f4334ab4910c_9 e
example : tests check_f4334ab4910c_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第十二条　住宅小区配套建设的居家养老服务用房经验收合格后，建设单位应当按照土地使用权出让合同等约定移交给镇人民政府、街道办事处。镇人民政府、街道办事处应当在接收后十五个工作日内，将移交信息报送县（市、区）民政部门。
配套建设的居家养老服务用房不得擅自改变用途或者拆除。因城乡建设需要，经依法批准改变用途或者拆除的，应当按照原有的规模和标准就近补建、购置或者置换。
工作日数余量 · 「十五个工作日内」
-/
def check_f4334ab4910c_12 := remaining .workday 15
theorem rule_f4334ab4910c_12 (used : Nat) :
    (∃ r : Int, check_f4334ab4910c_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f4334ab4910c_12 .workday 14, check_f4334ab4910c_12 .workday 15, check_f4334ab4910c_12 .workday 16, check_f4334ab4910c_12 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十三条（节选）　鼓励社会公共服务设施、城乡社区配套设施调整用途时，优先用于居家养老服务。
政策表述与事项
-/
def check_f4334ab4910c_13 : Rule := ⟨"", [.encourage], .none, "社会公共服务设施、城乡社区配套设施调整用途时，优先用于居家养老服务"⟩
theorem rule_f4334ab4910c_13 (e : Evidence) (cs : List Claim) :
    review check_f4334ab4910c_13 e cs = .matchesText ↔ applies check_f4334ab4910c_13 e cs :=
  matches_iff check_f4334ab4910c_13 e cs
example : tests check_f4334ab4910c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十一条（节选）　鼓励基层医疗卫生机构依托城市医联体、县域医共体开设联合病房，为老年患者提供稳定期康复等服务。
政策表述与事项
-/
def check_f4334ab4910c_21 : Rule := ⟨"", [.encourage], .none, "基层医疗卫生机构依托城市医联体、县域医共体开设联合病房，为老年患者提供稳定期康复等服务"⟩
theorem rule_f4334ab4910c_21 (e : Evidence) (cs : List Claim) :
    review check_f4334ab4910c_21 e cs = .matchesText ↔ applies check_f4334ab4910c_21 e cs :=
  matches_iff check_f4334ab4910c_21 e cs
example : tests check_f4334ab4910c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十四条（节选）　二层以上的居家养老服务用房应当设置电梯或者无障碍坡道。
主语或事项与履行记录
-/
def check_f4334ab4910c_14 : Rule :=
  ⟨"二层以上的居家养老服务用房", .subject, "应当设置电梯或者无障碍坡道"⟩
theorem rule_f4334ab4910c_14 (e : Evidence) :
    review check_f4334ab4910c_14 e = .supports ↔ e.scope check_f4334ab4910c_14.lead = .yes ∧
      e.subject check_f4334ab4910c_14.lead = .yes ∧ frameMatches check_f4334ab4910c_14 e = .yes ∧ e.excepted = .no ∧
      found check_f4334ab4910c_14 e true = true ∧ found check_f4334ab4910c_14 e false = false :=
  support_iff check_f4334ab4910c_14 e
example : tests check_f4334ab4910c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十五条（节选）　支持符合改造条件的既有住宅和居家养老服务用房加装电梯。
支持事项
-/
def check_f4334ab4910c_15 : Rule := ⟨.support, "", none, "符合改造条件的既有住宅和居家养老服务用房加装电梯"⟩
theorem rule_f4334ab4910c_15 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_15 e c = .matchesText ↔ applies check_f4334ab4910c_15 e c :=
  matches_iff check_f4334ab4910c_15 e c
example : tests check_f4334ab4910c_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十九条（节选）　支持专业组织、机构为有需求的失能、失智居家老年人提供家庭养老床位服务。
支持事项
-/
def check_f4334ab4910c_19 : Rule := ⟨.support, "", none, "专业组织、机构为有需求的失能、失智居家老年人提供家庭养老床位服务"⟩
theorem rule_f4334ab4910c_19 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_19 e c = .matchesText ↔ applies check_f4334ab4910c_19 e c :=
  matches_iff check_f4334ab4910c_19 e c
example : tests check_f4334ab4910c_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十条（节选）　支持餐饮企业、物业服务企业、网络订餐平台等社会力量为老年人提供助餐服务。
支持事项
-/
def check_f4334ab4910c_20 : Rule := ⟨.support, "", none, "餐饮企业、物业服务企业、网络订餐平台等社会力量为老年人提供助餐服务"⟩
theorem rule_f4334ab4910c_20 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_20 e c = .matchesText ↔ applies check_f4334ab4910c_20 e c :=
  matches_iff check_f4334ab4910c_20 e c
example : tests check_f4334ab4910c_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十六条（节选）　居家养老服务主要包括下列内容：（一）日间照料、短期托养、助餐、助浴、助洁、助行、代缴代购等日常生活服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4334ab4910c_16 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .includeItem, ["日间照料、短期托养、助餐、助浴、助洁、助行、代缴代购等日常生活服务"]⟩
theorem rule_f4334ab4910c_16 (e : Evidence) :
    review check_f4334ab4910c_16 1 e = positive check_f4334ab4910c_16.mode ↔
    e.scope check_f4334ab4910c_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4334ab4910c_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4334ab4910c_16 1 e
set_option maxRecDepth 4096 in
example : tests check_f4334ab4910c_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4334ab4910c_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立相关保险、福利、救助相衔接的长期照护保障制度，
建立或设立事项
-/
def check_f4334ab4910c_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "相关保险、福利、救助相衔接的长期照护保障制度"⟩
theorem rule_f4334ab4910c_17 (e : Evidence) :
    review check_f4334ab4910c_17 e = .missing ↔ gap check_f4334ab4910c_17 e :=
  gap_iff check_f4334ab4910c_17 e
example : tests check_f4334ab4910c_17 =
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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第十八条（节选）　民政部门应当会同卫生健康、医疗保障等部门组织开展老年人能力综合评估，
会同办理
-/
def check_f4334ab4910c_18 : Rule := ⟨.joint, "民政部门", "会同卫生健康、医疗保障等部门", "组织开展老年人能力综合评估"⟩
theorem rule_f4334ab4910c_18 (e : Evidence) :
    review check_f4334ab4910c_18 e = .complete ↔ fulfilled check_f4334ab4910c_18 e :=
  complete_iff check_f4334ab4910c_18 e
example : tests check_f4334ab4910c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十二条（节选）　基层医疗卫生机构应当将老年人作为家庭医生签约的重点人群，提高家庭医生服务质量。
明示主体的整句履行义务
-/
def check_f4334ab4910c_22 : Rule :=
  ⟨"基层医疗卫生机构", "基层医疗卫生机构", "", "将老年人作为家庭医生签约的重点人群，提高家庭医生服务质量", .duty⟩
theorem rule_f4334ab4910c_22 (e : Evidence) :
    review check_f4334ab4910c_22 e = outcome check_f4334ab4910c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4334ab4910c_22.context = .yes ∧ e.party check_f4334ab4910c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4334ab4910c_22.action = .yes ∧ qualification check_f4334ab4910c_22 e = .yes :=
  review_iff check_f4334ab4910c_22 e
example : tests check_f4334ab4910c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十三条（节选）　鼓励探索家庭养老床位、养老机构床位、家庭病床、医疗病床和安宁疗护病床服务之间的有序转介、信息互通、资源共享机制。
鼓励事项
-/
def check_f4334ab4910c_23 : Rule := ⟨.encourage, "", none, "探索家庭养老床位、养老机构床位、家庭病床、医疗病床和安宁疗护病床服务之间的有序转介、信息互通、资源共享机制"⟩
theorem rule_f4334ab4910c_23 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_23 e c = .matchesText ↔ applies check_f4334ab4910c_23 e c :=
  matches_iff check_f4334ab4910c_23 e c
example : tests check_f4334ab4910c_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十六条（节选）　鼓励商业保险机构开发推广与长期护理保险相衔接的保险产品。
鼓励事项
-/
def check_f4334ab4910c_26 : Rule := ⟨.encourage, "", none, "商业保险机构开发推广与长期护理保险相衔接的保险产品"⟩
theorem rule_f4334ab4910c_26 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_26 e c = .matchesText ↔ applies check_f4334ab4910c_26 e c :=
  matches_iff check_f4334ab4910c_26 e c
example : tests check_f4334ab4910c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十七条（节选）　鼓励将养老服务列为职业教育产教融合、校企合作优先领域。
鼓励事项
-/
def check_f4334ab4910c_27 : Rule := ⟨.encourage, "", none, "将养老服务列为职业教育产教融合、校企合作优先领域"⟩
theorem rule_f4334ab4910c_27 (e : Evidence) (c : Claim) :
    review check_f4334ab4910c_27 e c = .matchesText ↔ applies check_f4334ab4910c_27 e c :=
  matches_iff check_f4334ab4910c_27 e c
example : tests check_f4334ab4910c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十四条（节选）　养老服务综合信息平台应当依法实现养老服务信息与户籍、医疗健康、康复护理、社会保险、社会救助等信息共享，
行动合法性核对
-/
def check_f4334ab4910c_24 : Rule := ⟨"养老服务综合信息平台", .lawful, "依法", "实现养老服务信息与户籍、医疗健康、康复护理、社会保险、社会救助等信息共享"⟩
theorem rule_f4334ab4910c_24 (e : Evidence) :
    review check_f4334ab4910c_24 e = .met ↔ fulfilled check_f4334ab4910c_24 e :=
  met_iff check_f4334ab4910c_24 e
example : tests check_f4334ab4910c_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第二十五条　市、县（市、区）人民政府应当将居家养老服务所需经费列入本级财政预算。
地方留成的福利彩票公益金，应当按照不低于百分之五十五的比例用于发展养老服务，并主要用于居家养老事业。
比例下限 · 「不低于百分之五十五」
-/
def check_f4334ab4910c_25 := fractionMin 55 100
theorem rule_f4334ab4910c_25 (total part : Nat) :
    check_f4334ab4910c_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_f4334ab4910c_25 100 54, check_f4334ab4910c_25 100 55, check_f4334ab4910c_25 100 56, check_f4334ab4910c_25 0 0, check_f4334ab4910c_25 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十八条（节选）　民政、人力资源和社会保障等部门应当组织养老服务从业人员参加岗前培训、在岗轮训，并按照有关规定提供免费职业技能培训或者给予技能提升补贴。
同案两步履行核对
-/
def check_f4334ab4910c_28 : Rule :=
  ⟨"民政、人力资源和社会保障等部门应当", "组织养老服务从业人员参加岗前培训、在岗轮训", "并", "按照有关规定提供免费职业技能培训或者给予技能提升补贴", .must⟩
theorem rule_f4334ab4910c_28 (e : Evidence) :
    review check_f4334ab4910c_28 e = .met ↔ complete check_f4334ab4910c_28 e :=
  met_iff check_f4334ab4910c_28 e
example : tests check_f4334ab4910c_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第二十九条（节选）　老年人到子女所在地与子女共同生活的，有关部门应当在户口迁移、医保结算、公共交通等方面给予便利或者优待。
条件义务
-/
def check_f4334ab4910c_29 : Clause := .duty "老年人到子女所在地与子女共同生活的" "有关部门" "在户口迁移、医保结算、公共交通等方面给予便利或者优待"
theorem rule_f4334ab4910c_29 (f : Key → Fact) :
    evaluate check_f4334ab4910c_29 f = .opposed ↔ Opposed check_f4334ab4910c_29 f :=
  opposed_iff _ _
example : probes check_f4334ab4910c_29 =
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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三十条（节选）　居家养老服务机构及其从业人员应当维护老年人尊严、保护老年人隐私，不得歧视、侮辱、虐待老年人或者以其他方式侵害老年人合法权益；
义务与禁止
-/
def check_f4334ab4910c_30 : Branch := ⟨.db, "", "居家养老服务机构及其从业人员", "维护老年人尊严、保护老年人隐私", "歧视、侮辱、虐待老年人或者以其他方式侵害老年人合法权益"⟩
theorem rule_f4334ab4910c_30 (e) :
    evaluate check_f4334ab4910c_30 e = .opposed ↔ Violated check_f4334ab4910c_30 e :=
  conflict_iff _ _
example : tests check_f4334ab4910c_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三十一条（节选）　民政部门应当会同财政、自然资源和规划等部门，定期对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效等进行监督检查，监督检查结果应当及时向社会公布。
同句分段核对义务与义务
-/
def check_f4334ab4910c_31 : Rule :=
  ⟨⟨"民政部门", .duty, "会同财政、自然资源和规划等部门，定期对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效等进行监督检查"⟩, ⟨"监督检查结果", .duty, "及时向社会公布"⟩⟩
theorem rule_f4334ab4910c_31 (a b : Evidence) :
    review check_f4334ab4910c_31 a b =
      (interpret check_f4334ab4910c_31.first.mode .yes, interpret check_f4334ab4910c_31.second.mode .yes) ↔
      (a.applies check_f4334ab4910c_31.first = .yes ∧ a.occurrence check_f4334ab4910c_31.first = .yes) ∧
      (b.applies check_f4334ab4910c_31.second = .yes ∧ b.occurrence check_f4334ab4910c_31.second = .yes) :=
  review_iff check_f4334ab4910c_31 a b
example : tests check_f4334ab4910c_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三十二条（节选）　县（市、区）人民政府应当建立健全养老服务领域分级应急管理机制，督促落实居家养老的安全和应急保障措施。
并列两项任务
-/
def check_f4334ab4910c_32 : Rule := ⟨"县（市、区）人民政府", "建立健全养老服务领域分级应急管理机制", "督促落实居家养老的安全和应急保障措施", []⟩
theorem rule_f4334ab4910c_32 (x : Record) :
    review check_f4334ab4910c_32 x = .missing ↔ gap check_f4334ab4910c_32 x :=
  missing_iff check_f4334ab4910c_32 x
example : tests check_f4334ab4910c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f4334ab4910c_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f4334ab4910c_33 (e : Evidence) :
    review check_f4334ab4910c_33 e = .refer ↔ directs check_f4334ab4910c_33 e :=
  refer_iff check_f4334ab4910c_33 e
example : tests check_f4334ab4910c_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第三十四条　违反本条例第十二条第二款规定，擅自拆除居家养老服务用房的，由民政部门责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f4334ab4910c_34 := inBand 5000000 50000000
theorem rule_f4334ab4910c_34 (fen : Nat) :
    check_f4334ab4910c_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f4334ab4910c_34 4999999, check_f4334ab4910c_34 5000000, check_f4334ab4910c_34 50000000, check_f4334ab4910c_34 50000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第三十六条　违反本条例第三十条第四款规定，居家养老服务机构及其从业人员侵害老年人合法权益的，由民政部门处警告；情节严重的，对居家养老服务机构处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f4334ab4910c_36 := inBand 300000 3000000
theorem rule_f4334ab4910c_36 (fen : Nat) :
    check_f4334ab4910c_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f4334ab4910c_36 299999, check_f4334ab4910c_36 300000, check_f4334ab4910c_36 3000000, check_f4334ab4910c_36 3000001) =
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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文
第三十五条　以欺诈、伪造证明材料或者其他手段骗取长期护理保险待遇的，由医疗保障部门责令退回骗取的长期护理保险金，处骗取金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_f4334ab4910c_35 := scaledBand 2 5
theorem rule_f4334ab4910c_35 (base paid : Nat) :
    check_f4334ab4910c_35 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_f4334ab4910c_35 101 201, check_f4334ab4910c_35 101 202, check_f4334ab4910c_35 101 505, check_f4334ab4910c_35 101 506, check_f4334ab4910c_35 0 0) =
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

/- 《嘉兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f79ed0502599d
原文节选
第三十七条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4334ab4910c_37 := reached 20240601
theorem rule_f4334ab4910c_37 (d : Nat) (h : check_f4334ab4910c_37 d) (later : Nat) (le : d ≤ later) :
    check_f4334ab4910c_37 later := reached_later h le
example : ¬ check_f4334ab4910c_37 20240531 ∧ check_f4334ab4910c_37 20240601 := by
  unfold check_f4334ab4910c_37 reached
  decide

end LocalLaw.Supplement
