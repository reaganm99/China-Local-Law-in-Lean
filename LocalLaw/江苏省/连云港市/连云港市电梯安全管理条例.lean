import Std

/- 《连云港市电梯安全管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2020-05-22，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市电梯安全管理条例»

/- 原文
第十六条　电梯使用单位按照下列规定确定：
（一）新安装电梯未移交的，项目建设单位为使用单位；
（二）委托物业服务企业或者其他管理人管理的，受托人为使用单位；
（三）电梯属于一个所有权人所有的，所有权人为使用单位；
（四）电梯属于多个所有权人共有且自行管理的，由所有权人通过书面协议确定使用单位；
（五）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；未约定的，所有权人为使用单位；
电梯使用单位无法确定的，电梯所在地的乡（镇）人民政府、街道办事处、园区管委会应当督促所有权人确定使用单位，或者指定使用单位。
-/

/- 含电梯场所使用权转移。适用第五项时，已有约定指定使用人的，以使用人为使用单位，未约定的则以所有权人为使用单位 -/
inductive PremisesElevatorUnit where
  | user
  | owner
  deriving DecidableEq

def transferredPremisesUnit (agreedOnUser : Bool) : PremisesElevatorUnit :=
  if agreedOnUser then .user else .owner

theorem transferredPremisesUnit_default (agreedOnUser : Bool) :
    transferredPremisesUnit agreedOnUser = .owner ↔ agreedOnUser = false := by
  cases agreedOnUser <;> simp [transferredPremisesUnit]

example : transferredPremisesUnit true = .user := by decide
example : transferredPremisesUnit false ≠ .user := by decide

/- 原文
第二十七条　特种设备安全监督管理部门应当制订年度安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查。
特种设备安全监督管理部门应当对下列电梯使用单位实施重点监督检查：
（一）公众聚集场所的电梯使用单位；
（二）近两年发生过电梯安全事故的电梯使用单位；
（三）超高层建筑的电梯使用单位；
（四）使用年限超过十年的电梯使用单位；
（五）故障频率高且投诉多的电梯使用单位。
特种设备安全监督管理部门每年至少对前款规定的电梯使用单位开展一次监督检查，一个使用单位至少抽查一台（套）在用电梯。
-/

/- 重点监督检查对象。公众聚集场所、近两年发生事故、超高层建筑、使用超过十年或同时具备故障频率高和投诉多，其中任一情形触发重点检查 -/
def priorityInspection (publicPlace recentAccident superHighRise : Bool)
    (yearsInUse : Nat) (frequentFaults manyComplaints : Bool) : Bool :=
  publicPlace || recentAccident || superHighRise || decide (10 < yearsInUse) ||
    (frequentFaults && manyComplaints)

theorem priorityInspection_tenYearBoundary (frequentFaults manyComplaints : Bool) :
    priorityInspection false false false 10 frequentFaults manyComplaints =
      (frequentFaults && manyComplaints) := by rfl

example : priorityInspection false false false 11 false false = true := by decide
example : priorityInspection false false false 10 true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市电梯安全管理条例»
