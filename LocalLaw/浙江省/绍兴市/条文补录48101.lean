import LocalLaw.BasisActions
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.EnumeratedTests
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.Measures
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.Procedure
import LocalLaw.ScopedActs

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《浙江省实施〈中华人民共和国道路交通安全法〉办法》等法律法规，结合本市实际，制定本规定。
地方制定条款中的本地实际
-/
def check_988d867d4a16_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《浙江省实施〈中华人民共和国道路交通安全法〉办法》等法律法规，", .circumstance, "结合本市实际", "制定本规定"⟩
theorem rule_988d867d4a16_1 (e : Evidence) :
    review check_988d867d4a16_1 e = .recorded ↔ e.scope check_988d867d4a16_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_988d867d4a16_1 e = .yes ∧ e.record check_988d867d4a16_1.action = .yes ∧
      e.follows check_988d867d4a16_1.basis check_988d867d4a16_1.action = .yes :=
  recorded_iff check_988d867d4a16_1 e
example : tests check_988d867d4a16_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文
第二条　本规定适用于本市行政区域内道路交通安全管理活动。
地域和事项 · 「本规定适用于本市行政区域内道路交通安全管理活动。」
-/
def domain_988d867d4a16_2 : Domain := ⟨"浙江省", "绍兴市", "道路交通安全管理活动", false⟩
def check_988d867d4a16_2 := route domain_988d867d4a16_2
theorem rule_988d867d4a16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_988d867d4a16_2 p c fact other = .included ↔ territory domain_988d867d4a16_2 p c ∧
    fact domain_988d867d4a16_2.subject = .yes ∧ (domain_988d867d4a16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_988d867d4a16_2 p c fact other
example : check_988d867d4a16_2 "浙江省" "绍兴市" (fun _ => .yes) .no = .included := by decide
example : check_988d867d4a16_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_988d867d4a16_2 "浙江省" "绍兴市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对道路交通安全工作的领导，建立道路交通安全管理议事协调机构，负责道路交通安全管理工作的统筹、指导、协调、监督，其具体职责为：（一）研究道路交通安全管理重大政策措施和重大问题解决方案；（二）协调、监督道路交通安全管理重大事项和重大突发事件的处理；
按引导语核对前两项的归属
-/
def check_988d867d4a16_3 : Rule :=
  ⟨"市、县（市、区）人民政府应当加强对道路交通安全工作的领导，建立道路交通安全管理议事协调机构，负责道路交通安全管理工作的统筹、指导、协调、监督，其具体职责为", .member, "研究道路交通安全管理重大政策措施和重大问题解决方案", "协调、监督道路交通安全管理重大事项和重大突发事件的处理"⟩
theorem rule_988d867d4a16_3 (e : Evidence) (i : Position) :
    review check_988d867d4a16_3 e i = .listed ↔
    e.applies check_988d867d4a16_3 i (words check_988d867d4a16_3 i) = .yes ∧
    e.fact check_988d867d4a16_3 i (words check_988d867d4a16_3 i) = .yes :=
  positive_iff check_988d867d4a16_3 e i
example : tests check_988d867d4a16_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第四条（节选）　市、县（市）公安机关交通管理部门应当会同自然资源和规划、建设、交通运输、综合行政执法、应急救援等部门编制道路交通安全管理规划，
会同办理
-/
def check_988d867d4a16_4 : Rule := ⟨.joint, "市、县（市）公安机关交通管理部门", "会同自然资源和规划、建设、交通运输、综合行政执法、应急救援等部门", "编制道路交通安全管理规划"⟩
theorem rule_988d867d4a16_4 (e : Evidence) :
    review check_988d867d4a16_4 e = .complete ↔ fulfilled check_988d867d4a16_4 e :=
  complete_iff check_988d867d4a16_4 e
example : tests check_988d867d4a16_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第五条（节选）　道路交通影响评价应当作为建设项目规划选址或者拟定出让用地规划条件的依据；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_988d867d4a16_5 : Rule :=
  ⟨"道路交通影响评价", "本分句依上下文确定的适用主体", "", "作为建设项目规划选址或者拟定出让用地规划条件的依据", .duty⟩
theorem rule_988d867d4a16_5 (e : Evidence) :
    review check_988d867d4a16_5 e = outcome check_988d867d4a16_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_988d867d4a16_5.context = .yes ∧ e.party check_988d867d4a16_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_988d867d4a16_5.action = .yes ∧ qualification check_988d867d4a16_5 e = .yes :=
  review_iff check_988d867d4a16_5 e
example : tests check_988d867d4a16_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第六条（节选）　对连接省级以上工业园区以及物流园区的主要道路设置货运车辆禁令性标志、标线的，公路、城市道路等道路管理部门应当会同公安机关交通管理部门实行公开听证，并在设置禁令性标志、标线五日前向社会公告。
条件下的两项义务
-/
def check_988d867d4a16_6 : Branch := ⟨.dd, "对连接省级以上工业园区以及物流园区的主要道路设置货运车辆禁令性标志、标线的", "公路、城市道路等道路管理部门", "会同公安机关交通管理部门实行公开听证", "在设置禁令性标志、标线五日前向社会公告"⟩
theorem rule_988d867d4a16_6 (e) :
    evaluate check_988d867d4a16_6 e = .opposed ↔ Violated check_988d867d4a16_6 e :=
  conflict_iff _ _
example : tests check_988d867d4a16_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第七条（节选）　交通标志、交通标线、防撞护栏以及其他交通安全设施发生损毁、灭失的，有关道路管理部门或者养护单位应当设置警示标志并及时修复。
条件义务
-/
def check_988d867d4a16_7 : Clause := .duty "交通标志、交通标线、防撞护栏以及其他交通安全设施发生损毁、灭失的" "有关道路管理部门或者养护单位" "设置警示标志并及时修复"
theorem rule_988d867d4a16_7 (f : Key → Fact) :
    evaluate check_988d867d4a16_7 f = .opposed ↔ Opposed check_988d867d4a16_7 f :=
  opposed_iff _ _
example : probes check_988d867d4a16_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十一条（节选）　发现车辆存在安全隐患的，应当依照各自职责督促车辆所有人、管理人或者驾驶人立即消除安全隐患。
条件义务
-/
def check_988d867d4a16_11 : Clause := .duty "发现车辆存在安全隐患的" "" "依照各自职责督促车辆所有人、管理人或者驾驶人立即消除安全隐患"
theorem rule_988d867d4a16_11 (f : Key → Fact) :
    evaluate check_988d867d4a16_11 f = .opposed ↔ Opposed check_988d867d4a16_11 f :=
  opposed_iff _ _
example : probes check_988d867d4a16_11 =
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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文
第八条　道路上空、路侧以及隔离带上的管线、宣传牌（栏）、横幅、树木等，应当与交通安全设施保持必要的距离，不得遮挡路灯、交通信号灯、交通标志、交通技术监控设备，不得妨碍安全视距和影响通行。
管线建设、宣传牌（栏）和横幅设置、树木种植可能影响道路交通安全且需要依法审批的，相关审批部门应当主动征询公安机关交通管理部门意见。
管线产权单位，宣传牌（栏）、横幅设置单位以及园林绿化养护单位应当定期巡查，对出现妨碍安全视距或者影响道路安全通行情形的，应当及时采取措施，排除妨碍。
违反本条第一款、第三款规定的，由公安机关交通管理部门责令排除妨碍；拒不履行的，处二百元以上二千元以下罚款，并强制排除妨碍，所需费用由当事人承担。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_988d867d4a16_8 := inBand 20000 200000
theorem rule_988d867d4a16_8 (fen : Nat) :
    check_988d867d4a16_8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_988d867d4a16_8 19999, check_988d867d4a16_8 20000, check_988d867d4a16_8 200000, check_988d867d4a16_8 200001) =
    (false, true, true, false) := by decide

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文
第十条　旅游客车、公路营运载客汽车、大型非营运载客汽车、危险货物运输车、重型载货汽车、半挂牵引车，应当安装、使用符合国家标准的行驶记录仪。机动车所有人、管理人和驾驶人应当保持行驶记录仪的正常运行。
旅游客车、公路营运载客汽车、危险货物运输车、重型载货汽车、半挂牵引车的所有人或者管理人应当对车辆进行实时动态监控，发现车辆行驶记录仪运行异常等情况，应当及时修复。交通运输管理部门应当督促上述车辆所有人或者管理人落实动态监控责任。
交通运输管理部门应当会同公安机关交通管理部门根据车辆所有人或者管理人安全营运状况，有计划推进危险货物运输车、重型载货汽车、半挂牵引车安装转向可视系统或者补盲镜、倒车及转弯语音提示器、防卷入防护装置等安全设备。
违反本条第二款规定，机动车所有人、管理人伪造、篡改、删除车辆动态监控数据的，由交通运输管理部门责令改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_988d867d4a16_10 := inBand 200000 500000
theorem rule_988d867d4a16_10 (fen : Nat) :
    check_988d867d4a16_10 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_988d867d4a16_10 199999, check_988d867d4a16_10 200000, check_988d867d4a16_10 500000, check_988d867d4a16_10 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据区域停车需求，加强停车场（库）的建设和管理，
