import Std

/-
《北京市禁止赌博条例》 · 1990年9月8日通过，1997年4月16日第一次修正，2010年12月23日第二次修正，2016年11月25日第三次修正
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
-/

namespace LocalLaw.«北京市».«禁止赌博»

/- 原文
第八条　经营旅馆业、客运交通业、公共文化娱乐场所的单位和个人，必须建立禁止赌博的管理制度并严格执行。对其经营的场所及客运交通工具内发生的赌博活动，应当立即制止并报告公安机关。
-/

-- 限于旅馆业、客运交通业及公共文化娱乐场所的经营单位和个人。
@[reducible]
def operatorDutiesMet
    (rulesEstablished rulesEnforced incident immediatelyStopped reportedToPolice : Bool) : Prop :=
  rulesEstablished = true ∧ rulesEnforced = true ∧
    (incident = false ∨ (immediatelyStopped = true ∧ reportedToPolice = true))

theorem incidentRequiresInterventionAndReport (established enforced stopped reported : Bool) :
    operatorDutiesMet established enforced true stopped reported ↔
      established = true ∧ enforced = true ∧ stopped = true ∧ reported = true := by
  simp [operatorDutiesMet]

example : operatorDutiesMet true true true true true := by decide
example : ¬ operatorDutiesMet true true true true false := by decide
example : operatorDutiesMet true true false false false := by decide
example : ¬ operatorDutiesMet true false false false false := by decide

end LocalLaw.«北京市».«禁止赌博»


/- 《北京市禁止赌博条例》
北京市人民代表大会常务委员会 · 索引公布日 2016-11-25，施行日 2016-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
-/

namespace LocalLaw.«北京市».«本级».«北京市禁止赌博条例».Extra15

/- 原文
第十五条　赌资、赌具和赌博所得的财物一律没收。赌债一律废除。
-/

/- 赌资赌具所得没收及赌债废除。赌资赌具赌博所得一律没收，赌债一律废除 -/
def gamblingPropertyRemedies (gamblingStake gamblingEquipment gamblingProceeds confiscation gamblingDebt abolishesDebt : Bool) : Bool :=
  ((gamblingStake || gamblingEquipment || gamblingProceeds) && confiscation) || (gamblingDebt && abolishesDebt)

theorem gamblingPropertyRemediesBoundary :
    gamblingPropertyRemedies true true true true true true = true ∧ gamblingPropertyRemedies true true true false true false = false := by decide

example : gamblingPropertyRemedies true true true true true true = true := by decide
example : gamblingPropertyRemedies true true true false true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市禁止赌博条例».Extra15
