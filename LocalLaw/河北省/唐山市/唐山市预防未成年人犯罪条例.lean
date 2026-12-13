import Std

/- 《唐山市预防未成年人犯罪条例》
唐山市人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2023-12-30
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市预防未成年人犯罪条例»

/- 原文
第二十二条　学校对于有不良行为的未成年学生应当按照《中华人民共和国预防未成年人犯罪法》第三十一条规定采取管理教育措施。
未成年学生的不良行为构成违规违纪的，学校予以教育惩戒。对违规违纪情节严重，或者经多次教育惩戒仍不改正的，可以依照有关规定给予处分。学校给予处分的，应当向未成年学生及其父母或者其他监护人说明理由，并听取其陈述和申辩。对处分不服的，未成年学生及其父母或者其他监护人可以向教育部门申诉。撤销处分的，学校应当及时清除学生个人档案中的处分记录。
-/

/- 第二款处分及程序保障。违规违纪情节严重，或者经多次教育惩戒仍不改正的，可以依规定给予处分；作出处分时，应说明理由并听取陈述和申辩；撤销处分时应及时清除档案记录。 -/
def Article22DisciplineGround
    (violation serious repeatedlyEducated persists : Bool) : Bool :=
  violation && (serious || (repeatedlyEducated && persists))

def Article22ProceduralSafeguards
    (disciplineImposed reasonsToStudentAndGuardian heardStatementAndDefense
      disciplineRevoked recordPromptlyRemoved : Prop) : Prop :=
  (disciplineImposed → reasonsToStudentAndGuardian ∧ heardStatementAndDefense) ∧
  (disciplineRevoked → recordPromptlyRemoved)

theorem disciplineRequiresElevatedGround (violation persists : Bool) :
    Article22DisciplineGround violation false false persists = false := by
  cases violation <;> rfl

example : Article22DisciplineGround true false true true = true := by decide
example : Article22DisciplineGround true false true false = false := by decide

/- 原文
第三十四条　对没有完成义务教育的未成年人，专门学校应当保证其继续接受义务教育。专门学校的未成年学生的学籍保留在原学校，符合毕业条件的，原学校应当颁发毕业证书。
结束专门学校、专门班级学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
对未成年人在专门学校、专门班级学习的相关信息应当予以保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。
-/

/- 第三款学习信息保密及例外。未成年人在专门学校或专门班级学习的相关信息应予保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。 -/
def Article34DisclosureBar
    (relatedStudyInformation specialSchool specialClass lawException
      administrativeRegulationException : Bool) : Bool :=
  relatedStudyInformation && (specialSchool || specialClass) &&
    !(lawException || administrativeRegulationException)

theorem specialClassInformationProtected (specialSchool : Bool) :
    Article34DisclosureBar true specialSchool true false false = true := by
  cases specialSchool <;> rfl

example : Article34DisclosureBar true true false false false = true := by decide
example : Article34DisclosureBar true false true false true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市预防未成年人犯罪条例»
