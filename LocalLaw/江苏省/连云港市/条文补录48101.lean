import LocalLaw.Activities
import LocalLaw.ApplicationRoutes
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.Conditional
import LocalLaw.ConsequenceChecks
import LocalLaw.Criteria
import LocalLaw.DefinedSubjects
import LocalLaw.DraftingContext
import LocalLaw.ExternalChoices
import LocalLaw.JointSteps
import LocalLaw.JointTasks
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.PolicyScope
import LocalLaw.QualifiedConduct
import LocalLaw.Reach
import LocalLaw.Referrals

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第一条（节选）　为了加强住宅小区装饰装修管理，维护公共安全、公共利益，打造宜居生活环境，根据《中华人民共和国建筑法》《建设工程质量管理条例》《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_08600ec1fe44_1 : Rule :=
  ⟨"加强住宅小区装饰装修管理，维护公共安全、公共利益，打造宜居生活环境", ["中华人民共和国建筑法", "建设工程质量管理条例", "江苏省物业管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_08600ec1fe44_1 (e : Point → Fact) :
    review check_08600ec1fe44_1 e = .consistent ↔
    e (.aim check_08600ec1fe44_1.purpose) = .yes ∧ e (.localFacts check_08600ec1fe44_1.locality) = .yes ∧
    (∀ s ∈ check_08600ec1fe44_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08600ec1fe44_1.general, e (.general s) = .yes) :=
  consistent_iff check_08600ec1fe44_1 e
example : tests check_08600ec1fe44_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二条（节选）　本市行政区域住宅小区内的建筑物装饰装修活动及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_08600ec1fe44_2 : Rule :=
  ⟨none, "本市行政区域住宅小区内的建筑物装饰装修活动及其监督管理", .direct, "本条例", false⟩
theorem rule_08600ec1fe44_2 (e : Evidence) :
    review check_08600ec1fe44_2 e = expected check_08600ec1fe44_2 ↔ applies check_08600ec1fe44_2 e :=
  conclusion_iff check_08600ec1fe44_2 e
example : tests check_08600ec1fe44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第三条（节选）　本条例所称装饰装修，是指住宅小区装修人以及装饰装修业务承揽人使用装饰装修材料对住宅小区内建筑物的内外表面以及空间进行修饰处理的活动。
定义的属类与限定语核对
-/
def check_08600ec1fe44_3 : Rule :=
  ⟨"装饰装修", "住宅小区装修人以及装饰装修业务承揽人使用装饰装修材料对住宅小区内建筑物的内外表面以及空间进行修饰处理", "活动", []⟩
theorem rule_08600ec1fe44_3 (e : Evidence) :
    review check_08600ec1fe44_3 e = .matched ↔ fits check_08600ec1fe44_3 e :=
  matched_iff check_08600ec1fe44_3 e
example : tests check_08600ec1fe44_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第四条（节选）　鼓励住宅小区装饰装修采用安全实用、环保节能的新技术、新材料、新工艺，积极推广应用装配式内装修技术。
政策表述与事项
-/
def check_08600ec1fe44_4 : Rule := ⟨"", [.encourage], .none, "住宅小区装饰装修采用安全实用、环保节能的新技术、新材料、新工艺，积极推广应用装配式内装修技术"⟩
theorem rule_08600ec1fe44_4 (e : Evidence) (cs : List Claim) :
    review check_08600ec1fe44_4 e cs = .matchesText ↔ applies check_08600ec1fe44_4 e cs :=
  matches_iff check_08600ec1fe44_4 e cs
example : tests check_08600ec1fe44_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第五条（节选）　自然资源和规划、生态环境、城市管理、市场监督管理、公安、消防救援、应急管理等部门和机构按照各自职责，做好住宅小区装饰装修相关工作。
职责分工事项
-/
def check_08600ec1fe44_5 : Rule := ⟨.allocated, "自然资源和规划、生态环境、城市管理、市场监督管理、公安、消防救援、应急管理等部门和机构", "做好住宅小区装饰装修相关工作"⟩
theorem rule_08600ec1fe44_5 (x : Record) :
    assess check_08600ec1fe44_5 x = .missing ↔
      x.inScope check_08600ec1fe44_5.office check_08600ec1fe44_5.matter = .yes ∧
      allocation check_08600ec1fe44_5 x = .yes ∧ x.performed check_08600ec1fe44_5.office check_08600ec1fe44_5.matter = .no :=
  missing_iff _ _
example : tests check_08600ec1fe44_5 =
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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第六条（节选）　市、县（区）住房和城乡建设部门应当加强对装饰装修行业协会的指导，推进行业自律。
并列两项任务
-/
def check_08600ec1fe44_6 : Rule := ⟨"市、县（区）住房和城乡建设部门", "加强对装饰装修行业协会的指导", "推进行业自律", []⟩
theorem rule_08600ec1fe44_6 (x : Record) :
    review check_08600ec1fe44_6 x = .missing ↔ gap check_08600ec1fe44_6 x :=
  missing_iff check_08600ec1fe44_6 x
example : tests check_08600ec1fe44_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第七条（节选）　本市各级人民政府以及相关部门、街道办事处、村（居）民委员会和物业服务企业应当加强装饰装修安全管理的普法宣传，提高装修人和社会公众的法律意识和质量安全意识。
并列两项任务
-/
def check_08600ec1fe44_7 : Rule := ⟨"本市各级人民政府以及相关部门、街道办事处、村（居）民委员会和物业服务企业", "加强装饰装修安全管理的普法宣传", "提高装修人和社会公众的法律意识和质量安全意识", []⟩
theorem rule_08600ec1fe44_7 (x : Record) :
    review check_08600ec1fe44_7 x = .missing ↔ gap check_08600ec1fe44_7 x :=
  missing_iff check_08600ec1fe44_7 x
example : tests check_08600ec1fe44_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第八条（节选）　非所有权人对房屋进行装饰装修的，应当取得房屋所有权人的书面同意，合同另有约定的除外。
另有约定例外核对
-/
def check_08600ec1fe44_8 : Rule :=
  ⟨"非所有权人对房屋进行装饰装修的，应当取得房屋所有权人的书面同意，", "合同另有约定", "的除外", .agreement, [], false⟩
theorem rule_08600ec1fe44_8 (e : Evidence) :
    review check_08600ec1fe44_8 e = branch check_08600ec1fe44_8 ↔ matched check_08600ec1fe44_8 e :=
  branch_iff check_08600ec1fe44_8 e
example : tests check_08600ec1fe44_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第九条　住宅小区装饰装修活动中，禁止实施下列行为：
（一）擅自变动房屋楼盖、墙体、支撑等建筑主体和承重结构；
（二）违反防水标准将没有防水要求的房间或者阳台改为卫生间、厨房间；
（三）穿层、下挖拓展使用空间或者改变原外观设计；
（四）拆除连接阳台的砖、混凝土墙体；
（五）擅自拆除楼面保温隔声系统；
（六）损害住宅小区公共节能设施和无障碍设施；
（七）侵占住宅小区公共空间或者损害公共部位和设施；
（八）其他影响住宅小区建筑物、构筑物结构或者使用安全的行为。
装饰装修业务承揽人有义务提醒、劝告装修人不得从事装饰装修禁止性行为。
因装饰装修活动造成保温、防水、管道等物业共用部位损坏的，装修人、装饰装修业务承揽人应当依法予以修复和赔偿。
分项禁止 · 「住宅小区装饰装修活动中，禁止实施下列行为：」
-/
def check_08600ec1fe44_9 := review .prohibition 8
theorem rule_08600ec1fe44_9 (xs : List Item) :
    check_08600ec1fe44_9 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_08600ec1fe44_9 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_08600ec1fe44_9 (List.replicate 8 .no) = .clear := by decide
example : check_08600ec1fe44_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_08600ec1fe44_9 (List.replicate 7 .yes) = .wrongCount := by decide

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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十条（节选）　装修人对住宅小区的房屋进行装饰装修的，应当事先告知物业服务企业。
条件义务
-/
def check_08600ec1fe44_10 : Clause := .duty "装修人对住宅小区的房屋进行装饰装修的" "" "事先告知物业服务企业"
theorem rule_08600ec1fe44_10 (f : Key → Fact) :
    evaluate check_08600ec1fe44_10 f = .opposed ↔ Opposed check_08600ec1fe44_10 f :=
  opposed_iff _ _
example : probes check_08600ec1fe44_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十一条（节选）　装修人拒不办理登记手续的，物业服务企业可以按照临时管理规约或者管理规约，限制装饰装修业务承揽人以及施工人员的施工机具、机械设备、材料等进入物业管理区域。
条件授权分支核对
-/
def check_08600ec1fe44_11 : Rule := ⟨"装修人拒不办理登记手续的", .caseFact, "物业服务企业", .permission, "按照临时管理规约或者管理规约，限制装饰装修业务承揽人以及施工人员的施工机具、机械设备、材料等进入物业管理区域"⟩
theorem rule_08600ec1fe44_11 (e : Evidence) :
    favorable (review check_08600ec1fe44_11 e) ↔ supported check_08600ec1fe44_11 e :=
  review_iff check_08600ec1fe44_11 e
example : tests check_08600ec1fe44_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十二条（节选）　装修人应当在住宅小区的显著位置和装饰装修现场张贴装饰装修公示牌，公开装修人以及施工方负责人联系电话、施工时间、监督单位、监督方式等信息。
义务限定核对·时间地点或场合
-/
def check_08600ec1fe44_12 : Rule :=
  ⟨"装修人应当", .occasion, "在住宅小区的显著位置和装饰装修现场张贴装饰装修公示牌，公开装修人以及施工方负责人联系电话、施工时间、监督单位、监督方式等信息"⟩
theorem rule_08600ec1fe44_12 (e : Evidence) :
    (review check_08600ec1fe44_12 e = .matched ↔
      e.scope check_08600ec1fe44_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_08600ec1fe44_12.conduct = .yes ∧ e.qualification check_08600ec1fe44_12.aspect check_08600ec1fe44_12.conduct = .yes) ∧
    (review check_08600ec1fe44_12 e = .wrongQualification ↔
      e.scope check_08600ec1fe44_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_08600ec1fe44_12.conduct = .yes ∧ e.qualification check_08600ec1fe44_12.aspect check_08600ec1fe44_12.conduct = .no) :=
  outcomes check_08600ec1fe44_12 e
example : tests check_08600ec1fe44_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第十三条　物业服务企业在装饰装修管理活动中不得有下列行为：
（一）指派装饰装修业务承揽人或者强行推销装饰装修材料；
（二）违背装修人意愿直接或者间接提供与装饰装修活动相关的有偿服务；
（三）违反约定收取装修保证金、押金等性质的费用；
（四）其他违反法律、法规的行为。
禁止行为 · 「物业服务企业在装饰装修管理活动中不得有下列行为：」
-/
def check_08600ec1fe44_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_08600ec1fe44_13 (x1 x2 x3 x4 : Bool) :
    check_08600ec1fe44_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_08600ec1fe44_13, and_assoc]
