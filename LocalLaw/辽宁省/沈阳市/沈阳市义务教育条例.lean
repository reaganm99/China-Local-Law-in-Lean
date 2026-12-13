import Std

/- 《沈阳市义务教育条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2011-10-14
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市义务教育条例»

/- 原文
第一条　根据《中华人民共和国义务教育法》和《辽宁省义务教育条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 条例制定依据。列举中华人民共和国义务教育法与辽宁省义务教育条例，并结合本市实际。 -/
def schoolBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : schoolBasisCovered true true false = false := rfl

example : schoolBasisCovered true true true = true := rfl
example : schoolBasisCovered true false true = false := rfl

/- 原文
第三十四条　学校、教师违反本条例第十八条规定，擅自违反课程设置规定和教育教学计划授课，利用假期、公休日、课余时间组织学生有偿补课或者讲新课的，体罚、变相体罚、侮辱、歧视学生的，由教育行政部门或者学校给予通报批评，并责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分。视情节对校长或者教师给予行政处分或者予以解聘。
-/

/- 违规授课行为的行政处置。擅自违反课程设置及教学计划授课，或在指定非上课时间组织有偿补课或讲新课，应通报批评并责令限期改正。 -/
def requiresCriticismAndCorrection
    (unauthorizedCurriculum outsideClass paidTutoring newLesson : Bool) : Bool :=
  unauthorizedCurriculum || (outsideClass && (paidTutoring || newLesson))

theorem unauthorizedCurriculumTriggersCorrection (outsideClass paidTutoring newLesson : Bool) :
    requiresCriticismAndCorrection true outsideClass paidTutoring newLesson = true := rfl

example : requiresCriticismAndCorrection false true false true = true := rfl
example : requiresCriticismAndCorrection false true false false = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市义务教育条例»
