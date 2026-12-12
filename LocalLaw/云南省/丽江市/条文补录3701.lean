import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十条（节选）　生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类标准的，可以要求生活垃圾收集、运输单位改正；
条件授权分支核对
-/
def check_8aaffd0a314c_30 : Rule := ⟨"生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类标准的", .caseFact, "", .permission, "要求生活垃圾收集、运输单位改正"⟩
theorem rule_8aaffd0a314c_30 (e : Evidence) :
    favorable (review check_8aaffd0a314c_30 e) ↔ supported check_8aaffd0a314c_30 e :=
  review_iff check_8aaffd0a314c_30 e
example : tests check_8aaffd0a314c_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
