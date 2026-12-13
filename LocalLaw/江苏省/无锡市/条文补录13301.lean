import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以市场主体需求为导向，以政府职能转变为核心，对标国际高标准市场规则体系，创新体制机制，完善法治保障，强化公正监管，优化政务服务，持续打造“无难事、悉心办”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境。
同一义务下的连续要求记录
-/
def check_fdb5285a6d90_3 : Rule :=
  ⟨"优化营商环境", ["坚持市场化、法治化、国际化原则", "以市场主体需求为导向", "以政府职能转变为核心", "对标国际高标准市场规则体系", "创新体制机制", "完善法治保障", "强化公正监管", "优化政务服务", "持续打造“无难事、悉心办”营商环境品牌", "为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境"]⟩
theorem rule_fdb5285a6d90_3 (e : Evidence) :
    complete check_fdb5285a6d90_3 e = true ↔ e.sameCase = true ∧ e.context check_fdb5285a6d90_3.subject = .yes ∧
      (∃ a ∈ check_fdb5285a6d90_3.actions, documented check_fdb5285a6d90_3 e a = true) ∧
      ∀ a ∈ check_fdb5285a6d90_3.actions, e.applicable a = .no ∨ documented check_fdb5285a6d90_3 e a = true :=
  complete_iff check_fdb5285a6d90_3 e
set_option maxRecDepth 4096 in
example : tests check_fdb5285a6d90_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十九条（节选）　海关、商务等部门应当依托国际贸易“单一窗口”，为申报人提供进出口货物申报、运输工具申报、税费支付申报、贸易许可申报和原产地证书申领等全流程电子化服务。
同一义务下的连续要求记录
-/
def check_fdb5285a6d90_49 : Rule :=
  ⟨"海关、商务等部门", ["依托国际贸易“单一窗口”", "为申报人提供进出口货物申报、运输工具申报、税费支付申报、贸易许可申报和原产地证书申领等全流程电子化服务"]⟩
theorem rule_fdb5285a6d90_49 (e : Evidence) :
    complete check_fdb5285a6d90_49 e = true ↔ e.sameCase = true ∧ e.context check_fdb5285a6d90_49.subject = .yes ∧
      (∃ a ∈ check_fdb5285a6d90_49.actions, documented check_fdb5285a6d90_49 e a = true) ∧
      ∀ a ∈ check_fdb5285a6d90_49.actions, e.applicable a = .no ∨ documented check_fdb5285a6d90_49 e a = true :=
  complete_iff check_fdb5285a6d90_49 e
set_option maxRecDepth 4096 in
example : tests check_fdb5285a6d90_49 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十七条（节选）　有关部门应当将本部门的政务服务系统与“一网通办”平台对接，实现互联共享。
同一义务下的连续要求记录
-/
def check_0274cc242b2c_37 : Rule :=
  ⟨"有关部门", ["将本部门的政务服务系统与“一网通办”平台对接", "实现互联共享"]⟩
theorem rule_0274cc242b2c_37 (e : Evidence) :
    complete check_0274cc242b2c_37 e = true ↔ e.sameCase = true ∧ e.context check_0274cc242b2c_37.subject = .yes ∧
      (∃ a ∈ check_0274cc242b2c_37.actions, documented check_0274cc242b2c_37 e a = true) ∧
      ∀ a ∈ check_0274cc242b2c_37.actions, e.applicable a = .no ∨ documented check_0274cc242b2c_37 e a = true :=
  complete_iff check_0274cc242b2c_37 e
set_option maxRecDepth 4096 in
example : tests check_0274cc242b2c_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十九条（节选）　市、县级市、区人民政府应当推动政务运行“一网协同”，建设全市一体化政务协同办公平台，建立健全大数据辅助科学决策机制，优化完善“互联网+督查”机制，提升行政执行能力、辅助决策能力和行政监督水平。
同一义务下的连续要求记录
-/
def check_0274cc242b2c_39 : Rule :=
  ⟨"市、县级市、区人民政府", ["推动政务运行“一网协同”", "建设全市一体化政务协同办公平台", "建立健全大数据辅助科学决策机制", "优化完善“互联网+督查”机制", "提升行政执行能力、辅助决策能力和行政监督水平"]⟩
theorem rule_0274cc242b2c_39 (e : Evidence) :
    complete check_0274cc242b2c_39 e = true ↔ e.sameCase = true ∧ e.context check_0274cc242b2c_39.subject = .yes ∧
      (∃ a ∈ check_0274cc242b2c_39.actions, documented check_0274cc242b2c_39 e a = true) ∧
      ∀ a ∈ check_0274cc242b2c_39.actions, e.applicable a = .no ∨ documented check_0274cc242b2c_39 e a = true :=
  complete_iff check_0274cc242b2c_39 e
set_option maxRecDepth 4096 in
example : tests check_0274cc242b2c_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
