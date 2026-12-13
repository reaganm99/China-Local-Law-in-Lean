import Std

/- 《宁波市供水和节约用水条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-04-11，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市供水和节约用水条例»

/- 原文
第十四条　新建、扩建、改建建设项目，应当制定节水措施方案，配套建设节水设施。节水设施应当与主体工程同时设计、同时施工、同时投产。
用水单位应当建立节水设施运行维护管理制度，做好日常维护和管理，保障节水设施正常运行。
供水管理
-/

/- 建设项目的节水设施配套。新建、扩建和改建项目均应制定节水措施方案、建设配套设施，并与主体工程同步完成设计、施工和投产。 -/
inductive ProjectChange where
  | newBuild | expansion | alteration | other

def projectWaterSavingComplies (change : ProjectChange)
    (plan facilities designTogether buildTogether commissionTogether : Bool) : Bool :=
  match change with
  | .newBuild | .expansion | .alteration =>
    plan && facilities && designTogether && buildTogether && commissionTogether
  | .other => true

theorem expansionRequiresSynchronousCommissioning (commissionTogether : Bool) :
    projectWaterSavingComplies .expansion true true true true commissionTogether =
      commissionTogether := by
  rfl

example : projectWaterSavingComplies .alteration true true true true true = true := by decide
example : projectWaterSavingComplies .newBuild true true true false true = false := by decide

/- 原文
第二十二条　禁止盗用、转供公共供水或者擅自改变用水性质。
-/

/- 公共供水使用行为。盗用、转供或擅自改变用水性质任一行为属于本条禁止范围。 -/
def prohibitedPublicWaterUse (stolen transferred unauthorizedUseChange : Bool) : Bool :=
  stolen || transferred || unauthorizedUseChange

theorem unauthorizedUseChangeAloneIsProhibited :
    prohibitedPublicWaterUse false false true = true := by
  decide

example : prohibitedPublicWaterUse false true false = true := by decide
example : prohibitedPublicWaterUse false false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市供水和节约用水条例»


/- 《宁波市供水和节约用水条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-04-11，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市供水和节约用水条例».Extra49

/- 原文
第四十九条　自建设施对外供水，适用本条例有关公共供水的规定。
-/

/- 自建供水适用。自建设施对外供水，适用公共供水规定。 -/
def publicWaterRulesExtend (selfBuiltFacility suppliesOutsideUsers : Bool) : Bool :=
  selfBuiltFacility && suppliesOutsideUsers
theorem selfBuiltWaterRulesIff (selfBuiltFacility suppliesOutsideUsers : Bool) :
    publicWaterRulesExtend selfBuiltFacility suppliesOutsideUsers = true ↔
    selfBuiltFacility = true ∧ suppliesOutsideUsers = true := by
  simp [publicWaterRulesExtend, Bool.and_eq_true]
example : publicWaterRulesExtend true true = true := by decide
example : publicWaterRulesExtend true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市供水和节约用水条例».Extra49
