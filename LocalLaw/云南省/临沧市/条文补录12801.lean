import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十二条（节选）　市、县（区）人民政府在古茶树保护管理中具有下列职责：（一）开展古茶树保护管理法律法规的宣传和检查;（二）保护和改善古茶树生长的生态环境；（三）规划建设古茶树保护管理基础设施；（四）开展古茶树保护管理和利用相关技术培训；（五）有计划地迁出古茶园内影响古茶树生长环境的居住户、加工厂和其他建筑物。
职责清单中适用项目的记录
-/
def check_b9e8f28ef4ae_12 : Rule :=
  ⟨"市、县（区）人民政府在古茶树保护管理中具有下列职责：", .role, ["开展古茶树保护管理法律法规的宣传和检查", "保护和改善古茶树生长的生态环境", "规划建设古茶树保护管理基础设施", "开展古茶树保护管理和利用相关技术培训", "有计划地迁出古茶园内影响古茶树生长环境的居住户、加工厂和其他建筑物"]⟩
theorem rule_b9e8f28ef4ae_12 (e : Evidence) :
    confirmed check_b9e8f28ef4ae_12 e = true ↔ e.sameCase = true ∧ e.common check_b9e8f28ef4ae_12.head = .yes ∧
      (∃ s ∈ check_b9e8f28ef4ae_12.items, matched check_b9e8f28ef4ae_12 e s = true) ∧
      (requiresAll check_b9e8f28ef4ae_12.mode = true → ∀ s ∈ check_b9e8f28ef4ae_12.items, accounted check_b9e8f28ef4ae_12 e s = true) :=
  confirmed_iff check_b9e8f28ef4ae_12 e
set_option maxRecDepth 4096 in
example : tests check_b9e8f28ef4ae_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第八条（节选）　村（居）民委员会通过村规民约、公约负责辖区内清洁工作：（一）建立和落实卫生保洁、公益性清扫、清洁经费管理使用等制度；（二）负责组织生活垃圾分类收集、处理和污水收集、处理；（三）负责组织公共场所清扫和公厕等清洁设施的日常管理；（四）组织开展清洁公益义务劳动，对无清洁能力的特殊困难群众提供清洁服务；（五）宣传城乡清洁法律法规；（六）其他清洁管理事务。
列举事项的分项归属
-/
def check_8ddda9670c42_8 : Rule :=
  ⟨"村（居）民委员会通过村规民约、公约负责辖区内清洁工作：", .candidate, ["建立和落实卫生保洁、公益性清扫、清洁经费管理使用等制度", "负责组织生活垃圾分类收集、处理和污水收集、处理", "负责组织公共场所清扫和公厕等清洁设施的日常管理", "组织开展清洁公益义务劳动，对无清洁能力的特殊困难群众提供清洁服务", "宣传城乡清洁法律法规", "其他清洁管理事务"]⟩
theorem rule_8ddda9670c42_8 (e : Evidence) :
    confirmed check_8ddda9670c42_8 e = true ↔ e.sameCase = true ∧ e.common check_8ddda9670c42_8.head = .yes ∧
      (∃ s ∈ check_8ddda9670c42_8.items, matched check_8ddda9670c42_8 e s = true) ∧
      (requiresAll check_8ddda9670c42_8.mode = true → ∀ s ∈ check_8ddda9670c42_8.items, accounted check_8ddda9670c42_8 e s = true) :=
  confirmed_iff check_8ddda9670c42_8 e
set_option maxRecDepth 4096 in
example : tests check_8ddda9670c42_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
