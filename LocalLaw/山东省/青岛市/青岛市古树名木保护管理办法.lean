import Std

/- 《青岛市古树名木保护管理办法》
青岛市人民代表大会常务委员会 · 索引公布日 2020-03-26，施行日 2020-03-26
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市古树名木保护管理办法»

/- 原文
第一条　古树名木是国家的宝贵财富。为加强对古树名木的保护管理,根据国家法律、法规的有关规定,结合本市的实际情况,制定本办法。
-/

/- 立法目的。将古树名木的保护与管理作为办法目的。 -/
def protectsAndManages (protectsTrees managesTrees : Bool) : Bool :=
  protectsTrees && managesTrees
theorem protectsAndManagesRule : protectsAndManages true false = false := by decide
example : protectsAndManages true true = true := by decide
example : protectsAndManages false true = false := by decide

/- 原文
第二条　市人民政府的园林和林业管理部门（以下称市古树名木管理部门），是保护管理古树名木的主管机关。
区（市）古树名木保护管理、监督检查职责由区（市）人民政府确定的部门（以下称区（市）古树名木管理部门）负责。
-/

/- 区市主管部门。区市政府确定的部门负责本级保护管理、监督检查。 -/
def districtHasSupervision (designatedByDistrict districtLevel : Bool) : Bool :=
  designatedByDistrict && districtLevel
theorem districtHasSupervisionRule : districtHasSupervision true false = false := by decide
example : districtHasSupervision true true = true := by decide
example : districtHasSupervision false true = false := by decide

/- 原文
第三条　本办法所称古树,是指树龄在百年以上的树木;名木,是指树种珍贵、树形奇特、在国内外及本市稀有的以及具有历史纪念意义、重要科研价值或在风景点起重要点缀作用的树木。
-/

/- 古树定义。树龄一百年以上的树木属于古树。 -/
def isAncientTree (age : Nat) : Bool :=
  decide (100 ≤ age)
theorem isAncientTreeRule : isAncientTree 100 = true := by decide
example : isAncientTree 101 = true := by decide
example : isAncientTree 99 = false := by decide

/- 原文
第四条　凡树龄在三百年以上,以及特别珍贵、稀有,或具有特殊科研价值、历史纪念意义和点缀作用的,为一级古树名木;其余的,为二级古树名木。
-/

/- 一级古树名木。树龄三百年以上或具有条文所列其他一级条件的，属于一级。 -/
def isFirstGrade (age : Nat) (qualifyingDistinction : Bool) : Bool :=
  decide (300 ≤ age) || qualifyingDistinction
theorem isFirstGradeRule : isFirstGrade 300 false = true := by decide
example : isFirstGrade 100 true = true := by decide
example : isFirstGrade 299 false = false := by decide

/- 原文
第七条　在机关、部队、团体、学校、企事业单位及寺庙用地范围内的古树名木,由所在单位负责养护;
在铁路、公路、水库以及公园用地范围内的古树名木,由各该单位负责养护;
在私人宅院的古树名木,由指定的具体宅院使用者负责养护;
在上述范围以外的古树名木,分别由所在地的街道办事处和乡(镇)人民政府负责组织养护。
-/

/- 私人宅院养护责任。私人宅院内由指定的具体宅院使用者承担养护。 -/
def courtyardUserMaintains (privateCourtyard designatedUser : Bool) : Bool :=
  privateCourtyard && designatedUser
theorem courtyardUserMaintainsRule : courtyardUserMaintains true false = false := by decide
example : courtyardUserMaintains true true = true := by decide
example : courtyardUserMaintains false true = false := by decide

/- 原文
第八条　负责养护古树名木的单位和个人,须按照市古树名木管理部门制定的技术规范和具体养护方案进行养护、管理,确保古树名木的正常生长。
古树名木受害或长势衰弱,养护单位和个人须立即报告所在区（市）古树名木管理部门进行治理、复壮。
对已死亡的古树名木,须经市古树名木管理部门确认,查明原因、明确责任并予以注销登记后,
方可进行处理。
-/

/- 死亡古树名木处理前置程序。确认死亡、查明原因、明确责任、注销登记后方可处理。 -/
def mayDisposeOfDeadTree (confirmed causeIdentified responsibilityAssigned deregistered : Bool) : Bool :=
  confirmed && causeIdentified && responsibilityAssigned && deregistered
theorem mayDisposeOfDeadTreeRule : mayDisposeOfDeadTree true true true false = false := by decide
example : mayDisposeOfDeadTree true true true true = true := by decide
example : mayDisposeOfDeadTree false true true true = false := by decide

/- 原文
第十四条　古树名木已受害或衰萎,其养护单位或个人未报告,导致死亡的,对单位罚款一千元至二千元;对个人罚款一百元至二百元。
擅自处理已死亡古树名木的,罚款一千元至五千元。
-/

/- 擅自处理死亡古树名木罚款。对擅自处理情形，罚款为一千元至五千元。 -/
def unauthorizedDisposalFine (amount : Nat) : Bool :=
  decide (1000 ≤ amount ∧ amount ≤ 5000)
theorem unauthorizedDisposalFineRule : unauthorizedDisposalFine 1000 = true := by decide
example : unauthorizedDisposalFine 5000 = true := by decide
example : unauthorizedDisposalFine 5001 = false := by decide

/- 原文
第十六条　破坏古树名木及其标志、保护设施,违反《中华人民共和国治安管理处罚法》的,由公安机关给予治安处罚;构成犯罪的,由司法机关依法追究刑事责任。
-/

/- 行政责任归属。破坏相关对象且违反治安管理处罚法的，由公安机关给予治安处罚。 -/
def publicSecurityPenalty (damagedProtectedObject violatedPublicSecurityLaw : Bool) : Bool :=
  damagedProtectedObject && violatedPublicSecurityLaw
theorem publicSecurityPenaltyRule : publicSecurityPenalty true false = false := by decide
example : publicSecurityPenalty true true = true := by decide
example : publicSecurityPenalty false true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市古树名木保护管理办法»
