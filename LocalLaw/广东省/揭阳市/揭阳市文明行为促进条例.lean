import Std

/- 《揭阳市文明行为促进条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市文明行为促进条例»

/- 原文
第五条　市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进的具体工作，履行以下职责：
（一）组织、协调有关单位开展文明行为促进工作；
（二）督促、检查文明行为促进工作落实情况；
（三）督导相关单位受理并按照规定办理与不文明行为相关的建议、投诉；
（四）组织开展文明行为先进典型宣传等活动；
（五）制定并适时调整不文明行为重点治理方案；
（六）开展其他与文明行为促进相关的工作。
社会工作、网信、发展改革、教育、公安机关、民政、财政、生态环境、住房城乡建设、交通运输、文广旅游体育、卫生健康、市场监管、政务和数据、城市管理和综合执法等部门，应当按照各自职责做好文明行为促进工作。
-/

/- 精神文明建设工作机构职责。在本行政区域承担组织协调、督促检查、督导受理办理、宣传和制定适时调整重点治理方案的职责。 -/
def civilizationOfficeRule (localArea coordination review complaintSupervision promotion plan : Bool) : Bool :=
  localArea && coordination && review && complaintSupervision && promotion && plan
theorem civilizationOffice (a b c d e : Bool) : civilizationOfficeRule a b c false d e = false := by
  simp [civilizationOfficeRule]
example : civilizationOfficeRule true true true true true true = true := by decide
example : civilizationOfficeRule true true true false true true = false := by decide

/- 原文
第十条　本市鼓励和支持下列文明行为：
（一）实施抢险救灾救人、依法制止违法犯罪等见义勇为行为；
（二）实施无偿献血，依法捐献人体细胞、人体组织、人体器官等助人为乐行为；
（三）参加文明实践、交通劝导、卫生整治、普法、保护环境、阅读推广等社会共治活动；
（四）参加为残障人士、空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难人员提供帮助的公益活动；
（五）参加扶贫、济困、赈灾、医疗救助、助学等慈善活动；
（六）提供公益性心理咨询和疏导服务；
（七）其他文明行为规范。
-/

/- 社会共治活动。在本条第三项列举的活动中，参加环境保护或阅读推广均属鼓励支持的文明行为。 -/
def publicParticipationRule (environmentalProtection readingPromotion : Bool) : Bool :=
  environmentalProtection || readingPromotion
theorem publicParticipation (reading : Bool) : publicParticipationRule true reading = true := by
  simp [publicParticipationRule]
example : publicParticipationRule false true = true := by decide
example : publicParticipationRule false false = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市文明行为促进条例»
