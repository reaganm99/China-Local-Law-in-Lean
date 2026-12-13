import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十二条（节选）　人力资源社会保障、医疗保障、住房公积金、税务等部门或者单位在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：（一）推动社保、医保、住房公积金等合并申报及缴纳，减少市场主体缴纳次数和办理时间；（二）推进税费事项网上办、掌上办，拓展非接触式办税缴费服务；（三）严格执行增值税等税收优惠政策申报程序，不得增设流转环节；（四）运用信息化手段及时对市场主体进行纳税预警提醒；（五）推广使用缴费电子凭证、增值税电子专用发票以及其他电子票据、凭证；（六）推动落实涉税服务事项异地通办；（七）其他应当提供的便利措施。
连续编号分项核对·列举事项的分项归属
-/
def check_17ce3eecf48b_32 : Rule :=
  ⟨"人力资源社会保障、医疗保障、住房公积金、税务等部门或者单位在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：", .candidate, ["推动社保、医保、住房公积金等合并申报及缴纳，减少市场主体缴纳次数和办理时间", "推进税费事项网上办、掌上办，拓展非接触式办税缴费服务", "严格执行增值税等税收优惠政策申报程序，不得增设流转环节", "运用信息化手段及时对市场主体进行纳税预警提醒", "推广使用缴费电子凭证、增值税电子专用发票以及其他电子票据、凭证", "推动落实涉税服务事项异地通办", "其他应当提供的便利措施"]⟩
theorem rule_17ce3eecf48b_32 (e : Evidence) :
    confirmed check_17ce3eecf48b_32 e = true ↔ e.sameCase = true ∧ e.common check_17ce3eecf48b_32.head = .yes ∧
      (∃ s ∈ check_17ce3eecf48b_32.items, matched check_17ce3eecf48b_32 e s = true) ∧
      (requiresAll check_17ce3eecf48b_32.mode = true → ∀ s ∈ check_17ce3eecf48b_32.items, accounted check_17ce3eecf48b_32 e s = true) :=
  confirmed_iff check_17ce3eecf48b_32 e
set_option maxRecDepth 4096 in
example : tests check_17ce3eecf48b_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第八条（节选）　文物行政主管部门实施监督检查可以采取下列措施，有关单位和个人应当配合:（一）进入现场；（二）责令停止违法行为；（三）查阅、复制有关文件资料；（四）询问被检查单位主要负责人和有关人员；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c1b4f83ac9bc_8 : Rule :=
  ⟨"文物行政主管部门实施监督检查可以采取下列措施，有关单位和个人应当配合:", .candidate, ["进入现场", "责令停止违法行为", "查阅、复制有关文件资料", "询问被检查单位主要负责人和有关人员", "法律、法规规定的其他措施"]⟩
theorem rule_c1b4f83ac9bc_8 (e : Evidence) :
    confirmed check_c1b4f83ac9bc_8 e = true ↔ e.sameCase = true ∧ e.common check_c1b4f83ac9bc_8.head = .yes ∧
      (∃ s ∈ check_c1b4f83ac9bc_8.items, matched check_c1b4f83ac9bc_8 e s = true) ∧
      (requiresAll check_c1b4f83ac9bc_8.mode = true → ∀ s ∈ check_c1b4f83ac9bc_8.items, accounted check_c1b4f83ac9bc_8 e s = true) :=
  confirmed_iff check_c1b4f83ac9bc_8 e
set_option maxRecDepth 4096 in
example : tests check_c1b4f83ac9bc_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十三条（节选）　不可移动文物保护管理责任人依法利用不可移动文物,并遵守下列规定:（一）负责不可移动文物的修缮、保养及安全管理；（二）不得擅自改变不可移动文物的建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等；（三）不得损毁或者擅自改建、添建、拆除与不可移动文物相关的建筑物以及其他设施,确需改建、添建或者拆除的,应当依法履行审批程序；（四）不得擅自改变不可移动文物的用途,确需变更的,应当依法履行审批程序；（五）不得过度开发经营、拆真建假；（六）发现危害不可移动文物安全的险情时,应当立即采取保护措施并向所在地文物行政主管部门报告；（七）法律、法规规定的其他保护责任。
连续编号分项核对·列举事项的分项归属
-/
def check_c1b4f83ac9bc_13 : Rule :=
  ⟨"不可移动文物保护管理责任人依法利用不可移动文物,并遵守下列规定:", .candidate, ["负责不可移动文物的修缮、保养及安全管理", "不得擅自改变不可移动文物的建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等", "不得损毁或者擅自改建、添建、拆除与不可移动文物相关的建筑物以及其他设施,确需改建、添建或者拆除的,应当依法履行审批程序", "不得擅自改变不可移动文物的用途,确需变更的,应当依法履行审批程序", "不得过度开发经营、拆真建假", "发现危害不可移动文物安全的险情时,应当立即采取保护措施并向所在地文物行政主管部门报告", "法律、法规规定的其他保护责任"]⟩
theorem rule_c1b4f83ac9bc_13 (e : Evidence) :
    confirmed check_c1b4f83ac9bc_13 e = true ↔ e.sameCase = true ∧ e.common check_c1b4f83ac9bc_13.head = .yes ∧
      (∃ s ∈ check_c1b4f83ac9bc_13.items, matched check_c1b4f83ac9bc_13 e s = true) ∧
      (requiresAll check_c1b4f83ac9bc_13.mode = true → ∀ s ∈ check_c1b4f83ac9bc_13.items, accounted check_c1b4f83ac9bc_13 e s = true) :=
  confirmed_iff check_c1b4f83ac9bc_13 e
set_option maxRecDepth 4096 in
example : tests check_c1b4f83ac9bc_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十六条（节选）　电梯使用单位按照下列规定确定：（一）新安装未移交所有权人的，项目建设单位为电梯使用单位；（二）委托物业服务企业或者其他管理人管理的，受委托方为电梯使用单位；（三）自行管理的，所有权人或者所有权人确定的实际管理人为电梯使用单位；（四）以出租、出借等方式转移含有电梯的场所使用权的，可以约定使用权人为电梯使用单位；未约定或者约定不明的，出租、出借单位为电梯使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_21708708c562_16 : Rule :=
  ⟨"电梯使用单位按照下列规定确定：", .candidate, ["新安装未移交所有权人的，项目建设单位为电梯使用单位", "委托物业服务企业或者其他管理人管理的，受委托方为电梯使用单位", "自行管理的，所有权人或者所有权人确定的实际管理人为电梯使用单位", "以出租、出借等方式转移含有电梯的场所使用权的，可以约定使用权人为电梯使用单位；未约定或者约定不明的，出租、出借单位为电梯使用单位"]⟩
theorem rule_21708708c562_16 (e : Evidence) :
    confirmed check_21708708c562_16 e = true ↔ e.sameCase = true ∧ e.common check_21708708c562_16.head = .yes ∧
      (∃ s ∈ check_21708708c562_16.items, matched check_21708708c562_16 e s = true) ∧
      (requiresAll check_21708708c562_16.mode = true → ∀ s ∈ check_21708708c562_16.items, accounted check_21708708c562_16 e s = true) :=
  confirmed_iff check_21708708c562_16 e
set_option maxRecDepth 4096 in
example : tests check_21708708c562_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
