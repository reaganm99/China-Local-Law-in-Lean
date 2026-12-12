import Std

/- 《衢州市残疾人社会服务条例》
衢州市人民代表大会常务委员会 · 索引公布日 2024-12-27，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市残疾人社会服务条例»

/- 原文
第四条　市、县（市、区）人民政府统筹协调本行政区域内的残疾人社会服务工作，制定残疾人社会服务支持政策，改善残疾人社会服务设施，加强残疾人社会服务资金保障和资金监管。
市、县（市、区）人民政府负责残疾人工作的机构应当组织、协调、指导、督促有关部门做好残疾人社会服务工作。
市、县（市、区）残疾人联合会依照法律、法规、章程或者接受政府委托开展残疾人社会服务工作，指导、管理各类残疾人有关协会。乡镇、街道残疾人联合会应当至少选聘一名残疾人工作专职委员，专职从事残疾人工作。
市、县（市、区）有关部门、群团组织按照各自职责，做好残疾人社会服务相关工作。
-/

/- 第三款专职委员的最低选聘人数。乡镇、街道残疾人联合会至少选聘一名残疾人工作专职委员 -/
def meetsFullTimeStaffing (fullTimeMembers : Nat) : Prop :=
  1 ≤ fullTimeMembers

theorem qualifiedStaffingHasFullTimeMember (n : Nat)
    (h : meetsFullTimeStaffing n) : n ≠ 0 := by
  intro hz
  subst n
  exact (by decide : ¬ (1 ≤ (0 : Nat))) h

example : meetsFullTimeStaffing 1 := by
  unfold meetsFullTimeStaffing
  decide
example : ¬ meetsFullTimeStaffing 0 := by
  unfold meetsFullTimeStaffing
  decide

/- 原文
第十八条　持证残疾人可以免费乘坐市内、城乡公共汽车。
交通运输主管部门应当制定无障碍公共汽车和出租车投放市场的相关政策。
无障碍停车位优先供肢体残疾人驾驶或者乘坐的机动车使用，其他行动不便的残疾人、老年人、孕妇、婴幼儿等驾驶或者乘坐的机动车可以在无障碍停车位充足的情况下使用。任何单位和个人不得非法占用无障碍停车位，影响其功能正常和安全使用。
-/

/- 第三款无障碍停车位的使用顺位。肢体残疾人驾驶或乘坐的机动车优先使用，其他列举对象驾驶或乘坐的机动车仅在车位充足时可使用 -/
inductive ParkingCategory where
  | physicalDisabilityVehicle
  | otherListedVehicle
  | outsideListedGroups

def mayUseAccessibleSpace (category : ParkingCategory) (sufficient : Bool) : Bool :=
  match category with
  | .physicalDisabilityVehicle => true
  | .otherListedVehicle => sufficient
  | .outsideListedGroups => false

theorem otherVehicleNeedsSufficientSpaces (sufficient : Bool)
    (h : mayUseAccessibleSpace .otherListedVehicle sufficient = true) :
    sufficient = true := h

example : mayUseAccessibleSpace .physicalDisabilityVehicle false = true := by decide
example : mayUseAccessibleSpace .otherListedVehicle true = true := by decide
example : mayUseAccessibleSpace .otherListedVehicle false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市残疾人社会服务条例»
