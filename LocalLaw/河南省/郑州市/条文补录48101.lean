import LocalLaw.Accountability
import LocalLaw.ActionQualifiers
import LocalLaw.ActionRecords
import LocalLaw.AssignedOffices
import LocalLaw.Authorizations
import LocalLaw.BanRecords
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.CitedRequirements
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.Discretion
import LocalLaw.DutyEvidence
import LocalLaw.FirstTwoItems
import LocalLaw.JointTasks
import LocalLaw.LocalDefinitions
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyScope
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.RecordOrder
import LocalLaw.RecordSets
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.StatedProcedure
import LocalLaw.TerritorialBranches
import LocalLaw.TwinClauses
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第一条（节选）　为了规范轨道交通管理，保障轨道交通安全，维护轨道交通各方主体的合法权益，促进轨道交通事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b8ba3cd9a1d_1 : Rule :=
  ⟨"规范轨道交通管理", "保障轨道交通安全", ["维护轨道交通各方主体的合法权益", "促进轨道交通事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7b8ba3cd9a1d_1 (e : Evidence) :
    review check_7b8ba3cd9a1d_1 e = .allSupported ↔ aligned check_7b8ba3cd9a1d_1 e :=
  allSupported_iff check_7b8ba3cd9a1d_1 e
example : tests check_7b8ba3cd9a1d_1 =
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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二条（节选）　本市行政区域内轨道交通的规划、建设、管理、运营、安全及其相关活动，适用本条例。
地域与主事项核对
-/
def check_7b8ba3cd9a1d_2 : Rule := ⟨"本市行政区域内", "轨道交通的规划、建设、管理、运营、安全及其相关活动", none⟩
theorem rule_7b8ba3cd9a1d_2 (e : Evidence) :
    matched (review check_7b8ba3cd9a1d_2 e) ↔ (e check_7b8ba3cd9a1d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7b8ba3cd9a1d_2).excluded = .no ∧
      ((e check_7b8ba3cd9a1d_2).primary "轨道交通的规划、建设、管理、运营、安全及其相关活动" = .yes ∨ extensionFact check_7b8ba3cd9a1d_2 (e check_7b8ba3cd9a1d_2) = .yes) :=
  review_iff check_7b8ba3cd9a1d_2 e
example : tests check_7b8ba3cd9a1d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三条（节选）　轨道交通应当遵循统筹规划、优先发展、配套建设、安全运营、规范服务的原则。
并列原则核对
-/
def check_7b8ba3cd9a1d_3 : Rule := ⟨.principles, "轨道交通", "遵循", "统筹规划", ["优先发展", "配套建设", "安全运营", "规范服务"]⟩
theorem rule_7b8ba3cd9a1d_3 (e : Evidence) :
    review check_7b8ba3cd9a1d_3 e = .unmet ↔ gap check_7b8ba3cd9a1d_3 e :=
  gap_iff check_7b8ba3cd9a1d_3 e
example : tests check_7b8ba3cd9a1d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四条（节选）　市人民政府应当加强对轨道交通工作的统一领导，建立轨道交通综合协调机制，统筹解决轨道交通规划、建设、管理、运营、安全等重大事项。
并列三项任务
-/
def check_7b8ba3cd9a1d_4 : Rule := ⟨"市人民政府", "加强对轨道交通工作的统一领导", "建立轨道交通综合协调机制", ["统筹解决轨道交通规划、建设、管理、运营、安全等重大事项"]⟩
theorem rule_7b8ba3cd9a1d_4 (x : Record) :
    review check_7b8ba3cd9a1d_4 x = .missing ↔ gap check_7b8ba3cd9a1d_4 x :=
  missing_iff check_7b8ba3cd9a1d_4 x
example : tests check_7b8ba3cd9a1d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五条（节选）　电力、供水、通信等相关单位应当保障轨道交通正常建设、运营需要。
正向行为及其限定核对
-/
def check_7b8ba3cd9a1d_5 : Rule :=
  ⟨"电力、供水、通信等相关单位", .duty, none, "保障", "轨道交通正常建设、运营需要"⟩
theorem rule_7b8ba3cd9a1d_5 (e : Evidence) :
    review check_7b8ba3cd9a1d_5 e = .fulfilled ∨ review check_7b8ba3cd9a1d_5 e = .exercised ∨
      review check_7b8ba3cd9a1d_5 e = .prohibited ↔ occurred check_7b8ba3cd9a1d_5 e :=
  event_iff check_7b8ba3cd9a1d_5 e
example : tests check_7b8ba3cd9a1d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第九条（节选）　自然资源和规划行政主管部门应当做好轨道交通沿线及车站周边用地的控制管理和合理开发利用。
正向行为及其限定核对
-/
def check_7b8ba3cd9a1d_9 : Rule :=
  ⟨"自然资源和规划行政主管部门", .duty, none, "做好", "轨道交通沿线及车站周边用地的控制管理和合理开发利用"⟩
theorem rule_7b8ba3cd9a1d_9 (e : Evidence) :
    review check_7b8ba3cd9a1d_9 e = .fulfilled ∨ review check_7b8ba3cd9a1d_9 e = .exercised ∨
      review check_7b8ba3cd9a1d_9 e = .prohibited ↔ occurred check_7b8ba3cd9a1d_9 e :=
  event_iff check_7b8ba3cd9a1d_9 e
example : tests check_7b8ba3cd9a1d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第六条（节选）　鼓励企业和其他经济组织投资及参与轨道交通建设和运营管理，并依法保护其合法权益。
政策表述与事项
-/
def check_7b8ba3cd9a1d_6 : Rule := ⟨"", [.encourage], .none, "企业和其他经济组织投资及参与轨道交通建设和运营管理，并依法保护其合法权益"⟩
theorem rule_7b8ba3cd9a1d_6 (e : Evidence) (cs : List Claim) :
    review check_7b8ba3cd9a1d_6 e cs = .matchesText ↔ applies check_7b8ba3cd9a1d_6 e cs :=
  matches_iff check_7b8ba3cd9a1d_6 e cs
example : tests check_7b8ba3cd9a1d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第七条（节选）　确需变更的，应当按照原审批程序报经批准。
分句条件义务
-/
def check_7b8ba3cd9a1d_7 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报经批准", ""⟩
theorem rule_7b8ba3cd9a1d_7 (e) :
    evaluate check_7b8ba3cd9a1d_7 e = .opposed ↔ Violated check_7b8ba3cd9a1d_7 e :=
  conflict_iff _ _
example : tests check_7b8ba3cd9a1d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十二条（节选）　轨道交通沿线及车站周边用地涉及规划控制区且尚未出让或者划拨的，市自然资源和规划行政主管部门应当将轨道交通的整体规划设计要求纳入土地的规划设计条件；
分句条件义务
-/
def check_7b8ba3cd9a1d_12 : Branch := ⟨.d, "轨道交通沿线及车站周边用地涉及规划控制区且尚未出让或者划拨的", "市自然资源和规划行政主管部门", "将轨道交通的整体规划设计要求纳入土地的规划设计条件", ""⟩
theorem rule_7b8ba3cd9a1d_12 (e) :
    evaluate check_7b8ba3cd9a1d_12 e = .opposed ↔ Violated check_7b8ba3cd9a1d_12 e :=
  conflict_iff _ _
example : tests check_7b8ba3cd9a1d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十九条（节选）　超程乘车的，应当补交超过部分的票款。
分句条件义务
-/
def check_7b8ba3cd9a1d_29 : Branch := ⟨.d, "超程乘车的", "", "补交超过部分的票款", ""⟩
theorem rule_7b8ba3cd9a1d_29 (e) :
    evaluate check_7b8ba3cd9a1d_29 e = .opposed ↔ Violated check_7b8ba3cd9a1d_29 e :=
  conflict_iff _ _
example : tests check_7b8ba3cd9a1d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第八条（节选）　编制轨道交通规划，应当按照规定广泛征求专家、社会公众、沿线县（市）、区人民政府、郑州航空港经济综合实验区、郑东新区和各开发区管理委员会以及有关单位的意见。
适用语境与履行义务
-/
def check_7b8ba3cd9a1d_8 : Rule :=
  ⟨"编制轨道交通规划", "编制轨道交通规划", "", "按照规定广泛征求专家、社会公众、沿线县（市）、区人民政府、郑州航空港经济综合实验区、郑东新区和各开发区管理委员会以及有关单位的意见", .duty⟩
theorem rule_7b8ba3cd9a1d_8 (e : Evidence) :
    review check_7b8ba3cd9a1d_8 e = outcome check_7b8ba3cd9a1d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_8.context = .yes ∧ e.party check_7b8ba3cd9a1d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_8.action = .yes ∧ qualification check_7b8ba3cd9a1d_8 e = .yes :=
  review_iff check_7b8ba3cd9a1d_8 e
example : tests check_7b8ba3cd9a1d_8 =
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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十条（节选）　规划控制区用地范围内，自然资源和规划行政主管部门在办理土地出让（划拨）手续和建设工程规划许可、城乡建设行政主管部门在办理建设工程施工许可时，应当书面征求轨道交通经营单位的意见。
书面方式
-/
def check_7b8ba3cd9a1d_10 : Rule := ⟨.written, "规划控制区用地范围内，自然资源和规划行政主管部门在办理土地出让（划拨）手续和建设工程规划许可、城乡建设行政主管部门在办理建设工程施工许可时，", "书面", "征求轨道交通经营单位的意见"⟩
theorem rule_7b8ba3cd9a1d_10 (e : Evidence) :
    review check_7b8ba3cd9a1d_10 e = .complete ↔ fulfilled check_7b8ba3cd9a1d_10 e :=
  complete_iff check_7b8ba3cd9a1d_10 e
example : tests check_7b8ba3cd9a1d_10 =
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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十一条（节选）　轨道交通建设使用地下空间的，不得损害已设立的用益物权。
条件禁止
-/
def check_7b8ba3cd9a1d_11 : Clause := .ban "轨道交通建设使用地下空间的" "" "损害已设立的用益物权"
theorem rule_7b8ba3cd9a1d_11 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_11 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_11 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十三条（节选）　轨道交通建设需要征收土地、房屋及其他建筑物、构筑物的，按照有关法律、法规的规定进行，并依法予以补偿。
两类引用要求核对
-/
def check_7b8ba3cd9a1d_13 : Rule :=
  ⟨"轨道交通建设需要征收土地、房屋及其他建筑物、构筑物的，", "按照有关法律、法规的规定", .laws, (some .regulations), "进行，并依法予以补偿"⟩
theorem rule_7b8ba3cd9a1d_13 (e : Evidence) :
    review check_7b8ba3cd9a1d_13 e = .conforms ↔ aligned check_7b8ba3cd9a1d_13 e :=
  aligned_iff check_7b8ba3cd9a1d_13 e
example : tests check_7b8ba3cd9a1d_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十四条（节选）　轨道交通建设需要使用建筑物、构筑物、人防工程及管线等工程档案资料，相关行政管理部门、产权单位（管理单位）应当如实提供。
履行方式限定核对
-/
def check_7b8ba3cd9a1d_14 : Rule :=
  ⟨"轨道交通建设需要使用建筑物、构筑物、人防工程及管线等工程档案资料，相关行政管理部门、产权单位（管理单位）应当", "提供", .truthful, none⟩
theorem rule_7b8ba3cd9a1d_14 (e : Evidence) :
    review check_7b8ba3cd9a1d_14 e = .met ↔ fulfilled check_7b8ba3cd9a1d_14 e :=
  met_iff check_7b8ba3cd9a1d_14 e
example : tests check_7b8ba3cd9a1d_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十五条（节选）　因轨道交通建设需要迁移绿化或者迁改管线、公共交通、公共消防、公共照明、环卫等市政基础设施的，由相应产权单位（管理单位）组织实施，
明示承办与办理环节
-/
def check_7b8ba3cd9a1d_15 : Rule :=
  ⟨"因轨道交通建设需要迁移绿化或者迁改管线、公共交通、公共消防、公共照明、环卫等市政基础设施的，", false, .organization, "相应产权单位（管理单位）组织", .operation, "实施"⟩
theorem rule_7b8ba3cd9a1d_15 (e : Evidence) :
    review check_7b8ba3cd9a1d_15 e = .matched ↔ confirmed check_7b8ba3cd9a1d_15 e :=
  matched_iff check_7b8ba3cd9a1d_15 e
example : tests check_7b8ba3cd9a1d_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十五条（节选）　轨道交通经营单位违反本条例第十七条第一款规定，在建设期间未对轨道交通沿线建筑物、构筑物、管线以及其他设施进行调查、监测，未采取措施减少或者避免施工影响，由市城乡建设行政主管部门责令限期改正，
明示承办与办理环节
-/
def check_7b8ba3cd9a1d_55 : Rule :=
  ⟨"轨道交通经营单位违反本条例第十七条第一款规定，在建设期间未对轨道交通沿线建筑物、构筑物、管线以及其他设施进行调查、监测，未采取措施减少或者避免施工影响，", false, .department, "市城乡建设行政主管部门", .order, "责令限期改正"⟩
theorem rule_7b8ba3cd9a1d_55 (e : Evidence) :
    review check_7b8ba3cd9a1d_55 e = .matched ↔ confirmed check_7b8ba3cd9a1d_55 e :=
  matched_iff check_7b8ba3cd9a1d_55 e
example : tests check_7b8ba3cd9a1d_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十六条（节选）　轨道交通建设影响道路通行的，公安机关交通管理部门应当会同自然资源和规划、城市管理、交通运输等部门和轨道交通经营单位制定交通疏解方案，避免或者减少轨道交通工程施工对城市交通造成的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b8ba3cd9a1d_16 : Rule :=
  ⟨"轨道交通建设影响道路通行的", "公安机关交通管理部门", "", "会同自然资源和规划、城市管理、交通运输等部门和轨道交通经营单位制定交通疏解方案，避免或者减少轨道交通工程施工对城市交通造成的影响", .duty⟩
theorem rule_7b8ba3cd9a1d_16 (e : Evidence) :
    review check_7b8ba3cd9a1d_16 e = outcome check_7b8ba3cd9a1d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_16.context = .yes ∧ e.party check_7b8ba3cd9a1d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_16.action = .yes ∧ qualification check_7b8ba3cd9a1d_16 e = .yes :=
  review_iff check_7b8ba3cd9a1d_16 e
example : tests check_7b8ba3cd9a1d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十七条（节选）　轨道交通建设需要进入建筑物、构筑物或者设施内进行查勘、鉴定或者监测的，应当提前书面告知产权人、使用人。
条件义务
-/
def check_7b8ba3cd9a1d_17 : Clause := .duty "轨道交通建设需要进入建筑物、构筑物或者设施内进行查勘、鉴定或者监测的" "" "提前书面告知产权人、使用人"
theorem rule_7b8ba3cd9a1d_17 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_17 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_17 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十四条（节选）　评估认为影响安全的，施工单位或者个人应当立即采取措施消除影响。
条件义务
-/
def check_7b8ba3cd9a1d_44 : Clause := .duty "评估认为影响安全的" "施工单位或者个人" "立即采取措施消除影响"
theorem rule_7b8ba3cd9a1d_44 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_44 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_44 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十六条（节选）　采取措施后仍不能排除危险的，应当按照土地和房屋征收的相关规定依法予以处理。
条件义务
-/
def check_7b8ba3cd9a1d_46 : Clause := .duty "采取措施后仍不能排除危险的" "" "按照土地和房屋征收的相关规定依法予以处理"
theorem rule_7b8ba3cd9a1d_46 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_46 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_46 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十一条（节选）　限制客流、暂停运营造成客流大量积压的，市交通运输行政主管部门应当采取疏运等应对措施。
条件义务
-/
def check_7b8ba3cd9a1d_51 : Clause := .duty "限制客流、暂停运营造成客流大量积压的" "市交通运输行政主管部门" "采取疏运等应对措施"
theorem rule_7b8ba3cd9a1d_51 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_51 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_51 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十三条（节选）　情况紧急的，应当立即采取必要的防护措施。
条件义务
-/
def check_7b8ba3cd9a1d_53 : Clause := .duty "情况紧急的" "" "立即采取必要的防护措施"
theorem rule_7b8ba3cd9a1d_53 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_53 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_53 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十八条（节选）　在轨道交通用地范围内，轨道交通经营单位可以依照有关法律、法规，科学利用轨道交通设施及用地进行综合开发；
许可条件与完整事项
-/
def check_7b8ba3cd9a1d_18 : Rule := ⟨.may, some "在轨道交通用地范围内", some "轨道交通经营单位", .none, "依照有关法律、法规，科学利用轨道交通设施及用地进行综合开发"⟩
theorem rule_7b8ba3cd9a1d_18 (e : Evidence) :
    review check_7b8ba3cd9a1d_18 e = .allowed ↔ established check_7b8ba3cd9a1d_18 e :=
  established_iff check_7b8ba3cd9a1d_18 e
example : tests check_7b8ba3cd9a1d_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第十九条（节选）　轨道交通地下空间建设项目及附着建设项目开发的地下空间，其建设用地使用权可以以协议方式出让给轨道交通经营单位。
适用语境与选择办理
-/
def check_7b8ba3cd9a1d_19 : Rule :=
  ⟨"轨道交通地下空间建设项目及附着建设项目开发的地下空间", "其建设用地使用权", "", "以协议方式出让给轨道交通经营单位", .choice⟩
theorem rule_7b8ba3cd9a1d_19 (e : Evidence) :
    review check_7b8ba3cd9a1d_19 e = outcome check_7b8ba3cd9a1d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_19.context = .yes ∧ e.party check_7b8ba3cd9a1d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_19.action = .yes ∧ qualification check_7b8ba3cd9a1d_19 e = .yes :=
  review_iff check_7b8ba3cd9a1d_19 e
example : tests check_7b8ba3cd9a1d_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十条（节选）　轨道交通建设勘察、设计、施工、监理等活动应当遵守有关法律、法规，
同一记录办理事项核对
-/
def check_7b8ba3cd9a1d_20 : Rule :=
  ⟨"轨道交通建设勘察、设计、施工、监理等活动应当", false, .actObserve, "有关法律、法规"⟩
theorem rule_7b8ba3cd9a1d_20 (e : Evidence) :
    review check_7b8ba3cd9a1d_20 e = .matched ↔ backed check_7b8ba3cd9a1d_20 e :=
  matched_iff check_7b8ba3cd9a1d_20 e
example : tests check_7b8ba3cd9a1d_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十一条（节选）　轨道交通建设工程完工后，应当按照相关规定进行验收，
明示办理依据核对
-/
def check_7b8ba3cd9a1d_21 : Rule :=
  ⟨"轨道交通建设工程完工后，应当", false, "按照相关规定", "进行验收", .rules, false⟩
theorem rule_7b8ba3cd9a1d_21 (e : Evidence) :
    review check_7b8ba3cd9a1d_21 e = .met ↔ observed check_7b8ba3cd9a1d_21 e :=
  met_iff check_7b8ba3cd9a1d_21 e
example : tests check_7b8ba3cd9a1d_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十二条（节选）　市交通运输行政主管部门应当制定轨道交通运营服务规范和乘客守则，并对轨道交通运营活动进行监督检查。
并列义务
-/
def check_7b8ba3cd9a1d_22 : Clause := .both "市交通运输行政主管部门" "制定轨道交通运营服务规范和乘客守则" "对轨道交通运营活动进行监督检查"
theorem rule_7b8ba3cd9a1d_22 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_22 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_22 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文
第二十三条　轨道交通经营单位应当按照运营服务规范及相关规定提供安全、便捷、优质的运营服务，并履行下列职责：
（一）制定主要岗位的服务作业标准以及车站、列车设施设备和线路运营管理标准，制定落实相应的管理制度；
（二）合理编制、适时调整运营计划，保障客流运送畅通与安全；
（三）向乘客作出服务承诺并向社会公布；
（四）在车站醒目位置公布首末班车运营时间及换乘指示信息；调整首末班车运营时间时，及时告知乘客；
（五）通过广播、电子显示屏等提供列车到达时间、到达站点和安全提示等信息；
（六）维护车站和列车内运营秩序、环境卫生；
（七）开展乘客安全乘车宣传；
（八）使用安全监控设施的，依法保护乘客隐私；
（九）在车站提供问讯服务，引导乘客购票、乘车；
（十）无障碍设施完好、畅通，在列车内为老、弱、病、残、孕和携带婴幼儿的乘客设置专座；
（十一）配合有关单位提供通信便利；
（十二）其他依法应当履行的服务职责。
分项义务 · 「轨道交通经营单位应当按照运营服务规范及相关规定提供安全、便捷、优质的运营服务，并履行下列职责：」
-/
def check_7b8ba3cd9a1d_23 := review .obligation 12
theorem rule_7b8ba3cd9a1d_23 (xs : List Item) :
    check_7b8ba3cd9a1d_23 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_7b8ba3cd9a1d_23 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_7b8ba3cd9a1d_23 (List.replicate 12 .yes) = .clear := by decide
example : check_7b8ba3cd9a1d_23 (List.replicate 12 .unknown) = .pending := by decide
example : check_7b8ba3cd9a1d_23 (List.replicate 11 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十四条（节选）　在轨道交通车站周边五百米范围内，市交通运输行政主管部门应当按照国家有关标准和规范统筹设置轨道交通站外导向标志。
应为事项正反记录核对
-/
def check_7b8ba3cd9a1d_24 : Rule :=
  ⟨"在轨道交通车站周边五百米范围内，市交通运输行政主管部门", .duty, "按照国家有关标准和规范统筹设置轨道交通站外导向标志"⟩
theorem rule_7b8ba3cd9a1d_24 (e : Evidence) :
    (review check_7b8ba3cd9a1d_24 e = present check_7b8ba3cd9a1d_24.mode ↔ eligible check_7b8ba3cd9a1d_24 e ∧
      e.confirms check_7b8ba3cd9a1d_24.conduct = .yes ∧ e.refutes check_7b8ba3cd9a1d_24.conduct = .no) ∧
    (review check_7b8ba3cd9a1d_24 e = absent check_7b8ba3cd9a1d_24.mode ↔ eligible check_7b8ba3cd9a1d_24 e ∧
      e.confirms check_7b8ba3cd9a1d_24.conduct = .no ∧ e.refutes check_7b8ba3cd9a1d_24.conduct = .yes) ∧
    (review check_7b8ba3cd9a1d_24 e = .conflict ↔ eligible check_7b8ba3cd9a1d_24 e ∧
      e.confirms check_7b8ba3cd9a1d_24.conduct = .yes ∧ e.refutes check_7b8ba3cd9a1d_24.conduct = .yes) :=
  outcomes check_7b8ba3cd9a1d_24 e
example : tests check_7b8ba3cd9a1d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十五条（节选）　轨道交通、城市公共交通、客运出租汽车、道路旅客运输、铁路运输等经营单位应当配合实施衔接保障工作。
配合职责核对
-/
def check_7b8ba3cd9a1d_25 : Rule := ⟨"轨道交通、城市公共交通、客运出租汽车、道路旅客运输、铁路运输等经营单位", .assistance, "配合", "实施衔接保障工作"⟩
theorem rule_7b8ba3cd9a1d_25 (e : Evidence) :
    review check_7b8ba3cd9a1d_25 e = .met ↔ fulfilled check_7b8ba3cd9a1d_25 e :=
  met_iff check_7b8ba3cd9a1d_25 e
example : tests check_7b8ba3cd9a1d_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十六条（节选）　轨道交通经营单位应当执行价格主管部门依法确定的票价，不得擅自调整。
义务与禁止
-/
def check_7b8ba3cd9a1d_26 : Branch := ⟨.db, "", "轨道交通经营单位", "执行价格主管部门依法确定的票价", "擅自调整"⟩
theorem rule_7b8ba3cd9a1d_26 (e) :
    evaluate check_7b8ba3cd9a1d_26 e = .opposed ↔ Violated check_7b8ba3cd9a1d_26 e :=
  conflict_iff _ _
example : tests check_7b8ba3cd9a1d_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十七条（节选）　对强行进站、拒不出站等扰乱公共秩序的，由公安机关依法处理。
分项核对（公共秩序）
-/
-- 仅译公安机关依法处理的两类列举情形，是否扰乱公共秩序由外部判断。
def appliesTo_7b8ba3cd9a1d_27 (disorder forcedEntry refusesExit : Bool) : Bool :=
  disorder && (forcedEntry || refusesExit)
theorem rule_7b8ba3cd9a1d_27 (disorder forcedEntry refusesExit : Bool) :
    appliesTo_7b8ba3cd9a1d_27 disorder forcedEntry refusesExit = true ↔ disorder = true ∧ (forcedEntry = true ∨ refusesExit = true) := by
  simp [appliesTo_7b8ba3cd9a1d_27]
example : appliesTo_7b8ba3cd9a1d_27 true true true = true := by decide
example : appliesTo_7b8ba3cd9a1d_27 true true false = true := by decide
example : appliesTo_7b8ba3cd9a1d_27 true false true = true := by decide
example : appliesTo_7b8ba3cd9a1d_27 true false false = false := by decide
example : appliesTo_7b8ba3cd9a1d_27 false true true = false := by decide
example : appliesTo_7b8ba3cd9a1d_27 false true false = false := by decide
example : appliesTo_7b8ba3cd9a1d_27 false false true = false := by decide
example : appliesTo_7b8ba3cd9a1d_27 false false false = false := by decide

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第二十八条（节选）　行动不便者在无人陪同情况下进出站上下车，可以联系车站工作人员获得帮助，轨道交通经营单位工作人员应当及时提供便利和服务。
选项和义务分句分别核对
-/
def check_7b8ba3cd9a1d_28 : Rule :=
  ⟨⟨"行动不便者在无人陪同情况下进出站上下车，", .option, "联系车站工作人员获得帮助"⟩, ⟨"轨道交通经营单位工作人员", .duty, "及时提供便利和服务"⟩⟩
theorem rule_7b8ba3cd9a1d_28 (a b : Evidence) :
    verified check_7b8ba3cd9a1d_28.first a (review check_7b8ba3cd9a1d_28 a b).1 ∧
    verified check_7b8ba3cd9a1d_28.second b (review check_7b8ba3cd9a1d_28 a b).2 :=
  verified_pair check_7b8ba3cd9a1d_28 a b
example : tests check_7b8ba3cd9a1d_28 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十条（节选）　禁止携带物品目录由轨道交通经营单位在车站醒目位置予以明示。
分项核对（目录明示）
-/
-- 仅核对经营单位是否在车站明示目录且位置醒目。
def appliesTo_7b8ba3cd9a1d_30 (operator displayed prominent : Bool) : Bool :=
  operator && (!displayed || !prominent)
theorem rule_7b8ba3cd9a1d_30 (operator displayed prominent : Bool) :
    appliesTo_7b8ba3cd9a1d_30 operator displayed prominent = true ↔ operator = true ∧ (displayed = false ∨ prominent = false) := by
  simp [appliesTo_7b8ba3cd9a1d_30]
example : appliesTo_7b8ba3cd9a1d_30 true true false = true := by decide
example : appliesTo_7b8ba3cd9a1d_30 true false true = true := by decide
example : appliesTo_7b8ba3cd9a1d_30 true false false = true := by decide
example : appliesTo_7b8ba3cd9a1d_30 true true true = false := by decide
example : appliesTo_7b8ba3cd9a1d_30 false true true = false := by decide
example : appliesTo_7b8ba3cd9a1d_30 false true false = false := by decide
example : appliesTo_7b8ba3cd9a1d_30 false false true = false := by decide
example : appliesTo_7b8ba3cd9a1d_30 false false false = false := by decide

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十一条（节选）　在车站或者列车车厢内，禁止下列影响轨道交通公共秩序、公共场所容貌和环境卫生的行为：（一）吸烟，随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑、包装物等；（二）躺卧、乞讨、卖艺、收捡废弃物等；
按引导语核对前两项禁止事项
-/
def check_7b8ba3cd9a1d_31 : Rule :=
  ⟨"在车站或者列车车厢内，禁止下列影响轨道交通公共秩序、公共场所容貌和环境卫生的行为", .ban, "吸烟，随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑、包装物等", "躺卧、乞讨、卖艺、收捡废弃物等"⟩
theorem rule_7b8ba3cd9a1d_31 (e : Evidence) (i : Position) :
    review check_7b8ba3cd9a1d_31 e i = .prohibited ↔
    e.applies check_7b8ba3cd9a1d_31 i (words check_7b8ba3cd9a1d_31 i) = .yes ∧
    e.fact check_7b8ba3cd9a1d_31 i (words check_7b8ba3cd9a1d_31 i) = .yes :=
  positive_iff check_7b8ba3cd9a1d_31 e i
example : tests check_7b8ba3cd9a1d_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十二条（节选）　禁止在轨道交通车站站前广场内及通风亭（井）、冷却塔周围堆放物品、摆摊设点、停放车辆、揽客拉客等妨碍乘客通行、救援疏散或者影响通风设施正常运行的行为。
直接禁止行为
-/
def check_7b8ba3cd9a1d_32 : Rule := ⟨.direct, "", "", "在轨道交通车站站前广场内及通风亭（井）、冷却塔周围堆放物品、摆摊设点、停放车辆、揽客拉客等妨碍乘客通行、救援疏散或者影响通风设施正常运行的行为"⟩
theorem rule_7b8ba3cd9a1d_32 (e : Evidence) :
    review check_7b8ba3cd9a1d_32 e = .conflict ↔ conflictFacts check_7b8ba3cd9a1d_32 e :=
  conflict_iff check_7b8ba3cd9a1d_32 e
example : tests check_7b8ba3cd9a1d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十三条（节选）　精神病患者、智障者、学龄前儿童、醉酒者应当由其监护人或者健康成年人陪同乘坐轨道交通。
主语或事项与履行记录
-/
def check_7b8ba3cd9a1d_33 : Rule :=
  ⟨"精神病患者、智障者、学龄前儿童、醉酒者", .subject, "应当由其监护人或者健康成年人陪同乘坐轨道交通"⟩
theorem rule_7b8ba3cd9a1d_33 (e : Evidence) :
    review check_7b8ba3cd9a1d_33 e = .supports ↔ e.scope check_7b8ba3cd9a1d_33.lead = .yes ∧
      e.subject check_7b8ba3cd9a1d_33.lead = .yes ∧ frameMatches check_7b8ba3cd9a1d_33 e = .yes ∧ e.excepted = .no ∧
      found check_7b8ba3cd9a1d_33 e true = true ∧ found check_7b8ba3cd9a1d_33 e false = false :=
  support_iff check_7b8ba3cd9a1d_33 e
example : tests check_7b8ba3cd9a1d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十四条（节选）　市交通运输行政主管部门可以委托具有相应资质的第三方开展轨道交通运营服务评估。
主体许可行为
-/
def check_7b8ba3cd9a1d_34 : Rule := ⟨.may, none, some "市交通运输行政主管部门", "委托具有相应资质的第三方开展轨道交通运营服务评估"⟩
theorem rule_7b8ba3cd9a1d_34 (x : Request) :
    basis check_7b8ba3cd9a1d_34 x = .allowed ↔ established check_7b8ba3cd9a1d_34 x :=
  basis_iff check_7b8ba3cd9a1d_34 x
example : tests check_7b8ba3cd9a1d_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十六条（节选）　轨道交通经营单位依法承担轨道交通建设、运营安全生产责任，设置专门安全生产管理机构，建立健全安全生产管理制度和安全生产责任制，保障安全经费投入，构建安全风险分级管控和隐患排查治理双重预防机制，确保轨道交通建设和运营安全。
分句明示机构与承办事项
-/
def check_7b8ba3cd9a1d_36 : Rule :=
  ⟨"轨道交通经营单位", "依法承担轨道交通建设、运营安全生产责任，设置专门安全生产管理机构，建立健全安全生产管理制度和安全生产责任制，保障安全经费投入，构建安全风险分级管控和隐患排查治理双重预防机制，确保轨道交通建设和运营安全", .responsible⟩
theorem rule_7b8ba3cd9a1d_36 (e : Evidence) :
    review check_7b8ba3cd9a1d_36 e = finding check_7b8ba3cd9a1d_36.role true ↔ e.sameCase = true ∧
    e.identity check_7b8ba3cd9a1d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7b8ba3cd9a1d_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7b8ba3cd9a1d_36.office check_7b8ba3cd9a1d_36.remit = .yes :=
  seen_iff check_7b8ba3cd9a1d_36 e
example : tests check_7b8ba3cd9a1d_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十七条（节选）　轨道交通经营单位巡查、检查时，有关单位或者个人应当予以配合。
阶段义务
-/
def check_7b8ba3cd9a1d_37 : Clause := .duty "轨道交通经营单位巡查、检查时" "有关单位或者个人" "予以配合"
theorem rule_7b8ba3cd9a1d_37 (f : Key → Fact) :
    evaluate check_7b8ba3cd9a1d_37 f = .opposed ↔ Opposed check_7b8ba3cd9a1d_37 f :=
  opposed_iff _ _
example : probes check_7b8ba3cd9a1d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十八条（节选）　轨道交通经营单位应当保持出入口、通道畅通，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7b8ba3cd9a1d_38 : Rule :=
  ⟨"本条适用范围与共同条件", "轨道交通经营单位", "", "保持出入口、通道畅通", .duty⟩
theorem rule_7b8ba3cd9a1d_38 (e : Evidence) :
    review check_7b8ba3cd9a1d_38 e = outcome check_7b8ba3cd9a1d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_38.context = .yes ∧ e.party check_7b8ba3cd9a1d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_38.action = .yes ∧ qualification check_7b8ba3cd9a1d_38 e = .yes :=
  review_iff check_7b8ba3cd9a1d_38 e
example : tests check_7b8ba3cd9a1d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第三十九条（节选）　轨道交通经营单位应当对轨道交通设施采取技术保护和监测措施，
对字限定与同案行为核对
-/
def check_7b8ba3cd9a1d_39 : Rule :=
  ⟨"轨道交通经营单位", false, .regarding, "轨道交通设施", "采取", "技术保护和监测措施"⟩
theorem rule_7b8ba3cd9a1d_39 (e : Evidence) :
    review check_7b8ba3cd9a1d_39 e = .matched ↔ confirmed check_7b8ba3cd9a1d_39 e :=
  matched_iff check_7b8ba3cd9a1d_39 e
example : tests check_7b8ba3cd9a1d_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文
第四十条　禁止下列危害轨道交通安全的行为：
（一）擅自操作有警示标志的按钮、开关等装置，非紧急状态下动用应急或者安全装置；
（二）遮盖、污损、冒用、擅自移动各种轨道交通标志、测量设施以及安全防护设备；
（三）在轨道上放置、丢弃障碍物，向列车、工程车、通风亭（井）、接触网等轨道交通设施投掷物品；
（四）损坏轨道、隧道、车站、车辆、电缆、站台门、自动售检票设备等机电设备、路基、护坡、排水沟等；
（五）拦截列车、阻断运输；
（六）擅自进入驾驶室、轨道、隧道、通风亭（井）、车控室、控制中心、车辆基地或者其他禁止非工作人员进入的区域，干扰、阻碍驾驶员安全驾驶；
（七）攀爬、翻越或者推挤围墙、栏杆、护网、闸机、列车、安全门、屏蔽门等；
（八）在列车车门或者站台门提示警铃鸣响时强行上下车，车门或者站台门关闭后扒门；
（九）在车站、列车车厢、通风亭（井）等轨道交通设施内点燃明火；
（十）强拉、敲打屏蔽门、安全门及车门或者阻挠其开关；
（十一）在地面线路上擅自铺设平交道口、平交人行道；
（十二）干扰轨道交通通讯频率、视频监控设备等；
（十三）在高架线路（车站）垂直投影区域内非法占用土地，擅自堆放物品、停放机动车辆、机械设备等；
（十四）在地面线路或者高架线路两侧修建妨碍行车瞭望的建筑物、构筑物或者种植妨碍行车瞭望的树木等；
（十五）其他危害轨道交通安全的行为。
分项禁止 · 「禁止下列危害轨道交通安全的行为：」
-/
def check_7b8ba3cd9a1d_40 := review .prohibition 15
theorem rule_7b8ba3cd9a1d_40 (xs : List Item) :
    check_7b8ba3cd9a1d_40 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_7b8ba3cd9a1d_40 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_7b8ba3cd9a1d_40 (List.replicate 15 .no) = .clear := by decide
example : check_7b8ba3cd9a1d_40 (List.replicate 15 .unknown) = .pending := by decide
example : check_7b8ba3cd9a1d_40 (List.replicate 14 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十一条（节选）　因地质条件等特殊情况，需要调整控制保护区和重点保护区范围的，由轨道交通经营单位提出，经市自然资源和规划、交通运输行政主管部门审核后，报市人民政府确定。
前一环节结束后的事项时序
-/
def check_7b8ba3cd9a1d_41 : Rule :=
  ⟨"因地质条件等特殊情况，需要调整控制保护区和重点保护区范围的，由轨道交通经营单位提出，经市自然资源和规划、交通运输行政主管部门审核后", .done, "，报市人民政府确定"⟩
theorem rule_7b8ba3cd9a1d_41 (e : Evidence) :
    review check_7b8ba3cd9a1d_41 e = .inOrder ↔ e.scope check_7b8ba3cd9a1d_41.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7b8ba3cd9a1d_41.before = .yes ∧ requiredOutcome check_7b8ba3cd9a1d_41 e = .yes ∧
      e.secondRecorded check_7b8ba3cd9a1d_41.next = .yes ∧ ∃ i j, e.position check_7b8ba3cd9a1d_41.before = some i ∧
        e.position check_7b8ba3cd9a1d_41.next = some j ∧ i < j :=
  order_iff check_7b8ba3cd9a1d_41 e
example : tests check_7b8ba3cd9a1d_41 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十二条（节选）　施工单位或者个人应当在施工前与轨道交通经营单位签订安全协议，并在作业过程中对施工影响区域进行动态监测，及时发现并消除安全隐患。
明示主体的整句履行义务
-/
def check_7b8ba3cd9a1d_42 : Rule :=
  ⟨"施工单位或者个人", "施工单位或者个人", "", "在施工前与轨道交通经营单位签订安全协议，并在作业过程中对施工影响区域进行动态监测，及时发现并消除安全隐患", .duty⟩
theorem rule_7b8ba3cd9a1d_42 (e : Evidence) :
    review check_7b8ba3cd9a1d_42 e = outcome check_7b8ba3cd9a1d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_42.context = .yes ∧ e.party check_7b8ba3cd9a1d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_42.action = .yes ∧ qualification check_7b8ba3cd9a1d_42 e = .yes :=
  review_iff check_7b8ba3cd9a1d_42 e
example : tests check_7b8ba3cd9a1d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十七条（节选）　市人民政府应当组织有关部门制定轨道交通突发事件综合应急预案，建立应急处置联动机制。
明示主体的整句履行义务
-/
def check_7b8ba3cd9a1d_47 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "组织有关部门制定轨道交通突发事件综合应急预案，建立应急处置联动机制", .duty⟩
theorem rule_7b8ba3cd9a1d_47 (e : Evidence) :
    review check_7b8ba3cd9a1d_47 e = outcome check_7b8ba3cd9a1d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_47.context = .yes ∧ e.party check_7b8ba3cd9a1d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_47.action = .yes ∧ qualification check_7b8ba3cd9a1d_47 e = .yes :=
  review_iff check_7b8ba3cd9a1d_47 e
example : tests check_7b8ba3cd9a1d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十九条（节选）　市人民政府应当根据突发事件的可控性、严重程度和影响范围，启动相应级别的轨道交通应急预案，及时组织指挥处置，尽快恢复轨道交通建设、运营。
明示主体的整句履行义务
-/
def check_7b8ba3cd9a1d_49 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "根据突发事件的可控性、严重程度和影响范围，启动相应级别的轨道交通应急预案，及时组织指挥处置，尽快恢复轨道交通建设、运营", .duty⟩
theorem rule_7b8ba3cd9a1d_49 (e : Evidence) :
    review check_7b8ba3cd9a1d_49 e = outcome check_7b8ba3cd9a1d_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8ba3cd9a1d_49.context = .yes ∧ e.party check_7b8ba3cd9a1d_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8ba3cd9a1d_49.action = .yes ∧ qualification check_7b8ba3cd9a1d_49 e = .yes :=
  review_iff check_7b8ba3cd9a1d_49 e
example : tests check_7b8ba3cd9a1d_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十三条（节选）　轨道交通重点保护区内，除必需的市政、园林、环卫和人防工程外，不得进行其他与轨道交通工程无关的建设活动。
单项禁止记录核对
-/
def check_7b8ba3cd9a1d_43 : Rule :=
  ⟨"轨道交通重点保护区内，除必需的市政、园林、环卫和人防工程外，", ["不得进行其他与轨道交通工程无关的建设活动"]⟩
theorem rule_7b8ba3cd9a1d_43 (e : Evidence) :
    (review check_7b8ba3cd9a1d_43 e = .noneOccurred ↔
      check_7b8ba3cd9a1d_43.prohibitions ≠ [] ∧ e.scope check_7b8ba3cd9a1d_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7b8ba3cd9a1d_43.prohibitions, e.occurred s = .no) ∧
    (review check_7b8ba3cd9a1d_43 e = .prohibitedSeen ↔
      check_7b8ba3cd9a1d_43.prohibitions ≠ [] ∧ e.scope check_7b8ba3cd9a1d_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7b8ba3cd9a1d_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_7b8ba3cd9a1d_43 e
example : tests check_7b8ba3cd9a1d_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十五条（节选）　轨道交通经营单位应当提供便利。
义务履行逐份记录核对
-/
def check_7b8ba3cd9a1d_45 : Rule :=
  ⟨"轨道交通经营单位", .duty, "提供便利"⟩
theorem rule_7b8ba3cd9a1d_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_7b8ba3cd9a1d_45 s allSeen xs = positive check_7b8ba3cd9a1d_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7b8ba3cd9a1d_45 x) ∧
    (review check_7b8ba3cd9a1d_45 s allSeen xs = negative check_7b8ba3cd9a1d_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7b8ba3cd9a1d_45 xs = .no) :=
  ⟨positive_iff check_7b8ba3cd9a1d_45 s allSeen xs, negative_iff check_7b8ba3cd9a1d_45 s allSeen xs⟩
example : tests check_7b8ba3cd9a1d_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第四十八条（节选）　市城乡建设、交通运输、公安等部门和轨道交通经营单位应当定期组织应急处置培训和应急演练。
周期办理
-/
def check_7b8ba3cd9a1d_48 : Rule := ⟨.period, "市城乡建设、交通运输、公安等部门和轨道交通经营单位", "定期", "组织应急处置培训和应急演练"⟩
theorem rule_7b8ba3cd9a1d_48 (e : Evidence) :
    review check_7b8ba3cd9a1d_48 e = .complete ↔ fulfilled check_7b8ba3cd9a1d_48 e :=
  complete_iff check_7b8ba3cd9a1d_48 e
example : tests check_7b8ba3cd9a1d_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十条（节选）　因自然灾害或者重大安全事故等突发事件严重影响轨道交通安全，无法保证安全运营时，轨道交通经营单位可以暂停部分区段或者全线网的运营，
可选决策程序
-/
def check_7b8ba3cd9a1d_50 : Rule := ⟨"因自然灾害或者重大安全事故等突发事件严重影响轨道交通安全，无法保证安全运营时，轨道交通经营单位", none, none, .decision, "暂停", "部分区段或者全线网的运营"⟩
theorem rule_7b8ba3cd9a1d_50 (e : Evidence) (c : Claim) :
    review check_7b8ba3cd9a1d_50 e c = .supported ↔ supported check_7b8ba3cd9a1d_50 e c :=
  supported_iff check_7b8ba3cd9a1d_50 e c
example : tests check_7b8ba3cd9a1d_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十二条（节选）　任何单位和个人不得阻碍轨道交通正常的建设和运营。
普遍禁止
-/
def check_7b8ba3cd9a1d_52 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍轨道交通正常的建设和运营", true⟩
theorem rule_7b8ba3cd9a1d_52 (xs : List Entry) :
    review check_7b8ba3cd9a1d_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b8ba3cd9a1d_52 x :=
  witness _ _
example : tests check_7b8ba3cd9a1d_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十四条（节选）　违反本条例规定的行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_7b8ba3cd9a1d_54 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_7b8ba3cd9a1d_54 (e : Evidence) :
    review check_7b8ba3cd9a1d_54 e = .refer ↔ directs check_7b8ba3cd9a1d_54 e :=
  refer_iff check_7b8ba3cd9a1d_54 e
example : tests check_7b8ba3cd9a1d_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十六条（节选）　轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输行政主管部门责令限期改正；逾期不改正的，给予警告，可并处以一千元以上一万元以下罚款：
分项核对（逾期后果）
-/
-- 限列举违法行为已被责令限期改正、逾期不改正时的警告分支，并处罚款是可选项。
def appliesTo_7b8ba3cd9a1d_56 (listedViolation correctionOrdered overdue : Bool) : Bool :=
  listedViolation && (correctionOrdered && overdue)
theorem rule_7b8ba3cd9a1d_56 (listedViolation correctionOrdered overdue : Bool) :
    appliesTo_7b8ba3cd9a1d_56 listedViolation correctionOrdered overdue = true ↔ listedViolation = true ∧ (correctionOrdered = true ∧ overdue = true) := by
  simp [appliesTo_7b8ba3cd9a1d_56]
example : appliesTo_7b8ba3cd9a1d_56 true true true = true := by decide
example : appliesTo_7b8ba3cd9a1d_56 true true false = false := by decide
example : appliesTo_7b8ba3cd9a1d_56 true false true = false := by decide
example : appliesTo_7b8ba3cd9a1d_56 true false false = false := by decide
example : appliesTo_7b8ba3cd9a1d_56 false true true = false := by decide
example : appliesTo_7b8ba3cd9a1d_56 false true false = false := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b8ba3cd9a1d_57 : Rule := ⟨"7b8ba3cd9a1d_57", .criminal, "构成犯罪的"⟩
theorem rule_7b8ba3cd9a1d_57 (x : Evidence) :
    review check_7b8ba3cd9a1d_57 x = .criminal ↔ supported check_7b8ba3cd9a1d_57 x :=
  supported_iff check_7b8ba3cd9a1d_57 x
example : tests check_7b8ba3cd9a1d_57 =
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

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文
第五十八条　违反本条例规定，有下列行为之一的，由轨道交通经营单位按照下列规定进行处理：
（一）违反本条例第三十条第一项、第二项、第三十二条、第四十条第一项至第十二项规定危害轨道交通运营安全的，进行劝阻和制止，情节严重的，由公安机关依法处理；
（二）违反本条例第三十条第三项至第六项规定的，拒绝其乘车；已乘车的，责令其下车，并可处以五十元以上一百元以下罚款；
（三）违反本条例第三十一条规定的，责令改正，给予警告，拒不改正的，处以二十元以上一百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由轨道交通经营单位按照下列规定进行处理：」
-/
def check_7b8ba3cd9a1d_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7b8ba3cd9a1d_58 (x1 x2 x3 : Bool) :
    check_7b8ba3cd9a1d_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7b8ba3cd9a1d_58, and_assoc]
example : (check_7b8ba3cd9a1d_58 false false false, check_7b8ba3cd9a1d_58 false false true, check_7b8ba3cd9a1d_58 true false false) =
    (false, true, true) := by decide

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文
第五十九条　违反本条例规定，有下列行为之一的，由市交通运输行政主管部门按照下列规定处罚：
（一）违反本条例第四十条第十三项、第十四项规定的，责令限期改正，可对单位处以一万元以上三万元以下罚款，对个人处以一千元以上五千元以下罚款；
（二）违反本条例第四十四条第二款规定，施工单位或者个人未进行施工影响评估的，责令限期改正；拒不改正的，可处以一万元以上五万元以下罚款；未采取措施消除影响的，责令限期改正，可对单位处以二万元以上二十万元以下罚款，对个人处以一千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市交通运输行政主管部门按照下列规定处罚：」
-/
def check_7b8ba3cd9a1d_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7b8ba3cd9a1d_59 (x1 x2 : Bool) :
    check_7b8ba3cd9a1d_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7b8ba3cd9a1d_59]
example : (check_7b8ba3cd9a1d_59 false false, check_7b8ba3cd9a1d_59 false true, check_7b8ba3cd9a1d_59 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文
第六十条　违反本条例第四十三条第一款规定，进行其他建设活动的，由市城乡建设行政主管部门责令停止施工，恢复原状，消除影响，处以五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7b8ba3cd9a1d_60 := inBand 5000000 20000000
theorem rule_7b8ba3cd9a1d_60 (fen : Nat) :
    check_7b8ba3cd9a1d_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7b8ba3cd9a1d_60 4999999, check_7b8ba3cd9a1d_60 5000000, check_7b8ba3cd9a1d_60 20000000, check_7b8ba3cd9a1d_60 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第六十一条（节选）　发展改革、自然资源和规划、城乡建设、交通运输等有关部门和轨道交通经营单位及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）编制相关轨道交通规划，未按照规定征求社会意见的；（二）擅自变更轨道交通规划、改变轨道交通用地用途的；（三）未依法履行轨道交通建设工程安全、质量监督管理职责的；（四）未履行规划控制区、控制保护区、重点保护区相关管理职责的；（五）未依法履行轨道交通运营安全监督职责的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_7b8ba3cd9a1d_61 : Rule := ⟨"发展改革、自然资源和规划、城乡建设、交通运输等有关部门和轨道交通经营单位及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "编制相关轨道交通规划，未按照规定征求社会意见的", ["擅自变更轨道交通规划、改变轨道交通用地用途的", "未依法履行轨道交通建设工程安全、质量监督管理职责的", "未履行规划控制区、控制保护区、重点保护区相关管理职责的", "未依法履行轨道交通运营安全监督职责的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_7b8ba3cd9a1d_61 (e : Evidence) :
    review check_7b8ba3cd9a1d_61 e = .matched ↔ supported check_7b8ba3cd9a1d_61 e :=
  matched_iff check_7b8ba3cd9a1d_61 e
example : tests check_7b8ba3cd9a1d_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第六十二条（节选）　本条例所称轨道交通设施，是指轨道交通的路基、轨道、隧道、桥梁、车站（含通道、出入口、冷却塔）、通风亭（井）、变电站、控制中心、车辆、车辆基地、机电设备、供电系统、通信信号系统、消防系统、给排水系统等设施。
地方用语在完整释义下的个案归类
-/
def check_7b8ba3cd9a1d_62 : Rule :=
  ⟨"轨道交通设施", "轨道交通的路基、轨道、隧道、桥梁、车站（含通道、出入口、冷却塔）、通风亭（井）、变电站、控制中心、车辆、车辆基地、机电设备、供电系统、通信信号系统、消防系统、给排水系统等设施"⟩
theorem rule_7b8ba3cd9a1d_62 (e : Review) :
    assess check_7b8ba3cd9a1d_62 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7b8ba3cd9a1d_62.term = .yes ∧
      ((e.description check_7b8ba3cd9a1d_62.meaning = .yes ∧ e.usage check_7b8ba3cd9a1d_62.term = .no) ∨
       (e.description check_7b8ba3cd9a1d_62.meaning = .no ∧ e.usage check_7b8ba3cd9a1d_62.term = .yes)) :=
  conflict_iff check_7b8ba3cd9a1d_62 e
example : tests check_7b8ba3cd9a1d_62 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《郑州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809965d51239
原文节选
第六十三条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b8ba3cd9a1d_63 := reached 20160101
theorem rule_7b8ba3cd9a1d_63 (d : Nat) (h : check_7b8ba3cd9a1d_63 d) (later : Nat) (le : d ≤ later) :
    check_7b8ba3cd9a1d_63 later := reached_later h le
example : ¬ check_7b8ba3cd9a1d_63 20151231 ∧ check_7b8ba3cd9a1d_63 20160101 := by
  unfold check_7b8ba3cd9a1d_63 reached
  decide

end LocalLaw.Supplement
