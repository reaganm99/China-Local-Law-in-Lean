import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第三条（节选）　智慧城市建设应当坚持中国共产党的领导，贯彻“人民城市人民建、人民城市为人民”理念，以铸牢中华民族共同体意识为主线，遵循系统谋划、创新驱动、协同共享、安全可控、惠及民生、绿色低碳的原则，实现城市和数字产业融合发展。
同一义务下的连续要求记录
-/
def check_5c48229f8231_3 : Rule :=
  ⟨"智慧城市建设", ["坚持中国共产党的领导", "贯彻“人民城市人民建、人民城市为人民”理念", "以铸牢中华民族共同体意识为主线", "遵循系统谋划、创新驱动、协同共享、安全可控、惠及民生、绿色低碳的原则", "实现城市和数字产业融合发展"]⟩
theorem rule_5c48229f8231_3 (e : Evidence) :
    complete check_5c48229f8231_3 e = true ↔ e.sameCase = true ∧ e.context check_5c48229f8231_3.subject = .yes ∧
      (∃ a ∈ check_5c48229f8231_3.actions, documented check_5c48229f8231_3 e a = true) ∧
      ∀ a ∈ check_5c48229f8231_3.actions, e.applicable a = .no ∨ documented check_5c48229f8231_3 e a = true :=
  complete_iff check_5c48229f8231_3 e
set_option maxRecDepth 4096 in
example : tests check_5c48229f8231_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十五条（节选）　市、区人民政府应当通过多种形式的场景开放，引导各类经营主体参与智慧城市建设，并为新技术、新产品、新服务提供测试验证、应用试点、产业孵化、上线推广，促进同类应用场景“一地创新、全市复用”。
同一义务下的连续要求记录
-/
def check_5c48229f8231_25 : Rule :=
  ⟨"市、区人民政府", ["通过多种形式的场景开放", "引导各类经营主体参与智慧城市建设", "并为新技术、新产品、新服务提供测试验证、应用试点、产业孵化、上线推广", "促进同类应用场景“一地创新、全市复用”"]⟩
theorem rule_5c48229f8231_25 (e : Evidence) :
    complete check_5c48229f8231_25 e = true ↔ e.sameCase = true ∧ e.context check_5c48229f8231_25.subject = .yes ∧
      (∃ a ∈ check_5c48229f8231_25.actions, documented check_5c48229f8231_25 e a = true) ∧
      ∀ a ∈ check_5c48229f8231_25.actions, e.applicable a = .no ∨ documented check_5c48229f8231_25 e a = true :=
  complete_iff check_5c48229f8231_25 e
set_option maxRecDepth 4096 in
example : tests check_5c48229f8231_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
