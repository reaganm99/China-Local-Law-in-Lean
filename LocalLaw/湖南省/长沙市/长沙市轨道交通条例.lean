import Std

/-
《长沙市轨道交通条例》 · 2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/

namespace LocalLaw.«长沙市».«轨道投诉»

/- 原文 · 第五十三条
第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。
-/

/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]

end LocalLaw.«长沙市».«轨道投诉»


/- 《长沙市轨道交通条例》
长沙市人民代表大会常务委员会 · 索引公布日 2026-06-11，施行日 2026-06-11
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市轨道交通条例».Extra76

/- 原文
第七十六条　本条例所称轨道交通设施，包括轨道、路基、桥梁、隧道、高架、车站、出入口、通风亭、冷却塔、变电所、集中冷站、控制中心、车辆基地、管线缆通道、区间风井、隔音屏障、人防设施等土建工程，车辆、供电、通风空调、通信、信号、给排水、消防、防灾报警、环境设备监控、自动售检票、电梯、屏蔽门、防淹门、站台门、导向标志、乘客信息系统等系统设备，以及为保障轨道交通运营和为乘客提供便利服务而设置的其他相关设施。
-/

/- 全文。轨道交通设施覆盖土建、系统设备及为运营和便利乘客设置的其他相关设施。 -/
def railFacilityCategories76 (civilEngineering systemEquipment otherRelated operatingSupport passengerConvenience : Bool) : Bool := civilEngineering || systemEquipment || (otherRelated && operatingSupport && passengerConvenience)
theorem railFacilityCategories76Positive : railFacilityCategories76 false false true true true = true := rfl
example : railFacilityCategories76 false false true true true = true := rfl
example : railFacilityCategories76 false false true true false = false := rfl

end LocalLaw.«湖南省».«长沙市».«长沙市轨道交通条例».Extra76
