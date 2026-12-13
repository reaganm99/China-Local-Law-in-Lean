import Std

/- 《廊坊市农村公路条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市农村公路条例»

/- 原文
第七条　农村公路发展规划应当符合国民经济和社会发展规划等相关规划，与国土空间规划及其他专项规划相协调，与其他交通运输方式发展规划相衔接，与农村客货运输需求相适应。
农村公路发展规划编制应当按照有关法律、法规和规章规定的程序要求，报经批准后组织实施。列入农村公路发展规划的建设项目不再审批项目建议书，直接审批可行性研究报告。
-/

/- 第二款。列入农村公路发展规划的建设项目跳过项目建议书审批，进入可行性研究报告审批 -/
def listedProjectApproval (listed : Bool) : Option (Bool × Bool) :=
  if listed then some (false, true) else none

theorem listedProjectApprovalSteps (listed : Bool) (h : listed = true) :
    listedProjectApproval listed = some (false, true) := by
  simp [listedProjectApproval, h]

example : listedProjectApproval true = some (false, true) := by decide
example : listedProjectApproval false ≠ some (false, true) := by decide

/- 原文
第二十一条　因国土空间规划调整或者城市建设造成农村城市化、公路街道化的，县（市、区）人民政府交通运输主管部门、乡镇人民政府与城市道路管理部门协商后，将相应路段整体或者行车道以外部分移交城市道路管理部门管理。
-/

/- 移交条件及范围。因国土空间规划调整或城市建设造成农村城市化、公路街道化，经有关部门协商后移交整体或行车道以外部分 -/
inductive HandoverScope where
  | wholeSegment
  | outsideCarriageway
  deriving DecidableEq

def urbanRoadHandover (planAdjustmentCause urbanConstructionCause
    ruralUrbanized roadBecameStreet consulted : Bool) :
    List HandoverScope :=
  if (planAdjustmentCause || urbanConstructionCause) &&
      ruralUrbanized && roadBecameStreet && consulted
  then [.wholeSegment, .outsideCarriageway]
  else []

theorem bothHandoverScopesAvailable (planning construction urbanized street consulted : Bool)
    (hCause : (planning || construction) = true) (hUrbanized : urbanized = true)
    (hStreet : street = true) (hConsulted : consulted = true) :
    urbanRoadHandover planning construction urbanized street consulted =
      [.wholeSegment, .outsideCarriageway] := by
  simp [urbanRoadHandover, hCause, hUrbanized, hStreet, hConsulted]

example : urbanRoadHandover false true true true true =
    [.wholeSegment, .outsideCarriageway] := by decide
example : urbanRoadHandover true false true true false = [] := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市农村公路条例»
