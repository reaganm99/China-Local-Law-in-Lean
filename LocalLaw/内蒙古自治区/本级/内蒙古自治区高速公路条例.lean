import Std

/- 《内蒙古自治区高速公路条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-15
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区高速公路条例»

/- 原文
第二十二条　因进行养护作业，需要对高速公路双向全幅封闭、单向全幅封闭借用对向车道分流车辆或者占用单向一个车道作业的路段在两公里以上且作业期限超过三十日的，养护作业单位应当将养护施工组织方案和高速公路保畅方案报自治区人民政府交通运输主管部门、公安机关交通管理部门，由公安机关交通管理部门、交通运输主管部门及养护作业单位共同制定疏导方案。
-/

/- 养护报送的占用单向一个车道情形。路段至少两公里且作业超过三十日触发报送两项方案 -/
def oneLaneReporting (meters days : Nat) : Prop :=
  2000 ≤ meters ∧ 30 < days

theorem oneLaneReports (meters days : Nat)
    (distance : 2000 ≤ meters) (duration : 30 < days) : oneLaneReporting meters days :=
  ⟨distance, duration⟩

example : oneLaneReporting 2000 31 := by unfold oneLaneReporting; decide
example : ¬ oneLaneReporting 2000 30 := by unfold oneLaneReporting; decide
example : ¬ oneLaneReporting 1999 31 := by unfold oneLaneReporting; decide

/- 原文
第四十三条　高速公路经营者对依法应当交纳而拒交、逃交、少交车辆通行费的车辆，有权拒绝其通行，并要求其补交应交纳的车辆通行费；对里程难以确定的车辆，高速公路经营者可以要求其按照待交费收费站与经营网内最远站点间收费里程补交车辆通行费。对拒不补交车辆通行费而故意堵塞收费道口，影响交通秩序的车辆，由公安机关依法处理。
对两次以上拒交、逃交车辆通行费的车辆，盟行政公署、设区的市以上人民政府交通运输主管部门应当进行诚信记录，并可以向社会公布。
-/

/- 拒交或逃交通行费的诚信记录。拒交与逃交累计达到两次时应做诚信记录 -/
def requiresTollIntegrityRecord (refusals evasions : Nat) : Prop :=
  2 ≤ refusals + evasions

theorem twoIncidentsRequireRecord (refusals evasions : Nat)
    (total : refusals + evasions = 2) : requiresTollIntegrityRecord refusals evasions := by
  unfold requiresTollIntegrityRecord
  exact total ▸ Nat.le_refl 2

example : requiresTollIntegrityRecord 1 1 := by unfold requiresTollIntegrityRecord; decide
example : ¬ requiresTollIntegrityRecord 0 1 := by unfold requiresTollIntegrityRecord; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区高速公路条例»
