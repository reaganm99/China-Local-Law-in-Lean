import Std

/- 《湖州市车辆停放管理条例》
湖州市人民代表大会常务委员会 · 索引公布日 2023-10-26，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市车辆停放管理条例»

/- 原文
第十六条　公安机关交通管理部门、综合行政执法部门会同建设部门，在确保道路畅通和安全的情况下，可以结合城市道路交通运行状况和停车需求，按照各自职责设置和撤除道路停车泊位。
停车供求矛盾突出的片区，其周边城市道路具备时段性停车条件的，可以设置限时停车泊位或者限时停车区域。
限时停车泊位、限时停车区域应当设置交通标志、标线或者标识，明确停车时段、范围等内容。
-/

/- 道路限时停车泊位和限时停车区域设置。停车供求矛盾突出的片区，周边城市道路具备时段性停车条件时，可以设置限时停车泊位或区域；设置后应以交通标志、标线或者标识明确停车时段、范围等 -/
def compliantTimedParking (substantialShortage supportsTimedParking hasSign hasLine hasMarker
    hoursClear areaClear : Bool) : Bool :=
  substantialShortage && supportsTimedParking &&
    (hasSign || hasLine || hasMarker) && hoursClear && areaClear

theorem markingCannotReplaceHours (sign line marker areaClear : Bool) :
    compliantTimedParking true true sign line marker false areaClear = false := by
  simp [compliantTimedParking]

example : compliantTimedParking true true false true false true true = true := by decide
example : compliantTimedParking true true false false false true true = false := by decide
example : compliantTimedParking true false true false false true true = false := by decide

/- 原文
第二十五条　住宅小区业主大会可以在管理规约中对车辆停放管理进行约定，明确对车辆违约停放的劝导、处理等措施。
未成立业主大会的住宅小区，可以由村（居）民委员会组织业主依法共同决定车辆停放管理有关事项。
住宅小区内停放机动车，应当遵守管理规约，不得妨碍共有道路通行，不得堵塞他人车库门，不得占用、损坏绿地，不得占用、堵塞消防车通道。
-/

/- 住宅小区停车管理事项的决定途径。业主大会可以在管理规约中约定，未成立业主大会时，村（居）民委员会可以组织业主依法共同决定 -/
inductive ParkingDecisionRoute where
  | managementCovenant
  | jointOwnersDecision
  deriving DecidableEq

def availableParkingRoute (assemblyEstablished : Bool) : ParkingDecisionRoute :=
  if assemblyEstablished then .managementCovenant else .jointOwnersDecision

theorem ownersAssemblyChangesAvailableRoute (assemblyEstablished : Bool) :
    availableParkingRoute assemblyEstablished = .jointOwnersDecision ↔
      assemblyEstablished = false := by
  cases assemblyEstablished <;> simp [availableParkingRoute]

example : availableParkingRoute true = .managementCovenant := by decide
example : availableParkingRoute true ≠ .jointOwnersDecision := by decide
example : availableParkingRoute false = .jointOwnersDecision := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市车辆停放管理条例»
