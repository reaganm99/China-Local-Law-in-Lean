import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二十三条（节选）　城市道路、桥梁的管理应当达到下列要求：（一）路面、桥面保持平坦、整洁、完好、安全，便于通行；各类地下专业管线井（沟）盖齐全，无缺失和损毁；因维修管道对城市道路进行挖掘，出现坑洞、网裂、拥包、溢水、塌陷、等情况以及存在安全隐患时，及时养护维修，恢复原状；（二）履带车、铁轮车或者超重、超高、超长车辆禁止在城市道路、桥梁上行驶；（三）禁止占用城市道路建设建筑物、构筑物、设置广告标牌或其他擅自占用行为；（四）其他损害、侵占城市道路的行为；（五）法律法规规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_b51ae05c5074_23 : Rule :=
  ⟨"城市道路、桥梁的管理应当达到下列要求：", .duty, ["路面、桥面保持平坦、整洁、完好、安全，便于通行；各类地下专业管线井（沟）盖齐全，无缺失和损毁；因维修管道对城市道路进行挖掘，出现坑洞、网裂、拥包、溢水、塌陷、等情况以及存在安全隐患时，及时养护维修，恢复原状", "履带车、铁轮车或者超重、超高、超长车辆禁止在城市道路、桥梁上行驶", "禁止占用城市道路建设建筑物、构筑物、设置广告标牌或其他擅自占用行为", "其他损害、侵占城市道路的行为", "法律法规规定的其他要求"]⟩
theorem rule_b51ae05c5074_23 (e : Evidence) :
    confirmed check_b51ae05c5074_23 e = true ↔ e.sameCase = true ∧ e.common check_b51ae05c5074_23.head = .yes ∧
      (∃ s ∈ check_b51ae05c5074_23.items, matched check_b51ae05c5074_23 e s = true) ∧
      (requiresAll check_b51ae05c5074_23.mode = true → ∀ s ∈ check_b51ae05c5074_23.items, accounted check_b51ae05c5074_23 e s = true) :=
  confirmed_iff check_b51ae05c5074_23 e
set_option maxRecDepth 4096 in
example : tests check_b51ae05c5074_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十一条（节选）　在维护社区文明方面，遵守下列规定：（一）邻里之间团结友爱、和睦共处、互相帮助；（二）室内外进行装修装饰作业应当采取有效措施，避免干扰他人正常生活；（三）维护社区容貌，爱护社区公共绿地，不占用公共空间。
连续编号分项核对·列举事项的分项归属
-/
def check_bfd708fa97c9_11 : Rule :=
  ⟨"在维护社区文明方面，遵守下列规定：", .candidate, ["邻里之间团结友爱、和睦共处、互相帮助", "室内外进行装修装饰作业应当采取有效措施，避免干扰他人正常生活", "维护社区容貌，爱护社区公共绿地，不占用公共空间"]⟩
theorem rule_bfd708fa97c9_11 (e : Evidence) :
    confirmed check_bfd708fa97c9_11 e = true ↔ e.sameCase = true ∧ e.common check_bfd708fa97c9_11.head = .yes ∧
      (∃ s ∈ check_bfd708fa97c9_11.items, matched check_bfd708fa97c9_11 e s = true) ∧
      (requiresAll check_bfd708fa97c9_11.mode = true → ∀ s ∈ check_bfd708fa97c9_11.items, accounted check_bfd708fa97c9_11 e s = true) :=
  confirmed_iff check_bfd708fa97c9_11 e
set_option maxRecDepth 4096 in
example : tests check_bfd708fa97c9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十二条（节选）　在维护乡村文明方面，遵守下列规定：（一）自觉遵守村规民约，树立文明村风，养成文明健康生活方式；（二）保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、柴草等杂物；（三）圈养家禽家畜，及时清理、处置畜禽粪污；（四）按照规定妥善处理农药包装、农膜等废弃物；（五）其他应当遵守的农村文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_bfd708fa97c9_12 : Rule :=
  ⟨"在维护乡村文明方面，遵守下列规定：", .candidate, ["自觉遵守村规民约，树立文明村风，养成文明健康生活方式", "保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、柴草等杂物", "圈养家禽家畜，及时清理、处置畜禽粪污", "按照规定妥善处理农药包装、农膜等废弃物", "其他应当遵守的农村文明行为规范"]⟩
theorem rule_bfd708fa97c9_12 (e : Evidence) :
    confirmed check_bfd708fa97c9_12 e = true ↔ e.sameCase = true ∧ e.common check_bfd708fa97c9_12.head = .yes ∧
      (∃ s ∈ check_bfd708fa97c9_12.items, matched check_bfd708fa97c9_12 e s = true) ∧
      (requiresAll check_bfd708fa97c9_12.mode = true → ∀ s ∈ check_bfd708fa97c9_12.items, accounted check_bfd708fa97c9_12 e s = true) :=
  confirmed_iff check_bfd708fa97c9_12 e
set_option maxRecDepth 4096 in
example : tests check_bfd708fa97c9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
