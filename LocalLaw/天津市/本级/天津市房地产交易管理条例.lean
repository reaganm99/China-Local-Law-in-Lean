import Std

/- 《天津市房地产交易管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2014-05-23
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
-/

namespace LocalLaw.«天津市».«本级».«天津市房地产交易管理条例»

/- 原文
第十条　房地产在个人独资企业与其投资人之间的转移，按照房地产权属变更登记办理。
-/

/- 个人独资企业与投资人间转移登记。个人独资企业和本企业投资人间转移房地产按权属变更登记办理 -/
def soleProprietorPropertyChangeRegistration (realEstateTransfer soleProprietorship itsOwnInvestor : Bool) : Bool :=
  realEstateTransfer && soleProprietorship && itsOwnInvestor

theorem soleProprietorPropertyChangeRegistrationBoundary :
    soleProprietorPropertyChangeRegistration true true true = true ∧ soleProprietorPropertyChangeRegistration true true false = false := by decide

example : soleProprietorPropertyChangeRegistration true true true = true := by decide
example : soleProprietorPropertyChangeRegistration true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市房地产交易管理条例»
