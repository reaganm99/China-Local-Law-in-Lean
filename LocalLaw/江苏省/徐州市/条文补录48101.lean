import LocalLaw.Authorizations
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Circumstances
import LocalLaw.Communications
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.DraftingContext
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.ItemReviews
import LocalLaw.Limits
import LocalLaw.MandateChecks
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.PairedNorms
import LocalLaw.PolicyMeasures
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Rectifications
import LocalLaw.Referrals
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.WrittenSteps

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第一条（节选）　为了加强集中供热管理，规范供用热行为，维护供用热双方的合法权益，改善民生，保护环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d85f04ec7b55_1 : Rule :=
  ⟨"加强集中供热管理，规范供用热行为，维护供用热双方的合法权益，改善民生，保护环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d85f04ec7b55_1 (e : Point → Fact) :
    review check_d85f04ec7b55_1 e = .consistent ↔
    e (.aim check_d85f04ec7b55_1.purpose) = .yes ∧ e (.localFacts check_d85f04ec7b55_1.locality) = .yes ∧
    (∀ s ∈ check_d85f04ec7b55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d85f04ec7b55_1.general, e (.general s) = .yes) :=
  consistent_iff check_d85f04ec7b55_1 e
example : tests check_d85f04ec7b55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第二条　本市行政区域内集中供热的规划、建设、经营、使用及其监督管理活动，适用本条例。
本条例所称集中供热，是指供热企业依靠一个或者多个热源，通过供热管网向热用户提供生活用热的行为。
生产用热、公共建筑用热依照供用热双方合同约定执行。
地域和事项 · 「本市行政区域内集中供热的规划、建设、经营、使用及其监督管理活动，适用本条例。」
-/
def domain_d85f04ec7b55_2 : Domain := ⟨"江苏省", "徐州市", "集中供热的规划、建设、经营、使用及其监督管理活动", false⟩
def check_d85f04ec7b55_2 := route domain_d85f04ec7b55_2
theorem rule_d85f04ec7b55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d85f04ec7b55_2 p c fact other = .included ↔ territory domain_d85f04ec7b55_2 p c ∧
    fact domain_d85f04ec7b55_2.subject = .yes ∧ (domain_d85f04ec7b55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d85f04ec7b55_2 p c fact other
example : check_d85f04ec7b55_2 "江苏省" "徐州市" (fun _ => .yes) .no = .included := by decide
example : check_d85f04ec7b55_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d85f04ec7b55_2 "江苏省" "徐州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三条（节选）　市、县（市、区）人民政府应当将集中供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d85f04ec7b55_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "集中供热"⟩
theorem rule_d85f04ec7b55_3 (e : Evidence) :
    review check_d85f04ec7b55_3 e = .missing ↔ gap check_d85f04ec7b55_3 e :=
  gap_iff check_d85f04ec7b55_3 e
example : tests check_d85f04ec7b55_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第四条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、城市管理、交通运输、水务、应急管理、市场监管等部门按照各自职责做好集中供热相关工作。
职责分工事项
-/
def check_d85f04ec7b55_4 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、生态环境、城市管理、交通运输、水务、应急管理、市场监管等部门", "做好集中供热相关工作"⟩
theorem rule_d85f04ec7b55_4 (x : Record) :
    assess check_d85f04ec7b55_4 x = .missing ↔
      x.inScope check_d85f04ec7b55_4.office check_d85f04ec7b55_4.matter = .yes ∧
      allocation check_d85f04ec7b55_4 x = .yes ∧ x.performed check_d85f04ec7b55_4.office check_d85f04ec7b55_4.matter = .no :=
  missing_iff _ _
example : tests check_d85f04ec7b55_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第五条（节选）　供热主管部门应当依据集中供热专项规划，编制年度供热管网建设和老旧供热管网改造计划，
依明示要求办理
-/
def check_d85f04ec7b55_5 : Rule := ⟨"供热主管部门", .instruction, "依据集中供热专项规划", "编制年度供热管网建设和老旧供热管网改造计划"⟩
theorem rule_d85f04ec7b55_5 (e : Evidence) :
    review check_d85f04ec7b55_5 e = .missing ↔ gap check_d85f04ec7b55_5 e :=
  gap_iff check_d85f04ec7b55_5 e
example : tests check_d85f04ec7b55_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第六条（节选）　老旧小区改造，具备条件的，可以配套建设或者同步改造集中供热设施。
条件授权分支核对
-/
def check_d85f04ec7b55_6 : Rule := ⟨"老旧小区改造，具备条件的", .caseFact, "", .permission, "配套建设或者同步改造集中供热设施"⟩
theorem rule_d85f04ec7b55_6 (e : Evidence) :
    favorable (review check_d85f04ec7b55_6 e) ↔ supported check_d85f04ec7b55_6 e :=
  review_iff check_d85f04ec7b55_6 e
example : tests check_d85f04ec7b55_6 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第七条（节选）　一体化服务内容由用热单位与供热企业协商确定。
办理事项与权限核对
-/
def check_d85f04ec7b55_7 : Rule :=
  ⟨"一体化服务内容", "用热单位与供热企业", none, "协商确定", false⟩
theorem rule_d85f04ec7b55_7 (e : Evidence) :
    review check_d85f04ec7b55_7 e = seen check_d85f04ec7b55_7 ↔
    e.scope check_d85f04ec7b55_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d85f04ec7b55_7.principal = .yes ∧ e.competent check_d85f04ec7b55_7.principal check_d85f04ec7b55_7.act = .yes ∧
    partnerStatus check_d85f04ec7b55_7 e = .yes ∧ e.recorded check_d85f04ec7b55_7.act = .yes :=
  seen_iff check_d85f04ec7b55_7 e
example : tests check_d85f04ec7b55_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第八条（节选）　鼓励利用天然气等清洁能源、工业余热和生物质能、空气能等可再生能源发展供热事业，因地制宜建设区域分布式能源系统，推广先进供用热节能环保技术，推进供热分户计量，提高供热科学技术和管理水平。
地方行动与政策成效分开记录
-/
def check_d85f04ec7b55_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "利用天然气等清洁能源、工业余热和生物质能、空气能等可再生能源发展供热事业，因地制宜建设区域分布式能源系统，推广先进供用热节能环保技术，推进供热分户计量，提高供热科学技术和管理水平"⟩
theorem rule_d85f04ec7b55_8 (e : Evidence) (f : String → Fact) :
    ((review check_d85f04ec7b55_8 e).1 = .recorded ↔
      check_d85f04ec7b55_8.verbs ≠ [] ∧ e.scope check_d85f04ec7b55_8.context = .yes ∧
      e.sameSubject check_d85f04ec7b55_8.subject = .yes ∧
      ∀ v ∈ check_d85f04ec7b55_8.verbs, e.measure v check_d85f04ec7b55_8.subject = .yes) ∧
    review check_d85f04ec7b55_8 {e with outcome := f} = ((review check_d85f04ec7b55_8 e).1, f check_d85f04ec7b55_8.subject) :=
  ⟨recorded_iff check_d85f04ec7b55_8 e, outcome_independent check_d85f04ec7b55_8 e f⟩
example : tests check_d85f04ec7b55_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第九条（节选）　从事供热工程勘察、设计、施工、监理活动的单位，应当具有相应资质，
正向行为及其限定核对
-/
def check_d85f04ec7b55_9 : Rule :=
  ⟨"从事供热工程勘察、设计、施工、监理活动的单位，", .duty, none, "具有", "相应资质"⟩
theorem rule_d85f04ec7b55_9 (e : Evidence) :
    review check_d85f04ec7b55_9 e = .fulfilled ∨ review check_d85f04ec7b55_9 e = .exercised ∨
      review check_d85f04ec7b55_9 e = .prohibited ↔ occurred check_d85f04ec7b55_9 e :=
  event_iff check_d85f04ec7b55_9 e
example : tests check_d85f04ec7b55_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十条（节选）　具备集中供热条件的，供热主管部门应当明确供热方式，并提出供热分项设计技术要求。
条件下的两项义务
-/
def check_d85f04ec7b55_10 : Branch := ⟨.dd, "具备集中供热条件的", "供热主管部门", "明确供热方式", "提出供热分项设计技术要求"⟩
theorem rule_d85f04ec7b55_10 (e) :
    evaluate check_d85f04ec7b55_10 e = .opposed ↔ Violated check_d85f04ec7b55_10 e :=
  conflict_iff _ _
example : tests check_d85f04ec7b55_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十七条（节选）　在施工中造成供热设施损坏的，建设单位应当及时通知供热企业修复，并赔偿损失。
条件下的两项义务
-/
def check_d85f04ec7b55_17 : Branch := ⟨.dd, "在施工中造成供热设施损坏的", "建设单位", "及时通知供热企业修复", "赔偿损失"⟩
theorem rule_d85f04ec7b55_17 (e) :
    evaluate check_d85f04ec7b55_17 e = .opposed ↔ Violated check_d85f04ec7b55_17 e :=
  conflict_iff _ _
example : tests check_d85f04ec7b55_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十一条（节选）　新建工程需要配套建设换热站的，应当符合国家有关设计规范和建筑节能标准，
标准规范核对
-/
def check_d85f04ec7b55_11 : Rule := ⟨.technical, "新建工程需要配套建设换热站的，", "符合", "国家有关设计规范和建筑节能标准", []⟩
theorem rule_d85f04ec7b55_11 (e : Evidence) :
    review check_d85f04ec7b55_11 e = .unmet ↔ gap check_d85f04ec7b55_11 e :=
  gap_iff check_d85f04ec7b55_11 e
example : tests check_d85f04ec7b55_11 =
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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十二条（节选）　未组织竣工验收、竣工验收不合格或者对不合格的供热工程按照合格工程验收的，不得交付使用。
条件禁止
-/
def check_d85f04ec7b55_12 : Clause := .ban "未组织竣工验收、竣工验收不合格或者对不合格的供热工程按照合格工程验收的" "" "交付使用"
theorem rule_d85f04ec7b55_12 (f : Key → Fact) :
    evaluate check_d85f04ec7b55_12 f = .opposed ↔ Opposed check_d85f04ec7b55_12 f :=
  opposed_iff _ _
example : probes check_d85f04ec7b55_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十三条（节选）　在保修期内，供热设施发生质量问题的，建设单位应当履行保修义务。
应为事项正反记录核对
-/
def check_d85f04ec7b55_13 : Rule :=
  ⟨"在保修期内，供热设施发生质量问题的，建设单位", .duty, "履行保修义务"⟩
theorem rule_d85f04ec7b55_13 (e : Evidence) :
    (review check_d85f04ec7b55_13 e = present check_d85f04ec7b55_13.mode ↔ eligible check_d85f04ec7b55_13 e ∧
      e.confirms check_d85f04ec7b55_13.conduct = .yes ∧ e.refutes check_d85f04ec7b55_13.conduct = .no) ∧
    (review check_d85f04ec7b55_13 e = absent check_d85f04ec7b55_13.mode ↔ eligible check_d85f04ec7b55_13 e ∧
      e.confirms check_d85f04ec7b55_13.conduct = .no ∧ e.refutes check_d85f04ec7b55_13.conduct = .yes) ∧
    (review check_d85f04ec7b55_13 e = .conflict ↔ eligible check_d85f04ec7b55_13 e ∧
      e.confirms check_d85f04ec7b55_13.conduct = .yes ∧ e.refutes check_d85f04ec7b55_13.conduct = .yes) :=
  outcomes check_d85f04ec7b55_13 e
example : tests check_d85f04ec7b55_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十四条（节选）　市、县（市、区）人民政府及其相关部门应当采取措施推动住宅小区共用供热设施移交供热企业运营管理。
明示途径核对
-/
def check_d85f04ec7b55_14 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .means, "采取", "措施", "推动住宅小区共用供热设施移交供热企业运营管理"⟩
theorem rule_d85f04ec7b55_14 (e : Evidence) :
    review check_d85f04ec7b55_14 e = .met ↔ fulfilled check_d85f04ec7b55_14 e :=
  met_iff check_d85f04ec7b55_14 e
example : tests check_d85f04ec7b55_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十五条（节选）　供热设施的运行维护责任，按下列规定划分：（一）热源厂区规划红线内的供热设施，由热源厂负责；（二）热源厂区规划红线至住宅小区建筑区划红线之间的供热设施，由供热企业负责；（三）住宅小区建筑区划红线至住宅热用户入户阀门（含入户阀门）之间的供热设施，已移交供热企业管理的，由供热企业负责，未移交供热企业管理的，由相关管理单位负责；（四）住宅热用户入户阀门以内的供热设施由热用户负责，供热企业可以提供技术指导。
按项核对办理规定
-/
def check_d85f04ec7b55_15 : Rule :=
  ⟨"供热设施的运行维护责任，按下列规定划分：", .standard, ["热源厂区规划红线内的供热设施，由热源厂负责", "热源厂区规划红线至住宅小区建筑区划红线之间的供热设施，由供热企业负责", "住宅小区建筑区划红线至住宅热用户入户阀门（含入户阀门）之间的供热设施，已移交供热企业管理的，由供热企业负责，未移交供热企业管理的，由相关管理单位负责", "住宅热用户入户阀门以内的供热设施由热用户负责，供热企业可以提供技术指导"]⟩
theorem rule_d85f04ec7b55_15 (i : Nat) (e : Evidence) :
    review check_d85f04ec7b55_15 i e = positive check_d85f04ec7b55_15.mode ↔
    e.scope check_d85f04ec7b55_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d85f04ec7b55_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d85f04ec7b55_15 i e
example : tests check_d85f04ec7b55_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十六条（节选）　新建、改建、扩建、大修道路，市、县（市、区）人民政府相关主管部门应当在方案设计阶段书面告知供热主管部门。
书面办理要求核对
-/
def check_d85f04ec7b55_16 : Rule :=
  ⟨"新建、改建、扩建、大修道路，市、县（市、区）人民政府相关主管部门应当在方案设计阶段", false, .inform, "供热主管部门", false⟩
theorem rule_d85f04ec7b55_16 (e : Evidence) :
    review check_d85f04ec7b55_16 e = .met ↔ complete check_d85f04ec7b55_16 e :=
  review_iff check_d85f04ec7b55_16 e
example : tests check_d85f04ec7b55_16 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十八条（节选）　供热主管部门应当会同市场监管、应急管理等部门，按照国家有关标准和规范划定供热设施安全间距范围，供热企业应当设置安全警示标志。
相邻行为分别核对义务与义务
-/
def check_d85f04ec7b55_18 : Rule :=
  ⟨⟨"供热主管部门", .duty, "会同市场监管、应急管理等部门，按照国家有关标准和规范划定供热设施安全间距范围"⟩, ⟨"供热企业", .duty, "设置安全警示标志"⟩⟩
theorem rule_d85f04ec7b55_18 (a b : Evidence) :
    review check_d85f04ec7b55_18 a b =
      (interpret check_d85f04ec7b55_18.first.mode .yes, interpret check_d85f04ec7b55_18.second.mode .yes) ↔
      (a.applies check_d85f04ec7b55_18.first = .yes ∧ a.occurrence check_d85f04ec7b55_18.first = .yes) ∧
      (b.applies check_d85f04ec7b55_18.second = .yes ∧ b.occurrence check_d85f04ec7b55_18.second = .yes) :=
  review_iff check_d85f04ec7b55_18 a b
example : tests check_d85f04ec7b55_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第十九条（节选）　协议期限届满或者提前终止的，应当依照有关法律、法规规定和协议约定办理评估、移交、接管、验收等手续。
条件义务
-/
def check_d85f04ec7b55_19 : Clause := .duty "协议期限届满或者提前终止的" "" "依照有关法律、法规规定和协议约定办理评估、移交、接管、验收等手续"
theorem rule_d85f04ec7b55_19 (f : Key → Fact) :
    evaluate check_d85f04ec7b55_19 f = .opposed ↔ Opposed check_d85f04ec7b55_19 f :=
  opposed_iff _ _
example : probes check_d85f04ec7b55_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十八条（节选）　连续停止供热超过二十四小时的，供热企业应当退还停止供热期间的热费。
条件义务
-/
def check_d85f04ec7b55_28 : Clause := .duty "连续停止供热超过二十四小时的" "供热企业" "退还停止供热期间的热费"
theorem rule_d85f04ec7b55_28 (f : Key → Fact) :
    evaluate check_d85f04ec7b55_28 f = .opposed ↔ Opposed check_d85f04ec7b55_28 f :=
  opposed_iff _ _
example : probes check_d85f04ec7b55_28 =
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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第二十条　与供热主管部门签订协议的供热企业，应当具备下列条件：
（一）可靠、稳定的热源和符合要求的供热设施；
（二）与供热规模相适应的资金和经培训具有相应资格的从业人员；
（三）规范的经营管理制度、操作规程、服务标准和应急保障措施；
（四）供热能耗指标和污染物排放指标达到国家和省、市规定的标准；
（五）法律、法规规定的其他条件。
全部条件 · 「与供热主管部门签订协议的供热企业，应当具备下列条件：」
-/
def check_d85f04ec7b55_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d85f04ec7b55_20 (x1 x2 x3 x4 x5 : Bool) :
    check_d85f04ec7b55_20 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d85f04ec7b55_20, and_assoc]
