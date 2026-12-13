import LocalLaw.ActionBasis
import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.FallbackRoutes
import LocalLaw.FirstTwoItems
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.TermCases
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第一条（节选）　为了规范轨道交通运营及相关活动，保障运营安全，提高服务质量，维护各方主体的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac9e53c0e724_1 : Rule :=
  ⟨"规范轨道交通运营及相关活动", "保障运营安全", ["提高服务质量", "维护各方主体的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac9e53c0e724_1 (e : Evidence) :
    review check_ac9e53c0e724_1 e = .allSupported ↔ aligned check_ac9e53c0e724_1 e :=
  allSupported_iff check_ac9e53c0e724_1 e
example : tests check_ac9e53c0e724_1 =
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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第二条　本市行政区域内轨道交通运营管理及相关活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通运营管理及相关活动，适用本条例。」
-/
def domain_ac9e53c0e724_2 : Domain := ⟨"浙江省", "宁波市", "轨道交通运营管理及相关活动", false⟩
def check_ac9e53c0e724_2 := route domain_ac9e53c0e724_2
theorem rule_ac9e53c0e724_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac9e53c0e724_2 p c fact other = .included ↔ territory domain_ac9e53c0e724_2 p c ∧
    fact domain_ac9e53c0e724_2.subject = .yes ∧ (domain_ac9e53c0e724_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac9e53c0e724_2 p c fact other
example : check_ac9e53c0e724_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_ac9e53c0e724_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac9e53c0e724_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三条（节选）　本条例所称轨道交通，是指地铁、轻轨等采用专用轨道导向运行的城市公共客运系统。
术语与末尾属类同一对象核对
-/
def check_ac9e53c0e724_3 : Rule :=
  ⟨"轨道交通", "地铁、轻轨等采用专用轨道导向运行", "城市公共客运系统", none⟩
theorem rule_ac9e53c0e724_3 (e : Evidence) :
    positive (review check_ac9e53c0e724_3 e) ↔ confirmed check_ac9e53c0e724_3 e :=
  positive_iff check_ac9e53c0e724_3 e
example : tests check_ac9e53c0e724_3 =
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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四条（节选）　轨道交通运营管理应当遵循科学管理、规范服务、安全运营、高效便捷的原则。
并列原则核对
-/
def check_ac9e53c0e724_4 : Rule := ⟨.principles, "轨道交通运营管理", "遵循", "科学管理", ["规范服务", "安全运营", "高效便捷"]⟩
theorem rule_ac9e53c0e724_4 (e : Evidence) :
    review check_ac9e53c0e724_4 e = .unmet ↔ gap check_ac9e53c0e724_4 e :=
  gap_iff check_ac9e53c0e724_4 e
example : tests check_ac9e53c0e724_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第五条（节选）　轨道交通沿线区县（市）人民政府应当协助做好运营安全管理、应急处置等相关工作。
协助职责核对
-/
def check_ac9e53c0e724_5 : Rule := ⟨"轨道交通沿线区县（市）人民政府", .assistance, "协助", "做好运营安全管理、应急处置等相关工作"⟩
theorem rule_ac9e53c0e724_5 (e : Evidence) :
    review check_ac9e53c0e724_5 e = .met ↔ fulfilled check_ac9e53c0e724_5 e :=
  met_iff check_ac9e53c0e724_5 e
example : tests check_ac9e53c0e724_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第六条（节选）　市人民政府确定的轨道交通运营单位（以下简称运营单位）具体负责轨道交通运营。
职责分配中的具体承办事项
-/
def check_ac9e53c0e724_6 : Rule :=
  ⟨"市人民政府确定的轨道交通运营单位（以下简称运营单位）", "具体负责轨道交通运营", .responsible⟩
def applies_ac9e53c0e724_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ac9e53c0e724_6 e == .carriedOut
theorem rule_ac9e53c0e724_6 (s : String → Bool) (e : Evidence) :
    applies_ac9e53c0e724_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府确定的轨道交通运营单位（以下简称运营单位）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "具体负责轨道交通运营" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府确定的轨道交通运营单位（以下简称运营单位）" "具体负责轨道交通运营" = .yes := by
  unfold applies_ac9e53c0e724_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ac9e53c0e724_6 e
example : tests check_ac9e53c0e724_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ac9e53c0e724_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第七条（节选）　社会公众应当遵守轨道交通运营管理规定，
规定要求核对
-/
def check_ac9e53c0e724_7 : Rule := ⟨.provisions, "社会公众", "遵守", "轨道交通运营管理规定", []⟩
theorem rule_ac9e53c0e724_7 (e : Evidence) :
    review check_ac9e53c0e724_7 e = .unmet ↔ gap check_ac9e53c0e724_7 e :=
  gap_iff check_ac9e53c0e724_7 e
example : tests check_ac9e53c0e724_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第八条（节选）　市和区县（市）人民政府应当建立轨道交通工作协调机制，加强轨道交通规划、建设与运营的统筹管理。
并列两项任务
-/
def check_ac9e53c0e724_8 : Rule := ⟨"市和区县（市）人民政府", "建立轨道交通工作协调机制", "加强轨道交通规划、建设与运营的统筹管理", []⟩
theorem rule_ac9e53c0e724_8 (x : Record) :
    review check_ac9e53c0e724_8 x = .missing ↔ gap check_ac9e53c0e724_8 x :=
  missing_iff check_ac9e53c0e724_8 x
example : tests check_ac9e53c0e724_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十七条（节选）　运营管理机构应当加强对运营单位的监督管理，定期组织第三方安全生产评估机构对轨道交通运营安全生产情况进行评价。
并列两项任务
-/
def check_ac9e53c0e724_27 : Rule := ⟨"运营管理机构", "加强对运营单位的监督管理", "定期组织第三方安全生产评估机构对轨道交通运营安全生产情况进行评价", []⟩
theorem rule_ac9e53c0e724_27 (x : Record) :
    review check_ac9e53c0e724_27 x = .missing ↔ gap check_ac9e53c0e724_27 x :=
  missing_iff check_ac9e53c0e724_27 x
example : tests check_ac9e53c0e724_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第九条（节选）　验收合格后，建设单位应当向市交通运输主管部门申请初期运营前安全评估。
阶段义务
-/
def check_ac9e53c0e724_9 : Clause := .duty "验收合格后" "建设单位" "向市交通运输主管部门申请初期运营前安全评估"
theorem rule_ac9e53c0e724_9 (f : Key → Fact) :
    evaluate check_ac9e53c0e724_9 f = .opposed ↔ Opposed check_ac9e53c0e724_9 f :=
  opposed_iff _ _
example : probes check_ac9e53c0e724_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第十条　初期运营期间，运营单位应当按照设计标准和技术规范，对设备设施运行情况和运营状况进行安全监控，按年度向市交通运输主管部门报送运行报告。
初期运营的时间不得少于一年且不得超过三年；确需延长的，应当经市人民政府批准。
初期运营期满，通过正式运营前安全评估，方可依法办理正式运营手续。
数量下限 · 「不得少于一年」
-/
def check_ac9e53c0e724_10 := floorMet 1
theorem rule_ac9e53c0e724_10 (actual : Nat) : check_ac9e53c0e724_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ac9e53c0e724_10 0, check_ac9e53c0e724_10 1, check_ac9e53c0e724_10 2) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十一条（节选）　运营单位应当定期检查、维护和更新相关设备设施，
周期办理
-/
def check_ac9e53c0e724_11 : Rule := ⟨.period, "运营单位", "定期", "检查、维护和更新相关设备设施"⟩
theorem rule_ac9e53c0e724_11 (e : Evidence) :
    review check_ac9e53c0e724_11 e = .complete ↔ fulfilled check_ac9e53c0e724_11 e :=
  complete_iff check_ac9e53c0e724_11 e
example : tests check_ac9e53c0e724_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十二条（节选）　运营单位应当按照相关标准和规范，在车站、列车等醒目位置，设置乘车、疏散、消防、禁止、救援等指引导向和服务标志，并定期维护
明示义务主体与共同条件
-/
def subjects_ac9e53c0e724_12 : List String := ["运营单位"]
def check_ac9e53c0e724_12 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_ac9e53c0e724_12 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "运营单位应当按照相关标准和规范，在车站、列车等醒目位置，设置乘车、疏散、消防、禁止、救援等指引导向和服务标志，并定期维护" then "已记载履行" else "缺履行记录")
  else none
