import Std

/- 《固原市移风易俗促进条例》
固原市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市移风易俗促进条例»

/- 原文
第三条　移风易俗促进工作应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持法治、德治、自治相结合，坚持倡导与规范、教育与治理、激励与处罚相结合。
-/

/- 治理方式原则。法治、德治、自治相结合。 -/
def customsGovernancePrincipleRule (law virtue autonomy : Bool) : Bool :=
  law && virtue && autonomy

theorem CustomsGovernancePrinciple : customsGovernancePrincipleRule true true false = false := by decide

example : customsGovernancePrincipleRule true true true = true := by decide
example : customsGovernancePrincipleRule false true true = false := by decide

/- 原文
第十二条　禁止实施下列丧葬行为：
（一）占用公共道路、场所、设施搭设灵堂等妨碍公共秩序和安全；
（二）正常休息时间播放哀乐、鸣放鞭炮等干扰居民正常生活；
（三）散埋乱葬、骨灰盒装棺材埋葬；
（四）修建豪华墓、活人墓、骨灰房、家族墓、宗族墓等；
（五）在陵园、公墓和森林草原防火区域内的墓地祭扫活动中焚香烧纸引火、燃放烟花爆竹；
（六）法律、法规禁止的其他行为。
-/

/- 占用公共空间的丧葬活动。占用公共道路等搭设灵堂并妨碍公共秩序或安全的行为被禁止。 -/
def funeralPublicSpaceBanRule (occupiesPublicSpace setsUpMemorial disruptsOrderOrSafety : Bool) : Bool :=
  occupiesPublicSpace && setsUpMemorial && disruptsOrderOrSafety

theorem FuneralPublicSpaceBan : funeralPublicSpaceBanRule true true true = true := by decide

example : funeralPublicSpaceBanRule true true true = true := by decide
example : funeralPublicSpaceBanRule true true false = false := by decide

/- 原文
第十九条　对违反本条例规定的行为，任何单位和个人有劝阻并向有关部门投诉、举报的权利。
以暴力抗拒监督检查、打击报复监督人和举报人的，依据相关法律、法规处理。
-/

/- 投诉举报权。单位和个人均可就违反条例行为向有关部门投诉举报。 -/
def customsReportingRightRule (violation organization individual : Bool) : Bool :=
  violation && (organization || individual)

theorem CustomsReportingRight : customsReportingRightRule true true false && customsReportingRightRule true false true = true := by decide

example : customsReportingRightRule true false true = true := by decide
example : customsReportingRightRule false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市移风易俗促进条例»
