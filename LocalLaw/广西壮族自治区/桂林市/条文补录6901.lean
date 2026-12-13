import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第九条（节选）　经批准公布的喀斯特景观资源保护管理规划，不得擅自改变。
擅自行为禁止核对
-/
def check_1b515a7a18f3_9 : Rule :=
  ⟨"经批准公布的喀斯特景观资源保护管理规划，不得擅自", "", none, true, "改变"⟩
theorem rule_1b515a7a18f3_9 (e : Evidence) :
    review check_1b515a7a18f3_9 e = .triggered ↔ triggered check_1b515a7a18f3_9 e :=
  triggered_iff check_1b515a7a18f3_9 e
example : tests check_1b515a7a18f3_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第八条（节选）　经审定的修建性详细规划、建设工程设计方案不得擅自修改。
擅自行为禁止核对
-/
def check_086cb1fe16be_8 : Rule :=
  ⟨"经审定的修建性详细规划、建设工程设计方案不得擅自", "", none, true, "修改"⟩
theorem rule_086cb1fe16be_8 (e : Evidence) :
    review check_086cb1fe16be_8 e = .triggered ↔ triggered check_086cb1fe16be_8 e :=
  triggered_iff check_086cb1fe16be_8 e
example : tests check_086cb1fe16be_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