theorem rule_ac9e53c0e724_12 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_ac9e53c0e724_12 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_ac9e53c0e724_12 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_ac9e53c0e724_12]
example : check_ac9e53c0e724_12 "运营单位" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_ac9e53c0e724_12 "运营单位" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_ac9e53c0e724_12 "未列入" true true false (fun _ => true) = none := by decide
example : check_ac9e53c0e724_12 "运营单位" true true true (fun _ => true) = none := by decide
example : check_ac9e53c0e724_12 "运营单位" false true false (fun _ => true) = none := by decide

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十三条（节选）　运营管理机构应当根据列车运行线路、乘客出行规律、客流量以及季节变化等因素，确定首末班列车运营时间、停靠站点以及间隔时间。
遵照依据核对
-/
def check_ac9e53c0e724_13 : Rule := ⟨"运营管理机构", .source, "根据", "列车运行线路、乘客出行规律、客流量以及季节变化等因素", "确定首末班列车运营时间、停靠站点以及间隔时间"⟩
theorem rule_ac9e53c0e724_13 (e : Evidence) :
    review check_ac9e53c0e724_13 e = .met ↔ fulfilled check_ac9e53c0e724_13 e :=
  met_iff check_ac9e53c0e724_13 e
example : tests check_ac9e53c0e724_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十四条（节选）　市交通运输主管部门应当制定轨道交通运营服务规范。
制定文件
-/
def check_ac9e53c0e724_14 : Rule := ⟨.formulate, "市交通运输主管部门", "轨道交通运营服务规范"⟩
theorem rule_ac9e53c0e724_14 (e : Evidence) :
    review check_ac9e53c0e724_14 e = .missing ↔ gap check_ac9e53c0e724_14 e :=
  gap_iff check_ac9e53c0e724_14 e
