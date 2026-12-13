import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第十条（节选）　具备下列条件的区域，可以申报历史文化街区：（一）保存文物特别丰富；（二）历史建筑集中成片；（三）能够较完整和真实地体现传统格局和历史风貌；（四）具有一定规模；（五）法律法规规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_0e2108622560_10 : Rule :=
  ⟨"具备下列条件的区域，可以申报历史文化街区：", .candidate, ["保存文物特别丰富", "历史建筑集中成片", "能够较完整和真实地体现传统格局和历史风貌", "具有一定规模", "法律法规规定的其他条件"]⟩
theorem rule_0e2108622560_10 (e : Evidence) :
    confirmed check_0e2108622560_10 e = true ↔ e.sameCase = true ∧ e.common check_0e2108622560_10.head = .yes ∧
      (∃ s ∈ check_0e2108622560_10.items, matched check_0e2108622560_10 e s = true) ∧
      (requiresAll check_0e2108622560_10.mode = true → ∀ s ∈ check_0e2108622560_10.items, accounted check_0e2108622560_10 e s = true) :=
  confirmed_iff check_0e2108622560_10 e
set_option maxRecDepth 4096 in
example : tests check_0e2108622560_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十八条（节选）　卫生健康部门应当推动医疗服务延伸至社区、家庭，为老年人提供下列服务：（一）建立老年人健康档案，提供基本公共卫生服务；（二）开展家庭医生签约服务；（三）为符合条件的失能老年人提供居家医疗服务，对其家庭成员进行护理指导；（四）为符合条件的老年人提供安宁疗护服务；（五）其他医疗服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_84d14424f208_28 : Rule :=
  ⟨"卫生健康部门应当推动医疗服务延伸至社区、家庭，为老年人提供下列服务：", .duty, ["建立老年人健康档案，提供基本公共卫生服务", "开展家庭医生签约服务", "为符合条件的失能老年人提供居家医疗服务，对其家庭成员进行护理指导", "为符合条件的老年人提供安宁疗护服务", "其他医疗服务"]⟩
theorem rule_84d14424f208_28 (e : Evidence) :
    confirmed check_84d14424f208_28 e = true ↔ e.sameCase = true ∧ e.common check_84d14424f208_28.head = .yes ∧
      (∃ s ∈ check_84d14424f208_28.items, matched check_84d14424f208_28 e s = true) ∧
      (requiresAll check_84d14424f208_28.mode = true → ∀ s ∈ check_84d14424f208_28.items, accounted check_84d14424f208_28 e s = true) :=
  confirmed_iff check_84d14424f208_28 e
set_option maxRecDepth 4096 in
example : tests check_84d14424f208_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三十四条（节选）　符合条件的养老服务组织依法享受下列优惠措施：（一）用水、用电、用管道燃气按照居民生活类收费标准执行；（二）安装固定电话、有线（数字）电视、宽带互联网，按照国家、省和本市的有关规定减免费用；（三）建设补助和运营补贴；（四）其他优惠政策。
连续编号分项核对·列举事项的分项归属
-/
def check_84d14424f208_34 : Rule :=
  ⟨"符合条件的养老服务组织依法享受下列优惠措施：", .candidate, ["用水、用电、用管道燃气按照居民生活类收费标准执行", "安装固定电话、有线（数字）电视、宽带互联网，按照国家、省和本市的有关规定减免费用", "建设补助和运营补贴", "其他优惠政策"]⟩
theorem rule_84d14424f208_34 (e : Evidence) :
    confirmed check_84d14424f208_34 e = true ↔ e.sameCase = true ∧ e.common check_84d14424f208_34.head = .yes ∧
      (∃ s ∈ check_84d14424f208_34.items, matched check_84d14424f208_34 e s = true) ∧
      (requiresAll check_84d14424f208_34.mode = true → ∀ s ∈ check_84d14424f208_34.items, accounted check_84d14424f208_34 e s = true) :=
  confirmed_iff check_84d14424f208_34 e
set_option maxRecDepth 4096 in
example : tests check_84d14424f208_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第十七条（节选）　即时配送平台企业应当建立交通安全管理制度，履行下列管理责任：（一）督促配送员遵守道路交通安全法律法规，并在配送协议中明示交通安全义务、违法后果以及违约责任；（二）结合法定节假日、恶劣天气、夜间等特殊情形，综合考虑步行、等候等合理因素，科学设定配送时限、行驶路线；（三）依托公安机关交通管理部门提供的交通违法数据，对七日内有三次以上闯红灯、超速行驶、逆向行驶等严重交通违法行为的配送员，采取暂停派单或者限制派单等管控措施；（四）法律法规规定的其他管理责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_0ad1a04685be_17 : Rule :=
  ⟨"即时配送平台企业应当建立交通安全管理制度，履行下列管理责任：", .duty, ["督促配送员遵守道路交通安全法律法规，并在配送协议中明示交通安全义务、违法后果以及违约责任", "结合法定节假日、恶劣天气、夜间等特殊情形，综合考虑步行、等候等合理因素，科学设定配送时限、行驶路线", "依托公安机关交通管理部门提供的交通违法数据，对七日内有三次以上闯红灯、超速行驶、逆向行驶等严重交通违法行为的配送员，采取暂停派单或者限制派单等管控措施", "法律法规规定的其他管理责任"]⟩
theorem rule_0ad1a04685be_17 (e : Evidence) :
    confirmed check_0ad1a04685be_17 e = true ↔ e.sameCase = true ∧ e.common check_0ad1a04685be_17.head = .yes ∧
      (∃ s ∈ check_0ad1a04685be_17.items, matched check_0ad1a04685be_17 e s = true) ∧
      (requiresAll check_0ad1a04685be_17.mode = true → ∀ s ∈ check_0ad1a04685be_17.items, accounted check_0ad1a04685be_17 e s = true) :=
  confirmed_iff check_0ad1a04685be_17 e
set_option maxRecDepth 4096 in
example : tests check_0ad1a04685be_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