example : (check_d85f04ec7b55_20 true true true true true, check_d85f04ec7b55_20 true true true true false, check_d85f04ec7b55_20 false true true true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十一条（节选）　供热主管部门应当按照协议定期对供热企业的供热质量、服务质量、投诉处理、安全生产等情况进行监测分析和运营评价，受理公众对供热企业的投诉。
适用语境与履行义务
-/
def check_d85f04ec7b55_21 : Rule :=
  ⟨"供热主管部门", "供热主管部门", "", "按照协议定期对供热企业的供热质量、服务质量、投诉处理、安全生产等情况进行监测分析和运营评价，受理公众对供热企业的投诉", .duty⟩
theorem rule_d85f04ec7b55_21 (e : Evidence) :
    review check_d85f04ec7b55_21 e = outcome check_d85f04ec7b55_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85f04ec7b55_21.context = .yes ∧ e.party check_d85f04ec7b55_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85f04ec7b55_21.action = .yes ∧ qualification check_d85f04ec7b55_21 e = .yes :=
  review_iff check_d85f04ec7b55_21 e
example : tests check_d85f04ec7b55_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十二条（节选）　供热企业应当按照协议约定供热，并履行下列义务：（一）按照国家安全生产法律法规和行业安全生产标准规范组织安全生产；（二）为热用户提供符合标准的产品和服务；（三）建设供热计量温控一体化远程智能调控技术平台，实现热源、热网、换热站在线监测和自动调节，并按照规定上报或者共享相关数据；（四）建立热用户室内温度抽测制度，定期对热用户室内温度进行检测，并将抽测计划和检测数据报供热主管部门；（五）建立供热设施巡检制度，对供热设施进行管理、维护和检修，保证完好；（六）对高温、高压等供热设施，设置安全警示标志；（七）公示服务内容、服务标准、办事程序、收费标准、收费依据和服务电话，在供热期间实行二十四小时值班，及时处理投诉、意见和建议；（八）接受供热主管部门的监督检查；（九）法律、法规规定的其他义务。
清单义务适用
-/
def check_d85f04ec7b55_22 : Rule := ⟨.duty, "供热企业应当按照协议约定供热，并履行下列义务：", ["按照国家安全生产法律法规和行业安全生产标准规范组织安全生产", "为热用户提供符合标准的产品和服务", "建设供热计量温控一体化远程智能调控技术平台，实现热源、热网、换热站在线监测和自动调节，并按照规定上报或者共享相关数据", "建立热用户室内温度抽测制度，定期对热用户室内温度进行检测，并将抽测计划和检测数据报供热主管部门", "建立供热设施巡检制度，对供热设施进行管理、维护和检修，保证完好", "对高温、高压等供热设施，设置安全警示标志", "公示服务内容、服务标准、办事程序、收费标准、收费依据和服务电话，在供热期间实行二十四小时值班，及时处理投诉、意见和建议", "接受供热主管部门的监督检查", "法律、法规规定的其他义务"]⟩
theorem rule_d85f04ec7b55_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_d85f04ec7b55_22.items[k]? = some s) (a : eligible e s) :
    review check_d85f04ec7b55_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d85f04ec7b55_22 e k s h a
