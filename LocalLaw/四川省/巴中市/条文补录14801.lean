import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十三条（节选）　时段性临时停车需求突出的路段，可以设置禁止长时停车标志、标线并增设辅助交通标志，
同一记录可选事项核对
-/
def check_489506208185_23 : Rule :=
  ⟨"时段性临时停车需求突出的路段，可以", true, .actSetUp, "禁止长时停车标志、标线并增设辅助交通标志"⟩
theorem rule_489506208185_23 (e : Evidence) :
    review check_489506208185_23 e = .matched ↔ backed check_489506208185_23 e :=
  matched_iff check_489506208185_23 e
example : tests check_489506208185_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
