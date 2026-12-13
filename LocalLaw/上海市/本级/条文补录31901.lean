import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第四条（节选）　支持和保障
同一事项的多项并列要求
-/
def combined_c9dfe2428413_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "保障" = some true))
theorem rule_c9dfe2428413_4 (a : Bool) (seen : String → Option Bool) :
    combined_c9dfe2428413_4 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "保障" = some true) := by simp [combined_c9dfe2428413_4]
example : combined_c9dfe2428413_4 true (fun _ => some true) = true := by decide
example : combined_c9dfe2428413_4 true (fun _ => some false) = false := by decide
example : combined_c9dfe2428413_4 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_c9dfe2428413_4 false (fun _ => some true) = false := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十九条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_7fa2c991aff9_59 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_7fa2c991aff9_59 (a : Bool) (seen : String → Option Bool) :
    combined_7fa2c991aff9_59 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_7fa2c991aff9_59]
example : combined_7fa2c991aff9_59 true (fun _ => some true) = true := by decide
example : combined_7fa2c991aff9_59 true (fun _ => some false) = false := by decide
example : combined_7fa2c991aff9_59 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_7fa2c991aff9_59 false (fun _ => some true) = false := by decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三条（节选）　教育和保护
同一事项的多项并列要求
-/
def combined_861079669184_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "教育" = some true ∧ seen "保护" = some true))
theorem rule_861079669184_3 (a : Bool) (seen : String → Option Bool) :
    combined_861079669184_3 a seen = true ↔ a = true ∧ (seen "教育" = some true ∧ seen "保护" = some true) := by simp [combined_861079669184_3]
example : combined_861079669184_3 true (fun _ => some true) = true := by decide
example : combined_861079669184_3 true (fun _ => some false) = false := by decide
example : combined_861079669184_3 true (fun s => if s == "教育" then some true else none) = false := by decide
example : combined_861079669184_3 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