example : tests check_ac9e53c0e724_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十五条（节选）　运营单位应当为乘客提供良好的乘车环境，履行下列义务：（一）建立公共卫生管理制度，明确卫生管理职责，保持车站和列车整洁、卫生；（二）合理设置自动售票设备、人工售票窗口，规范提供售（检）票服务；（三）保持列车、售（检）票、电梯、导乘、通风、照明等设备设施完好；（四）保持无障碍设施完好、畅通，在车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置爱心专座；（五）合理配置相应岗位的工作人员，维护车站和列车内秩序，保持车站的畅通，及时有序疏导客流；（六）使用轨道交通安全监控设备时应当保护乘客隐私；（七）其他应当履行的为乘客提供良好乘车环境的义务。
清单义务适用
-/
def check_ac9e53c0e724_15 : Rule := ⟨.duty, "运营单位应当为乘客提供良好的乘车环境，履行下列义务：", ["建立公共卫生管理制度，明确卫生管理职责，保持车站和列车整洁、卫生", "合理设置自动售票设备、人工售票窗口，规范提供售（检）票服务", "保持列车、售（检）票、电梯、导乘、通风、照明等设备设施完好", "保持无障碍设施完好、畅通，在车厢内为老、弱、病、残、孕和携带婴幼儿的乘客设置爱心专座", "合理配置相应岗位的工作人员，维护车站和列车内秩序，保持车站的畅通，及时有序疏导客流", "使用轨道交通安全监控设备时应当保护乘客隐私", "其他应当履行的为乘客提供良好乘车环境的义务"]⟩
theorem rule_ac9e53c0e724_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ac9e53c0e724_15.items[k]? = some s) (a : eligible e s) :
    review check_ac9e53c0e724_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ac9e53c0e724_15 e k s h a
example : tests check_ac9e53c0e724_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十六条（节选）　运营单位应当按照下列要求向乘客提供信息服务：（一）在车站醒目处公布首末班列车运营时间、列车运行状况提示和换乘指示；（二）通过广播、电子显示屏、网络等方式提供列车到达、间隔时间以及安全提示等信息；
列举前两项分别核对
-/
def check_ac9e53c0e724_16 : Rule :=
  ⟨"运营单位应当按照下列要求向乘客提供信息服务", .must, "在车站醒目处公布首末班列车运营时间、列车运行状况提示和换乘指示", "通过广播、电子显示屏、网络等方式提供列车到达、间隔时间以及安全提示等信息"⟩
theorem rule_ac9e53c0e724_16 (e : Evidence) (i : Position) :
    review check_ac9e53c0e724_16 e i = .fulfilled ↔
    e.applies check_ac9e53c0e724_16 i (words check_ac9e53c0e724_16 i) = .yes ∧
    e.fact check_ac9e53c0e724_16 i (words check_ac9e53c0e724_16 i) = .yes :=
  positive_iff check_ac9e53c0e724_16 e i
example : tests check_ac9e53c0e724_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十七条（节选）　市交通运输主管部门应当在广泛征求社会各方面意见的基础上制定轨道交通乘客守则，并向社会公布。
并列义务
-/
def check_ac9e53c0e724_17 : Clause := .both "市交通运输主管部门" "在广泛征求社会各方面意见的基础上制定轨道交通乘客守则" "向社会公布"
theorem rule_ac9e53c0e724_17 (f : Key → Fact) :
    evaluate check_ac9e53c0e724_17 f = .opposed ↔ Opposed check_ac9e53c0e724_17 f :=
  opposed_iff _ _
