import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第八条（节选）　公民应当维护公共场所秩序，自觉遵守下列行为规范：（一）着装整洁得体，言行举止文明；（二）等候服务依次排队，文明礼让；（三）乘坐电梯时先下后上，上下楼梯或通过天桥、人行横道、地下通道等过街设施时靠右侧通行；（四）不得占用、阻断、损坏盲道；（五）在公共场所内不得随意大声喧哗、干扰他人，不得随意躺卧座椅；（六）文明观看文艺演出、体育赛事等公共文体活动，服从现场管理；（七）文明开展庆典、营销等户外活动，不得干扰他人正常工作、生活；（八）遇突发事件，服从指挥，配合应急处置，不聚集，不围观；（九）其他维护公共秩序文明的行为规范。
逐项履行核对
-/
def check_a08ed858e78d_8 : Rule := ⟨.duty, "公民应当维护公共场所秩序，自觉遵守下列行为规范：", ["着装整洁得体，言行举止文明", "等候服务依次排队，文明礼让", "乘坐电梯时先下后上，上下楼梯或通过天桥、人行横道、地下通道等过街设施时靠右侧通行", "不得占用、阻断、损坏盲道", "在公共场所内不得随意大声喧哗、干扰他人，不得随意躺卧座椅", "文明观看文艺演出、体育赛事等公共文体活动，服从现场管理", "文明开展庆典、营销等户外活动，不得干扰他人正常工作、生活", "遇突发事件，服从指挥，配合应急处置，不聚集，不围观", "其他维护公共秩序文明的行为规范"]⟩
theorem rule_a08ed858e78d_8 (e : Evidence) (k : Nat) (s : String) (h : check_a08ed858e78d_8.items[k]? = some s) :
    (review check_a08ed858e78d_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a08ed858e78d_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a08ed858e78d_8 e k s h, applicable check_a08ed858e78d_8 e k s h⟩
example : probes check_a08ed858e78d_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十三条（节选）　公民应当文明旅游，自觉遵守下列行为规范：（一）尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰，爱护旅游资源；（二）服从景区景点管理，爱护景区景点公共设施；（三）爱护革命旧址、英雄烈士纪念设施等红色文化资源，不得从事有损纪念英雄烈士环境和氛围的活动；（四）其他维护旅游文明的行为规范。
逐项履行核对
-/
def check_a08ed858e78d_13 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列行为规范：", ["尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰，爱护旅游资源", "服从景区景点管理，爱护景区景点公共设施", "爱护革命旧址、英雄烈士纪念设施等红色文化资源，不得从事有损纪念英雄烈士环境和氛围的活动", "其他维护旅游文明的行为规范"]⟩
theorem rule_a08ed858e78d_13 (e : Evidence) (k : Nat) (s : String) (h : check_a08ed858e78d_13.items[k]? = some s) :
    (review check_a08ed858e78d_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a08ed858e78d_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a08ed858e78d_13 e k s h, applicable check_a08ed858e78d_13 e k s h⟩
example : probes check_a08ed858e78d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十二条（节选）　业主在物业服务与管理活动中，依法享有下列权利:（一）自行管理物业；（二）提议召开业主大会会议；（三）参加业主大会会议，发表意见，行使投票权；（四）选举业主委员会，并享有被选举权；（五）监督业主委员会或者物业管理委员会的工作；（六）监督物业服务人履行物业服务合同；（七）对共有部分、共用设施设备和相关场地以及维修资金、公共收益等业主共有资金使用管理的知情权、决定权和监督权；（八）就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_653562bb8a03_22 : Rule := ⟨.right, "业主在物业服务与管理活动中，依法享有下列权利:", ["自行管理物业", "提议召开业主大会会议", "参加业主大会会议，发表意见，行使投票权", "选举业主委员会，并享有被选举权", "监督业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共有部分、共用设施设备和相关场地以及维修资金、公共收益等业主共有资金使用管理的知情权、决定权和监督权", "就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_653562bb8a03_22 (e : Evidence) (k : Nat) (s : String) (h : check_653562bb8a03_22.items[k]? = some s) :
    (review check_653562bb8a03_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_653562bb8a03_22 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_653562bb8a03_22 e k s h, applicable check_653562bb8a03_22 e k s h⟩
example : probes check_653562bb8a03_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十三条（节选）　业主在物业服务与管理活动中，履行下列义务：（一）遵守管理规约（临时管理规约）、业主大会议事规则；（二）遵守物业服务区域内物业共有部分和共用设施设备使用、公共秩序和环境卫生维护等方面的规章制度；（三）执行业主大会、业主委员会或者物业管理委员会依法作出的决定；（四）按照有关规定缴纳维修资金；（五）按照物业服务合同约定交纳物业费；（六）配合物业服务人实施物业服务以及配合政府依法实施应急处置措施和其他管理措施；（七）法律、法规规定的其他义务。
逐项分工核对
-/
def check_653562bb8a03_23 : Rule := ⟨.responsibility, "业主在物业服务与管理活动中，履行下列义务：", ["遵守管理规约（临时管理规约）、业主大会议事规则", "遵守物业服务区域内物业共有部分和共用设施设备使用、公共秩序和环境卫生维护等方面的规章制度", "执行业主大会、业主委员会或者物业管理委员会依法作出的决定", "按照有关规定缴纳维修资金", "按照物业服务合同约定交纳物业费", "配合物业服务人实施物业服务以及配合政府依法实施应急处置措施和其他管理措施", "法律、法规规定的其他义务"]⟩
theorem rule_653562bb8a03_23 (e : Evidence) (k : Nat) (s : String) (h : check_653562bb8a03_23.items[k]? = some s) :
    (review check_653562bb8a03_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_653562bb8a03_23 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_653562bb8a03_23 e k s h, applicable check_653562bb8a03_23 e k s h⟩
example : probes check_653562bb8a03_23 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十七条（节选）　物业服务人应当建立和保存下列档案和资料：（一）建设单位按照本条例第二十条规定向物业服务人移交的资料；（二）小区共有部分和共用设施设备经营管理档案；（三）小区监控系统、电梯、水泵、集中供热（冷）、有限空间等共有部分和共用设施设备档案及其管理、运行、维修、养护记录，水箱清洗记录及水箱水质检测报告；（四）住宅装饰装修管理资料；（五）业主名册及户档资料；（六）签订的供水、供电、垃圾清运等书面协议；（七）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_653562bb8a03_57 : Rule := ⟨.duty, "物业服务人应当建立和保存下列档案和资料：", ["建设单位按照本条例第二十条规定向物业服务人移交的资料", "小区共有部分和共用设施设备经营管理档案", "小区监控系统、电梯、水泵、集中供热（冷）、有限空间等共有部分和共用设施设备档案及其管理、运行、维修、养护记录，水箱清洗记录及水箱水质检测报告", "住宅装饰装修管理资料", "业主名册及户档资料", "签订的供水、供电、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_653562bb8a03_57 (e : Evidence) (k : Nat) (s : String) (h : check_653562bb8a03_57.items[k]? = some s) :
    (review check_653562bb8a03_57 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_653562bb8a03_57 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_653562bb8a03_57 e k s h, applicable check_653562bb8a03_57 e k s h⟩
example : probes check_653562bb8a03_57 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十三条（节选）　县(市、区)人民政府住房和城乡建设主管部门具体负责本辖区物业服务与管理活动的监督管理，主要履行下列职责:（一）宣传贯彻落实物业服务与管理相关法律、法规和政策;（二）指导街道办事处或者镇人民政府履行物业管理监管职责；（三）指导和监督前期物业服务招投标活动，建立相关档案；（四）对承接查验、业主委员会、物业服务合同等备案；（五）监督管理维修资金；（六）划分物业服务区域；（七）征集、核查和监管物业服务人、物业项目的信用信息，建立相关物业管理档案，并接受查询；（八）培训街道办事处或者镇人民政府、村（居）民委员会物业管理相关工作人员和业主委员会组成人员；（九）监督建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修等活动；（十）协调处理物业服务与管理投诉案件；（十一）法律、法规规定的其他职责。
逐项分工核对
-/
def check_653562bb8a03_83 : Rule := ⟨.responsibility, "县(市、区)人民政府住房和城乡建设主管部门具体负责本辖区物业服务与管理活动的监督管理，主要履行下列职责:", ["宣传贯彻落实物业服务与管理相关法律、法规和政策", "指导街道办事处或者镇人民政府履行物业管理监管职责", "指导和监督前期物业服务招投标活动，建立相关档案", "对承接查验、业主委员会、物业服务合同等备案", "监督管理维修资金", "划分物业服务区域", "征集、核查和监管物业服务人、物业项目的信用信息，建立相关物业管理档案，并接受查询", "培训街道办事处或者镇人民政府、村（居）民委员会物业管理相关工作人员和业主委员会组成人员", "监督建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修等活动", "协调处理物业服务与管理投诉案件", "法律、法规规定的其他职责"]⟩
theorem rule_653562bb8a03_83 (e : Evidence) (k : Nat) (s : String) (h : check_653562bb8a03_83.items[k]? = some s) :
    (review check_653562bb8a03_83 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_653562bb8a03_83 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_653562bb8a03_83 e k s h, applicable check_653562bb8a03_83 e k s h⟩
example : probes check_653562bb8a03_83 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
