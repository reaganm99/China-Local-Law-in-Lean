import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二十五条（节选）　旅游景区服务区、高速公路服务区、机场等相对独立区域未接入城镇污水管网的，应当建设污水处理设施，或者将产生的污水收集并转运至污水集中处理设施。
条件履责分支核对
-/
def check_f29a83a2fd30_25 : Rule := ⟨"旅游景区服务区、高速公路服务区、机场等相对独立区域未接入城镇污水管网的", .caseFact, "", .duty, "建设污水处理设施，或者将产生的污水收集并转运至污水集中处理设施"⟩
theorem rule_f29a83a2fd30_25 (e : Evidence) :
    favorable (review check_f29a83a2fd30_25 e) ↔ supported check_f29a83a2fd30_25 e :=
  review_iff check_f29a83a2fd30_25 e
example : tests check_f29a83a2fd30_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十八条（节选）　采取酬金制的，物业服务人应当对物业服务各项资金的收支情况建立台账，并接受业主、业主大会、业主委员会或者物业管理委员会的核查。
条件履责分支核对
-/
def check_cbae8a51b995_48 : Rule := ⟨"采取酬金制的", .caseFact, "物业服务人", .duty, "对物业服务各项资金的收支情况建立台账，并接受业主、业主大会、业主委员会或者物业管理委员会的核查"⟩
theorem rule_cbae8a51b995_48 (e : Evidence) :
    favorable (review check_cbae8a51b995_48 e) ↔ supported check_cbae8a51b995_48 e :=
  review_iff check_cbae8a51b995_48 e
example : tests check_cbae8a51b995_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