example : probes check_ac9e53c0e724_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十条（节选）　运营单位应当建立应急救援队伍，并采取多种形式对公众开展应急风险防范和自救互救知识宣传。
并列义务
-/
def check_ac9e53c0e724_40 : Clause := .both "运营单位" "建立应急救援队伍" "采取多种形式对公众开展应急风险防范和自救互救知识宣传"
theorem rule_ac9e53c0e724_40 (f : Key → Fact) :
    evaluate check_ac9e53c0e724_40 f = .opposed ↔ Opposed check_ac9e53c0e724_40 f :=
  opposed_iff _ _
example : probes check_ac9e53c0e724_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十八条（节选）　禁止从事下列影响轨道交通运营秩序、公共场所容貌和公共环境卫生的行为：（一）擅自在轨道交通设备设施上张贴、涂写、刻画等；（二）擅自在车站或者车厢内设摊经营、兜售、派发物品、报纸、广告、宣传品等；
按引导语核对前两项禁止事项
-/
def check_ac9e53c0e724_18 : Rule :=
  ⟨"禁止从事下列影响轨道交通运营秩序、公共场所容貌和公共环境卫生的行为", .ban, "擅自在轨道交通设备设施上张贴、涂写、刻画等", "擅自在车站或者车厢内设摊经营、兜售、派发物品、报纸、广告、宣传品等"⟩
theorem rule_ac9e53c0e724_18 (e : Evidence) (i : Position) :
    review check_ac9e53c0e724_18 e i = .prohibited ↔
    e.applies check_ac9e53c0e724_18 i (words check_ac9e53c0e724_18 i) = .yes ∧
    e.fact check_ac9e53c0e724_18 i (words check_ac9e53c0e724_18 i) = .yes :=
  positive_iff check_ac9e53c0e724_18 e i
example : tests check_ac9e53c0e724_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第十九条（节选）　运营单位应当执行市人民政府公布的票价，不得擅自调整。
义务与禁止
-/
def check_ac9e53c0e724_19 : Branch := ⟨.db, "", "运营单位", "执行市人民政府公布的票价", "擅自调整"⟩
theorem rule_ac9e53c0e724_19 (e) :
    evaluate check_ac9e53c0e724_19 e = .opposed ↔ Violated check_ac9e53c0e724_19 e :=
  conflict_iff _ _
example : tests check_ac9e53c0e724_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十条（节选）　乘客无票、持无效票、使用伪造、变造证件或者冒用他人证件乘车的，运营单位可以按照轨道交通网络单程最高票价补收票款。
条件许可行为
-/
def check_ac9e53c0e724_20 : Rule := ⟨.may, some "乘客无票、持无效票、使用伪造、变造证件或者冒用他人证件乘车的", some "运营单位", "按照轨道交通网络单程最高票价补收票款"⟩
theorem rule_ac9e53c0e724_20 (x : Request) :
    basis check_ac9e53c0e724_20 x = .allowed ↔ established check_ac9e53c0e724_20 x :=
  basis_iff check_ac9e53c0e724_20 x
example : tests check_ac9e53c0e724_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十七条（节选）　行动不便的乘客在无人陪同情况下进出站、上下车的，可以联系运营单位工作人员获得帮助。
条件许可行为
-/
def check_ac9e53c0e724_37 : Rule := ⟨.may, some "行动不便的乘客在无人陪同情况下进出站、上下车的", none, "联系运营单位工作人员获得帮助"⟩
theorem rule_ac9e53c0e724_37 (x : Request) :
    basis check_ac9e53c0e724_37 x = .allowed ↔ established check_ac9e53c0e724_37 x :=
  basis_iff check_ac9e53c0e724_37 x
example : tests check_ac9e53c0e724_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十二条（节选）　运营管理机构应当加强对轨道交通运营服务的监督，
加强工作
-/
def check_ac9e53c0e724_22 : Rule := ⟨"运营管理机构", .strengthen, "对轨道交通运营服务的监督"⟩
theorem rule_ac9e53c0e724_22 (e : Evidence) :
    review check_ac9e53c0e724_22 e = .missing ↔ gap check_ac9e53c0e724_22 e :=
  gap_iff check_ac9e53c0e724_22 e
example : tests check_ac9e53c0e724_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十四条（节选）　运营单位应当按照相关标准和规范设置安全生产管理机构，配备专职管理人员，建立安全预警和应急处置机制，健全安全生产管理制度和安全操作规程，维护运营安全。
明示主体的整句履行义务
-/
def check_ac9e53c0e724_24 : Rule :=
  ⟨"运营单位", "运营单位", "", "按照相关标准和规范设置安全生产管理机构，配备专职管理人员，建立安全预警和应急处置机制，健全安全生产管理制度和安全操作规程，维护运营安全", .duty⟩
