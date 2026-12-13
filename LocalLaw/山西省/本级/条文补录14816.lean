import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十三条（节选）　禁止承包单位将其承包的全部建筑工程转包给他人。
禁止行为与对象同案核对
-/
def check_b7b396a2af4b_13 : Rule :=
  ⟨"", .ban, none, "承包", "单位将其承包的全部建筑工程转包给他人"⟩
theorem rule_b7b396a2af4b_13 (e : Evidence) :
    review check_b7b396a2af4b_13 e = .fulfilled ∨ review check_b7b396a2af4b_13 e = .exercised ∨
      review check_b7b396a2af4b_13 e = .prohibited ↔ occurred check_b7b396a2af4b_13 e :=
  event_iff check_b7b396a2af4b_13 e
example : tests check_b7b396a2af4b_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
