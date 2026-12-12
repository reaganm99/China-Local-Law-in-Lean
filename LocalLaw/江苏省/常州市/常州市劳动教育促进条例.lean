import Std

/- 《常州市劳动教育促进条例》
常州市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
-/

namespace LocalLaw.«江苏省».«常州市».«常州市劳动教育促进条例»

/- 原文
第二十条　新建、改建、扩建学校，应当符合国家和省有关学校建设标准，并根据国家课程方案和课程标准配套建设、配备劳动教育设施设备。教育行政部门应当给予指导和监督。
学校应当利用劳技室、实验室、实训室等校内场地设施，依托相关公共服务场所和教育基地等社会资源，拓展劳动教育教学场所。
-/

/- 学校新建、改建和扩建。三类建设均须符合国家和省学校建设标准，并按国家课程方案和课程标准配套建设、配备劳动教育设施设备 -/
def schoolProjectCompliance
    (newBuild renovation expansion nationalStandards provincialStandards laborFacilities : Bool) :
    Bool :=
  !(newBuild || renovation || expansion) ||
    (nationalStandards && provincialStandards && laborFacilities)

theorem schoolProjectCompliance_forExpansion
    (newBuild renovation nationalStandards provincialStandards laborFacilities : Bool) :
    schoolProjectCompliance newBuild renovation true nationalStandards provincialStandards
      laborFacilities = (nationalStandards && provincialStandards && laborFacilities) := by
  cases newBuild <;> cases renovation <;> rfl

example : schoolProjectCompliance false true false true true true = true := by decide
example : schoolProjectCompliance true false false true false true = false := by decide
example : schoolProjectCompliance false false true true true false = false := by decide

/- 原文
第二十九条　鼓励职业院校、普通高等学校利用工程训练中心、创新实验室、众创空间等平台，建立智慧性和创造性劳动实践场所，为中小学校开展劳动教育提供支持。
具备条件的高等职业院校、普通高等学校可以结合学科专业优势，开展劳动教育研究，开设劳动教育指导课程，为中小学校劳动教育师资提供培训服务。
-/

/- 有条件高校对中小学劳动教育的支持。第二款所列研究、指导课程及师资培训适用于具备条件的高等职业院校或普通高等学校，并结合其学科专业优势 -/
def higherEdSupport (vocationalCollege university qualified specialtyBased : Bool) : Bool :=
  (vocationalCollege || university) && qualified && specialtyBased

theorem higherEdSupport_givenUniversity (vocationalCollege qualified : Bool) :
    higherEdSupport vocationalCollege true qualified true = qualified := by
  cases vocationalCollege <;> cases qualified <;> decide

example : higherEdSupport true false true true = true := by decide
example : higherEdSupport false true false true = false := by decide
example : higherEdSupport true false true false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市劳动教育促进条例»