theorem rule_ac9e53c0e724_24 (e : Evidence) :
    review check_ac9e53c0e724_24 e = outcome check_ac9e53c0e724_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac9e53c0e724_24.context = .yes ∧ e.party check_ac9e53c0e724_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac9e53c0e724_24.action = .yes ∧ qualification check_ac9e53c0e724_24 e = .yes :=
  review_iff check_ac9e53c0e724_24 e
example : tests check_ac9e53c0e724_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十五条（节选）　运营单位应当对从业人员进行安全教育和培训，保证从业人员具备必要的安全运营知识。
明示主体的整句履行义务
-/
def check_ac9e53c0e724_25 : Rule :=
  ⟨"运营单位", "运营单位", "", "对从业人员进行安全教育和培训，保证从业人员具备必要的安全运营知识", .duty⟩
theorem rule_ac9e53c0e724_25 (e : Evidence) :
    review check_ac9e53c0e724_25 e = outcome check_ac9e53c0e724_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac9e53c0e724_25.context = .yes ∧ e.party check_ac9e53c0e724_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac9e53c0e724_25.action = .yes ∧ qualification check_ac9e53c0e724_25 e = .yes :=
  review_iff check_ac9e53c0e724_25 e
example : tests check_ac9e53c0e724_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十八条（节选）　市交通运输主管部门应当会同公安、应急管理、综合行政执法、卫生健康、气象等有关单位，制定轨道交通运营突发事件应急预案，报市人民政府批准后实施。
明示主体的整句履行义务
-/
def check_ac9e53c0e724_38 : Rule :=
  ⟨"市交通运输主管部门", "市交通运输主管部门", "", "会同公安、应急管理、综合行政执法、卫生健康、气象等有关单位，制定轨道交通运营突发事件应急预案，报市人民政府批准后实施", .duty⟩
theorem rule_ac9e53c0e724_38 (e : Evidence) :
    review check_ac9e53c0e724_38 e = outcome check_ac9e53c0e724_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac9e53c0e724_38.context = .yes ∧ e.party check_ac9e53c0e724_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac9e53c0e724_38.action = .yes ∧ qualification check_ac9e53c0e724_38 e = .yes :=
  review_iff check_ac9e53c0e724_38 e
example : tests check_ac9e53c0e724_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十六条（节选）　运营单位应当将安全防护措施及专项整改方案报运营管理机构备案。
分项核对（备案事项）
-/
-- 限适用的运营单位，向运营管理机构备案的两项材料缺一即命中。
def appliesTo_ac9e53c0e724_26 (inScope measuresFiled planFiled : Bool) : Bool :=
  inScope && (!measuresFiled || !planFiled)
theorem rule_ac9e53c0e724_26 (inScope measuresFiled planFiled : Bool) :
    appliesTo_ac9e53c0e724_26 inScope measuresFiled planFiled = true ↔ inScope = true ∧ (measuresFiled = false ∨ planFiled = false) := by
  simp [appliesTo_ac9e53c0e724_26]
example : appliesTo_ac9e53c0e724_26 true true false = true := by decide
example : appliesTo_ac9e53c0e724_26 true false true = true := by decide
example : appliesTo_ac9e53c0e724_26 true false false = true := by decide
example : appliesTo_ac9e53c0e724_26 true true true = false := by decide
example : appliesTo_ac9e53c0e724_26 false true true = false := by decide
example : appliesTo_ac9e53c0e724_26 false true false = false := by decide
example : appliesTo_ac9e53c0e724_26 false false true = false := by decide
example : appliesTo_ac9e53c0e724_26 false false false = false := by decide

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十八条（节选）　本市根据轨道交通安全保护需要，设立轨道交通控制保护区，
实际情况和需要核对
-/
def check_ac9e53c0e724_28 : Rule :=
  ⟨"本市", .record, .need, "根据轨道交通安全保护需要", "设立轨道交通控制保护区"⟩
theorem rule_ac9e53c0e724_28 (e : Evidence) :
    review check_ac9e53c0e724_28 e = .matched ↔ confirmed check_ac9e53c0e724_28 e :=
  matched_iff check_ac9e53c0e724_28 e
example : tests check_ac9e53c0e724_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第二十九条（节选）　依法需要办理行政许可的，受理行政许可的部门应当就施工方案和安全保护方案书面征求运营管理机构、运营单位的意见；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac9e53c0e724_29 : Rule :=
  ⟨"依法需要办理行政许可的", "受理行政许可的部门", "", "就施工方案和安全保护方案书面征求运营管理机构、运营单位的意见", .duty⟩
