import Std

/- 《芜湖市生活垃圾分类管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的废弃物。
生活垃圾分为以下四类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等。
（二）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等。
（三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等。
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
生活垃圾的具体分类，按照市城市管理部门公布的生活垃圾分类指南确定。
-/

/- 生活垃圾定义。日常生活或为日常生活提供服务产生的固体废物，以及依法视同的废弃物，均属于定义范围。 -/
def article3 (householdSolid serviceSolid legallyDeemed : Bool) : Bool :=
  householdSolid || serviceSolid || legallyDeemed
theorem statutoryDesignationSuffices (a b : Bool) : article3 a b true = true := by simp [article3]
example : article3 false true false = true := by decide
example : article3 false false false = false := by decide

/- 原文
第十一条　实行生活垃圾分类投放管理责任人制度，管理责任人按照下列规定确定：
（一）住宅小区，实行物业管理的，物业服务人为管理责任人；实行自我管理的，业主委员会为管理责任人；未实行物业管理且未成立业主委员会的，居民委员会或者村民委员会为管理责任人。
（二）机关、团体、部队、学校、医院以及其他企事业单位的管理区域，本单位为管理责任人。
（三）商场、集贸市场、超市、住宿、餐饮、展览展销等经营场所，经营管理单位为管理责任人。
（四）车站、码头、机场、景区景点、文化体育场馆、公园、广场、娱乐场所等公共场所，经营管理单位为管理责任人。
（五）城市道路及其行人过街桥、人行地下过街通道等附属设施，管理单位为管理责任人。
（六）建设工程的施工现场，施工单位为管理责任人；尚未开工的建设工程用地，建设单位为管理责任人。
（七）公共水域、江河湖泊及其管理范围，管理单位为管理责任人。
（八）高速公路、公路、高速铁路、铁路、轨道交通设施，管理单位为管理责任人。
（九）村庄，村民委员会为管理责任人。
不能确定生活垃圾分类投放管理责任人的，由所在地镇人民政府、街道办事处作为管理责任人或者由其指定管理责任人。
-/

/- 住宅小区责任人。住宅小区按物业管理、业主委员会、居委会或村委会三个分支确定具体主体。 -/
def article11 (propertyManaged ownersCommittee : Bool) (candidate : Nat) : Bool :=
  candidate == (if propertyManaged then 0 else if ownersCommittee then 1 else 2)
theorem propertyServiceIsResponsible (committee : Bool) : article11 true committee 0 = true := by simp [article11]
example : article11 false true 1 = true := by decide
example : article11 false false 1 = false := by decide

/- 原文
第二十三条　本条例自2024年6月1日起施行。
-/

/- 施行日。按档案原文第二十三条载明的2024年6月1日建模，日期采用八位数字。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article23 (day : Nat) : Bool :=
  20240601 ≤ day
theorem commencementDateIncluded  : article23 20240601 = true := by decide
example : article23 20240602 = true := by decide
example : article23 20240531 = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市生活垃圾分类管理条例»
