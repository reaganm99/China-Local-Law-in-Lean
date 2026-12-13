import LocalLaw.BanRecords
import LocalLaw.BasisActions
import LocalLaw.Calendar
import LocalLaw.Communications
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.EnumeratedTests
import LocalLaw.FirstTwoItems
import LocalLaw.GovernmentLevels
import LocalLaw.GuidingPrinciples
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.PolicyMeasures
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.StatedAims
import LocalLaw.TerritorialBranches

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第一条（节选）　为了减少吸烟造成的危害，维护公众健康权益，创造良好公共环境，提高城市文明水平，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_47a087c12e91_1 : Rule :=
  ⟨"减少吸烟造成的危害", "维护公众健康权益", ["创造良好公共环境", "提高城市文明水平"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_47a087c12e91_1 (e : Evidence) :
    review check_47a087c12e91_1 e = .allSupported ↔ aligned check_47a087c12e91_1 e :=
  allSupported_iff check_47a087c12e91_1 e
example : tests check_47a087c12e91_1 =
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

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第二条（节选）　本条例适用于本市行政区域内控制吸烟工作。
地域与主事项核对
-/
def check_47a087c12e91_2 : Rule := ⟨"本市行政区域内", "控制吸烟工作", none⟩
theorem rule_47a087c12e91_2 (e : Evidence) :
    matched (review check_47a087c12e91_2 e) ↔ (e check_47a087c12e91_2).withinArea "本市行政区域内" = .yes ∧
      (e check_47a087c12e91_2).excluded = .no ∧
      ((e check_47a087c12e91_2).primary "控制吸烟工作" = .yes ∨ extensionFact check_47a087c12e91_2 (e check_47a087c12e91_2) = .yes) :=
  review_iff check_47a087c12e91_2 e
example : tests check_47a087c12e91_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第三条（节选）　本市控制吸烟工作坚持政府与社会共同治理、管理与自律相互结合，实行政府管理、单位负责、个人守法、社会监督的原则。
多项原则分项复核
-/
def check_47a087c12e91_3 : Rule :=
  ⟨"本市控制吸烟工作坚持政府与社会共同治理、管理与自律相互结合，", "实行", "政府管理", "单位负责", ["个人守法", "社会监督"]⟩
theorem rule_47a087c12e91_3 (e : Evidence) :
    review check_47a087c12e91_3 e = .met ↔ confirmed check_47a087c12e91_3 e :=
  met_iff check_47a087c12e91_3 e
example : tests check_47a087c12e91_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第四条（节选）　市和区人民政府加强对控制吸烟工作的领导，将控制吸烟工作纳入国民经济和社会发展规划，保障控制吸烟工作的财政投入，推进控制吸烟工作体系建设。
工作措施与目标分列核对
-/
def check_47a087c12e91_4 : Rule :=
  ⟨"市和区人民政府", ["加强"], "对控制吸烟工作的领导，将控制吸烟工作纳入国民经济和社会发展规划，保障控制吸烟工作的财政投入，推进控制吸烟工作体系建设"⟩
theorem rule_47a087c12e91_4 (e : Evidence) (f : String → Fact) :
    ((review check_47a087c12e91_4 e).1 = .recorded ↔
      check_47a087c12e91_4.verbs ≠ [] ∧ e.scope check_47a087c12e91_4.context = .yes ∧
      e.sameSubject check_47a087c12e91_4.subject = .yes ∧
      ∀ v ∈ check_47a087c12e91_4.verbs, e.measure v check_47a087c12e91_4.subject = .yes) ∧
    review check_47a087c12e91_4 {e with outcome := f} = ((review check_47a087c12e91_4 e).1, f check_47a087c12e91_4.subject) :=
  ⟨recorded_iff check_47a087c12e91_4 e, outcome_independent check_47a087c12e91_4 e f⟩
example : tests check_47a087c12e91_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第五条（节选）　本市各级爱国卫生运动委员会在本级人民政府领导下，负责组织、协调、指导相关行政部门的控制吸烟工作，组织社会组织和个人开展社会监督，开展控制吸烟工作的宣传教育培训，监测、评估单位的控制吸烟工作并定期向社会公布，对在控制吸烟工作中作出突出贡献的单位和个人给予表彰、奖励。
分句明示机构与承办事项
-/
def check_47a087c12e91_5 : Rule :=
  ⟨"本市各级爱国卫生运动委员会在本级人民政府", "领导下，负责组织、协调、指导相关行政部门的控制吸烟工作，组织社会组织和个人开展社会监督，开展控制吸烟工作的宣传教育培训，监测、评估单位的控制吸烟工作并定期向社会公布，对在控制吸烟工作中作出突出贡献的单位和个人给予表彰、奖励", .responsible⟩
theorem rule_47a087c12e91_5 (e : Evidence) :
    review check_47a087c12e91_5 e = finding check_47a087c12e91_5.role true ↔ e.sameCase = true ∧
    e.identity check_47a087c12e91_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47a087c12e91_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47a087c12e91_5.office check_47a087c12e91_5.remit = .yes :=
  seen_iff check_47a087c12e91_5 e
example : tests check_47a087c12e91_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第六条（节选）　教育、文化和旅游、体育、交通、市场监督管理、公安、园林绿化、城市管理、烟草专卖等相关部门按照各自职责，对本行业或者领域内的控制吸烟工作进行监督管理，制定管理制度，开展宣传培训，组织监督检查。
明示公共机构与工作事项核对
-/
def check_47a087c12e91_6 : Rule :=
  ⟨"教育、文化和旅游、体育、交通、市场监督管理、公安、园林绿化、城市管理、烟草专卖等相关部门", "按照各自职责，对本行业或者领域内的控制吸烟工作进行监督管理，制定管理制度，开展宣传培训，组织监督检查", .responsible⟩
theorem rule_47a087c12e91_6 (e : Evidence) :
    review check_47a087c12e91_6 e = finding check_47a087c12e91_6.role true ↔ e.sameCase = true ∧
    e.identity check_47a087c12e91_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47a087c12e91_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47a087c12e91_6.office check_47a087c12e91_6.remit = .yes :=
  seen_iff check_47a087c12e91_6 e
example : tests check_47a087c12e91_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第七条（节选）　乡镇人民政府和街道办事处按照属地管理原则，做好本辖区内的控制吸烟工作。
明示办理依据和办理记录
-/
def check_47a087c12e91_7 : Rule :=
  ⟨"乡镇人民政府和街道办事处", .standard, "按照属地管理原则", "做好本辖区内的控制吸烟工作"⟩
theorem rule_47a087c12e91_7 (e : Evidence) :
    review check_47a087c12e91_7 e = .recorded ↔ e.scope check_47a087c12e91_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47a087c12e91_7 e = .yes ∧ e.record check_47a087c12e91_7.action = .yes ∧
      e.follows check_47a087c12e91_7.basis check_47a087c12e91_7.action = .yes :=
  recorded_iff check_47a087c12e91_7 e
example : tests check_47a087c12e91_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第八条（节选）　广播、电视、报纸、网络等新闻媒体应当开展控制吸烟的公益宣传，加强舆论监督。
并列行动分别核对
-/
def check_47a087c12e91_8 : Rule :=
  ⟨"广播、电视、报纸、网络等新闻媒体应当", "开展控制吸烟的公益宣传", "", "加强舆论监督", .must⟩
theorem rule_47a087c12e91_8 (e : Evidence) :
    review check_47a087c12e91_8 e = .met ↔ complete check_47a087c12e91_8 e :=
  met_iff check_47a087c12e91_8 e
example : tests check_47a087c12e91_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第九条（节选）　公共场所、工作场所的室内区域以及公共交通工具内禁止吸烟。
单项禁止记录核对
-/
def check_47a087c12e91_9 : Rule :=
  ⟨"公共场所、工作场所的室内区域以及公共交通工具内", ["禁止吸烟"]⟩
theorem rule_47a087c12e91_9 (e : Evidence) :
    (review check_47a087c12e91_9 e = .noneOccurred ↔
      check_47a087c12e91_9.prohibitions ≠ [] ∧ e.scope check_47a087c12e91_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47a087c12e91_9.prohibitions, e.occurred s = .no) ∧
    (review check_47a087c12e91_9 e = .prohibitedSeen ↔
      check_47a087c12e91_9.prohibitions ≠ [] ∧ e.scope check_47a087c12e91_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47a087c12e91_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_47a087c12e91_9 e
example : tests check_47a087c12e91_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十条（节选）　市人民政府可以根据举办大型活动的需要，临时划定禁止吸烟的室外区域。
层级权限核对
-/
def check_47a087c12e91_10 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据举办大型活动的需要，临时划定禁止吸烟的室外区域"⟩
theorem rule_47a087c12e91_10 (e : Evidence) :
    review check_47a087c12e91_10 e = .differentLevel ↔
    (e check_47a087c12e91_10).area = .yes ∧ ∃ k, (e check_47a087c12e91_10).category = some k ∧
      k ∉ check_47a087c12e91_10.named := other_level_iff check_47a087c12e91_10 e
example : tests check_47a087c12e91_10 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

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

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第十一条　除本条例第十条规定以外的其他公共场所、工作场所的室外区域，可以划定吸烟区。
吸烟区的划定应当遵守下列规定：
（一）设置明显的指示标志和吸烟有害健康的警示标识；
（二）远离人员密集区域和行人必经的主要通道；
（三）符合消防安全要求。
分项义务 · 「吸烟区的划定应当遵守下列规定：」
-/
def check_47a087c12e91_11 := review .obligation 3
theorem rule_47a087c12e91_11 (xs : List Item) :
    check_47a087c12e91_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_47a087c12e91_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_47a087c12e91_11 (List.replicate 3 .yes) = .clear := by decide
example : check_47a087c12e91_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_47a087c12e91_11 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十二条（节选）　鼓励国家机关、企事业单位、社会团体和其他社会组织自行实施全面禁烟。
鼓励事项
-/
def check_47a087c12e91_12 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会团体和其他社会组织自行实施全面禁烟"⟩
theorem rule_47a087c12e91_12 (e : Evidence) (c : Claim) :
    review check_47a087c12e91_12 e c = .matchesText ↔ applies check_47a087c12e91_12 e c :=
  matches_iff check_47a087c12e91_12 e c
example : tests check_47a087c12e91_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十三条（节选）　禁止吸烟场所的经营者、管理者负有下列责任：（一）建立禁止吸烟管理制度，做好宣传教育工作；（二）在禁止吸烟场所设置明显的禁止吸烟标志和举报投诉电话号码标识；（三）不得在禁止吸烟场所提供烟具和附有烟草广告的物品；（四）开展禁止吸烟检查工作，制作并留存相关记录；（五）对在禁止吸烟场所内的吸烟者予以劝阻，对不听劝阻的要求其离开；对不听劝阻且不离开的，向卫生健康部门投诉举报。
连续编号分项核对·列举禁令的行为命中
-/
def check_47a087c12e91_13 : Rule :=
  ⟨"禁止吸烟场所的经营者、管理者负有下列责任：", .prohibited, ["建立禁止吸烟管理制度，做好宣传教育工作", "在禁止吸烟场所设置明显的禁止吸烟标志和举报投诉电话号码标识", "不得在禁止吸烟场所提供烟具和附有烟草广告的物品", "开展禁止吸烟检查工作，制作并留存相关记录", "对在禁止吸烟场所内的吸烟者予以劝阻，对不听劝阻的要求其离开；对不听劝阻且不离开的，向卫生健康部门投诉举报"]⟩
theorem rule_47a087c12e91_13 (e : Evidence) :
    confirmed check_47a087c12e91_13 e = true ↔ e.sameCase = true ∧ e.common check_47a087c12e91_13.head = .yes ∧
      (∃ s ∈ check_47a087c12e91_13.items, matched check_47a087c12e91_13 e s = true) ∧
      (requiresAll check_47a087c12e91_13.mode = true → ∀ s ∈ check_47a087c12e91_13.items, accounted check_47a087c12e91_13 e s = true) :=
  confirmed_iff check_47a087c12e91_13 e
set_option maxRecDepth 4096 in
example : tests check_47a087c12e91_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十五条（节选）　个人在禁止吸烟场所内发现吸烟行为的，可以行使下列权利：（一）劝阻吸烟者停止吸烟；（二）要求该场所的经营者、管理者劝阻吸烟者停止吸烟；
按引导语核对前两项的归属
-/
def check_47a087c12e91_15 : Rule :=
  ⟨"个人在禁止吸烟场所内发现吸烟行为的，可以行使下列权利", .member, "劝阻吸烟者停止吸烟", "要求该场所的经营者、管理者劝阻吸烟者停止吸烟"⟩
theorem rule_47a087c12e91_15 (e : Evidence) (i : Position) :
    review check_47a087c12e91_15 e i = .listed ↔
    e.applies check_47a087c12e91_15 i (words check_47a087c12e91_15 i) = .yes ∧
    e.fact check_47a087c12e91_15 i (words check_47a087c12e91_15 i) = .yes :=
  positive_iff check_47a087c12e91_15 e i
example : tests check_47a087c12e91_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第二十三条（节选）　场所的经营者、管理者违反本条例第十一条第二款规定的，按照下列规定处罚：（一）违反本条例第十一条第二款第一项、第二项规定的，由市或者区卫生健康部门责令限期改正。（二）违反本条例第十一条第二款第三项规定的，由消防救援机构依法查处。
按引导语核对前两项的归属
-/
def check_47a087c12e91_23 : Rule :=
  ⟨"场所的经营者、管理者违反本条例第十一条第二款规定的，按照下列规定处罚", .member, "违反本条例第十一条第二款第一项、第二项规定的，由市或者区卫生健康部门责令限期改正", "违反本条例第十一条第二款第三项规定的，由消防救援机构依法查处"⟩
theorem rule_47a087c12e91_23 (e : Evidence) (i : Position) :
    review check_47a087c12e91_23 e i = .listed ↔
    e.applies check_47a087c12e91_23 i (words check_47a087c12e91_23 i) = .yes ∧
    e.fact check_47a087c12e91_23 i (words check_47a087c12e91_23 i) = .yes :=
  positive_iff check_47a087c12e91_23 e i
example : tests check_47a087c12e91_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十六条（节选）　市卫生健康部门应当公布吸烟违法行为投诉举报电话；
公示公开要求
-/
def check_47a087c12e91_16 : Rule := ⟨"市卫生健康部门", none, "", none, .publish, "公布", "吸烟违法行为投诉举报电话"⟩
theorem rule_47a087c12e91_16 (e : Evidence) :
    review check_47a087c12e91_16 e = .missing ↔ gap check_47a087c12e91_16 e :=
  gap_iff check_47a087c12e91_16 e
example : tests check_47a087c12e91_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十七条（节选）　市和区卫生健康部门应当组织开展对吸烟行为的干预工作，设立咨询热线，开展控制吸烟咨询服务，指导医疗卫生机构开展戒烟服务。
并列四项任务
-/
def check_47a087c12e91_17 : Rule := ⟨"市和区卫生健康部门", "组织开展对吸烟行为的干预工作", "设立咨询热线", ["开展控制吸烟咨询服务", "指导医疗卫生机构开展戒烟服务"]⟩
theorem rule_47a087c12e91_17 (x : Record) :
    review check_47a087c12e91_17 x = .missing ↔ gap check_47a087c12e91_17 x :=
  missing_iff check_47a087c12e91_17 x
example : tests check_47a087c12e91_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十八条（节选）　鼓励、支持志愿者组织、其他社会组织和个人开展控制吸烟宣传教育、劝阻违法吸烟行为、监督场所的经营者和管理者开展控制吸烟工作、提供戒烟服务等活动。
鼓励与支持事项
-/
def check_47a087c12e91_18 : Rule := ⟨.both, "", none, "志愿者组织、其他社会组织和个人开展控制吸烟宣传教育、劝阻违法吸烟行为、监督场所的经营者和管理者开展控制吸烟工作、提供戒烟服务等活动"⟩
theorem rule_47a087c12e91_18 (e : Evidence) (c : Claim) :
    review check_47a087c12e91_18 e c = .matchesText ↔ applies check_47a087c12e91_18 e c :=
  matches_iff check_47a087c12e91_18 e c
example : tests check_47a087c12e91_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第十九条（节选）　教师不得在中小学生面前吸烟。
直接禁止行为
-/
def check_47a087c12e91_19 : Rule := ⟨.direct, "教师", "", "在中小学生面前吸烟"⟩
theorem rule_47a087c12e91_19 (e : Evidence) :
    review check_47a087c12e91_19 e = .conflict ↔ conflictFacts check_47a087c12e91_19 e :=
  conflict_iff check_47a087c12e91_19 e
example : tests check_47a087c12e91_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第二十条　烟草制品销售者应当在销售场所的显著位置设置吸烟有害健康和不向未成年人出售烟草制品的明显标识。
禁止烟草制品销售者从事下列行为：
（一）向未成年人出售烟草制品；
（二）在幼儿园、中小学校、少年宫及其周边一百米内设置销售网点；
（三）通过自动售货机或者移动通信、互联网等信息网络非法销售烟草制品。
禁止行为 · 「禁止烟草制品销售者从事下列行为：」
-/
def check_47a087c12e91_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_47a087c12e91_20 (x1 x2 x3 : Bool) :
    check_47a087c12e91_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_47a087c12e91_20, and_assoc]
example : (check_47a087c12e91_20 false false false, check_47a087c12e91_20 false false true, check_47a087c12e91_20 true false false) =
    (false, true, true) := by decide

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第二十一条　禁止从事下列行为：
（一）利用广播、电影、电视、报纸、期刊、图书、音像制品、电子出版物、移动通信、互联网等大众传播媒介发布或者变相发布烟草广告；
（二）在公共场所和公共交通工具设置烟草广告；
（三）设置户外烟草广告；
（四）各种形式的烟草促销、冠名赞助活动。
禁止行为 · 「禁止从事下列行为：」
-/
def check_47a087c12e91_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_47a087c12e91_21 (x1 x2 x3 x4 : Bool) :
    check_47a087c12e91_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_47a087c12e91_21, and_assoc]
