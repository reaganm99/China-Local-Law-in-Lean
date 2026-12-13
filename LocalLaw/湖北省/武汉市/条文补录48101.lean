import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.ChoiceRoutes
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.CrossReferences
import LocalLaw.Directions
import LocalLaw.ExpressBasis
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.TerritorialBranches

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第一条（节选）　为了推进既有住宅加装电梯工作，完善既有住宅使用功能，加强无障碍环境建设，改善居民居住条件，根据《中华人民共和国民法典》、《中华人民共和国特种设备安全法》、《中华人民共和国建筑法》、《中华人民共和国无障碍环境建设法》、《湖北省电梯安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b435636364a6_1 : Rule :=
  ⟨"推进既有住宅加装电梯工作", "完善既有住宅使用功能", ["加强无障碍环境建设", "改善居民居住条件"], (some "根据《中华人民共和国民法典》、《中华人民共和国特种设备安全法》、《中华人民共和国建筑法》、《中华人民共和国无障碍环境建设法》、《湖北省电梯安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b435636364a6_1 (e : Evidence) :
    review check_b435636364a6_1 e = .allSupported ↔ aligned check_b435636364a6_1 e :=
  allSupported_iff check_b435636364a6_1 e
example : tests check_b435636364a6_1 =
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

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二条（节选）　本条例适用于本市行政区域内既有住宅加装电梯及其相关监督管理活动。
地域和管理活动扩展核对
-/
def check_b435636364a6_2 : Rule := ⟨"本市行政区域内", "既有住宅加装电梯", (some "及其相关监督管理活动")⟩
theorem rule_b435636364a6_2 (e : Evidence) :
    matched (review check_b435636364a6_2 e) ↔ (e check_b435636364a6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b435636364a6_2).excluded = .no ∧
      ((e check_b435636364a6_2).primary "既有住宅加装电梯" = .yes ∨ extensionFact check_b435636364a6_2 (e check_b435636364a6_2) = .yes) :=
  review_iff check_b435636364a6_2 e
example : tests check_b435636364a6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三条（节选）　既有住宅加装电梯工作应当坚持业主自愿、社区协助、政府支持、多方参与、保障安全的原则。
原则适用核对
-/
def check_b435636364a6_3 : Rule := ⟨"既有住宅加装电梯工作", none, .principle, "业主自愿、社区协助、政府支持、多方参与、保障安全的原则",
    "业主自愿、社区协助、政府支持、多方参与、保障安全的原则", [], none⟩
theorem rule_b435636364a6_3 (e : Evidence) :
    review check_b435636364a6_3 e = .unmet ↔ gap check_b435636364a6_3 e :=
  gap_iff check_b435636364a6_3 e
example : tests check_b435636364a6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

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

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第四条（节选）　居（村）民委员会应当协助做好既有住宅加装电梯相关工作。
村居委员会职责
-/
def check_b435636364a6_4 : Rule := ⟨.committees, "居（村）民委员会", "协助做好既有住宅加装电梯相关工作", false⟩
theorem rule_b435636364a6_4 (xs : List Entry) :
    review check_b435636364a6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b435636364a6_4 x :=
  witness _ _
example : tests check_b435636364a6_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第六条（节选）　居（村）民委员会应当给予协助。
村居委员会职责
-/
def check_b435636364a6_6 : Rule := ⟨.committees, "居（村）民委员会", "给予协助", false⟩
theorem rule_b435636364a6_6 (xs : List Entry) :
    review check_b435636364a6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b435636364a6_6 x :=
  witness _ _
example : tests check_b435636364a6_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第五条（节选）　建设主管部门负责既有住宅加装电梯建设工程及其质量、安全监督管理。
直接负责事项
-/
def check_b435636364a6_5 : Rule := ⟨.direct, "建设主管部门", "既有住宅加装电梯建设工程及其质量、安全监督管理"⟩
theorem rule_b435636364a6_5 (x : Record) :
    assess check_b435636364a6_5 x = .missing ↔
      x.inScope check_b435636364a6_5.office check_b435636364a6_5.matter = .yes ∧
      allocation check_b435636364a6_5 x = .yes ∧ x.performed check_b435636364a6_5.office check_b435636364a6_5.matter = .no :=
  missing_iff _ _
example : tests check_b435636364a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第八条（节选）　加装人可以书面委托业主代表、业主委员会、物业服务企业、住宅原产权单位或者建设单位、具备相应资质的电梯施工安装企业以及其他专业服务单位，
可选行为及其限定核对
-/
def check_b435636364a6_8 : Rule :=
  ⟨"加装人", .option, (some "书面"), "委托", "业主代表、业主委员会、物业服务企业、住宅原产权单位或者建设单位、具备相应资质的电梯施工安装企业以及其他专业服务单位"⟩
theorem rule_b435636364a6_8 (e : Evidence) :
    review check_b435636364a6_8 e = .fulfilled ∨ review check_b435636364a6_8 e = .exercised ∨
      review check_b435636364a6_8 e = .prohibited ↔ occurred check_b435636364a6_8 e :=
  event_iff check_b435636364a6_8 e
example : tests check_b435636364a6_8 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文
第九条　业主表决通过后，加装人向街道办事处、乡镇人民政府提交加装电梯的申请书及相关资料。
区人民政府指定的牵头部门应当自收到街道办事处、乡镇人民政府转交的申请书及相关资料之日起十五个工作日内，组织区房屋管理、建设、市场监督管理、园林、规划、城市管理执法等部门以及街道办事处、乡镇人民政府、相关管线单位开展现场踏勘，并形成加装电梯可行性分析意见，交由街道办事处、乡镇人民政府告知加装人。
工作日数余量 · 「自收到街道办事处、乡镇人民政府转交的申请书及相关资料之日起十五个工作日内」
-/
def check_b435636364a6_9 := remaining .workday 15
theorem rule_b435636364a6_9 (used : Nat) :
    (∃ r : Int, check_b435636364a6_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b435636364a6_9 .workday 14, check_b435636364a6_9 .workday 15, check_b435636364a6_9 .workday 16, check_b435636364a6_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文
第十三条　街道办事处、乡镇人民政府应当自收到加装人提交的加装电梯设计方案、协议书等资料之日起三个工作日内，在拟加装电梯的住宅单元出入口、小区公示栏等显著位置，公示加装电梯的意愿征询结果、协议书、设计方案等资料。公示期不少于十日。
公示期内，本单元业主或者认为加装电梯将直接影响其通行或者住宅通风、采光、安全等的其他利害关系人，可以向街道办事处、乡镇人民政府实名提出书面异议。提出异议的利害关系人可以委托专业单位进行评估鉴定，并出具相关意见。
公示期满，街道办事处、乡镇人民政府应当向加装人出具公示意见反馈单。
工作日数余量 · 「自收到加装人提交的加装电梯设计方案、协议书等资料之日起三个工作日内」
-/
def check_b435636364a6_13 := remaining .workday 3
theorem rule_b435636364a6_13 (used : Nat) :
    (∃ r : Int, check_b435636364a6_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b435636364a6_13 .workday 2, check_b435636364a6_13 .workday 3, check_b435636364a6_13 .workday 4, check_b435636364a6_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文
第十五条　区人民政府应当在区政务服务大厅安排窗口统一受理既有住宅加装电梯的审查事项。
加装人收到公示意见反馈单后，即可向区行政审批部门申请审查加装电梯设计方案。
区行政审批部门应当自受理申请之日起十五个工作日内，组织区房屋管理、建设、市场监督管理、园林、规划、城市管理执法等部门以及相关管线单位对加装电梯设计方案进行联合审查，并根据相关部门、单位意见向加装人出具联合审查意见。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_b435636364a6_15 := remaining .workday 15
theorem rule_b435636364a6_15 (used : Nat) :
    (∃ r : Int, check_b435636364a6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b435636364a6_15 .workday 14, check_b435636364a6_15 .workday 15, check_b435636364a6_15 .workday 16, check_b435636364a6_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十条（节选）　可行性分析意见认为可以加装电梯的，加装人应当就加装电梯的配置、预算、资金筹集、设计施工、竣工验收、使用管理、维护保养等相关事宜进行协商，并签订书面协议书。
按条内指引核对完整前件与应办分支
-/
def check_b435636364a6_10 : Rule :=
  ⟨"可行性分析意见认为可以加装电梯的", "加装人应当就加装电梯的配置、预算、资金筹集、设计施工、竣工验收、使用管理、维护保养等相关事宜进行协商，并签订书面协议书", .duty⟩
theorem rule_b435636364a6_10 (e : Evidence) :
    applyRule check_b435636364a6_10 e = result check_b435636364a6_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b435636364a6_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b435636364a6_10.response = .yes :=
  triggered_iff check_b435636364a6_10 e
example : tests check_b435636364a6_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十一条（节选）　加装人实际承担的电梯建设费用，可以按照住房公积金管理相关规定提取住房公积金，也可以通过社会投资、社会捐赠等合法途径筹集。
两条可选路径核对
-/
def check_b435636364a6_11 : Rule := ⟨"加装人实际承担的电梯建设费用，", "按照住房公积金管理相关规定提取住房公积金", "通过社会投资、社会捐赠等合法途径筹集"⟩
theorem rule_b435636364a6_11 (e : Evidence) (choice : Selection) :
    review check_b435636364a6_11 e choice = .available ↔ fitsOption check_b435636364a6_11 e choice :=
  review_iff check_b435636364a6_11 e choice
example : tests check_b435636364a6_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十二条（节选）　设计方案应当符合既有住宅建筑结构安全、消防安全、应急安全等要求，
规定要求核对
-/
def check_b435636364a6_12 : Rule := ⟨.provisions, "设计方案", "符合", "既有住宅建筑结构安全、消防安全、应急安全等要求", []⟩
theorem rule_b435636364a6_12 (e : Evidence) :
    review check_b435636364a6_12 e = .unmet ↔ gap check_b435636364a6_12 e :=
  gap_iff check_b435636364a6_12 e
example : tests check_b435636364a6_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十四条（节选）　区司法行政部门应当引导人民调解组织、基层法律服务所、律师事务所等参与调解工作。
引导职责核对
-/
def check_b435636364a6_14 : Rule := ⟨"区司法行政部门", .promotion, "引导", "人民调解组织、基层法律服务所、律师事务所等参与调解工作"⟩
theorem rule_b435636364a6_14 (e : Evidence) :
    review check_b435636364a6_14 e = .met ↔ fulfilled check_b435636364a6_14 e :=
  met_iff check_b435636364a6_14 e
example : tests check_b435636364a6_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十六条（节选）　加装人应当委托具备相应资质的土建施工、电梯安装、工程监理等单位负责工程施工和监理，并按照有关规定到区建设主管部门办理建设工程质量、安全监督登记手续。
并列行为核对
-/
def check_b435636364a6_16 : Rule := ⟨"加装人", "委托具备相应资质的土建施工、电梯安装、工程监理等单位负责工程施工和监理", .none, "按照有关规定到区建设主管部门办理建设工程质量、安全监督登记手续"⟩
theorem rule_b435636364a6_16 (e : Evidence) :
    review check_b435636364a6_16 e = .met ↔ fulfilled check_b435636364a6_16 e :=
  met_iff check_b435636364a6_16 e
example : tests check_b435636364a6_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十条（节选）　加装电梯工程完工后，加装人应当组织相关设计、土建施工、电梯安装、监理等单位进行竣工验收，按照有关规定到区建设主管部门办理工程竣工验收登记手续，并向城建档案馆移交建设工程竣工资料。
并列行为核对
-/
def check_b435636364a6_20 : Rule := ⟨"加装电梯工程完工后，加装人", "组织相关设计、土建施工、电梯安装、监理等单位进行竣工验收，按照有关规定到区建设主管部门办理工程竣工验收登记手续", .none, "向城建档案馆移交建设工程竣工资料"⟩
theorem rule_b435636364a6_20 (e : Evidence) :
    review check_b435636364a6_20 e = .met ↔ fulfilled check_b435636364a6_20 e :=
  met_iff check_b435636364a6_20 e
example : tests check_b435636364a6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十六条（节选）　区人民政府应当结合城市更新等工作，制定既有住宅加装电梯年度计划并组织实施，
并列行为核对
-/
def check_b435636364a6_26 : Rule := ⟨"区人民政府", "结合城市更新等工作，制定既有住宅加装电梯年度计划", .none, "组织实施"⟩
theorem rule_b435636364a6_26 (e : Evidence) :
    review check_b435636364a6_26 e = .met ↔ fulfilled check_b435636364a6_26 e :=
  met_iff check_b435636364a6_26 e
example : tests check_b435636364a6_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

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

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十七条（节选）　设计单位应当依照有关法律、法规规定及工程建设强制性标准进行加装电梯施工图设计，并送施工图审查机构审查。
并列义务
-/
def check_b435636364a6_17 : Clause := .both "设计单位" "依照有关法律、法规规定及工程建设强制性标准进行加装电梯施工图设计" "送施工图审查机构审查"
theorem rule_b435636364a6_17 (f : Key → Fact) :
    evaluate check_b435636364a6_17 f = .opposed ↔ Opposed check_b435636364a6_17 f :=
  opposed_iff _ _
example : probes check_b435636364a6_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十八条（节选）　土建施工、电梯安装单位应当加强施工现场管理，
加强工作
-/
def check_b435636364a6_18 : Rule := ⟨"土建施工、电梯安装单位", .strengthen, "施工现场管理"⟩
theorem rule_b435636364a6_18 (e : Evidence) :
    review check_b435636364a6_18 e = .missing ↔ gap check_b435636364a6_18 e :=
  gap_iff check_b435636364a6_18 e
example : tests check_b435636364a6_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第十九条（节选）　对已经依法办理施工手续的加装电梯工程，物业服务企业、相关业主以及其他单位和个人应当提供必要的施工便利，
同一记录办理事项核对
-/
def check_b435636364a6_19 : Rule :=
  ⟨"对已经依法办理施工手续的加装电梯工程，物业服务企业、相关业主以及其他单位和个人应当", false, .actSupply, "必要的施工便利"⟩
theorem rule_b435636364a6_19 (e : Evidence) :
    review check_b435636364a6_19 e = .matched ↔ backed check_b435636364a6_19 e :=
  matched_iff check_b435636364a6_19 e
example : tests check_b435636364a6_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十一条（节选）　在电梯投用前，加装人应当向电梯使用管理单位办理移交手续，并交付竣工验收资料。
同案两步履行核对
-/
def check_b435636364a6_21 : Rule :=
  ⟨"在电梯投用前，加装人应当", "向电梯使用管理单位办理移交手续", "并", "交付竣工验收资料", .must⟩
theorem rule_b435636364a6_21 (e : Evidence) :
    review check_b435636364a6_21 e = .met ↔ complete check_b435636364a6_21 e :=
  met_iff check_b435636364a6_21 e
example : tests check_b435636364a6_21 =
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

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十二条（节选）　电梯使用管理单位发生变更的，原使用管理单位应当配合新使用管理单位办理变更登记，并及时移交电梯档案等资料。
条件下的两项义务
-/
def check_b435636364a6_22 : Branch := ⟨.dd, "电梯使用管理单位发生变更的", "原使用管理单位", "配合新使用管理单位办理变更登记", "及时移交电梯档案等资料"⟩
theorem rule_b435636364a6_22 (e) :
    evaluate check_b435636364a6_22 e = .opposed ↔ Violated check_b435636364a6_22 e :=
  conflict_iff _ _
example : tests check_b435636364a6_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十三条（节选）　既有住宅加装电梯后，电梯由加装人依法共有。
依法办理主体核对
-/
def check_b435636364a6_23 : Rule := ⟨"既有住宅加装电梯后，电梯", "加装人", .assigned, "共有"⟩
theorem rule_b435636364a6_23 (e : Evidence) :
    review check_b435636364a6_23 e = .confirmed ↔ verified check_b435636364a6_23 e :=
  verified_iff check_b435636364a6_23 e
example : tests check_b435636364a6_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十一条（节选）　既有住宅加装电梯未验收或者验收不合格即投入使用的，由区建设、市场监督管理等部门依法处理。
依法办理主体核对
-/
def check_b435636364a6_31 : Rule := ⟨"既有住宅加装电梯未验收或者验收不合格即投入使用的，", "区建设、市场监督管理等部门", .assigned, "处理"⟩
theorem rule_b435636364a6_31 (e : Evidence) :
    review check_b435636364a6_31 e = .confirmed ↔ verified check_b435636364a6_31 e :=
  verified_iff check_b435636364a6_31 e
example : tests check_b435636364a6_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十四条（节选）　加装电梯的使用管理、维护保养、检验检测、安全监督管理等责任主体，应当依照有关法律、法规的规定保障电梯功能正常和使用安全。
行动与明示依据核对
-/
def check_b435636364a6_24 : Rule := ⟨"加装电梯的使用管理、维护保养、检验检测、安全监督管理等责任主体，", .reference, "依照有关法律、法规的规定", "保障电梯功能正常和使用安全"⟩
theorem rule_b435636364a6_24 (e : Evidence) :
    review check_b435636364a6_24 e = .met ↔ fulfilled check_b435636364a6_24 e :=
  met_iff check_b435636364a6_24 e
example : tests check_b435636364a6_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十五条（节选）　既有住宅加装电梯工作应当建立居（村）民委员会、业主委员会、物业服务企业、基层调解组织等多方参与的治理模式，
建立或设立事项
-/
def check_b435636364a6_25 : Rule := ⟨.establish, "既有住宅加装电梯工作", "居（村）民委员会、业主委员会、物业服务企业、基层调解组织等多方参与的治理模式"⟩
theorem rule_b435636364a6_25 (e : Evidence) :
    review check_b435636364a6_25 e = .missing ↔ gap check_b435636364a6_25 e :=
  gap_iff check_b435636364a6_25 e
example : tests check_b435636364a6_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十七条（节选）　市房屋主管部门应当制定既有住宅加装电梯费用分摊、低层住户出入便利与优待等指导性意见，提供既有住宅加装电梯协议示范文本，并向社会公布。
并列公开核对
-/
def check_b435636364a6_27 : Rule := ⟨"市房屋主管部门", "制定既有住宅加装电梯费用分摊、低层住户出入便利与优待等指导性意见，提供既有住宅加装电梯协议示范文本", .audience "向社会", "公布"⟩
theorem rule_b435636364a6_27 (e : Evidence) :
    review check_b435636364a6_27 e = .met ↔ fulfilled check_b435636364a6_27 e :=
  met_iff check_b435636364a6_27 e
example : tests check_b435636364a6_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十八条（节选）　街道办事处、乡镇人民政府应当支持电梯行业协会、业主委员会、物业服务企业、志愿服务组织等参与既有住宅加装电梯的政策解答、宣传引导等工作，引导相关单位和个人支持和配合既有住宅加装电梯工作，并加大对老年人、残疾人居住的住宅单元加装电梯协调力度。
并列三项任务
-/
def check_b435636364a6_28 : Rule := ⟨"街道办事处、乡镇人民政府", "支持电梯行业协会、业主委员会、物业服务企业、志愿服务组织等参与既有住宅加装电梯的政策解答、宣传引导等工作", "引导相关单位和个人支持和配合既有住宅加装电梯工作", ["并加大对老年人、残疾人居住的住宅单元加装电梯协调力度"]⟩
theorem rule_b435636364a6_28 (x : Record) :
    review check_b435636364a6_28 x = .missing ↔ gap check_b435636364a6_28 x :=
  missing_iff check_b435636364a6_28 x
example : tests check_b435636364a6_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第二十九条（节选）　鼓励管线单位减免或者以成本价收取既有住宅加装电梯管线迁改等费用。
鼓励事项
-/
def check_b435636364a6_29 : Rule := ⟨.encourage, "", none, "管线单位减免或者以成本价收取既有住宅加装电梯管线迁改等费用"⟩
theorem rule_b435636364a6_29 (e : Evidence) (c : Claim) :
    review check_b435636364a6_29 e c = .matchesText ↔ applies check_b435636364a6_29 e c :=
  matches_iff check_b435636364a6_29 e c
example : tests check_b435636364a6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十条（节选）　鼓励加装电梯应用新材料、新技术、新工艺。
鼓励事项
-/
def check_b435636364a6_30 : Rule := ⟨.encourage, "", none, "加装电梯应用新材料、新技术、新工艺"⟩
theorem rule_b435636364a6_30 (e : Evidence) (c : Claim) :
    review check_b435636364a6_30 e c = .matchesText ↔ applies check_b435636364a6_30 e c :=
  matches_iff check_b435636364a6_30 e c
example : tests check_b435636364a6_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b435636364a6_32 : Rule := ⟨"b435636364a6_32", .criminal, "构成犯罪的"⟩
theorem rule_b435636364a6_32 (x : Evidence) :
    review check_b435636364a6_32 x = .criminal ↔ supported check_b435636364a6_32 x :=
  supported_iff check_b435636364a6_32 x
example : tests check_b435636364a6_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b435636364a6_33 : Rule := ⟨"b435636364a6_33", .criminal, "构成犯罪的"⟩
theorem rule_b435636364a6_33 (x : Evidence) :
    review check_b435636364a6_33 x = .criminal ↔ supported check_b435636364a6_33 x :=
  supported_iff check_b435636364a6_33 x
example : tests check_b435636364a6_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_b435636364a6_34 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_b435636364a6_34 (e : Evidence) :
    review check_b435636364a6_34 e = .refer ↔ directs check_b435636364a6_34 e :=
  refer_iff check_b435636364a6_34 e
example : tests check_b435636364a6_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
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

/- 《武汉市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab51a23b44a68
原文节选
第三十五条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b435636364a6_35 := reached 20260101
theorem rule_b435636364a6_35 (d : Nat) (h : check_b435636364a6_35 d) (later : Nat) (le : d ≤ later) :
    check_b435636364a6_35 later := reached_later h le
example : ¬ check_b435636364a6_35 20251231 ∧ check_b435636364a6_35 20260101 := by
  unfold check_b435636364a6_35 reached
  decide

end LocalLaw.Supplement
