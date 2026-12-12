import Std

/- 《盐城市电梯安全条例》
盐城市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市电梯安全条例»

/- 原文
第十九条　电梯使用单位对电梯使用安全负责。
电梯使用单位按照下列规定确定：
（一）新安装电梯未移交所有权人的，项目建设单位为使用单位。
（二）电梯属于一个所有权人所有的，所有权人为使用单位。
（三）电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位。
（四）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；没有约定的，电梯所有权人为使用单位。
（五）委托物业服务企业或者其他管理人管理的，受托人为使用单位。
电梯使用单位无法确定的，电梯所在地的镇人民政府、街道办事处、园区管理机构应当督促所有权人确定使用单位，或者指定使用单位。
未确定使用单位的电梯不得投入使用。
-/

/- 第三款属地机构职责。无法按通常规则确定电梯使用单位时，属地机关或机构应督促所有权人确定使用单位，或指定使用单位 -/
def handlesUndeterminedUser (localAuthority undetermined urged designated : Bool) : Bool :=
  !(localAuthority && undetermined) || urged || designated

theorem localAuthorityMustUrgeOrDesignate (urged designated : Bool)
    (h : handlesUndeterminedUser true true urged designated = true) :
    urged = true ∨ designated = true := by
  cases urged <;> cases designated <;> simp_all [handlesUndeterminedUser]

example : handlesUndeterminedUser true true false true = true := by decide
example : handlesUndeterminedUser true true true false = true := by decide
example : handlesUndeterminedUser true true false false = false := by decide
example : handlesUndeterminedUser false true false false = true := by decide

/- 原文
第四十五条　特种设备安全监督管理部门应当对下列电梯实施重点安全监督检查：
（一）人员密集场所使用的；
（二）位于超高层建筑内的；
（三）近二年内曾经发生事故的；
（四）涉及安全投诉较多的；
（五）其他需要实施重点安全监督检查的。
-/

/- 重点安全监督检查职责。各列举事由独立触发特种设备安全监督管理部门的重点检查职责，事故条件按是否发生于近二年输入 -/
def requiresPriorityInspection
    (crowdedPlace superTallBuilding recentAccident manyComplaints otherNeed : Bool) : Bool :=
  crowdedPlace || superTallBuilding || recentAccident || manyComplaints || otherNeed

theorem recentAccidentRequiresPriorityInspection
    (crowdedPlace superTallBuilding manyComplaints otherNeed : Bool) :
    requiresPriorityInspection crowdedPlace superTallBuilding true manyComplaints otherNeed
      = true := by
  simp [requiresPriorityInspection]

example : requiresPriorityInspection false false false true false = true := by decide
example : requiresPriorityInspection false false false false false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市电梯安全条例»
