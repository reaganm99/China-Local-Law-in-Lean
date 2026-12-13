import Std

/- 《上海市公共汽车和电车客运管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
-/

namespace LocalLaw.«上海市».«本级».«上海市公共汽车和电车客运管理条例»

/- 原文
第一条　为了加强本市公共汽车和电车客运管理，维护营运秩序，提高服务质量，保障乘客和经营者的合法权益，促进公共汽车和电车客运的发展，根据本市实际情况，制定本条例。
-/

/- 立法目的中的营运和服务。条例将维护营运秩序和提高服务质量同时列为立法目标 -/
def busServiceObjectives (protectsOperatingOrder improvesService : Bool) : Bool := protectsOperatingOrder && improvesService

theorem busServiceObjectivesRule (protectsOperatingOrder : Bool) : busServiceObjectives protectsOperatingOrder false = false := by simp [busServiceObjectives]

example : busServiceObjectives true true = true := by decide
example : busServiceObjectives true false = false := by decide

/- 原文
第十六条　市和区交通行政管理部门应当加强城市公共汽车和电车客运基础设施的建设；加强公共汽车和电车客运市场管理，查处无证经营行为；除特殊情况外，对已经确定经营者的线路不再开辟复线。
-/

/- 复线开辟的一般限制。已经确定经营者的线路原则上不再开辟复线，特殊情况除外 -/
def parallelLineBar (operatorSelected exceptional : Bool) : Bool := operatorSelected && !exceptional

theorem parallelLineBarRule : parallelLineBar true false = true := by simp [parallelLineBar]

example : parallelLineBar true false = true := by decide
example : parallelLineBar true true = false := by decide

/- 原文
第二十五条　需要暂停或者终止线路营运、站点使用的，经营者应当向市或者区交通行政管理部门提出书面申请，经审核批准后实施。
需要变更站点或者营运线路的，经营者应当向市运输管理处或者区运输管理机构提出书面申请，经市运输管理处或者区运输管理机构会同公安、建设等行政管理部门审核批准后实施。
线网规划调整的，市运输管理处或者区运输管理机构可以要求经营者实施营运调整，经营者应当予以执行。
道路、地下管线等城市基础设施施工或者道路状况影响营运安全的，市运输管理处或者区运输管理机构根据公安、建设等行政管理部门提出的意见，可以要求经营者实施营运调整，经营者应当予以执行。
-/

/- 暂停或终止营运或站点使用的程序。经营者须向市或区交通行政管理部门提出书面申请并经审核批准后实施 -/
def suspensionProcedure (writtenApplicationToTransportAuthority approved : Bool) : Bool := writtenApplicationToTransportAuthority && approved

theorem suspensionProcedureRule (writtenApplicationToTransportAuthority : Bool) : suspensionProcedure writtenApplicationToTransportAuthority false = false := by simp [suspensionProcedure]

example : suspensionProcedure true true = true := by decide
example : suspensionProcedure true false = false := by decide

/- 原文
第二十六条　除不可抗力或者其他紧急情况外，经市运输管理处或者区运输管理机构批准实施营运调整的，经营者应当于实施之日的五日前，在线路各站点公开告示。
除不可抗力或者其他紧急情况外，市运输管理处或者区运输管理机构根据本条例第二十五条第三款、第四款规定实施营运调整的，应当于实施之日的十日前，在线路各站点公开告示营运调整和临时站点设置情况。
两条或者两条以上相关联的线路同时发生营运调整的，市运输管理处或者区运输管理机构还应当通过新闻媒体公开告示。
-/

/- 主管机构实施调整的站点告示时限。通常情况下，机构依第二十五条第三款或第四款实施调整，须至少提前十日在线路各站点告示 -/
def authorityNoticeTiming (forceMajeure otherEmergency : Bool) (daysBefore : Nat) : Bool := forceMajeure || otherEmergency || decide (10 ≤ daysBefore)

theorem authorityNoticeTimingRule : authorityNoticeTiming false false 9 = false := by simp [authorityNoticeTiming]

example : authorityNoticeTiming false false 10 = true := by decide
example : authorityNoticeTiming false false 9 = false := by decide

/- 原文
第三十三条　乘客不得携带易燃、易爆、有毒、有放射性、有腐蚀性以及有可能危及人身和财产安全的其他危险物品，并应当遵守《乘坐规则》，文明乘车。经营者及其从业人员发现乘客违反规定的，应当对其进行劝阻和制止，经劝阻拒不改正的，可以拒绝为其提供营运服务；对坚持携带危险物品乘车的，应当立即报告公安机关。
危险物品的目录和样式由市公安部门和交通行政管理部门公告，经营者按照规定方式予以张贴。
乘客乘车应当按照规定支付车费。乘客未按规定支付车费的，经营者及其从业人员可以要求其补交车费，并可以对其按照营运收费标准的五倍加收车费。
-/

/- 欠付车费的补交要求。乘客未按规定支付车费时，经营者及其从业人员可以要求补交 -/
def fareSupplementAllowed (farePaid fareDue : Nat) : Bool := decide (farePaid < fareDue)

theorem fareSupplementAllowedRule : fareSupplementAllowed 2 2 = false := by simp [fareSupplementAllowed]

example : fareSupplementAllowed 1 2 = true := by decide
example : fareSupplementAllowed 2 2 = false := by decide

/- 原文
第五十三条　本条例中有关用语的含义：
（一）复线，是指总长度百分之七十以上与原线路重复的新线路，或者经过原线路主要客源段且起讫站点与原线路相近的新线路。
（二）城镇，是指中心城、新城、中心镇、一般镇。
（三）驾驶员、乘务员、调度员违章率，是指违反本条例规定的驾驶员、乘务员、调度员人次占经培训合格的驾驶员、乘务员、调度员总数的百分比。
-/

/- 复线的定义。新线路与原线路重复长度占总长度百分之七十以上，或者同时经过原线路主要客源段且起讫站点相近，构成复线 -/
def isParallelLine (totalLength sharedLength : Nat) (mainSegment similarTermini : Bool) : Bool := (decide (0 < totalLength) && decide (70 * totalLength ≤ 100 * sharedLength)) || (mainSegment && similarTermini)

theorem isParallelLineRule (totalLength sharedLength : Nat) : isParallelLine totalLength sharedLength true true = true := by simp [isParallelLine]

example : isParallelLine 100 70 false false = true := by decide
example : isParallelLine 100 69 false false = false := by decide

end LocalLaw.«上海市».«本级».«上海市公共汽车和电车客运管理条例»