example : tests check_d85f04ec7b55_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第二十三条　供热企业不得有下列行为：
（一）不按照规定时间供热；
（二）不定期检修设备；
（三）发生突发事故不及时抢修；
（四）擅自中断或者停止供热；
（五）擅自超范围供热；
（六）法律、法规规定的其他影响供热质量、安全的行为。
禁止行为 · 「供热企业不得有下列行为：」
-/
def check_d85f04ec7b55_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d85f04ec7b55_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d85f04ec7b55_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d85f04ec7b55_23, and_assoc]
example : (check_d85f04ec7b55_23 false false false false false false, check_d85f04ec7b55_23 false false false false false true, check_d85f04ec7b55_23 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十五条（节选）　供用热合同应当载明供热时间、质量、价格、计费及结算方式、双方权利和义务、纠纷处理方式等内容。
登记备案要求
-/
def check_d85f04ec7b55_25 : Rule := ⟨"供用热合同", none, "", none, .register, "载明", "供热时间、质量、价格、计费及结算方式、双方权利和义务、纠纷处理方式等内容"⟩
theorem rule_d85f04ec7b55_25 (e : Evidence) :
    review check_d85f04ec7b55_25 e = .missing ↔ gap check_d85f04ec7b55_25 e :=
  gap_iff check_d85f04ec7b55_25 e
example : tests check_d85f04ec7b55_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十六条（节选）　市供热主管部门可以根据气候异常情况提出调整方案，经市人民政府批准后公布实施。
许可条件与依据
-/
def check_d85f04ec7b55_26 : Rule := ⟨.may, none, some "市供热主管部门", .basis "根据气候异常情况提出调整方案", "经市人民政府批准后公布实施"⟩
theorem rule_d85f04ec7b55_26 (e : Evidence) :
    review check_d85f04ec7b55_26 e = .allowed ↔ established check_d85f04ec7b55_26 e :=
  established_iff check_d85f04ec7b55_26 e
example : tests check_d85f04ec7b55_26 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十七条（节选）　热用户对供热企业的测温结果有异议的，可以委托有资质的检测机构进行检测，检测费用由责任方承担。
许可条件与完整事项
-/
def check_d85f04ec7b55_27 : Rule := ⟨.may, some "热用户对供热企业的测温结果有异议的", none, .none, "委托有资质的检测机构进行检测，检测费用由责任方承担"⟩
theorem rule_d85f04ec7b55_27 (e : Evidence) :
    review check_d85f04ec7b55_27 e = .allowed ↔ established check_d85f04ec7b55_27 e :=
  established_iff check_d85f04ec7b55_27 e
example : tests check_d85f04ec7b55_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第二十九条（节选）　热用户室内供热温度因下列情形不达标的，供热企业可以按照供用热合同约定不予退还热费：（一）铺设、安装室内供热设施不符合技术规程或者设计标准的；（二）室内装修材料或者其他设施严重遮挡散热器，影响供热效果的；
按引导语核对前两项的归属
-/
def check_d85f04ec7b55_29 : Rule :=
  ⟨"热用户室内供热温度因下列情形不达标的，供热企业可以按照供用热合同约定不予退还热费", .member, "铺设、安装室内供热设施不符合技术规程或者设计标准的", "室内装修材料或者其他设施严重遮挡散热器，影响供热效果的"⟩
theorem rule_d85f04ec7b55_29 (e : Evidence) (i : Position) :
    review check_d85f04ec7b55_29 e i = .listed ↔
    e.applies check_d85f04ec7b55_29 i (words check_d85f04ec7b55_29 i) = .yes ∧
    e.fact check_d85f04ec7b55_29 i (words check_d85f04ec7b55_29 i) = .yes :=
  positive_iff check_d85f04ec7b55_29 e i
example : tests check_d85f04ec7b55_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十四条（节选）　未经供热企业同意，任何单位和个人不得有下列妨碍供热设施正常运行的行为：（一）接入供热管道；（二）开启入户供热阀门；
按引导语核对前两项的归属
-/
def check_d85f04ec7b55_34 : Rule :=
  ⟨"未经供热企业同意，任何单位和个人不得有下列妨碍供热设施正常运行的行为", .member, "接入供热管道", "开启入户供热阀门"⟩
theorem rule_d85f04ec7b55_34 (e : Evidence) (i : Position) :
    review check_d85f04ec7b55_34 e i = .listed ↔
    e.applies check_d85f04ec7b55_34 i (words check_d85f04ec7b55_34 i) = .yes ∧
    e.fact check_d85f04ec7b55_34 i (words check_d85f04ec7b55_34 i) = .yes :=
  positive_iff check_d85f04ec7b55_34 e i
example : tests check_d85f04ec7b55_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十条（节选）　供热企业应当编制供热安全事故应急预案，
编制文件
-/
def check_d85f04ec7b55_30 : Rule := ⟨.compile, "供热企业", "供热安全事故应急预案"⟩
theorem rule_d85f04ec7b55_30 (e : Evidence) :
    review check_d85f04ec7b55_30 e = .missing ↔ gap check_d85f04ec7b55_30 e :=
  gap_iff check_d85f04ec7b55_30 e
example : tests check_d85f04ec7b55_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十一条（节选）　供热价格实行政府定价，由价格主管部门提出方案，
制定编制主体
-/
def check_d85f04ec7b55_31 : Rule := ⟨"供热价格实行政府定价，", "价格主管部门", .prepare, "提出方案", false, false⟩
theorem rule_d85f04ec7b55_31 (e : Evidence) :
    review check_d85f04ec7b55_31 e = .missing ↔ gap check_d85f04ec7b55_31 e :=
  gap_iff check_d85f04ec7b55_31 e
example : tests check_d85f04ec7b55_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十二条（节选）　热用户应当按照供用热合同约定交纳用热费。
依规办理核对
-/
def check_d85f04ec7b55_32 : Rule := ⟨"热用户", none, .applyRule, "供用热合同约定",
    "供用热合同约定", [], some "交纳用热费"⟩
theorem rule_d85f04ec7b55_32 (e : Evidence) :
    review check_d85f04ec7b55_32 e = .unmet ↔ gap check_d85f04ec7b55_32 e :=
  gap_iff check_d85f04ec7b55_32 e
example : tests check_d85f04ec7b55_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第三十三条　连续停止供热超过二十四小时的，供热企业应当提前二日告知热用户；发生突发事故，供热企业应当在组织抢修的同时，公告维修进度和注意事项。
提前量 · 「提前二日」
-/
def check_d85f04ec7b55_33 := leadDifference 2
theorem rule_d85f04ec7b55_33 (actual : Nat) : check_d85f04ec7b55_33 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_d85f04ec7b55_33 1, check_d85f04ec7b55_33 2, check_d85f04ec7b55_33 3) = (-1, 0, 1) := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十五条（节选）　热用户室内供热设施发生泄漏等紧急情况，严重影响公共安全或者其他用户利益，供热企业应当立即采取应急措施；
立即办理
-/
def check_d85f04ec7b55_35 : Rule := ⟨.time, "热用户室内供热设施发生泄漏等紧急情况，严重影响公共安全或者其他用户利益，供热企业", "立即", "采取应急措施"⟩
theorem rule_d85f04ec7b55_35 (e : Evidence) :
    review check_d85f04ec7b55_35 e = .complete ↔ fulfilled check_d85f04ec7b55_35 e :=
  complete_iff check_d85f04ec7b55_35 e
