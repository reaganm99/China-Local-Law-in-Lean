import Std

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
青岛市人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国妇女权益保障法》办法»

/- 原文
第三十条　农村中下一代直系亲属全部是女性的家庭及其成员享有与本农村集体经济组织其他成员平等的权益。
-/

/- 全文。下一代直系亲属全女性的农村家庭及其成员与集体同等权益。 -/
def ruralFamilyEquality30 (ruralFamilyOrMember nextDirectGenerationAllFemale sameCollectiveMembership : Bool) : Bool := ruralFamilyOrMember && nextDirectGenerationAllFemale && sameCollectiveMembership
theorem ruralFamilyEquality30Positive : ruralFamilyEquality30 true true true = true := rfl
example : ruralFamilyEquality30 true true true = true := rfl
example : ruralFamilyEquality30 true false true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国妇女权益保障法》办法»
