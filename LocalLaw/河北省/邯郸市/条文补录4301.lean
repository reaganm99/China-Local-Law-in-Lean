import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十四条（节选）　市容和环境卫生责任人应当履行市容和环境卫生责任，保证其责任区符合下列要求：（一）保持责任区市容整洁，无擅自占道经营、车辆乱停放、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等现象；（二）保持责任区环境卫生整洁，无果皮纸屑、无乱倒垃圾、无污水污物、无粪便、无污迹、无渣土等；（三）保持责任区公用设施整洁、完好；（四）及时清除冰雪和积水。
逐项履行核对
-/
def check_2b7615f24642_14 : Rule := ⟨.duty, "市容和环境卫生责任人应当履行市容和环境卫生责任，保证其责任区符合下列要求：", ["保持责任区市容整洁，无擅自占道经营、车辆乱停放、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等现象", "保持责任区环境卫生整洁，无果皮纸屑、无乱倒垃圾、无污水污物、无粪便、无污迹、无渣土等", "保持责任区公用设施整洁、完好", "及时清除冰雪和积水"]⟩
theorem rule_2b7615f24642_14 (e : Evidence) (k : Nat) (s : String) (h : check_2b7615f24642_14.items[k]? = some s) :
    (review check_2b7615f24642_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b7615f24642_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2b7615f24642_14 e k s h, applicable check_2b7615f24642_14 e k s h⟩
example : probes check_2b7615f24642_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第七条（节选）　任何单位和个人不得实施下列影响电动自行车安全的行为：（一）拼装电动自行车；（二）加装伞具、车篷（厢）等影响安全的装置；（三）改装、加装蓄电池、电动机等动力装置，或者更换不符合出厂额定电压的蓄电池、擅自更换电动机等动力装置；（四）拆除或者改动电动自行车的车速提示音、限速装置；（五）其他更改电动自行车定型技术参数、影响电动自行车安全性能的行为。
逐项禁令核对
-/
def check_780e22bf05d0_7 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响电动自行车安全的行为：", ["拼装电动自行车", "加装伞具、车篷（厢）等影响安全的装置", "改装、加装蓄电池、电动机等动力装置，或者更换不符合出厂额定电压的蓄电池、擅自更换电动机等动力装置", "拆除或者改动电动自行车的车速提示音、限速装置", "其他更改电动自行车定型技术参数、影响电动自行车安全性能的行为"]⟩
theorem rule_780e22bf05d0_7 (e : Evidence) (k : Nat) (s : String) (h : check_780e22bf05d0_7.items[k]? = some s) :
    (review check_780e22bf05d0_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_780e22bf05d0_7 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_780e22bf05d0_7 e k s h, applicable check_780e22bf05d0_7 e k s h⟩
example : probes check_780e22bf05d0_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四十八条（节选）　特种设备安全监督管理部门可以委托专业服务机构开展下列工作：（一）排查电梯事故隐患；（二）对电梯安全风险进行监测；（三）设立全市统一的电梯安全运行监测平台，受理电梯困人救助工作。
逐项权限核对
-/
def check_27b225a0a9f6_48 : Rule := ⟨.option, "特种设备安全监督管理部门可以委托专业服务机构开展下列工作：", ["排查电梯事故隐患", "对电梯安全风险进行监测", "设立全市统一的电梯安全运行监测平台，受理电梯困人救助工作"]⟩
theorem rule_27b225a0a9f6_48 (e : Evidence) (k : Nat) (s : String) (h : check_27b225a0a9f6_48.items[k]? = some s) :
    (review check_27b225a0a9f6_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_27b225a0a9f6_48 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_27b225a0a9f6_48 e k s h, applicable check_27b225a0a9f6_48 e k s h⟩
example : probes check_27b225a0a9f6_48 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
