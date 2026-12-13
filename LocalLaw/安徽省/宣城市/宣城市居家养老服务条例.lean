import Std

/- 《宣城市居家养老服务条例》
宣城市人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市居家养老服务条例»

/- 原文
第三条　居家养老服务坚持政府主导、家庭尽责、社会参与，坚持城乡统筹、保障基本、适度普惠。
-/

/- 居家养老服务原则。政府主导和社会参与均属于居家养老服务原则。 -/
def governmentAndSociety (governmentLeadership socialParticipation : Bool) : Bool := governmentLeadership && socialParticipation
theorem governmentAndSociety_rule (governmentLeadership socialParticipation : Bool) : governmentAndSociety governmentLeadership socialParticipation = true ↔ governmentLeadership = true ∧ socialParticipation = true := by simp [governmentAndSociety]
example : governmentAndSociety true true = true := by decide
example : governmentAndSociety true false = false := by decide

/- 原文
第四条　市、县（市、区）人民政府负责做好下列工作：
（一）将居家养老服务工作纳入本区域国民经济和社会发展规划、政府年度工作计划；
（二）建立与人口老龄化和经济社会发展水平相适应的居家养老财政保障机制；
（三）将居家养老服务纳入政府购买服务指导性目录，制定并公布居家养老服务清单；
（四）统筹规划并按标准配建居家养老服务设施；
（五）完善扶持政策，培育养老服务产业，引导支持社会力量参与居家养老服务；
（六）建立居家老年人特别是特殊困难老年人居家养老服务保障动态监测体系；
（七）引导和支持企事业单位、社会组织和个人参与居家养老服务，支持养老机构开展嵌入式居家养老服务；
（八）法律、法规规定的其他居家养老服务工作。
建立健全居家养老服务工作协调机制，研究解决居家养老服务重大问题。
-/

/- 服务清单职责。市县政府应制定并公布居家养老服务清单。 -/
def serviceListCompleted (listPrepared listPublished : Bool) : Bool := listPrepared && listPublished
theorem serviceListCompleted_rule (listPrepared listPublished : Bool) : serviceListCompleted listPrepared listPublished = true ↔ listPrepared = true ∧ listPublished = true := by simp [serviceListCompleted]
example : serviceListCompleted true true = true := by decide
example : serviceListCompleted true false = false := by decide

/- 原文
第二十六条　在老年人失能或者患病住院治疗期间，鼓励用人单位给予老年人子女以及其他依法负有赡养、扶养义务的人，一定的护理照料时间或者采取弹性工时、线上工作等方式，为照料老年人提供便利。
-/

/- 用人单位提供照料便利。在老年人失能或住院期间，鼓励用人单位为适格照料人员提供便利。 -/
def employerAccommodationEncouraged (qualifyingPeriod eligibleCaregiver : Bool) : Bool := qualifyingPeriod && eligibleCaregiver
theorem employerAccommodationEncouraged_rule (qualifyingPeriod eligibleCaregiver : Bool) : employerAccommodationEncouraged qualifyingPeriod eligibleCaregiver = true ↔ qualifyingPeriod = true ∧ eligibleCaregiver = true := by simp [employerAccommodationEncouraged]
example : employerAccommodationEncouraged true true = true := by decide
example : employerAccommodationEncouraged true false = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市居家养老服务条例»
