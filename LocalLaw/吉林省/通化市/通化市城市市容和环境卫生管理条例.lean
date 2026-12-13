import Std

/- 《通化市城市市容和环境卫生管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
-/

namespace LocalLaw.«吉林省».«通化市».«通化市城市市容和环境卫生管理条例»

/- 原文
第十一条　责任区和责任人按照下列规定确定：
（一）城市道路、广场、桥梁、地下通道及其附属设施根据职责分工，确定管理养护单位或者清洁作业单位为责任人；
（二）居民居住区实行物业管理的，物业服务人为责任人；未实行物业管理的，由街道办事处或者社区居民委员会组织专人负责；
（三）集贸市场、停车场和餐饮服务、批发零售、展览展销、宾馆等场所，经营管理者为责任人；没有经营管理者的，产权所有人为责任人；
（四）机场、公路、铁路、车站、码头和旅游景点等公共场所，经营管理者为责任人；没有经营管理者的，产权所有人为责任人；
（五）水域、河道及其沿岸，管理者为责任人；
（六）各类建筑工地，施工单位为责任人；待建地，建设单位为责任人；停建、缓建的工地没有施工单位的，建设单位为责任人；
（七）土地收储的，土地收储单位为责任人；
（八）绿地、公园、公益性的文化体育场所，经营管理者为责任人；
（九）机关、团体、部队、学校和企业事业等单位的管理区域，该单位为责任人；
（十）宗教活动场所，管理者为责任人；
（十一）公共厕所、垃圾转运站及其他环境卫生设施，管理单位或者清洁作业单位为责任人。
前款规定以外建筑物、构筑物或者设施、场所，其所有人、管理人和使用人之间约定管理责任的，按照约定确定责任人；没有约定管理责任的，使用人为责任人。
-/

/- 责任区管理约定与使用人补位。本条第一款列举之外的场所按约定确定管理责任，无约定时使用人承担责任。 -/
def article11UserFallback (outsideListedCases hasManagementAgreement : Bool) : Bool :=
  outsideListedCases && !hasManagementAgreement

theorem article11_user_fallback : article11UserFallback true false = true := by decide

example : article11UserFallback true false = true := by decide
example : article11UserFallback true true = false := by decide

/- 原文
第三十九条　工业垃圾、医疗卫生垃圾及其他易燃、易爆、剧毒、放射性等有毒、有害废弃物，应当按照国家有关规定处置，不得混入生活垃圾收集站和垃圾消纳场所。
违反前款规定的，依据国家有关法律法规的规定处理。
-/

/- 生活垃圾场所混入禁止。本条列明废弃物不得混入生活垃圾收集站或消纳场所。 -/
def article39MixingBan (listedWaste atCollectionStation atDisposalSite : Bool) : Bool :=
  listedWaste && (atCollectionStation || atDisposalSite)

theorem article39_disposal_site_protected : article39MixingBan true false true = true := by decide

example : article39MixingBan true true false = true := by decide
example : article39MixingBan false true true = false := by decide

/- 原文
第四十六条　凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，由城市市容和环境卫生主管部门会同自然资源部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城市市容和环境卫生主管部门或者自然资源部门组织强制拆除。
-/

/- 强制拆除的程序条件。不合标准并受限期处理责令后，逾期未依责令办理且经县级以上政府批准，才进入所取强制拆除程序。 -/
def article46RemovalConditions (nonconforming correctionOrder overdueNoncompliance approved : Bool) : Bool :=
  nonconforming && correctionOrder && overdueNoncompliance && approved

theorem article46_approval_required : article46RemovalConditions true true true false = false := by decide

example : article46RemovalConditions true true true true = true := by decide
example : article46RemovalConditions true false true true = false := by decide

/- 原文
第四十九条　本条例自2024年11月1日起施行。
-/

/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article49HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20241101)

theorem article49_prior_day : article49HasStarted 2024 10 31 = false := by decide

example : article49HasStarted 2024 11 1 = true := by decide
example : article49HasStarted 2024 10 31 = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市城市市容和环境卫生管理条例»
