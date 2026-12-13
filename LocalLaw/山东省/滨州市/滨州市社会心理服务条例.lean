import Std

/- 《滨州市社会心理服务条例》
滨州市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市社会心理服务条例»

/- 原文
第二十条　市、县（市、区）相关部门、单位应当加强对老年人、儿童、残疾人等社会弱势群体和羁押服刑人员、社区矫正对象、刑满释放人员、强制隔离戒毒人员等特殊群体的社会心理服务工作，密切关注弱势群体和特殊群体的心理状态，做好服务管理工作。
-/

/- 重点群体的社会心理服务管理。有关部门和单位对条文明示的群体承担加强服务、关注心理状态和做好服务管理的职责。 -/
inductive ServicePopulation where
  | olderAdults | children | disabledPeople | incarcerated | communityCorrections
  | releasedPrisoners | compulsoryIsolation | other
def expresslyCovered : ServicePopulation → Bool
  | .other => false
  | _ => true
def serviceDutiesMet (group : ServicePopulation) (strengthened attentive managed : Bool) : Bool :=
  !expresslyCovered group || (strengthened && attentive && managed)
theorem childrenAndCommunityCorrectionsCovered :
    expresslyCovered .children = true ∧ expresslyCovered .communityCorrections = true := ⟨rfl, rfl⟩
example : serviceDutiesMet .olderAdults true true true = true := rfl
example : serviceDutiesMet .olderAdults true false true = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市社会心理服务条例»