example : (check_08600ec1fe44_13 false false false false, check_08600ec1fe44_13 false false false true, check_08600ec1fe44_13 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十四条（节选）　从事住宅小区装饰装修活动，应当遵守安全生产法律、法规
明示的遵守事项与依据
-/
def check_08600ec1fe44_14 : Rule :=
  ⟨"从事住宅小区装饰装修活动，", "安全生产法律、法规", "应当遵守", .direct⟩
theorem rule_08600ec1fe44_14 (e : Evidence) :
    documented check_08600ec1fe44_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_08600ec1fe44_14.matter = .yes ∧
      e.identified check_08600ec1fe44_14.basis = .yes ∧ e.fits check_08600ec1fe44_14.matter check_08600ec1fe44_14.basis = .yes ∧
      condition check_08600ec1fe44_14.mode e = true ∧ e.performed check_08600ec1fe44_14.basis check_08600ec1fe44_14.action = .yes :=
  documented_iff check_08600ec1fe44_14 e
example : tests check_08600ec1fe44_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十五条（节选）　装修人以及装饰装修业务承揽人应当在物业服务企业指定的地点单独存放装饰装修垃圾，不得混入生活垃圾。
同案履行及禁止核对
-/
def check_08600ec1fe44_15 : Rule :=
  ⟨"装修人以及装饰装修业务承揽人应当", "在物业服务企业指定的地点单独存放装饰装修垃圾", "不得", "混入生活垃圾", .mustNot⟩
theorem rule_08600ec1fe44_15 (e : Evidence) :
    review check_08600ec1fe44_15 e = .met ↔ complete check_08600ec1fe44_15 e :=
  met_iff check_08600ec1fe44_15 e
example : tests check_08600ec1fe44_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十七条（节选）　市场监督管理、住房和城乡建设等有关部门应当加强对装饰装修企业监管，
加强工作
-/
def check_08600ec1fe44_17 : Rule := ⟨"市场监督管理、住房和城乡建设等有关部门", .strengthen, "对装饰装修企业监管"⟩
theorem rule_08600ec1fe44_17 (e : Evidence) :
    review check_08600ec1fe44_17 e = .missing ↔ gap check_08600ec1fe44_17 e :=
  gap_iff check_08600ec1fe44_17 e
example : tests check_08600ec1fe44_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十八条（节选）　市住房和城乡建设部门应当建立住宅小区装饰装修监管信息平台，
建立或设立事项
-/
def check_08600ec1fe44_18 : Rule := ⟨.establish, "市住房和城乡建设部门", "住宅小区装饰装修监管信息平台"⟩
theorem rule_08600ec1fe44_18 (e : Evidence) :
    review check_08600ec1fe44_18 e = .missing ↔ gap check_08600ec1fe44_18 e :=
  gap_iff check_08600ec1fe44_18 e
example : tests check_08600ec1fe44_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当建立常态化、网格化巡查制度体系，强化对辖区内住宅小区装饰装修活动的日常监督巡查。
乡镇和街道职责
-/
def check_08600ec1fe44_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立常态化、网格化巡查制度体系，强化对辖区内住宅小区装饰装修活动的日常监督巡查", false⟩
theorem rule_08600ec1fe44_19 (xs : List Entry) :
    review check_08600ec1fe44_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08600ec1fe44_19 x :=
  witness _ _
example : tests check_08600ec1fe44_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十条（节选）　属于乡镇人民政府、街道办事处职责范围的，应当及时处理；
分句条件义务
-/
def check_08600ec1fe44_20 : Branch := ⟨.d, "属于乡镇人民政府、街道办事处职责范围的", "", "及时处理", ""⟩
theorem rule_08600ec1fe44_20 (e) :
    evaluate check_08600ec1fe44_20 e = .opposed ↔ Violated check_08600ec1fe44_20 e :=
  conflict_iff _ _
example : tests check_08600ec1fe44_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_08600ec1fe44_21 : Rule := ⟨"08600ec1fe44_21", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_08600ec1fe44_21 (x : Evidence) :
    review check_08600ec1fe44_21 x = .follow ↔ supported check_08600ec1fe44_21 x :=
  supported_iff check_08600ec1fe44_21 x
example : tests check_08600ec1fe44_21 =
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

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第二十二条　违反本条例第九条第一款第（一）项规定，擅自变动房屋楼盖、墙体、支撑等建筑主体和承重结构的，由住房和城乡建设部门责令改正，对装修人处五万元以上十万元以下罚款。
违反本条例第九条第一款第（二）（四）项规定，违反防水标准将没有防水要求的房间或者阳台改为卫生间、厨房间，或者拆除连接阳台的砖、混凝土墙体的，由住房和城乡建设部门责令改正；拒不改正的，对装饰装修业务承揽人处一千元以上一万元以下罚款，对装修人处五百元以上一千元以下罚款。
违反本条例第九条第一款第（三）项规定，穿层、下挖拓展使用空间或者改变原外观设计的，由城市管理部门责令改正，依照城乡规划等有关法律、法规规定处理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_08600ec1fe44_22 := inBand 5000000 10000000
theorem rule_08600ec1fe44_22 (fen : Nat) :
    check_08600ec1fe44_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_08600ec1fe44_22 4999999, check_08600ec1fe44_22 5000000, check_08600ec1fe44_22 10000000, check_08600ec1fe44_22 10000001) =
    (false, true, true, false) := by decide

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第二十三条　违反本条例第十一条第二款规定，拒不办理登记手续进行装饰装修活动的，由住房和城乡建设部门责令改正；拒不改正的，对装修人处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_08600ec1fe44_23 := inBand 50000 100000
theorem rule_08600ec1fe44_23 (fen : Nat) :
    check_08600ec1fe44_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_08600ec1fe44_23 49999, check_08600ec1fe44_23 50000, check_08600ec1fe44_23 100000, check_08600ec1fe44_23 100001) =
    (false, true, true, false) := by decide

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第二十四条　违反本条例第十条第一款、第十九条第二款规定，未告知装饰装修禁止行为和注意事项，或者未按规定进行现场巡查和抽查的，由住房和城乡建设部门责令限期改正；逾期未改正的，给予警告，处五百元以上二千元以下罚款。
违反本条例第十三条规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_08600ec1fe44_24 := inBand 50000 200000
theorem rule_08600ec1fe44_24 (fen : Nat) :
    check_08600ec1fe44_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_08600ec1fe44_24 49999, check_08600ec1fe44_24 50000, check_08600ec1fe44_24 200000, check_08600ec1fe44_24 200001) =
    (false, true, true, false) := by decide

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文
第二十五条　违反本条例第十六条规定，住宅小区装饰装修活动未在限定的作业时间内进行、未采取有效措施避免或者减轻对周围居民造成噪声污染的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_08600ec1fe44_25 := inBand 20000 100000
theorem rule_08600ec1fe44_25 (fen : Nat) :
    check_08600ec1fe44_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_08600ec1fe44_25 19999, check_08600ec1fe44_25 20000, check_08600ec1fe44_25 100000, check_08600ec1fe44_25 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十六条（节选）　装修人阻碍行政执法人员依法对住宅小区装饰装修工程进行监督巡查，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_08600ec1fe44_26 : Rule :=
  ⟨"装修人阻碍行政执法人员依法对住宅小区装饰装修工程进行监督巡查，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_08600ec1fe44_26 (e : Evidence) :
    inspectCase check_08600ec1fe44_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08600ec1fe44_26.situation = .yes ∧ e.responseScope check_08600ec1fe44_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08600ec1fe44_26.branch e = .yes ∧
    e.record check_08600ec1fe44_26.branch check_08600ec1fe44_26.response = .yes :=
  documented_iff check_08600ec1fe44_26 e
