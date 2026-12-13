import Std

/- 《青岛市崂山风景区条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2016-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市崂山风景区条例»

/- 原文
第四条　崂山风景名胜区管理局和城阳区、即墨区人民政府确定的管理机构（以下统称风景区管理机构），分别负责崂山区、城阳区、即墨区范围内风景区的保护、利用和管理工作，接受崂山风景名胜区管理委员会的业务指导。
-/

/- 风景区管理分工。三个区范围内由对应机构负责保护、利用和管理，接受风景区管理委员会业务指导。 -/
inductive ScenicDistrict where
  | laoshan | chengyang | jimo

inductive ScenicAuthority where
  | scenicAreaBureau | chengyangAppointee | jimoAppointee
  deriving DecidableEq

def scenicAuthority : ScenicDistrict → ScenicAuthority
  | .laoshan => .scenicAreaBureau
  | .chengyang => .chengyangAppointee
  | .jimo => .jimoAppointee

def managementArrangement (district : ScenicDistrict) (authority : ScenicAuthority)
    (committeeGuidance : Bool) : Bool :=
  decide (scenicAuthority district = authority) && committeeGuidance

theorem chengyangAssignment (authority : ScenicAuthority)
    (h : managementArrangement .chengyang authority true = true) :
    authority = .chengyangAppointee := by
  have assigned : ScenicAuthority.chengyangAppointee = authority := by
    simpa [managementArrangement, scenicAuthority] using h
  exact assigned.symm

example : managementArrangement .laoshan .scenicAreaBureau true = true := by decide
example : managementArrangement .jimo .jimoAppointee false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市崂山风景区条例»