根据实际情况办理
-/
def check_988d867d4a16_9 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据区域停车需求", "加强停车场（库）的建设和管理"⟩
theorem rule_988d867d4a16_9 (e : Evidence) :
    review check_988d867d4a16_9 e = .missing ↔ gap check_988d867d4a16_9 e :=
  gap_iff check_988d867d4a16_9 e
example : tests check_988d867d4a16_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十二条（节选）　道路运输经营单位应当建立、实施本单位安全生产责任制，并履行下列职责:（一）由主要负责人负责单位安全生产工作，并设置安全生产管理机构或者配备专职安全生产管理人员；（二）预防和纠正车辆超速、超载、超员或者驾驶人疲劳驾驶等影响道路交通安全的行为；（三）建立交通安全教育学习制度，每月对所属营运车辆驾驶人开展交通安全教育和宣传；（四）聘用驾驶人驾驶营运车辆的，应当查验其驾驶资格、从业资格以及道路交通安全培训情况；（五）督促驾驶人及时处理交通事故，纠正交通安全违法行为。
逐项履行和适用性核对
-/
def check_988d867d4a16_12 : Rule :=
  ⟨"道路运输经营单位应当建立、实施本单位安全生产责任制，并履行下列职责:", .joint, "由主要负责人负责单位安全生产工作，并设置安全生产管理机构或者配备专职安全生产管理人员", "预防和纠正车辆超速、超载、超员或者驾驶人疲劳驾驶等影响道路交通安全的行为", ["建立交通安全教育学习制度，每月对所属营运车辆驾驶人开展交通安全教育和宣传",
   "聘用驾驶人驾驶营运车辆的，应当查验其驾驶资格、从业资格以及道路交通安全培训情况",
   "督促驾驶人及时处理交通事故，纠正交通安全违法行为"]⟩
