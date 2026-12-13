import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第三条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_22c157c3bc7f_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_22c157c3bc7f_3 (a : Bool) (seen : String → Option Bool) :
    combined_22c157c3bc7f_3 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_22c157c3bc7f_3]
example : combined_22c157c3bc7f_3 true (fun _ => some true) = true := by decide
example : combined_22c157c3bc7f_3 true (fun _ => some false) = false := by decide
example : combined_22c157c3bc7f_3 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_22c157c3bc7f_3 false (fun _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十八条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_6a3d19fac669_28 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_6a3d19fac669_28 (a : Bool) (seen : String → Option Bool) :
    combined_6a3d19fac669_28 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_6a3d19fac669_28]
example : combined_6a3d19fac669_28 true (fun _ => some true) = true := by decide
example : combined_6a3d19fac669_28 true (fun _ => some false) = false := by decide
example : combined_6a3d19fac669_28 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_6a3d19fac669_28 false (fun _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第九条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_872ae7fb70a9_9 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_872ae7fb70a9_9 (a : Bool) (seen : String → Option Bool) :
    combined_872ae7fb70a9_9 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_872ae7fb70a9_9]
example : combined_872ae7fb70a9_9 true (fun _ => some true) = true := by decide
example : combined_872ae7fb70a9_9 true (fun _ => some false) = false := by decide
example : combined_872ae7fb70a9_9 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_872ae7fb70a9_9 false (fun _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十八条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_872ae7fb70a9_28 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_872ae7fb70a9_28 (a : Bool) (seen : String → Option Bool) :
    combined_872ae7fb70a9_28 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_872ae7fb70a9_28]
example : combined_872ae7fb70a9_28 true (fun _ => some true) = true := by decide
example : combined_872ae7fb70a9_28 true (fun _ => some false) = false := by decide
example : combined_872ae7fb70a9_28 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_872ae7fb70a9_28 false (fun _ => some true) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第十六条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_b68416f482f4_16 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_b68416f482f4_16 (a : Bool) (seen : String → Option Bool) :
    combined_b68416f482f4_16 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_b68416f482f4_16]
example : combined_b68416f482f4_16 true (fun _ => some true) = true := by decide
example : combined_b68416f482f4_16 true (fun _ => some false) = false := by decide
example : combined_b68416f482f4_16 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_b68416f482f4_16 false (fun _ => some true) = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十二条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_b68416f482f4_32 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_b68416f482f4_32 (a : Bool) (seen : String → Option Bool) :
    combined_b68416f482f4_32 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_b68416f482f4_32]
example : combined_b68416f482f4_32 true (fun _ => some true) = true := by decide
example : combined_b68416f482f4_32 true (fun _ => some false) = false := by decide
example : combined_b68416f482f4_32 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_b68416f482f4_32 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
