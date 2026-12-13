import Std

/- 《河北省建筑条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
-/

namespace LocalLaw.«河北省».«本级».«河北省建筑条例»

/- 原文
第四十七条　除法律、法规另有规定的外，委托人可以根据需要，自主选择建筑中介服务机构。任何单位和个人不得以任何方式为委托人指定建筑中介服务机构，不得违法限制或者排斥取得相应资质的建筑中介服务机构从事建筑中介服务活动。
-/

/- 首句的自主选择权。在无其他法律法规特别规定时，委托人可根据需要自主选机构 -/
def mayChooseIntermediary (needsService specialRule : Bool) : Bool :=
  needsService && !specialRule

theorem choiceWithoutSpecialRule : mayChooseIntermediary true false = true := rfl

example : mayChooseIntermediary false false = false := rfl
example : mayChooseIntermediary true true = false := rfl

/- 原文
第五十六条　违反本条例第十八条第二款规定，招标人在招标文件中规定中标人提交履约保证金，中标人拒不提交的，视为放弃中标项目，给招标人造成损失的，应当承担赔偿责任；中标人提交了履约保证金或其他形式履约担保，而招标人未按规定提交支付担保，给中标人造成损失的，应当承担赔偿责任。
-/

/- 招标人对中标人的赔偿。中标人已提交履约保证金或其他履约担保，招标人未按规定提交支付担保并给中标人造成损失的，应赔偿 -/
def tendererMustCompensate (deposit otherSecurity paymentSecuritySubmitted lossCaused : Bool) : Bool :=
  (deposit || otherSecurity) && !paymentSecuritySubmitted && lossCaused

theorem eitherPerformanceSecuritySuffices (deposit otherSecurity : Bool) :
    tendererMustCompensate deposit otherSecurity false true = (deposit || otherSecurity) := by
  cases deposit <;> cases otherSecurity <;> rfl

example : tendererMustCompensate false true false true = true := rfl
example : tendererMustCompensate true false true true = false := rfl
example : tendererMustCompensate true false false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省建筑条例»
