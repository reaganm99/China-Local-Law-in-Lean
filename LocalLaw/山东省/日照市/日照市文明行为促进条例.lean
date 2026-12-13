import Std

/- 《日照市文明行为促进条例》
日照市人民代表大会常务委员会 · 索引公布日 2018-12-03，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
-/

namespace LocalLaw.«山东省».«日照市».«日照市文明行为促进条例»

/- 原文
第八条　任何单位和个人都有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关部门单位及其工作人员履行职责情况进行监督。
-/

/- 参与和监督权。单位和个人可以对促进工作建言，对不文明行为批评、劝阻、投诉、举报，对履职情况监督。 -/
inductive A8Subject where
  | organization | individual

inductive A8Matter where
  | promotion | uncivilBehavior | performance

inductive A8Action where
  | opinion | suggestion | criticism | dissuasion | complaint | report | supervision

def a8Authorized (_ : A8Subject) (matter : A8Matter) (action : A8Action) : Bool :=
  match matter, action with
  | .promotion, .opinion | .promotion, .suggestion => true
  | .uncivilBehavior, .criticism | .uncivilBehavior, .dissuasion
  | .uncivilBehavior, .complaint | .uncivilBehavior, .report => true
  | .performance, .supervision => true
  | _, _ => false

theorem a8_individual_may_report : a8Authorized .individual .uncivilBehavior .report = true := by decide

example : a8Authorized .organization .performance .supervision = true := by decide
example : a8Authorized .individual .promotion .dissuasion = false := by decide

/- 原文
第二十八条　本条例规定的不文明行为，法律、法规已规定法律责任的，从其规定;法律、法规未规定法律责任的，依照本条例的规定执行。
-/

/- 法律责任适用顺序。对本条例规定的不文明行为，先适用已规定责任的法律、法规，否则依照本条例。 -/
inductive A28Basis where
  | lawsAndRegulations | thisOrdinance
  deriving DecidableEq

def a28Basis (lawProvides regulationProvides : Bool) : A28Basis :=
  if lawProvides || regulationProvides then .lawsAndRegulations else .thisOrdinance

theorem a28_statute_takes_precedence (regulationProvides : Bool) :
    a28Basis true regulationProvides = .lawsAndRegulations := by rfl

example : a28Basis false true = .lawsAndRegulations := by decide
example : a28Basis false false = .thisOrdinance := by decide

end LocalLaw.«山东省».«日照市».«日照市文明行为促进条例»
