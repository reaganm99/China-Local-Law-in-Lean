import Std

/- 《宣城市传统村落保护条例》
宣城市人民代表大会常务委员会 · 索引公布日 2020-12-04，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市传统村落保护条例»

/- 原文
第十七条　核心保护范围内应当遵守下列规定：
（一）不得进行新建、扩建活动，符合规划要求的基础设施和公共服务设施建设除外；
（二）重建、改建房屋，外装修、外装饰和修缮建筑物、构筑物，设置标识、户外广告等，应当符合传统村落保护发展规划要求，与传统村落整体风貌相协调，并依法办理审批手续;
（三）已经存在的严重影响传统村落整体风貌的建筑，应当进行整治改造。
-/

/- 传统村落核心保护范围内的新建、扩建。核心保护范围内禁止新建、扩建，符合规划要求的基础设施或公共服务设施建设除外。 -/
def art17ConstructionProhibited
    (coreArea newOrExpanded facility conformsToPlan : Bool) : Bool :=
  coreArea && newOrExpanded && !(facility && conformsToPlan)

theorem core_facilities_exception_depends_on_plan (conformsToPlan : Bool) :
    art17ConstructionProhibited true true true conformsToPlan = !conformsToPlan := by
  cases conformsToPlan <;> rfl

example : art17ConstructionProhibited true true true true = false := rfl
example : art17ConstructionProhibited true true false true = true := rfl

/- 原文
第二十条　传统建筑的维护和修缮，由所有权人负责；所有权人与使用权人另有约定的，从其约定；所有权人不明的，可以由传统建筑所在地村民委员会负责。
传统建筑的所有权人、使用权人或者村民委员会自筹资金修缮传统建筑的，县（市、区）人民政府可以给予财政补助。
-/

/- 传统建筑的维护与修缮责任。已知所有权人且无另有约定时，由所有权人负责；另有约定从其约定，所有权人不明时村委会可以负责。 -/
inductive Art20Responsibility where
  | owner
  | agreement
  | committeeMayAssume
  deriving DecidableEq

def art20Responsibility (ownerKnown separateAgreement : Bool) : Art20Responsibility :=
  if !ownerKnown then .committeeMayAssume
  else if separateAgreement then .agreement
  else .owner

theorem known_owner_responsibility_tracks_agreement (separateAgreement : Bool) :
    art20Responsibility true separateAgreement = .agreement ↔ separateAgreement = true := by
  cases separateAgreement <;> decide

example : art20Responsibility true false = .owner := rfl
example : art20Responsibility false false = .committeeMayAssume := rfl

end LocalLaw.«安徽省».«宣城市».«宣城市传统村落保护条例»
