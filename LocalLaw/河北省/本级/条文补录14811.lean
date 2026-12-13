import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十九条（节选）　城市、县人民政府城乡规划主管部门受理申请后，应当现场踏勘规划用地，核实建设用地位置和界限。
指定事件之后的办理记录
-/
def check_0713ee63705a_49 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门受理申请", "应当现场踏勘规划用地，核实建设用地位置和界限", .after⟩
theorem rule_0713ee63705a_49 (e : Evidence) :
    recordedInPhase check_0713ee63705a_49 e = true ↔ e.sameCase = true ∧
    e.context check_0713ee63705a_49.anchor = .yes ∧ e.occurrence check_0713ee63705a_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0713ee63705a_49.mode e = true :=
  timing_iff check_0713ee63705a_49 e
example : tests check_0713ee63705a_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第九条（节选）　从事矿山建设工程施工的单位，必须经省劳动行政主管部门或者其授权的市劳动行政主管部门进行安全技术资格审查，取得由省劳动行政主管部门颁发的矿山建设工程施工安全资格证书，到省建设行政主管部门申请或者核验资格等级证书后，方可从事矿山建设工程的施工。
指定事件之后的办理记录
-/
def check_c27ae4528192_9 : Rule :=
  ⟨"从事矿山建设工程施工的单位，必须经省劳动行政主管部门或者其授权的市劳动行政主管部门进行安全技术资格审查，取得由省劳动行政主管部门颁发的矿山建设工程施工安全资格证书，到省建设行政主管部门申请或者核验资格等级证书", "方可从事矿山建设工程的施工", .after⟩
theorem rule_c27ae4528192_9 (e : Evidence) :
    recordedInPhase check_c27ae4528192_9 e = true ↔ e.sameCase = true ∧
    e.context check_c27ae4528192_9.anchor = .yes ∧ e.occurrence check_c27ae4528192_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c27ae4528192_9.mode e = true :=
  timing_iff check_c27ae4528192_9 e
example : tests check_c27ae4528192_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
