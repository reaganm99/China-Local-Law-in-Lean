import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十六条（节选）　城市绿地的养护管理责任人按照下列规定确定：（一）公共绿地、防护绿地、风景林地，由园林绿化管理机构或者政府确定的相关单位负责；（二）单位附属绿地，由所在单位负责；（三）居住区绿地，由全体业主或者其委托的物业服务人负责，或者由城市绿化主管部门确定的单位负责；（四）建设工程范围内保留的绿地，在建设期间由建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_f39c8fc309c3_16 : Rule :=
  ⟨"城市绿地的养护管理责任人按照下列规定确定：", .candidate, ["公共绿地、防护绿地、风景林地，由园林绿化管理机构或者政府确定的相关单位负责", "单位附属绿地，由所在单位负责", "居住区绿地，由全体业主或者其委托的物业服务人负责，或者由城市绿化主管部门确定的单位负责", "建设工程范围内保留的绿地，在建设期间由建设单位负责"]⟩
theorem rule_f39c8fc309c3_16 (e : Evidence) :
    confirmed check_f39c8fc309c3_16 e = true ↔ e.sameCase = true ∧ e.common check_f39c8fc309c3_16.head = .yes ∧
      (∃ s ∈ check_f39c8fc309c3_16.items, matched check_f39c8fc309c3_16 e s = true) ∧
      (requiresAll check_f39c8fc309c3_16.mode = true → ∀ s ∈ check_f39c8fc309c3_16.items, accounted check_f39c8fc309c3_16 e s = true) :=
  confirmed_iff check_f39c8fc309c3_16 e
set_option maxRecDepth 4096 in
example : tests check_f39c8fc309c3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第九条（节选）　倡导维护公共秩序，遵守下列行为规范：（一）在公共场所衣着整洁，言行得体；（二）文明就医，尊重医护人员，遵守公共医疗秩序；（三）市场消费、等候服务、上下楼梯、搭乘电梯依次排队，有序礼让；（四）观看体育比赛、文艺演出等，遵守场馆秩序，爱护场馆设施。
连续编号分项核对·列举事项的分项归属
-/
def check_d3719e2a9378_9 : Rule :=
  ⟨"倡导维护公共秩序，遵守下列行为规范：", .candidate, ["在公共场所衣着整洁，言行得体", "文明就医，尊重医护人员，遵守公共医疗秩序", "市场消费、等候服务、上下楼梯、搭乘电梯依次排队，有序礼让", "观看体育比赛、文艺演出等，遵守场馆秩序，爱护场馆设施"]⟩
theorem rule_d3719e2a9378_9 (e : Evidence) :
    confirmed check_d3719e2a9378_9 e = true ↔ e.sameCase = true ∧ e.common check_d3719e2a9378_9.head = .yes ∧
      (∃ s ∈ check_d3719e2a9378_9.items, matched check_d3719e2a9378_9 e s = true) ∧
      (requiresAll check_d3719e2a9378_9.mode = true → ∀ s ∈ check_d3719e2a9378_9.items, accounted check_d3719e2a9378_9 e s = true) :=
  confirmed_iff check_d3719e2a9378_9 e
set_option maxRecDepth 4096 in
example : tests check_d3719e2a9378_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
