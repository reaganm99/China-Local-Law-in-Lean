import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十四条（节选）　拒不改正的，可以拒绝接收，并向所在地环境卫生主管部门报告。
条件授权分支核对
-/
def check_1e8ce9ade0f5_24 : Rule := ⟨"拒不改正的", .caseFact, "", .permission, "拒绝接收，并向所在地环境卫生主管部门报告"⟩
theorem rule_1e8ce9ade0f5_24 (e : Evidence) :
    favorable (review check_1e8ce9ade0f5_24 e) ↔ supported check_1e8ce9ade0f5_24 e :=
  review_iff check_1e8ce9ade0f5_24 e
example : tests check_1e8ce9ade0f5_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十四条（节选）　各类彩旗、布幔、气球、彩虹气膜、空飘物等广告，符合大型户外广告标准的，应当按照批准的地点、时限和空间设置，保持整洁完好，设置期满后及时清除。
条件履责分支核对
-/
def check_750efd66a66d_14 : Rule := ⟨"各类彩旗、布幔、气球、彩虹气膜、空飘物等广告，符合大型户外广告标准的", .caseFact, "", .duty, "按照批准的地点、时限和空间设置，保持整洁完好，设置期满后及时清除"⟩
theorem rule_750efd66a66d_14 (e : Evidence) :
    favorable (review check_750efd66a66d_14 e) ↔ supported check_750efd66a66d_14 e :=
  review_iff check_750efd66a66d_14 e
example : tests check_750efd66a66d_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
