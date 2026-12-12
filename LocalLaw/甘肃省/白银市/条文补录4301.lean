import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十二条（节选）　管廊运营管理单位应当履行下列职责：（一）遵守管廊安全保护的相关法律、法规、规章、技术标准和技术规范，并接受有关部门监督检查；（二）建立健全管理制度，做好监控和巡查等安全保障工作，定期排查和消除管廊的安全隐患，保证设施设备正常运转；（三）负责管廊内共用设施设备的养护和维修，编制并实施管廊年度维修计划，建立工程维修档案;（四）制定管廊事故综合应急预案并定期演练，发生险情，及时抢修;（五）定期对管廊的运行状况进行检测评定和安全评估;（六）对管廊内及其周边区域的施工作业进行安全监督，对影响管廊安全的施工等行为应当制止，并及时报告有关行政管理部门;（七）应当履行的其他职责。
逐项履行核对
-/
def check_f63c41f8068a_22 : Rule := ⟨.duty, "管廊运营管理单位应当履行下列职责：", ["遵守管廊安全保护的相关法律、法规、规章、技术标准和技术规范，并接受有关部门监督检查", "建立健全管理制度，做好监控和巡查等安全保障工作，定期排查和消除管廊的安全隐患，保证设施设备正常运转", "负责管廊内共用设施设备的养护和维修，编制并实施管廊年度维修计划，建立工程维修档案", "制定管廊事故综合应急预案并定期演练，发生险情，及时抢修", "定期对管廊的运行状况进行检测评定和安全评估", "对管廊内及其周边区域的施工作业进行安全监督，对影响管廊安全的施工等行为应当制止，并及时报告有关行政管理部门", "应当履行的其他职责"]⟩
theorem rule_f63c41f8068a_22 (e : Evidence) (k : Nat) (s : String) (h : check_f63c41f8068a_22.items[k]? = some s) :
    (review check_f63c41f8068a_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f63c41f8068a_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f63c41f8068a_22 e k s h, applicable check_f63c41f8068a_22 e k s h⟩
example : probes check_f63c41f8068a_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