theorem rule_ac9e53c0e724_29 (e : Evidence) :
    review check_ac9e53c0e724_29 e = outcome check_ac9e53c0e724_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac9e53c0e724_29.context = .yes ∧ e.party check_ac9e53c0e724_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac9e53c0e724_29.action = .yes ∧ qualification check_ac9e53c0e724_29 e = .yes :=
  review_iff check_ac9e53c0e724_29 e
example : tests check_ac9e53c0e724_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十条（节选）　运营单位应当加强对已建线路控制保护区的日常巡查，
正向行为及其限定核对
-/
def check_ac9e53c0e724_30 : Rule :=
  ⟨"运营单位", .duty, none, "加强", "对已建线路控制保护区的日常巡查"⟩
theorem rule_ac9e53c0e724_30 (e : Evidence) :
    review check_ac9e53c0e724_30 e = .fulfilled ∨ review check_ac9e53c0e724_30 e = .exercised ∨
      review check_ac9e53c0e724_30 e = .prohibited ↔ occurred check_ac9e53c0e724_30 e :=
  event_iff check_ac9e53c0e724_30 e
example : tests check_ac9e53c0e724_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十三条（节选）　在轨道交通车站、列车等设备设施范围内拍摄电影、电视剧、广告的，应当征得运营单位同意，
正向行为及其限定核对
-/
def check_ac9e53c0e724_33 : Rule :=
  ⟨"在轨道交通车站、列车等设备设施范围内拍摄电影、电视剧、广告的，", .duty, none, "征得", "运营单位同意"⟩
theorem rule_ac9e53c0e724_33 (e : Evidence) :
    review check_ac9e53c0e724_33 e = .fulfilled ∨ review check_ac9e53c0e724_33 e = .exercised ∨
      review check_ac9e53c0e724_33 e = .prohibited ↔ occurred check_ac9e53c0e724_33 e :=
  event_iff check_ac9e53c0e724_33 e
example : tests check_ac9e53c0e724_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十一条（节选）　禁止在轨道交通车站外侧堆放杂物、摆摊设点、乱停车辆、以及从事其他妨碍乘客通行和救援疏散的活动。
直接禁止行为
-/
def check_ac9e53c0e724_31 : Rule := ⟨.direct, "", "", "在轨道交通车站外侧堆放杂物、摆摊设点、乱停车辆、以及从事其他妨碍乘客通行和救援疏散的活动"⟩
theorem rule_ac9e53c0e724_31 (e : Evidence) :
    review check_ac9e53c0e724_31 e = .conflict ↔ conflictFacts check_ac9e53c0e724_31 e :=
  conflict_iff check_ac9e53c0e724_31 e
example : tests check_ac9e53c0e724_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十二条（节选）　利用车站、风亭、冷却塔等设置户外广告的，应当按照户外广告管理的相关规定执行。
条件义务
-/
def check_ac9e53c0e724_32 : Clause := .duty "利用车站、风亭、冷却塔等设置户外广告的" "" "按照户外广告管理的相关规定执行"
theorem rule_ac9e53c0e724_32 (f : Key → Fact) :
    evaluate check_ac9e53c0e724_32 f = .opposed ↔ Opposed check_ac9e53c0e724_32 f :=
  opposed_iff _ _
example : probes check_ac9e53c0e724_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十四条（节选）　禁止下列危及轨道交通运营安全的行为：（一）非法拦截列车，阻碍屏蔽门、车门关闭，强行上下车；
分项核对（乘车秩序）
-/
-- 只译第一项中的强行上车或强行下车，不排除同项其他行为。
def appliesTo_ac9e53c0e724_34 (forceBoard forceAlight : Bool) : Bool :=
  forceBoard || forceAlight
theorem rule_ac9e53c0e724_34 (forceBoard forceAlight : Bool) :
    appliesTo_ac9e53c0e724_34 forceBoard forceAlight = true ↔ forceBoard = true ∨ forceAlight = true := by
  simp [appliesTo_ac9e53c0e724_34]
example : appliesTo_ac9e53c0e724_34 true true = true := by decide
example : appliesTo_ac9e53c0e724_34 true false = true := by decide
example : appliesTo_ac9e53c0e724_34 false true = true := by decide
example : appliesTo_ac9e53c0e724_34 false false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十五条（节选）　禁止携带进站的物品目录，由公安机关会同交通运输主管部门制定并公告，
分项核对（目录公布）
-/
-- 仅核对公安机关会同交通运输主管部门制定目录与公告两项职责。
def appliesTo_ac9e53c0e724_35 (jointlyDrafted announced : Bool) : Bool :=
  jointlyDrafted && announced
theorem rule_ac9e53c0e724_35 (jointlyDrafted announced : Bool) :
    appliesTo_ac9e53c0e724_35 jointlyDrafted announced = true ↔ jointlyDrafted = true ∧ announced = true := by
  simp [appliesTo_ac9e53c0e724_35]