theorem rule_988d867d4a16_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_988d867d4a16_12 s xs = hit check_988d867d4a16_12.mode ↔
      s = .yes ∧ xs.length = count check_988d867d4a16_12 ∧ witness check_988d867d4a16_12.mode ∈ xs :=
  hit_iff check_988d867d4a16_12 s xs
example : tests check_988d867d4a16_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十四条（节选）　公共汽车行驶过程中，驾驶人应当避免与乘客发生纷争；
分句条件义务
-/
def check_988d867d4a16_14 : Branch := ⟨.d, "公共汽车行驶过程中", "驾驶人", "避免与乘客发生纷争", ""⟩
theorem rule_988d867d4a16_14 (e) :
    evaluate check_988d867d4a16_14 e = .opposed ↔ Violated check_988d867d4a16_14 e :=
  conflict_iff _ _
example : tests check_988d867d4a16_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十五条（节选）　禁止行人和下列车辆进入城市快速路：（一）非机动车；（二）拖拉机；（三）轮式专用机械车、铰接式客车、全挂拖斗车、三轮汽车以及其他设计最高时速低于七十公里的机动车；（四）城市快速路交通标志禁止通行的其他车辆。
连续编号分项核对·列举禁令的行为命中
-/
def check_988d867d4a16_15 : Rule :=
  ⟨"禁止行人和下列车辆进入城市快速路：", .prohibited, ["非机动车", "拖拉机", "轮式专用机械车、铰接式客车、全挂拖斗车、三轮汽车以及其他设计最高时速低于七十公里的机动车", "城市快速路交通标志禁止通行的其他车辆"]⟩
