import Std

/- 《通辽市城市排水条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市排水条例»

/- 原文
第三十二条　市、旗县级人民政府排水主管部门应当在汛期前对公共排水设施进行全面检查，发现问题的，责成有关单位限期处理；加强对涵洞、隧道、老旧小区、地下空间等易涝区域的巡查，配备必要的强制排水设施和装备。
-/

/- 汛期前检查发现问题。主管部门在汛期前全面检查公共排水设施，发现问题时责成有关单位限期处理 -/
def mustDirectTimelyRemedy (preFloodPublicInspection problemFound : Bool) : Bool :=
  preFloodPublicInspection && problemFound

theorem inspection_finding_requires_deadline (problemFound : Bool) :
    mustDirectTimelyRemedy true problemFound = problemFound := by
  cases problemFound <;> rfl

example : mustDirectTimelyRemedy true true = true := by decide
example : mustDirectTimelyRemedy true false = false := by decide

/- 原文
第四十一条　本条例下列用语的含义：
（一）排水设施，是指雨污水管网、泵站、污水处理及其附属设施等。分为公共排水设施和自用排水设施，公共排水设施是指提供公共服务的排水设施，自用排水设施是指供本区域特定单位或者个体经营者专用的排水设施。
（二）排水户，是指工业、建筑、餐饮、医疗等排放产业废水、生活污水活动的单位、个体工商户。
（三）初期雨水，是指单场降雨初期产生的一定厚度的降雨径流，通常存在初期冲刷效应、污染物浓度较高等特点。
-/

/- 第二项排水户。排放产业废水或者生活污水的单位或个体工商户属于排水户 -/
def isDrainageUser (unit individualBusiness industrialWastewater domesticSewage : Bool) :
    Bool :=
  (unit || individualBusiness) && (industrialWastewater || domesticSewage)

theorem either_discharge_qualifies (individualBusiness industrialWastewater domesticSewage : Bool) :
    isDrainageUser true individualBusiness industrialWastewater domesticSewage =
      (industrialWastewater || domesticSewage) := by
  rfl

example : isDrainageUser false true false true = true := by decide
example : isDrainageUser true false false false = false := by decide
example : isDrainageUser false false true false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市排水条例»