example : tests check_d85f04ec7b55_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d85f04ec7b55_36 : Rule := ⟨"d85f04ec7b55_36", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d85f04ec7b55_36 (x : Evidence) :
    review check_d85f04ec7b55_36 x = .follow ↔ supported check_d85f04ec7b55_36 x :=
  supported_iff check_d85f04ec7b55_36 x
example : tests check_d85f04ec7b55_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第三十七条（节选）　违反本条例第十二条第一款规定，供热工程未组织竣工验收、竣工验收不合格交付使用或者对不合格的供热工程按照合格工程验收的，由供热主管部门责令改正，
责令事项核对
-/
def check_d85f04ec7b55_37 : Rule := ⟨"违反本条例第十二条第一款规定，供热工程未组织竣工验收、竣工验收不合格交付使用或者对不合格的供热工程按照合格工程验收的", "供热主管部门", "", .unmarked, "改正"⟩
theorem rule_d85f04ec7b55_37 (e : Evidence) :
    review check_d85f04ec7b55_37 e = .matched ↔ matched check_d85f04ec7b55_37 e :=
  matched_iff check_d85f04ec7b55_37 e
example : tests check_d85f04ec7b55_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第三十八条　违反本条例第十七条第一款规定，施工可能危害供热设施安全而未与供热企业协商制定安全保护施工方案并采取相应安全保护措施后施工的，由供热主管部门责令限期改正，并对建设单位处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d85f04ec7b55_38 := inBand 500000 5000000
theorem rule_d85f04ec7b55_38 (fen : Nat) :
    check_d85f04ec7b55_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d85f04ec7b55_38 499999, check_d85f04ec7b55_38 500000, check_d85f04ec7b55_38 5000000, check_d85f04ec7b55_38 5000001) =
    (false, true, true, false) := by decide

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第三十九条　违反本条例第十八条规定，危害供热设施安全的，由供热主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下罚款，对个人处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_d85f04ec7b55_39 := inBand 3000000 10000000
theorem rule_d85f04ec7b55_39 (fen : Nat) :
    check_d85f04ec7b55_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_d85f04ec7b55_39 2999999, check_d85f04ec7b55_39 3000000, check_d85f04ec7b55_39 10000000, check_d85f04ec7b55_39 10000001) =
    (false, true, true, false) := by decide

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第四十条　违反本条例第二十三条规定，供热企业的行为影响供热质量、安全的，由供热主管部门责令改正，处五千元以上三万元以下罚款；造成严重后果的，处三万元以上十五万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_d85f04ec7b55_40 := inBand 500000 3000000
theorem rule_d85f04ec7b55_40 (fen : Nat) :
    check_d85f04ec7b55_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d85f04ec7b55_40 499999, check_d85f04ec7b55_40 500000, check_d85f04ec7b55_40 3000000, check_d85f04ec7b55_40 3000001) =
    (false, true, true, false) := by decide

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文
第四十一条　违反本条例第三十四条规定，妨碍供热设施正常运行的，由供热主管部门责令限期改正，逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d85f04ec7b55_41 := inBand 1000000 5000000
theorem rule_d85f04ec7b55_41 (fen : Nat) :
    check_d85f04ec7b55_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d85f04ec7b55_41 999999, check_d85f04ec7b55_41 1000000, check_d85f04ec7b55_41 5000000, check_d85f04ec7b55_41 5000001) =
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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d85f04ec7b55_42 : Rule := ⟨"d85f04ec7b55_42", .criminal, "构成犯罪的"⟩
theorem rule_d85f04ec7b55_42 (x : Evidence) :
    review check_d85f04ec7b55_42 x = .criminal ↔ supported check_d85f04ec7b55_42 x :=
  supported_iff check_d85f04ec7b55_42 x
example : tests check_d85f04ec7b55_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d85f04ec7b55_43 : Rule := ⟨"d85f04ec7b55_43", .criminal, "构成犯罪的"⟩
theorem rule_d85f04ec7b55_43 (x : Evidence) :
    review check_d85f04ec7b55_43 x = .criminal ↔ supported check_d85f04ec7b55_43 x :=
  supported_iff check_d85f04ec7b55_43 x
example : tests check_d85f04ec7b55_43 =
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

/- 《徐州市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f390f89e686a
原文节选
第四十四条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d85f04ec7b55_44 := reached 20251001
theorem rule_d85f04ec7b55_44 (d : Nat) (h : check_d85f04ec7b55_44 d) (later : Nat) (le : d ≤ later) :
    check_d85f04ec7b55_44 later := reached_later h le
example : ¬ check_d85f04ec7b55_44 20250930 ∧ check_d85f04ec7b55_44 20251001 := by
  unfold check_d85f04ec7b55_44 reached
  decide

end LocalLaw.Supplement
