import Std

/- 《晋城市公共交通条例》
晋城市人民代表大会常务委员会 · 索引公布日 2017-12-12，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市公共交通条例»

/- 原文
第二十七条　在符合城市道路建设标准线路行驶的公共汽车按平米数核定载客人数。
在不符合城市道路建设标准线路行驶的公共汽车按座位数核定载客人数。按座位数核定载客人数的直达公交，可以进入高速公路行驶。
-/

/- 公共汽车载客人数核定与直达公交高速通行。符合城市道路建设标准的线路按面积核定，其他线路按座位数核定。 -/
def usesSeatCount (roadMeetsStandard : Bool) : Bool := !roadMeetsStandard

def expresswayPermission (roadMeetsStandard directBus : Bool) : Bool :=
  usesSeatCount roadMeetsStandard && directBus

theorem substandardDirectBusMayEnterExpressway :
    expresswayPermission false true = true := by decide

example : expresswayPermission false true = true := by decide
example : expresswayPermission false false = false := by decide
example : expresswayPermission true true = false := by decide

/- 原文
第四十三条　违反本条例第十八条第二款规定，在公共交通站点沿道路前后三十米内停放非公共汽车，由公安机关交通管理部门指出违法行为，并予以口头警告、令其立即驶离或挪移；机动车驾驶人不在现场或者虽在现场但拒不执行的，处二百元罚款，并可以将占道车辆拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点放置。
-/

/- 公交站点附近违法停车的二百元罚款。在站点沿道路前后三十米内违法停放非公共汽车时，驾驶人离场或在场拒不执行的，处二百元罚款。 -/
def parkingFine (distance : Nat) (nonBus violation present refuses : Bool) : Nat :=
  if distance ≤ 30 ∧ nonBus = true ∧ violation = true ∧
      (present = false ∨ refuses = true) then 200 else 0

theorem absentDriverFine (distance : Nat) (near : distance ≤ 30) :
    parkingFine distance true true false false = 200 := by
  simp [parkingFine, near]

example : parkingFine 30 true true false false = 200 := by decide
example : parkingFine 31 true true false false = 0 := by decide
example : parkingFine 10 true true true false = 0 := by decide

end LocalLaw.«山西省».«晋城市».«晋城市公共交通条例»
