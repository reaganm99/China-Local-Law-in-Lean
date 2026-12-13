import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十八条（节选）　各级人民政府结合本地乡村资源实际，吸引创新创业主体开展农文旅融合的创新创业活动：（一）利用客家菜等传统美食以及土特产等资源，开发乡村旅游商品，培育特色美食；（二）活化利用客家围龙屋、名人故居等乡村建筑文物遗存，以及传统村落等资源，打造文旅特色小镇、村落；（三）利用非物质文化遗产、手工技艺、特色产业等开发乡村旅游文创产品；（四）开发乡村文化、农业科普、农事体验、书画写生等项目，培育、拓展乡村研学产品；（五）其他农文旅融合的创新创业活动。
列举事项的分项归属
-/
def check_ca920355f6b8_38 : Rule :=
  ⟨"各级人民政府结合本地乡村资源实际，吸引创新创业主体开展农文旅融合的创新创业活动：", .candidate, ["利用客家菜等传统美食以及土特产等资源，开发乡村旅游商品，培育特色美食", "活化利用客家围龙屋、名人故居等乡村建筑文物遗存，以及传统村落等资源，打造文旅特色小镇、村落", "利用非物质文化遗产、手工技艺、特色产业等开发乡村旅游文创产品", "开发乡村文化、农业科普、农事体验、书画写生等项目，培育、拓展乡村研学产品", "其他农文旅融合的创新创业活动"]⟩
theorem rule_ca920355f6b8_38 (e : Evidence) :
    confirmed check_ca920355f6b8_38 e = true ↔ e.sameCase = true ∧ e.common check_ca920355f6b8_38.head = .yes ∧
      (∃ s ∈ check_ca920355f6b8_38.items, matched check_ca920355f6b8_38 e s = true) ∧
      (requiresAll check_ca920355f6b8_38.mode = true → ∀ s ∈ check_ca920355f6b8_38.items, accounted check_ca920355f6b8_38 e s = true) :=
  confirmed_iff check_ca920355f6b8_38 e
set_option maxRecDepth 4096 in
example : tests check_ca920355f6b8_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