example : tests check_08600ec1fe44_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08600ec1fe44_27 : Rule := ⟨"08600ec1fe44_27", .criminal, "构成犯罪的"⟩
theorem rule_08600ec1fe44_27 (x : Evidence) :
    review check_08600ec1fe44_27 x = .criminal ↔ supported check_08600ec1fe44_27 x :=
  supported_iff check_08600ec1fe44_27 x
example : tests check_08600ec1fe44_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十八条（节选）　开发园区管理机构依照市人民政府授权，比照县（区）人民政府，负责辖区范围内住宅小区装饰装修活动的监督管理工作。
指定主体实际经办的核对
-/
def check_08600ec1fe44_28 : Rule :=
  ⟨"开发园区管理机构", "开发园区管理机构", "依照市人民政府授权，比照县（区）人民政府，负责辖区范围内住宅小区装饰装修活动的监督管理工作", .routine⟩
theorem rule_08600ec1fe44_28 (e : Evidence) :
    completed check_08600ec1fe44_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_08600ec1fe44_28.scope = .yes ∧
    e.identity check_08600ec1fe44_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_08600ec1fe44_28.office check_08600ec1fe44_28.task = .yes ∧
    e.recorded check_08600ec1fe44_28.office check_08600ec1fe44_28.task = .yes ∧ routeCheck check_08600ec1fe44_28.route e = .yes :=
  completed_iff check_08600ec1fe44_28 e
example : tests check_08600ec1fe44_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《连云港市住宅小区装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc53fd7fb5cef
原文节选
第二十九条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08600ec1fe44_29 := reached 20240501
theorem rule_08600ec1fe44_29 (d : Nat) (h : check_08600ec1fe44_29 d) (later : Nat) (le : d ≤ later) :
    check_08600ec1fe44_29 later := reached_later h le
example : ¬ check_08600ec1fe44_29 20240430 ∧ check_08600ec1fe44_29 20240501 := by
  unfold check_08600ec1fe44_29 reached
  decide

end LocalLaw.Supplement
