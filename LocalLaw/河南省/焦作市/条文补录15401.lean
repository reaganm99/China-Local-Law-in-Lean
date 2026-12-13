import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十一条（节选）　政府举办的中小学校、幼儿园建设资金，按照下列渠道筹措：（一）财政拨款；（二）社会组织和个人捐资；（三）开发建设单位纳入综合开发计划的建设资金；（四）法律、法规规定的其他渠道筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_ac034c418a84_21 : Rule :=
  ⟨"政府举办的中小学校、幼儿园建设资金，按照下列渠道筹措：", .candidate, ["财政拨款", "社会组织和个人捐资", "开发建设单位纳入综合开发计划的建设资金", "法律、法规规定的其他渠道筹措的资金"]⟩
theorem rule_ac034c418a84_21 (e : Evidence) :
    confirmed check_ac034c418a84_21 e = true ↔ e.sameCase = true ∧ e.common check_ac034c418a84_21.head = .yes ∧
      (∃ s ∈ check_ac034c418a84_21.items, matched check_ac034c418a84_21 e s = true) ∧
      (requiresAll check_ac034c418a84_21.mode = true → ∀ s ∈ check_ac034c418a84_21.items, accounted check_ac034c418a84_21 e s = true) :=
  confirmed_iff check_ac034c418a84_21 e
set_option maxRecDepth 4096 in
example : tests check_ac034c418a84_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二十二条（节选）　建设工程项目附属绿化工程的建设，适用下列规定：（一）建设单位向市、县（市）城乡规划行政主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案；（二）市、县（市）城乡规划行政主管部门应当就附属绿化工程设计方案征求同级城市绿化行政主管部门的意见；附属绿化工程设计方案不符合有关规定的，市、县（市）城乡规划行政主管部门不予核发建设工程规划许可证；（三）建设单位应当按照附属绿化工程设计方案进行施工，并在主体工程竣工后的第一个绿化季节内完成；城市绿化行政主管部门应当给予技术指导，并进行监督检查；（四）建设工程项目附属绿化工程竣工后，城乡规划行政主管部门应当对附属绿化工程是否符合规划条件和许可内容予以核实；未经核实或者经核实不符合规划条件和许可内容的，城乡规划行政主管部门不得出具建设工程规划核实合格手续；（五）居住区附属绿化工程竣工后，建设单位应当将附属绿化用地平面图在显著位置进行永久公示。
连续编号分项核对·列举事项的分项归属
-/
def check_49d37d16ddd2_22 : Rule :=
  ⟨"建设工程项目附属绿化工程的建设，适用下列规定：", .candidate, ["建设单位向市、县（市）城乡规划行政主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案", "市、县（市）城乡规划行政主管部门应当就附属绿化工程设计方案征求同级城市绿化行政主管部门的意见；附属绿化工程设计方案不符合有关规定的，市、县（市）城乡规划行政主管部门不予核发建设工程规划许可证", "建设单位应当按照附属绿化工程设计方案进行施工，并在主体工程竣工后的第一个绿化季节内完成；城市绿化行政主管部门应当给予技术指导，并进行监督检查", "建设工程项目附属绿化工程竣工后，城乡规划行政主管部门应当对附属绿化工程是否符合规划条件和许可内容予以核实；未经核实或者经核实不符合规划条件和许可内容的，城乡规划行政主管部门不得出具建设工程规划核实合格手续", "居住区附属绿化工程竣工后，建设单位应当将附属绿化用地平面图在显著位置进行永久公示"]⟩
theorem rule_49d37d16ddd2_22 (e : Evidence) :
    confirmed check_49d37d16ddd2_22 e = true ↔ e.sameCase = true ∧ e.common check_49d37d16ddd2_22.head = .yes ∧
      (∃ s ∈ check_49d37d16ddd2_22.items, matched check_49d37d16ddd2_22 e s = true) ∧
      (requiresAll check_49d37d16ddd2_22.mode = true → ∀ s ∈ check_49d37d16ddd2_22.items, accounted check_49d37d16ddd2_22 e s = true) :=
  confirmed_iff check_49d37d16ddd2_22 e
set_option maxRecDepth 4096 in
example : tests check_49d37d16ddd2_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
