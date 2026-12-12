import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十九条（节选）　市、县级人民政府及其有关部门、单位应当科学规划、建设完善、维修维护下列设施设备：（一）过街天桥、地下通道、公交站台、停车场（位）、交通信号、交通标志标线、道路监控系统、阻车桩（球）等交通设施；（二）垃圾分类投放、收集、运输、处置的设施设备；（三）公共厕所（配备第三卫生间）、污水收集处理等环卫设施；（四）盲道、缘石坡道、轮椅通道、残障厕位、残疾人停车位等无障碍设施；（五）住宅小区电动车集中充电点；（六）志愿服务站（点）、母婴室等便民服务设施；（七）文明、卫生宣传栏，公益广告等设施；（八）其他与文明行为促进有关的设施设备。
逐项履行核对
-/
def check_f7999c9f8478_29 : Rule := ⟨.duty, "市、县级人民政府及其有关部门、单位应当科学规划、建设完善、维修维护下列设施设备：", ["过街天桥、地下通道、公交站台、停车场（位）、交通信号、交通标志标线、道路监控系统、阻车桩（球）等交通设施", "垃圾分类投放、收集、运输、处置的设施设备", "公共厕所（配备第三卫生间）、污水收集处理等环卫设施", "盲道、缘石坡道、轮椅通道、残障厕位、残疾人停车位等无障碍设施", "住宅小区电动车集中充电点", "志愿服务站（点）、母婴室等便民服务设施", "文明、卫生宣传栏，公益广告等设施", "其他与文明行为促进有关的设施设备"]⟩
theorem rule_f7999c9f8478_29 (e : Evidence) (k : Nat) (s : String) (h : check_f7999c9f8478_29.items[k]? = some s) :
    (review check_f7999c9f8478_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f7999c9f8478_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f7999c9f8478_29 e k s h, applicable check_f7999c9f8478_29 e k s h⟩
example : probes check_f7999c9f8478_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
