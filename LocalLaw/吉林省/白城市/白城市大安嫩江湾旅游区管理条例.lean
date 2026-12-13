import Std

/- 《白城市大安嫩江湾旅游区管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
-/

namespace LocalLaw.«吉林省».«白城市».«白城市大安嫩江湾旅游区管理条例»

/- 原文
第十七条　除抢险、救护和执法等车辆执行任务外，旅游区内禁止其他车辆进入。确需进入旅游区的车辆，应当经旅游区管理机构同意。
在旅游高峰期，公安机关交通管理部门应当根据游览需要和客流量，适时对旅游区周边机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会发布公告。
-/

/- 第一款旅游区车辆进入规则。执行抢险、救护、执法等任务的车辆适用例外，其他车辆确需进入的，应取得旅游区管理机构同意。 -/
def touristVehicleEntry (onExceptedTask necessaryEntry consent : Bool) : Bool :=
  onExceptedTask || (necessaryEntry && consent)

theorem entryWithoutConsentRequiresTaskException
    (onExceptedTask necessaryEntry consent : Bool) (h : consent = false)
    (allowed : touristVehicleEntry onExceptedTask necessaryEntry consent = true) :
    onExceptedTask = true := by
  cases onExceptedTask <;> cases necessaryEntry <;> simp_all [touristVehicleEntry]

example : touristVehicleEntry true false false = true := rfl
example : touristVehicleEntry false true true = true := rfl
example : touristVehicleEntry false true false = false := rfl

end LocalLaw.«吉林省».«白城市».«白城市大安嫩江湾旅游区管理条例»
