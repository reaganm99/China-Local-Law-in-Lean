import Std

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法»

/- 原文
第七条　农业科研单位和有关学校从事农业技术推广工作的科技人员，在评定职称时，应当将其从事农业技术推广工作的实际成绩作为考核的重要内容。
在乡、村农业技术推广人员评定职称时，应当以业务水平和工作实绩为主。有突出贡献的，不受任职时间和学历的限制。
-/

/- 第二款中乡、村推广人员职称评定的任职时间和学历限制。乡、村农业技术推广人员在评定职称时有突出贡献的，任职时间和学历限制均不适用。 -/
def meetsTitleTimeAndEducation (outstanding timeMet educationMet : Bool) : Bool :=
  outstanding || (timeMet && educationMet)

theorem outstanding_contribution_waives_both (timeMet educationMet : Bool) :
    meetsTitleTimeAndEducation true timeMet educationMet = true := by rfl

example : meetsTitleTimeAndEducation true false false = true := by decide
example : meetsTitleTimeAndEducation false true false = false := by decide
example : meetsTitleTimeAndEducation false true true = true := by decide

/- 原文
第十二条　各级人民政府应当保障农业技术推广机构必要的试验示范场所、办公场所、推广和培训设施设备等工作条件。各级农业技术推广机构试验、示范用地不得少于3—8公顷。
农业技术推广机构已有的试验、示范用地予以保留；无试验、示范用地或者试验、示范用地不足的，依照土地管理法律、法规的有关规定予以解决。
农业技术推广设施、试验示范场所、生产资料和其他财产，任何部门不得破坏、侵占和挪用。
-/

/- 第二款的既有用地保留及缺额处理。现有试验、示范用地予以保留，无地或面积不足的另依土地管理法律、法规处理。面积门槛以外部给定的适用最低标准为准。 -/
def landAdministration (hasLand : Bool) (area applicableMinimum : Nat) : Bool × Bool :=
  (hasLand, !hasLand || decide (area < applicableMinimum))

theorem existing_shortfall_keeps_land (area applicableMinimum : Nat)
    (shortfall : area < applicableMinimum) :
    landAdministration true area applicableMinimum = (true, true) := by
  simp [landAdministration, shortfall]

example : landAdministration true 2 3 = (true, true) := by decide
example : landAdministration true 3 3 = (true, false) := by decide
example : landAdministration false 0 3 = (false, true) := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法»
