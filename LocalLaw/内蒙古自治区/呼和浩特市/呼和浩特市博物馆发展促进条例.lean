import Std

/- 《呼和浩特市博物馆发展促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市博物馆发展促进条例»

/- 原文
第二十一条　博物馆应当加强库房管理和藏品安全管理，建立健全安全技术防范和消防安全管理制度，逐步实现智慧管理、智慧保护。完善应急处理机制，开展公共设施及公共活动的安全评价，依法配置安全保护设备和人员，防范各类安全事故发生。
-/

/- 库房与藏品两项管理职责。对博物馆分别核对加强库房管理与加强藏品安全管理的记录，仅核对条首两项。 -/
def museumManagement (isMuseum storeManagement collectionManagement : Bool) : Bool :=
  isMuseum && storeManagement && collectionManagement

theorem bothManagementRecords (a b : Bool) :
    museumManagement true a b = true ↔ a = true ∧ b = true := by
  simp [museumManagement]

example : museumManagement true true true = true := rfl
example : museumManagement true false true = false := rfl
example : museumManagement true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市博物馆发展促进条例»