theorem rule_988d867d4a16_15 (e : Evidence) :
    confirmed check_988d867d4a16_15 e = true ↔ e.sameCase = true ∧ e.common check_988d867d4a16_15.head = .yes ∧
      (∃ s ∈ check_988d867d4a16_15.items, matched check_988d867d4a16_15 e s = true) ∧
      (requiresAll check_988d867d4a16_15.mode = true → ∀ s ∈ check_988d867d4a16_15.items, accounted check_988d867d4a16_15 e s = true) :=
  confirmed_iff check_988d867d4a16_15 e
set_option maxRecDepth 4096 in
example : tests check_988d867d4a16_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立道路交通事故伤员急救、清障救援等联动机制，
建立或设立事项
-/
def check_988d867d4a16_16 : Rule := ⟨.establish, "市、县（市、区）人民政府", "道路交通事故伤员急救、清障救援等联动机制"⟩
theorem rule_988d867d4a16_16 (e : Evidence) :
    review check_988d867d4a16_16 e = .missing ↔ gap check_988d867d4a16_16 e :=
  gap_iff check_988d867d4a16_16 e
example : tests check_988d867d4a16_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十七条（节选）　公安机关交通管理部门应当会同乡镇人民政府、街道办事处加强对基层交通安全管理组织的业务指导，发挥其信息收集、法制宣传、隐患排查、秩序维护、违法提醒等协助道路交通安全管理的作用。
明示主体的整句履行义务
-/
def check_988d867d4a16_17 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "会同乡镇人民政府、街道办事处加强对基层交通安全管理组织的业务指导，发挥其信息收集、法制宣传、隐患排查、秩序维护、违法提醒等协助道路交通安全管理的作用", .duty⟩
theorem rule_988d867d4a16_17 (e : Evidence) :
    review check_988d867d4a16_17 e = outcome check_988d867d4a16_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_988d867d4a16_17.context = .yes ∧ e.party check_988d867d4a16_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_988d867d4a16_17.action = .yes ∧ qualification check_988d867d4a16_17 e = .yes :=
  review_iff check_988d867d4a16_17 e
example : tests check_988d867d4a16_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十八条（节选）　公安机关交通管理勤务类警务辅助人员可以协助交通警察开展疏导交通，劝阻、纠正交通违法行为，采集交通违法信息等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_988d867d4a16_18 : Rule :=
  ⟨"公安机关交通管理勤务类警务辅助人员", "公安机关交通管理勤务类警务辅助人员", "", "协助交通警察开展疏导交通，劝阻、纠正交通违法行为，采集交通违法信息等工作", .choice⟩
theorem rule_988d867d4a16_18 (e : Evidence) :
    review check_988d867d4a16_18 e = outcome check_988d867d4a16_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_988d867d4a16_18.context = .yes ∧ e.party check_988d867d4a16_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_988d867d4a16_18.action = .yes ∧ qualification check_988d867d4a16_18 e = .yes :=
  review_iff check_988d867d4a16_18 e
example : tests check_988d867d4a16_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第十九条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_988d867d4a16_19 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_988d867d4a16_19 (e : Evidence) :
    review check_988d867d4a16_19 e = .refer ↔ directs check_988d867d4a16_19 e :=
  refer_iff check_988d867d4a16_19 e
example : tests check_988d867d4a16_19 =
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

/- 《绍兴市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176027b3f4d336f
原文节选
第二十条（节选）　本规定自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_988d867d4a16_20 := reached 20201201
theorem rule_988d867d4a16_20 (d : Nat) (h : check_988d867d4a16_20 d) (later : Nat) (le : d ≤ later) :
    check_988d867d4a16_20 later := reached_later h le
example : ¬ check_988d867d4a16_20 20201130 ∧ check_988d867d4a16_20 20201201 := by
  unfold check_988d867d4a16_20 reached
  decide

end LocalLaw.Supplement
