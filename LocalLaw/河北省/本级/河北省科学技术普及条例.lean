import Std

/- 《河北省科学技术普及条例》
河北省人民代表大会常务委员会 · 索引公布日 1995-11-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
-/

namespace LocalLaw.«河北省».«本级».«河北省科学技术普及条例»

/- 原文
第十八条　科研单位、大专院校应当支持和组织科学技术人员、教师参加科普活动。科研中试基地和重点实验室应当有选择地向社会开放，组织青少年参观学习。
-/

/- 第一句关于科研单位、大专院校组织科普活动的规定。科研单位和大专院校应当对科学技术人员、教师参加科普活动同时提供支持和作出组织安排。 -/
inductive OutreachInstitution where
  | researchUnit | college | other

def staffOutreachDutySatisfied
    (institution : OutreachInstitution) (supports organizes : Bool) : Bool :=
  match institution with
  | .researchUnit | .college => supports && organizes
  | .other => true

theorem collegeSupportAloneIsInsufficient :
    staffOutreachDutySatisfied .college true false = false := rfl

example : staffOutreachDutySatisfied .researchUnit true true = true := rfl
example : staffOutreachDutySatisfied .researchUnit false true = false := rfl

/- 原文
第二十二条　新闻工作者应当利用其传播手段，做好科普宣传工作，坚持科普宣传的科学性、准确性。
-/

/- 新闻工作者开展科普宣传时的工作要求。新闻工作者须利用其传播手段做好科普宣传，并坚持科学性和准确性。 -/
def journalistOutreachMeetsRequirements
    (usesMedia performsOutreach scientific accurate : Bool) : Bool :=
  usesMedia && performsOutreach && scientific && accurate

theorem accurateOutreachIsRequired :
    journalistOutreachMeetsRequirements true true true false = false := rfl

example : journalistOutreachMeetsRequirements true true true true = true := rfl
example : journalistOutreachMeetsRequirements false true true true = false := rfl

end LocalLaw.«河北省».«本级».«河北省科学技术普及条例»
