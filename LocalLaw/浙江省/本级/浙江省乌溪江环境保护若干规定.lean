import Std

/- 《浙江省乌溪江环境保护若干规定》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省乌溪江环境保护若干规定»

/- 原文
第二条　本规定所称乌溪江是指浙江省境内衢江汇合口以上的乌溪江干流、支流。
-/

/- 乌溪江的定义。必须在浙江省境内且位于衢江汇合口以上，涵盖干流和支流。 -/
def isWuxijiang (inZhejiang upstreamOfQujiangConfluence mainOrTributary : Bool) : Bool :=
  inZhejiang && upstreamOfQujiangConfluence && mainOrTributary

theorem outsideZhejiangExcluded (upstream mainOrTributary : Bool) :
    isWuxijiang false upstream mainOrTributary = false := by
  rfl

example : isWuxijiang true true true = true := by decide
example : isWuxijiang true false true = false := by decide

/- 原文
第九条　省和乌溪江流域的市、县、区农业、林业、渔业、环保等行政主管部门应当推广、发展无公害产品、绿色产品、有机产品。采取有效措施，防治和减少种植业、养殖业和农产品加工业所产生的污染。
-/

/- 主管部门防治农业污染。模型涵盖省级主管部门以及乌溪江流域市、县、区主管部门，并检验产品推广发展和污染防治减排两项职责。 -/
inductive AuthorityLevel where
  | province | city | county | district | other

def coveredDepartment (level : AuthorityLevel) (inBasin : Bool) : Bool :=
  match level with
  | .province => true
  | .city | .county | .district => inBasin
  | .other => false

def fulfillsArticleNine (level : AuthorityLevel) (inBasin promotesProducts takesPollutionMeasures : Bool) :
    Bool :=
  !(coveredDepartment level inBasin) || (promotesProducts && takesPollutionMeasures)

theorem basinCityRequiresPollutionMeasures :
    fulfillsArticleNine .city true true false = false := by decide

example : fulfillsArticleNine .district true true true = true := by decide
example : fulfillsArticleNine .province false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省乌溪江环境保护若干规定»