example : appliesTo_ac9e53c0e724_35 true true = true := by decide
example : appliesTo_ac9e53c0e724_35 true false = false := by decide
example : appliesTo_ac9e53c0e724_35 false true = false := by decide
example : appliesTo_ac9e53c0e724_35 false false = false := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十六条（节选）　公安机关应当对轨道交通安全检查工作进行指导、检查和监督，
分项核对（公安机关职责）
-/
-- 仅核对指导、检查和监督三项行政职责，不涉及具体实施方式。
def appliesTo_ac9e53c0e724_36 (guidance inspection oversight : Bool) : Bool :=
  guidance && (inspection && oversight)
theorem rule_ac9e53c0e724_36 (guidance inspection oversight : Bool) :
    appliesTo_ac9e53c0e724_36 guidance inspection oversight = true ↔ guidance = true ∧ (inspection = true ∧ oversight = true) := by
  simp [appliesTo_ac9e53c0e724_36]
example : appliesTo_ac9e53c0e724_36 true true true = true := by decide
example : appliesTo_ac9e53c0e724_36 true true false = false := by decide
example : appliesTo_ac9e53c0e724_36 true false true = false := by decide
example : appliesTo_ac9e53c0e724_36 true false false = false := by decide
example : appliesTo_ac9e53c0e724_36 false true true = false := by decide
example : appliesTo_ac9e53c0e724_36 false true false = false := by decide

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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第三十九条（节选）　轨道交通运营过程中发生突发事件时，运营单位应当及时启动具体应急预案，并按照相关规定向有关部门报告。
条件下的两项义务
-/
def check_ac9e53c0e724_39 : Branch := ⟨.dd, "轨道交通运营过程中发生突发事件时", "运营单位", "及时启动具体应急预案", "按照相关规定向有关部门报告"⟩
theorem rule_ac9e53c0e724_39 (e) :
    evaluate check_ac9e53c0e724_39 e = .opposed ↔ Violated check_ac9e53c0e724_39 e :=
  conflict_iff _ _
example : tests check_ac9e53c0e724_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十一条（节选）　因节假日、大型活动等原因造成客流量明显上升的，运营单位应当及时增加运力，并适时发布预警。
条件下的两项义务
-/
def check_ac9e53c0e724_41 : Branch := ⟨.dd, "因节假日、大型活动等原因造成客流量明显上升的", "运营单位", "及时增加运力", "适时发布预警"⟩
theorem rule_ac9e53c0e724_41 (e) :
    evaluate check_ac9e53c0e724_41 e = .opposed ↔ Violated check_ac9e53c0e724_41 e :=
  conflict_iff _ _
example : tests check_ac9e53c0e724_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十二条（节选）　轨道交通运营发生生产安全事故或者人身伤害事件，运营单位应当及时采取有效措施，
及时办理
-/
def check_ac9e53c0e724_42 : Rule := ⟨.time, "轨道交通运营发生生产安全事故或者人身伤害事件，运营单位", "及时", "采取有效措施"⟩
theorem rule_ac9e53c0e724_42 (e : Evidence) :
    review check_ac9e53c0e724_42 e = .complete ↔ fulfilled check_ac9e53c0e724_42 e :=
  complete_iff check_ac9e53c0e724_42 e
