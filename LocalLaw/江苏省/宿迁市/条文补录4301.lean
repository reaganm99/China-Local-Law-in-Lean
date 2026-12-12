import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十六条（节选）　建设单位应当在现场查验物业二十日前，向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、综合管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）业主名册；（五）房屋勘测成果报告；（六）物业管理所需要的其他资料。
逐项履行核对
-/
def check_9df7081475d8_36 : Rule := ⟨.duty, "建设单位应当在现场查验物业二十日前，向物业服务企业移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、综合管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "业主名册", "房屋勘测成果报告", "物业管理所需要的其他资料"]⟩
theorem rule_9df7081475d8_36 (e : Evidence) (k : Nat) (s : String) (h : check_9df7081475d8_36.items[k]? = some s) :
    (review check_9df7081475d8_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9df7081475d8_36 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9df7081475d8_36 e k s h, applicable check_9df7081475d8_36 e k s h⟩
example : probes check_9df7081475d8_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十七条（节选）　农贸市场开办者应当履行下列食品安全管理责任：（一）建立健全食品安全管理制度，配备专（兼）职食品安全管理人员、专业技术人员，食用农产品批发市场开办者还应当配备食品安全总监；（二）落实食用农产品市场准入制度，查验食用农产品进货凭证和产品质量合格凭证，与入场销售者签订食用农产品质量安全协议，列明违反食品安全法律、法规规定的退市条款；（三）对声称销售自产食用农产品的销售者，查验其自产食用农产品的承诺达标合格证或者查验并留存其身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息；（四）法律、法规规定的其他食品安全管理责任。
逐项履行核对
-/
def check_713f456be461_17 : Rule := ⟨.duty, "农贸市场开办者应当履行下列食品安全管理责任：", ["建立健全食品安全管理制度，配备专（兼）职食品安全管理人员、专业技术人员，食用农产品批发市场开办者还应当配备食品安全总监", "落实食用农产品市场准入制度，查验食用农产品进货凭证和产品质量合格凭证，与入场销售者签订食用农产品质量安全协议，列明违反食品安全法律、法规规定的退市条款", "对声称销售自产食用农产品的销售者，查验其自产食用农产品的承诺达标合格证或者查验并留存其身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息", "法律、法规规定的其他食品安全管理责任"]⟩
theorem rule_713f456be461_17 (e : Evidence) (k : Nat) (s : String) (h : check_713f456be461_17.items[k]? = some s) :
    (review check_713f456be461_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_713f456be461_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_713f456be461_17 e k s h, applicable check_713f456be461_17 e k s h⟩
example : probes check_713f456be461_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第五条（节选）　住房和城乡建设部门按照国家和省相关规定依法履行下列消防工作职责：（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（二）参与建设工程火灾事故调查处理；（三）监督、指导消防审验技术服务活动；（四）依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为；（五）法律、法规、规章规定的其他消防工作职责。
逐项分工核对
-/
def check_f98c956b8467_5 : Rule := ⟨.responsibility, "住房和城乡建设部门按照国家和省相关规定依法履行下列消防工作职责：", ["对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "参与建设工程火灾事故调查处理", "监督、指导消防审验技术服务活动", "依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_f98c956b8467_5 (e : Evidence) (k : Nat) (s : String) (h : check_f98c956b8467_5.items[k]? = some s) :
    (review check_f98c956b8467_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f98c956b8467_5 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f98c956b8467_5 e k s h, applicable check_f98c956b8467_5 e k s h⟩
example : probes check_f98c956b8467_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
