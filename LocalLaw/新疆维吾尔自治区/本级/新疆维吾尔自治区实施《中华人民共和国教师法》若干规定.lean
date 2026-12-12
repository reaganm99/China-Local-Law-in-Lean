import Std

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d70d69de161c7
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国教师法》若干规定»

/- 原文
第十五条　鼓励城镇教师到边远贫困地区、农牧区学校任教。任教期间，其在原单位的福利待遇不变，并按有关规定享受生活补贴和岗位津贴。
城镇中小学教师具有到边远贫困地区、农牧区学校任教１年以上经历的，在同等条件下优先评聘高一级教师专业技术职务。
-/

/- 城镇中小学教师职务评聘优先。在同等条件下，城镇中小学教师具有在边远贫困地区或农牧区学校任教至少一年的经历，优先评聘高一级教师专业技术职务。 -/
def promotionPriority (urbanSchoolTeacher equalConditions : Bool) (eligibleMonths : Nat) : Prop :=
  urbanSchoolTeacher = true ∧ equalConditions = true ∧ 12 ≤ eligibleMonths

theorem priorityRequiresOneYear {teacher equal : Bool} {months : Nat}
    (h : promotionPriority teacher equal months) : 12 ≤ months :=
  h.2.2

example : promotionPriority true true 12 := by unfold promotionPriority; decide
example : ¬ promotionPriority true true 11 := by unfold promotionPriority; decide
example : ¬ promotionPriority true false 24 := by unfold promotionPriority; decide

/- 原文
第二十八条　教师认为学校及其他教育机构或者当地有关行政主管部门侵犯其合法权益的，或者对学校及其他教育机构作出的处理不服的，可以依照《教师法》的有关规定提出申诉，受理申诉的人民政府及其相关部门应当及时依法予以调查处理。
-/

/- 教师申诉条件。教师认为学校、其他教育机构或当地有关行政主管部门侵犯其合法权益，或者对学校或其他教育机构作出的处理不服，可以按照教师法规定提出申诉。 -/
def mayComplain (believesRightsInfringed disputesInstitutionDecision : Bool) : Prop :=
  believesRightsInfringed = true ∨ disputesInstitutionDecision = true

theorem eitherGroundAllowsComplaint {rights decision : Bool}
    (h : rights = true ∨ decision = true) : mayComplain rights decision :=
  h

example : mayComplain true false := by unfold mayComplain; decide
example : mayComplain false true := by unfold mayComplain; decide
example : ¬ mayComplain false false := by unfold mayComplain; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国教师法》若干规定»
