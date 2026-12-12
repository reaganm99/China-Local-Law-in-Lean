import Std

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市古黄河马陵河西民便河水环境保护条例»

/- 原文
第十四条　城镇污水管网覆盖区域内的生活污水应当排入城镇污水管网；城镇污水管网尚未覆盖区域的生活污水应当采取分散式处理措施处理达标后排放。
-/

/- 生活污水排放。按城镇污水管网是否覆盖区分排入管网和分散达标处理。 -/
def domesticDischargeCompliant (covered entersNetwork dispersed meetsStandard : Bool) : Bool :=
  if covered then entersNetwork else dispersed && meetsStandard

theorem uncoveredNeedsStandard (entersNetwork dispersed : Bool) :
    domesticDischargeCompliant false entersNetwork dispersed false = false := by
  cases dispersed <;> rfl

example : domesticDischargeCompliant false false true true = true := rfl
example : domesticDischargeCompliant true false true true = false := rfl

/- 原文
第二十六条　古黄河、马陵河、西民便河沿线实行排污许可重点管理的企业事业单位和其他生产经营者，应当依法安装、使用和维护水污染物排放自动监测设备，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录；使用有动力水污染治理设施的，还应当安装用电情况在线监控系统。
-/

/- 排污许可重点管理者的监测义务。在已安装、使用、维护自动监测设备且保证运行、保存原始记录的前提下检查联网及用电在线监控。 -/
def monitoringCompliant (connected powered electricityMonitoring : Bool) : Bool :=
  connected && (!powered || electricityMonitoring)

theorem poweredFacilityNeedsElectricityMonitoring :
    monitoringCompliant true true false = false := rfl

example : monitoringCompliant true false false = true := rfl
example : monitoringCompliant false true true = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市古黄河马陵河西民便河水环境保护条例»
