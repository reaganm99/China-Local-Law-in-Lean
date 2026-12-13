import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十一条（节选）　公民应当维护社区公共文明，遵守下列行为规范：（一）爱护社区公共物业和其他公用设施设备，不占用公共设施、公共区域，不乱搭乱建、乱栽乱种、乱晾乱晒；（二）不得从建筑物中向外抛掷物品；（三）对已竣工交付使用的建筑物进行室内装修活动，应当按照规定限定作业时间，采取有效措施，防止、减轻噪声污染。
连续编号分项核对·逐项要求的履行记录
-/
def check_33408a3b4faf_11 : Rule :=
  ⟨"公民应当维护社区公共文明，遵守下列行为规范：", .duty, ["爱护社区公共物业和其他公用设施设备，不占用公共设施、公共区域，不乱搭乱建、乱栽乱种、乱晾乱晒", "不得从建筑物中向外抛掷物品", "对已竣工交付使用的建筑物进行室内装修活动，应当按照规定限定作业时间，采取有效措施，防止、减轻噪声污染"]⟩
theorem rule_33408a3b4faf_11 (e : Evidence) :
    confirmed check_33408a3b4faf_11 e = true ↔ e.sameCase = true ∧ e.common check_33408a3b4faf_11.head = .yes ∧
      (∃ s ∈ check_33408a3b4faf_11.items, matched check_33408a3b4faf_11 e s = true) ∧
      (requiresAll check_33408a3b4faf_11.mode = true → ∀ s ∈ check_33408a3b4faf_11.items, accounted check_33408a3b4faf_11 e s = true) :=
  confirmed_iff check_33408a3b4faf_11 e
set_option maxRecDepth 4096 in
example : tests check_33408a3b4faf_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十条（节选）　驾驶电动自行车上道路行驶，不得有下列妨碍安全驾驶的行为：（一）逆向行驶、互相追逐、曲折竞驶、双手离把、扶身并行；（二）牵引动物、浏览电子设备、以手持方式拨打接听电话等；（三）驶入高速公路、城市快速路等禁止非机动车通行的区域；（四）违规载人；（五）法律、法规规定的其他妨碍安全驾驶的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_fb02ac69ccf7_20 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，不得有下列妨碍安全驾驶的行为：", .prohibited, ["逆向行驶、互相追逐、曲折竞驶、双手离把、扶身并行", "牵引动物、浏览电子设备、以手持方式拨打接听电话等", "驶入高速公路、城市快速路等禁止非机动车通行的区域", "违规载人", "法律、法规规定的其他妨碍安全驾驶的行为"]⟩
theorem rule_fb02ac69ccf7_20 (e : Evidence) :
    confirmed check_fb02ac69ccf7_20 e = true ↔ e.sameCase = true ∧ e.common check_fb02ac69ccf7_20.head = .yes ∧
      (∃ s ∈ check_fb02ac69ccf7_20.items, matched check_fb02ac69ccf7_20 e s = true) ∧
      (requiresAll check_fb02ac69ccf7_20.mode = true → ∀ s ∈ check_fb02ac69ccf7_20.items, accounted check_fb02ac69ccf7_20 e s = true) :=
  confirmed_iff check_fb02ac69ccf7_20 e
set_option maxRecDepth 4096 in
example : tests check_fb02ac69ccf7_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
