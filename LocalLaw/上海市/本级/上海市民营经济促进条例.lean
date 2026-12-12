import Std

/- 《上海市民营经济促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-10-20
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
-/

namespace LocalLaw.«上海市».«上海市民营经济促进条例»

/- 原文
第十四条　本市完善公共资源交易管理制度，加强公共资源交易平台建设，平等设立各类经济组织参与公共资源交易条件，优化交易服务流程，依法公开公共资源交易规则、流程、结果、监管和信用等信息，保障各类经济组织公平参与公共资源交易。
除法律、行政法规或者国家另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
-/

/- 第二款。列入公共资源交易目录的项目，除法律、行政法规或者国家另有规定外，须依法在公共资源交易平台采用竞争性方式交易。 -/
def requiresCompetitivePlatform (listed lawException regulationException nationalException : Bool) : Bool :=
  listed && !(lawException || regulationException || nationalException)

theorem listed_project_without_exception_requires_competitive_platform :
    requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false true false = false := rfl

end LocalLaw.«上海市».«上海市民营经济促进条例»
