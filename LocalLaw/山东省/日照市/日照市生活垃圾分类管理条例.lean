import Std

/- 《日照市生活垃圾分类管理条例》
日照市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
-/

namespace LocalLaw.«山东省».«日照市».«日照市生活垃圾分类管理条例»

/- 原文
第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化。
-/

/- 政府推动和全民参与。生活垃圾分类管理遵循政府推动、全民参与原则。 -/
def sortingGovernanceApplies (governmentPromoted publicParticipates : Bool) : Bool :=
  governmentPromoted && publicParticipates

theorem sortingGovernance (governmentPromoted publicParticipates : Bool) (h : sortingGovernanceApplies governmentPromoted publicParticipates = true) : publicParticipates = true := by
  cases governmentPromoted <;> cases publicParticipates <;> simp_all [sortingGovernanceApplies]

example : sortingGovernanceApplies true true = true := by decide
example : sortingGovernanceApplies true false = false := by decide

/- 原文
第八条　生活垃圾分为以下四类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废弃的充电电池、纽扣电池、荧光灯管、含汞温度计、药品、杀虫剂、消毒剂和油漆等；
（三）厨余垃圾，是指易腐的、含有机质的生活垃圾，包括家庭日常生活中产生的食材废料、废弃食物等家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、水产品等其他厨余垃圾；
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活垃圾。
市人民政府城市管理主管部门应当根据分类标准编制生活垃圾分类具体目录，报市人民政府批准后公布。
-/

/- 生活垃圾分类目录公布程序。市城管主管部门依分类标准编制具体目录并报市政府批准后公布。 -/
def directoryReadyForPublicationApplies (compiledToStandards cityGovernmentApproved : Bool) : Bool :=
  compiledToStandards && cityGovernmentApproved

theorem directoryReadyForPublication (compiledToStandards cityGovernmentApproved : Bool) (h : directoryReadyForPublicationApplies compiledToStandards cityGovernmentApproved = true) : cityGovernmentApproved = true := by
  cases compiledToStandards <;> cases cityGovernmentApproved <;> simp_all [directoryReadyForPublicationApplies]

example : directoryReadyForPublicationApplies true true = true := by decide
example : directoryReadyForPublicationApplies true false = false := by decide

/- 原文
第十八条　生活垃圾应当按照下列规定分类处理：
（一）可回收物由再生资源回收经营者进行回收利用；
（二）有害垃圾按照国家、省有关规定进行无害化处理；属于危险废物的，按照危险废物处置；
（三）厨余垃圾应当按照规定交由厨余垃圾处置单位集中处理，或者就近就地资源化利用；
（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
-/

/- 厨余垃圾处理路径。厨余垃圾按照规定交由处置单位集中处理，或就近就地资源化利用。 -/
def foodWasteTreatmentApplies (compliantCentralTreatment localResourceRecovery : Bool) : Bool :=
  compliantCentralTreatment || localResourceRecovery

theorem foodWasteTreatment (localResourceRecovery : Bool) : foodWasteTreatmentApplies true localResourceRecovery = true := by rfl

example : foodWasteTreatmentApplies true false = true := by decide
example : foodWasteTreatmentApplies false false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市生活垃圾分类管理条例»
