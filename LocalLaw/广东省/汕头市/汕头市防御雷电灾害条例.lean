import Std

/- 《汕头市防御雷电灾害条例》
汕头市人民代表大会常务委员会 · 索引公布日 2021-02-01，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例»

/- 原文
第十条　市、区（县）气象主管机构应当在城乡显著位置、交通枢纽、公共活动场所、户外旅游景点、重点工程所在地、应急避难场所以及雷电灾害易发区域设立明显的雷电防护警示标识，并结合实际设立雷电灾害预警传播设施或者利用现有的传播设施，及时准确传播雷电灾害预报预警信息。
-/

/- 气象主管机构警示标识和预警传播。在所列地点设明显警示标识，结合实际设立或利用传播设施，及时准确传播预报预警。 -/
def lightningWarningComplies (visibleSign newFacility reusedFacility timely accurate : Bool) : Bool :=
  visibleSign && (reusedFacility || newFacility) && timely && accurate

theorem lightningWarningCompliesRule (newFacility : Bool) : lightningWarningComplies true newFacility true true true = true := by
  rfl

example : lightningWarningComplies true false true true true = true := by decide
example : lightningWarningComplies true false true true false = false := by decide

/- 原文
第十三条　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
新建、改建、扩建建设工程雷电防护装置的设计、施工，可以由取得相应建设、公路、水路、铁路、民航、水利、电力、核电、通信等专业工程设计、施工资质的单位承担。
-/

/- 雷电防护装置与主体工程同步。新建、改建、扩建项目的雷电防护装置应与主体工程同时设计、施工及投入使用。 -/
def lightningWorkSynchronized (designedTogether builtTogether commissionedTogether : Bool) : Bool :=
  designedTogether && builtTogether && commissionedTogether

theorem lightningWorkSynchronizedRule (builtTogether commissionedTogether : Bool) : lightningWorkSynchronized false builtTogether commissionedTogether = false := by
  rfl

example : lightningWorkSynchronized true true true = true := by decide
example : lightningWorkSynchronized true true false = false := by decide

/- 原文
第二十三条　市气象主管机构应当为在本市行政区域内从事雷电防护装置检测活动的机构建立信用档案；对出现失信行为的，依据国家有关规定向社会公布。
-/

/- 本市雷电防护装置检测机构信用档案。市气象主管机构应为在本市开展检测的机构建立档案，出现失信行为的按国家规定公开。 -/
def lightningCreditRecordComplies (localActivity lostCredit recordCreated disclosedUnderNationalRules : Bool) : Bool :=
  !localActivity || (recordCreated && (!lostCredit || disclosedUnderNationalRules))

theorem lightningCreditRecordCompliesRule  : lightningCreditRecordComplies true false false false = false := by
  decide

example : lightningCreditRecordComplies true true true true = true := by decide
example : lightningCreditRecordComplies true true true false = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例»
