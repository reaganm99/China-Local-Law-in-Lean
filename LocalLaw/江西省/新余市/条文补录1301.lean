import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十四条（节选）　沿仙女湖500米内不得新建餐饮项目。
直接禁止行为
-/
def check_2b5c4e9dd3b9_14 : Rule := ⟨.direct, "沿仙女湖500米内", "", "新建餐饮项目"⟩
theorem rule_2b5c4e9dd3b9_14 (e : Evidence) :
    review check_2b5c4e9dd3b9_14 e = .conflict ↔ conflictFacts check_2b5c4e9dd3b9_14 e :=
  conflict_iff check_2b5c4e9dd3b9_14 e
example : tests check_2b5c4e9dd3b9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十五条（节选）　保护区及环仙女湖的乡镇人民政府和街道办事处行政区域内禁止建设畜禽养殖场、养殖小区。
直接禁止行为
-/
def check_2b5c4e9dd3b9_15 : Rule := ⟨.direct, "保护区及环仙女湖的乡镇人民政府和街道办事处行政区域内", "", "建设畜禽养殖场、养殖小区"⟩
theorem rule_2b5c4e9dd3b9_15 (e : Evidence) :
    review check_2b5c4e9dd3b9_15 e = .conflict ↔ conflictFacts check_2b5c4e9dd3b9_15 e :=
  conflict_iff check_2b5c4e9dd3b9_15 e
example : tests check_2b5c4e9dd3b9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第二十六条（节选）　禁止将收容救助的犬只用于经营活动。
直接禁止行为
-/
def check_c14790ea3bc6_26 : Rule := ⟨.direct, "", "", "将收容救助的犬只用于经营活动"⟩
theorem rule_c14790ea3bc6_26 (e : Evidence) :
    review check_c14790ea3bc6_26 e = .conflict ↔ conflictFacts check_c14790ea3bc6_26 e :=
  conflict_iff check_c14790ea3bc6_26 e
example : tests check_c14790ea3bc6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
