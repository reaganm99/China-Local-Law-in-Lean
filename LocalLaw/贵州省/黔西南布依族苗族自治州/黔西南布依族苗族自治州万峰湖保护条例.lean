import Std

/- 《黔西南布依族苗族自治州万峰湖保护条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州万峰湖保护条例»

/- 原文
第三条　万峰湖保护区域按照保护与发展需要划分为保护区和控制区。保护区是指万峰湖最高蓄水位以下的区域。控制区是指保护区以外至分水岭之间根据自然环境、污染物排放、环境风险等因素划定的区域。具体范围由黔西南州人民政府划定并设立标识，向社会公布。
-/

/- 万峰湖保护区域具体范围。州人民政府划定具体范围，设立标识并向社会公布。 -/
def boundaryAdministration (delimited marked published : Bool) : Bool :=
  delimited && marked && published

theorem boundaryAdministrationRequiresPublication (delimited marked published : Bool)
    (h : boundaryAdministration delimited marked published = true) : published = true := by
  cases delimited <;> cases marked <;> cases published <;> simp_all [boundaryAdministration]

example : boundaryAdministration true true true = true := rfl
example : boundaryAdministration true true false = false := rfl

/- 原文
第七条　黔西南州人民政府和万峰湖保护区域县级人民政府根据依法批准的珠江流域水生态环境保护规划和万峰湖保护实际需要，可以组织编制万峰湖生态环境保护与发展规划。
万峰湖生态环境保护与发展规划应当与国土空间规划、风景名胜区规划、水资源综合规划、岸线保护与利用规划等相互衔接。
-/

/- 万峰湖生态环境保护与发展规划。规划须与条文明列的国土空间、风景名胜区、水资源综合及岸线保护与利用规划相互衔接。 -/
def alignsWithListedPlans (spatial scenic water shoreline : Bool) : Bool :=
  spatial && scenic && water && shoreline

theorem listedPlansRequireShorelineAlignment (spatial scenic water shoreline : Bool)
    (h : alignsWithListedPlans spatial scenic water shoreline = true) : shoreline = true := by
  cases spatial <;> cases scenic <;> cases water <;> cases shoreline <;>
    simp_all [alignsWithListedPlans]

example : alignsWithListedPlans true true true true = true := rfl
example : alignsWithListedPlans true true false true = false := rfl

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州万峰湖保护条例»
