import Std

/- 《安庆市长江江豚保护条例》
安庆市人民代表大会常务委员会 · 索引公布日 2020-12-11，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市长江江豚保护条例»

/- 原文
第一条　为了保护濒危的长江江豚，维护长江生物多样性和生态平衡，根据《中华人民共和国野生动物保护法》《中华人民共和国水生野生动物保护实施条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 生态目的。维护长江生物多样性与生态平衡均为明示目的。 -/
def article1Rule (biodiversity ecologicalBalance : Bool) : Bool := biodiversity && ecologicalBalance
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide

/- 原文
第七条　任何组织和个人都有保护长江江豚及其栖息地的义务，有权制止和检举控告虐待、伤害、非法捕捉和利用长江江豚以及侵占、破坏长江江豚栖息地资源等违法行为。
-/

/- 保护义务。组织和个人均有保护义务，义务涵盖江豚和栖息地。 -/
def article7Rule (porpoiseProtected habitatProtected : Bool) : Bool := porpoiseProtected && habitatProtected
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide

/- 原文
第十一条　除依照《中华人民共和国野生动物保护法》和有关法律法规许可的项目以及防洪、救灾、河道、航道治理等公共事务需要以外，禁止在长江安庆段下列长江江豚主要栖息地开发建设与生态修复无关的项目：
（一）破罡闸、华阳河口和皖河口等长江江豚索饵水域；
（二）安庆水道鹅眉洲头和北圩拐、官洲水道广成圩、湖口水道北岸等长江江豚索饵与抚育洲头和边滩水域；
（三）长江安庆段没有通航的支汊水域。
-/

/- 主要栖息地开发限制。主要栖息地内无关生态修复的项目，无法定许可或公共事务需要时禁止。 -/
def article11Rule (majorHabitat unrelated permitted publicNeed : Bool) : Bool := majorHabitat && unrelated && !permitted && !publicNeed
theorem article11Boundary : article11Rule true true false false = true := by decide
example : article11Rule true true false false = true := by decide
example : article11Rule true true false true = false := by decide

/- 原文
第十二条　禁止任何组织和个人破坏长江江豚生息繁衍的水域、场所和生存条件。在长江安庆段内活动，应当遵守下列规定：
（一）除执行紧急公务、军事运输、应急救助等任务外，上行船舶通过长江安庆段长江江豚主要栖息地时，不得进入航道以外水域。无法避让的船舶应当按照有关部门航行通告的规定航行，保障长江江豚有一定的自由活动空间；
（二）设置排污口，应当依据《中华人民共和国水污染防治法》和有关法律的规定，经依法批准后方可实施；
（三）进行水下爆破、勘探、施工作业等活动，作业单位应当事先同市渔业等行政主管部门协商，采取有效措施，防止对长江江豚资源的损害；
（四）依法进行的建设活动应当合理安排施工时间，避开长江江豚繁育期。
-/

/- 第二项排污口审批。在安庆段设置排污口须事先依法批准。 -/
def article12Rule (setsOutlet approved : Bool) : Bool := !setsOutlet || approved
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide

/- 原文
第十八条　市人民政府或者市渔业行政主管部门对下列行为可以给予奖励：
（一）对安庆长江江豚自然保护区的建设管理、科学研究、宣传教育以及拯救、保护、繁殖长江江豚取得显著成绩的；
（二）执行保护长江江豚的相关法律、法规，成绩显著的；
（三）发现破坏长江江豚资源的行为，能及时制止或者检举有功的；
（四）在长江江豚保护管理工作中有其他特殊贡献的。
-/

/- 第三项及时制止或有功检举。发现破坏江豚资源后及时制止或检举有功可获奖励。 -/
def article18Rule (stoppedPromptly meritoriousReport : Bool) : Bool := stoppedPromptly || meritoriousReport
theorem article18Boundary : article18Rule false true = true := by decide
example : article18Rule false true = true := by decide
example : article18Rule false false = false := by decide

/- 原文
第二十三条　本条例自2021年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article23Rule (day : Nat) : Bool := decide (20210101 ≤ day)
theorem article23Boundary : article23Rule 20210101 = true := by decide
example : article23Rule 20210101 = true := by decide
example : article23Rule 20201231 = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市长江江豚保护条例»
