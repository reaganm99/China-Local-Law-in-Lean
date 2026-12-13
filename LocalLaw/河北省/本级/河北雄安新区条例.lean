import Std

/- 《河北雄安新区条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
-/

namespace LocalLaw.«河北省».«本级».«河北雄安新区条例»

/- 原文
第三十四条　雄安新区应当完善国有企业资产管理体制，建立以管资本为主的国有资产监管机制，健全法人治理结构和市场化经营机制。
除涉及国民经济命脉或者承担重大专项任务外，积极稳妥发展混合所有制经济。
-/

/- 第二款混合所有制经济。条款所列两项例外任一成立时不落入本款积极稳妥发展的一般范围 -/
def fallsUnderMixedOwnershipPromotion (economicLifeline majorSpecialTask : Bool) : Bool :=
  !economicLifeline && !majorSpecialTask

theorem economicLifelineExcluded (majorSpecialTask : Bool) :
    fallsUnderMixedOwnershipPromotion true majorSpecialTask = false := by
  rfl

example : fallsUnderMixedOwnershipPromotion false false = true := by decide
example : fallsUnderMixedOwnershipPromotion false true = false := by decide

/- 原文
第四十条　雄安新区应当实行外商投资准入前国民待遇加负面清单管理制度，对负面清单以外的事项实行内外资统一管理。
-/

/- 负面清单以外事项。负面清单以外的投资事项适用内外资统一管理 -/
inductive InvestmentListStatus where
  | listed
  | outside
  | unknown

def appliesOutsideListRule : InvestmentListStatus → Bool
  | .outside => true
  | _ => false

theorem outsideListReceivesUnifiedManagement (status : InvestmentListStatus)
    (outsideList : status = .outside) : appliesOutsideListRule status = true := by
  cases outsideList
  rfl

example : appliesOutsideListRule .outside = true := by decide
example : appliesOutsideListRule .listed = false := by decide

end LocalLaw.«河北省».«本级».«河北雄安新区条例»