example : (check_47a087c12e91_21 false false false false, check_47a087c12e91_21 false false false true, check_47a087c12e91_21 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第二十二条（节选）　有关单位和个人应当协助配合并如实反映情况。
协助职责核对
-/
def check_47a087c12e91_22 : Rule := ⟨"有关单位和个人", .assistance, "协助", "配合并如实反映情况"⟩
theorem rule_47a087c12e91_22 (e : Evidence) :
    review check_47a087c12e91_22 e = .met ↔ fulfilled check_47a087c12e91_22 e :=
  met_iff check_47a087c12e91_22 e
example : tests check_47a087c12e91_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第二十四条　场所的经营者、管理者违反本条例第十三条第一款规定的，按照下列规定处罚：
（一）违反本条例第十三条第一款第一项至第四项规定的，由市或者区卫生健康部门责令限期改正；拒不改正的，处二千元以上五千元以下罚款。
（二）违反本条例第十三条第一款第五项规定的，由市或者区卫生健康部门给予警告，并处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_47a087c12e91_24 := inBand 200000 500000
theorem rule_47a087c12e91_24 (fen : Nat) :
    check_47a087c12e91_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_47a087c12e91_24 199999, check_47a087c12e91_24 200000, check_47a087c12e91_24 500000, check_47a087c12e91_24 500001) =
    (false, true, true, false) := by decide

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第二十六条　烟草制品销售者违反本条例第二十条第一款规定，未在销售场所的显著位置设置吸烟有害健康的明显标识的，由烟草专卖部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
烟草制品销售者违反本条例第二十条第一款，第二款第一项、第二项规定，有下列情形之一的，由烟草专卖、市场监督管理等部门依照《中华人民共和国未成年人保护法》的有关规定予以处罚：
（一）未在销售场所的显著位置设置不向未成年人出售烟草制品的明显标识；
（二）向未成年人出售烟草制品；
（三）在幼儿园、中小学校、少年宫及其周边一百米内设置销售网点。
烟草制品销售者违反本条例第二十条第二款第三项规定，通过自动售货机销售烟草制品的，由市场监督管理部门责令改正，并处二万元以上五万元以下罚款；通过信息网络非法销售烟草制品的，由市场监督管理部门责令改正，并处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_47a087c12e91_26 := inBand 500000 1000000
theorem rule_47a087c12e91_26 (fen : Nat) :
    check_47a087c12e91_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_47a087c12e91_26 499999, check_47a087c12e91_26 500000, check_47a087c12e91_26 1000000, check_47a087c12e91_26 1000001) =
    (false, true, true, false) := by decide

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文
第二十七条　违反本条例第二十一条第一项至第三项规定的，由市场监督管理部门依照广告管理的相关法律法规予以处罚。
违反本条例第二十一条第四项规定的，由市场监督管理部门责令停止违法行为，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_47a087c12e91_27 := inBand 5000000 10000000
theorem rule_47a087c12e91_27 (fen : Nat) :
    check_47a087c12e91_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_47a087c12e91_27 4999999, check_47a087c12e91_27 5000000, check_47a087c12e91_27 10000000, check_47a087c12e91_27 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47a087c12e91_28 : Rule := ⟨"47a087c12e91_28", .criminal, "构成犯罪的"⟩
theorem rule_47a087c12e91_28 (x : Evidence) :
    review check_47a087c12e91_28 x = .criminal ↔ supported check_47a087c12e91_28 x :=
  supported_iff check_47a087c12e91_28 x
example : tests check_47a087c12e91_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47a087c12e91_29 : Rule := ⟨"47a087c12e91_29", .criminal, "构成犯罪的"⟩
theorem rule_47a087c12e91_29 (x : Evidence) :
    review check_47a087c12e91_29 x = .criminal ↔ supported check_47a087c12e91_29 x :=
  supported_iff check_47a087c12e91_29 x
example : tests check_47a087c12e91_29 =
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

/- 《北京市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8304fa1837ff
原文节选
第三十条（节选）　本条例自2015年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47a087c12e91_30 := reached 20150601
theorem rule_47a087c12e91_30 (d : Nat) (h : check_47a087c12e91_30 d) (later : Nat) (le : d ≤ later) :
    check_47a087c12e91_30 later := reached_later h le
example : ¬ check_47a087c12e91_30 20150531 ∧ check_47a087c12e91_30 20150601 := by
  unfold check_47a087c12e91_30 reached
  decide

end LocalLaw.Supplement
