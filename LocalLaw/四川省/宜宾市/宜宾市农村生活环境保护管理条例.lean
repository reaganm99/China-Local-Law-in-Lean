import Std

/- 《宜宾市农村生活环境保护管理条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市农村生活环境保护管理条例»

/- 原文
第十四条　农村环境卫生基础设施的管理和维护由其所有权人或者管理人负责。
-/

/- 农村环境卫生基础设施管护。管理维护由所有权人或者管理人负责，同一主体可兼具两种身份。 -/
def responsibleForUpkeep (owner manager : Bool) : Bool := owner || manager
theorem managerIsResponsible : responsibleForUpkeep false true = true := by decide
example : responsibleForUpkeep true false = true := by decide
example : responsibleForUpkeep false false = false := by decide

/- 原文
第三十二条　县级人民政府应当科学确定农村生活污水处理模式：
（一）毗邻污水处理厂或者城镇的农村地区，逐步将生活污水纳入污水管网集中处理；
（二）远离污水处理厂或者城镇且人口密集的农村地区，建设农村生活污水集中处理设施；
（三）居住分散、地形条件复杂、人口较少的农村地区，可以采用低能耗或者无动力技术分散处理。
-/

/- 农村生活污水处理模式。远离相应设施或城镇且人口密集的农村地区建设集中处理设施。 -/
def mustBuildCentralFacility (remote denselyPopulated : Bool) : Bool :=
  remote && denselyPopulated
theorem remoteDenseNeedsFacility : mustBuildCentralFacility true true = true := by decide
example : mustBuildCentralFacility false true = false := by decide
example : mustBuildCentralFacility true false = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市农村生活环境保护管理条例»
