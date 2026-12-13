import Std

/- 《山西省燃气管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
-/

namespace LocalLaw.«山西省».«本级».«山西省燃气管理条例»

/- 原文
第十二条　设区的市、县（市）人民政府可以根据燃气发展和燃气管网建设情况，划定禁止使用瓶装液化石油气的区域，制定瓶装液化石油气的替代措施，并向社会公布。
-/

/- 第十二条瓶装液化石油气禁用区划定。设区的市或县（市）人民政府行使划定权限时，以燃气发展和管网建设为依据，制定替代措施并向社会公布 -/
def art12DesignationCompliant (authorizedGovernment designated consideredGasDevelopment
    consideredNetwork alternativeMeasures published : Bool) : Bool :=
  !designated ||
    (authorizedGovernment && consideredGasDevelopment && consideredNetwork &&
      alternativeMeasures && published)

theorem art12_publicationRequired :
    art12DesignationCompliant true true true true true = id := by
  funext published
  cases published <;> decide

example : art12DesignationCompliant true true true true true true = true := by decide
example : art12DesignationCompliant true true true false true true = false := by decide
example : art12DesignationCompliant true false false false false false = true := by decide

/- 原文
第三十五条　燃气器具销售者应当为消费者提供安装、维修服务。从事燃气器具安装维修的人员，应当经培训合格后持证上岗。
燃气器具安装维修单位取得燃气燃烧器具安装维修资质后，方可从事安装维修业务。
-/

/- 第三十五条销售者服务义务及安装维修从业条件。分别检验销售者提供安装和维修服务、从业人员培训合格和持证、从业单位取得安装维修资质三项要求 -/
def art35SellerServices (installation repair : Bool) : Bool :=
  installation && repair

def art35ProviderConditions (qualifiedTraining holdsCertificate qualifiedUnit : Bool) : Bool :=
  qualifiedTraining && holdsCertificate && qualifiedUnit

theorem art35_trainingRequired (qualifiedTraining : Bool)
    (compliant : art35ProviderConditions qualifiedTraining true true = true) :
    qualifiedTraining = true := by
  simpa [art35ProviderConditions] using compliant

example : art35SellerServices true true = true := by decide
example : art35SellerServices true false = false := by decide
example : art35ProviderConditions true true true = true := by decide
example : art35ProviderConditions true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省燃气管理条例»