example : tests check_ac9e53c0e724_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十三条（节选）　违反本条例规定的行为，国家和省有关法律、法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_ac9e53c0e724_43 : Rule :=
  ⟨"违反本条例规定的行为", "国家和省有关法律、法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_ac9e53c0e724_43 (e : Evidence) (action : String) :
    (review check_ac9e53c0e724_43 e = .refer check_ac9e53c0e724_43.referral ↔
      ready check_ac9e53c0e724_43 e ∧ e.provision check_ac9e53c0e724_43.sources check_ac9e53c0e724_43.criterion = .yes) ∧
    (review check_ac9e53c0e724_43 e = .applyLocal action ↔ ready check_ac9e53c0e724_43 e ∧
      e.provision check_ac9e53c0e724_43.sources check_ac9e53c0e724_43.criterion = .no ∧
      ∃ c, check_ac9e53c0e724_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ac9e53c0e724_43 e action
example : tests check_ac9e53c0e724_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第四十四条　运营单位有下列行为之一的，由交通运输主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）违反本条例第十一条规定，未按规范设置运营、服务、安全、应急等设备设施并定期检查、维护、更新的；
（二）违反本条例第十二条规定，未按标准和规范设置指引导向和服务标志并定期维护的；
（三）违反本条例第十三条第二款规定，未按规定编制、执行运行计划或者擅自调整站点、首末班运营时间的；
（四）违反本条例第十四条第二款规定，未作出服务承诺或者违反服务承诺的；
（五）违反本条例第二十一条第一款规定，未及时采取故障应对措施的；
（六）违反本条例第三十二条第一款规定，广告设施、商业网点的设置影响轨道交通运营安全、影响指引导向和运营服务标志的使用和检修或者挤占疏散通道的；
（七）违反本条例第四十一条第二款、第三款规定，未按规定对大客流采取相应措施造成严重后果的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ac9e53c0e724_44 := inBand 1000000 3000000
theorem rule_ac9e53c0e724_44 (fen : Nat) :
    check_ac9e53c0e724_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ac9e53c0e724_44 999999, check_ac9e53c0e724_44 1000000, check_ac9e53c0e724_44 3000000, check_ac9e53c0e724_44 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第四十五条　运营单位有下列行为之一的，由交通运输主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款：
（一）违反本条例第十五条规定，未按要求为乘客提供良好的乘车环境的；
（二）违反本条例第十六条规定，未按要求向乘客提供信息服务的；
（三）违反本条例第二十三条第一款、第二款规定，未建立投诉、建议受理制度，或者未在规定时间对乘客投诉作出答复的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ac9e53c0e724_45 := inBand 100000 1000000
theorem rule_ac9e53c0e724_45 (fen : Nat) :
    check_ac9e53c0e724_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ac9e53c0e724_45 99999, check_ac9e53c0e724_45 100000, check_ac9e53c0e724_45 1000000, check_ac9e53c0e724_45 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第四十六条　违反本条例第十八条第一项、第二项规定的，由运营单位及时予以劝阻和制止；拒不改正的，由交通运输主管部门对单位处二百元以上一千元以下的罚款，对个人处二十元以上二百元以下的罚款。
"违反本条例第十八条第三项至第八项规定的，由运营单位及时予以劝阻和制止；拒不改正的，由交通运输主管部门处警告或者二十元以上一百元以下的罚款；情节严重的，处一百元以上三百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_ac9e53c0e724_46 := inBand 20000 100000
theorem rule_ac9e53c0e724_46 (fen : Nat) :
    check_ac9e53c0e724_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ac9e53c0e724_46 19999, check_ac9e53c0e724_46 20000, check_ac9e53c0e724_46 100000, check_ac9e53c0e724_46 100001) =
    (false, true, true, false) := by decide

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文
第四十七条　违反本条例第二十九条第一款、第二款规定，建设单位或者施工单位未按规定在施工前书面征求运营单位的意见，或者未按施工方案和安全保护方案要求采取相关保护措施的，由交通运输主管部门责令限期改正，并处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ac9e53c0e724_47 := inBand 1000000 3000000
theorem rule_ac9e53c0e724_47 (fen : Nat) :
    check_ac9e53c0e724_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ac9e53c0e724_47 999999, check_ac9e53c0e724_47 1000000, check_ac9e53c0e724_47 3000000, check_ac9e53c0e724_47 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十八条（节选）　造成损失的，行为人应当依法承担赔偿责任。
限定方式与履行义务
-/
def check_ac9e53c0e724_48 : Rule :=
  ⟨"造成损失的", "行为人", "依法", "承担赔偿责任", .duty⟩
theorem rule_ac9e53c0e724_48 (e : Evidence) :
    review check_ac9e53c0e724_48 e = outcome check_ac9e53c0e724_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac9e53c0e724_48.context = .yes ∧ e.party check_ac9e53c0e724_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac9e53c0e724_48.action = .yes ∧ qualification check_ac9e53c0e724_48 e = .yes :=
  review_iff check_ac9e53c0e724_48 e
example : tests check_ac9e53c0e724_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac9e53c0e724_49 : Rule := ⟨"ac9e53c0e724_49", .criminal, "构成犯罪的"⟩
theorem rule_ac9e53c0e724_49 (x : Evidence) :
    review check_ac9e53c0e724_49 x = .criminal ↔ supported check_ac9e53c0e724_49 x :=
  supported_iff check_ac9e53c0e724_49 x
example : tests check_ac9e53c0e724_49 =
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

/- 《宁波市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ce422fab0950
原文节选
第五十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac9e53c0e724_50 := reached 20170301
theorem rule_ac9e53c0e724_50 (d : Nat) (h : check_ac9e53c0e724_50 d) (later : Nat) (le : d ≤ later) :
    check_ac9e53c0e724_50 later := reached_later h le
example : ¬ check_ac9e53c0e724_50 20170228 ∧ check_ac9e53c0e724_50 20170301 := by
  unfold check_ac9e53c0e724_50 reached
  decide

end LocalLaw.Supplement
