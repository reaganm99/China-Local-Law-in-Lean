import Std

/- 《大连市历史文化名城保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市历史文化名城保护条例»

/- 原文
第十二条　建成五十年以上，未被确定为不可移动文物，符合下列条件之一的建筑物、构筑物，可以申报历史建筑：
（一）反映大连历史文化和民俗传统，具有特定时代特征和地域特色；
（二）与重要政治、经济、文化、军事等历史事件或者著名历史人物相关；
（三）建筑样式、结构、材料、施工工艺或者工程技术反映地域建筑、历史文化、艺术特色或者具有科学研究价值；
（四）代表性、标志性、纪念性建筑物、构筑物或者著名建筑师的代表作品；
（五）重要的名人故居；
（六）其他具有历史文化意义的建筑物、构筑物。
建成未满五十年，但能突出反映历史风貌、地方特色、时代特征或者具有特殊纪念意义的建筑物、构筑物，也可以申报历史建筑。
-/

/- 历史建筑申报的一般与特别条件。满五十年的建筑物、构筑物须非已确定的不可移动文物且符合一般条件之一，未满五十年的适用特别条件 -/
def historicApplication (yearsSinceBuilt : Nat)
    (listedImmovableRelic ordinaryCriterion exceptionalCriterion : Bool) : Bool :=
  if yearsSinceBuilt < 50 then exceptionalCriterion
  else !listedImmovableRelic && ordinaryCriterion

theorem historicApplicationAtFifty (listedImmovableRelic ordinaryCriterion exceptionalCriterion : Bool) :
    historicApplication 50 listedImmovableRelic ordinaryCriterion exceptionalCriterion =
      (!listedImmovableRelic && ordinaryCriterion) := by
  rfl

example : historicApplication 49 false false true = true := by decide
example : historicApplication 50 false false true = false := by decide
example : historicApplication 50 false true false = true := by decide
example : historicApplication 50 true true false = false := by decide

/- 原文
第四十五条　因保护历史文化名城需要，相关主管部门可以依法变更或者撤回已生效的行政许可，造成被许可人合法权益损失的，应当依法给予补偿。
-/

/- 变更或撤回行政许可后的补偿。因保护需要依法变更或撤回生效行政许可，造成被许可人合法权益损失的，应依法补偿 -/
def heritagePermitCompensation (protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss : Bool) : Bool :=
  protectionNeed && effectivePermit && lawfullyChangedOrWithdrawn && legitimateRightsLoss

theorem heritagePermitCompensation_requirements (protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss : Bool)
    (h : legitimateRightsLoss = false) : heritagePermitCompensation protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss = false := by
  simp [heritagePermitCompensation, h]

example : heritagePermitCompensation true true true true = true := by decide
example : heritagePermitCompensation true true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市历史文化名城保护条例»
