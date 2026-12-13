import Std

/- 《上海市出租汽车管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
-/

namespace LocalLaw.«上海市».«本级».«上海市出租汽车管理条例»

/- 原文
第二十八条　客运服务驾驶员对不遵守本条例第二十五条、第二十七条规定的乘客可拒绝提供运送服务。
-/

/- 全文。客运驾驶员可拒载违反第25或27条规定的乘客。 -/
def taxiServiceRefusal28 (passengerServiceDriver violatesArticle25 violatesArticle27 : Bool) : Bool := passengerServiceDriver && (violatesArticle25 || violatesArticle27)
theorem taxiServiceRefusal28Positive : taxiServiceRefusal28 true false true = true := rfl
example : taxiServiceRefusal28 true false true = true := rfl
example : taxiServiceRefusal28 true false false = false := rfl

end LocalLaw.«上海市».«本级».«上海市出租汽车管理条例»
