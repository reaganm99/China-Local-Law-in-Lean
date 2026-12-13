import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第二十四条（节选）　进行当地未发生的农业有害生物活体试验、研究，应当……
属地前提与两类活动
只判断属地前提及试验、研究两类活动的适用范围。当地发生事实需另行认定，不能把缺少资料当作当地未发生。
-/
-- 仅在两类活动中才需要认定本地发生事实。none 单列为待核。
def check_3b05063f65c1_24 (trial research : Bool) (occurredLocally : Option Bool) : Option Bool :=
  if trial || research then occurredLocally.map Bool.not else some false

theorem rule_3b05063f65c1_24 (trial research : Bool) (occurredLocally : Option Bool) :
    (check_3b05063f65c1_24 trial research occurredLocally = some true ↔
      (trial = true ∨ research = true) ∧ occurredLocally = some false) ∧
    (check_3b05063f65c1_24 trial research occurredLocally = none ↔
      (trial = true ∨ research = true) ∧ occurredLocally = none) := by
  cases occurredLocally with
  | none => cases trial <;> cases research <;> decide
  | some b => cases b <;> cases trial <;> cases research <;> decide
example : check_3b05063f65c1_24 true false (some false) = some true := by decide
example : check_3b05063f65c1_24 false true (some false) = some true := by decide
example : check_3b05063f65c1_24 true false none = none := by decide
example : check_3b05063f65c1_24 false false none = some false := by decide
example : check_3b05063f65c1_24 true true (some true) = some false := by decide

end LocalLaw.Supplement
