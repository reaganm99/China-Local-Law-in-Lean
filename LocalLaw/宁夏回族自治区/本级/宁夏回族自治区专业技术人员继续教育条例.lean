import Std

/- 《宁夏回族自治区专业技术人员继续教育条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2001-07-20，施行日 2001-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区专业技术人员继续教育条例»

/- 原文
第七条　专业技术人员接受继续教育，应当履行下列义务：
（一）遵守继续教育有关法律、法规；
（二）服从所在单位的安排，完成学习任务；
（三）接受继续教育后应当返回原单位工作，但与单位另有约定的除外。
-/

/- 专业技术人员接受继续教育期间及结束后的义务。须遵守有关法律法规、服从单位安排并完成学习任务。结束后须回原单位工作，另有约定的除外。 -/
def article7Duties (obeysLaw followsArrangement completesStudy returned hasAgreement : Bool) : Bool :=
  obeysLaw && followsArrangement && completesStudy && (returned || hasAgreement)

theorem article7_agreement_exception (obeysLaw followsArrangement completesStudy returned : Bool) :
    article7Duties obeysLaw followsArrangement completesStudy returned true =
      (obeysLaw && followsArrangement && completesStudy) := by
  simp [article7Duties]

example : article7Duties true true true false true = true := by decide
example : article7Duties true true true false false = false := by decide
example : article7Duties true true false true true = false := by decide

/- 原文
第十三条　继续教育可以采取下列形式：
（一）参加高等院校、科研院所、学术团体和继续教育培训机构、基地举办的进修班、研修班和培训班；
（二）到教学、科研、生产单位学习；
（三）参加国内外学术会议、学术讲座；
（四）出国进修；
（五）参加相近专业高一层次的学历教育或者第二学历教育；
（六）有计划、有组织、有考核的自学；
（七）其他形式的继续教育活动。
-/

/- 继续教育可采用的形式。列举形式中的自学须有计划、有组织、有考核，另设其他继续教育活动的类别。 -/
inductive Article13Format where
  | organizedCourse
  | workplaceStudy
  | academicEvent
  | studyAbroad
  | degreeEducation
  | selfStudy (planned organized assessed : Bool)
  | otherContinuingEducation

def article13FormatAllowed : Article13Format → Bool
  | .selfStudy planned organized assessed => planned && organized && assessed
  | _ => true

theorem article13_self_study_requires_assessment (planned organized : Bool) :
    article13FormatAllowed (.selfStudy planned organized false) = false := by
  simp [article13FormatAllowed]

example : article13FormatAllowed (.selfStudy true true true) = true := by decide
example : article13FormatAllowed (.selfStudy false true true) = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区专业技术人员继续教育条例»
