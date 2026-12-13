import Std

/- 《鞍山市水土保持条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市水土保持条例»

/- 原文
第一条　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、泥石流、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，依据《中华人民共和国水土保持法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。同时纳入防治流失与保护利用资源的目的 -/
def resourcePurposes (prevention treatment conservation reasonableUse : Bool) : Bool :=
  prevention && treatment && conservation && reasonableUse

theorem resourcePurposesAccepts : resourcePurposes true true true true = true := rfl

example : resourcePurposes true true true true = true := rfl
example : resourcePurposes true true true false = false := rfl

/- 原文
第八条　市、县水行政主管部门水土保持工作的职责：
（一）宣传贯彻水土保持法律、法规，查处违反水土保持法律、法规行为；
（二）组织编制、实施水土保持规划和年度计划；
（三）审批和监督实施水土保持方案，验收水土保持工程设施；
（四）组织研究、推广普及水土保持科学技术，培养水土保持专业人才,
提高水土保持科技化应用水平；
（五）监测、报告水土流失状况及动态，建立健全水土保持档案；
（六）依法收缴水土保持补偿费；
（七）管理水土保持设备物资和资金使用。
-/

/- 第二项。主管部门组织编制并实施水土保持规划和年度计划 -/
def planningDuty (planDraft planApply annualDraft annualApply : Bool) : Bool :=
  planDraft && planApply && annualDraft && annualApply

theorem planningDutyAccepts : planningDuty true true true true = true := rfl

example : planningDuty true true true true = true := rfl
example : planningDuty true true false true = false := rfl

/- 原文
第十二条　禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：
（一）容易发生水土流失的沟壑边坡、沟头上部及山脊地带；
（二）水库库区周边地带；
（三）严重沙化区；
（四）崩塌、滑坡危险区及泥石流易发区；
（五）重大基础设施管理和保护范围；
（六）湿地区域;
（七）法律、法规规定的其他禁止区域。
前款所列区域的具体范围，由县（市）区人民政府划定并公告。
-/

/- 第二款。县（市）区人民政府划定并公告区域 -/
def designatedAndAnnounced (localGovernment designated announced : Bool) : Bool :=
  localGovernment && designated && announced

theorem designatedAndAnnouncedAccepts : designatedAndAnnounced true true true = true := rfl

example : designatedAndAnnounced true true true = true := rfl
example : designatedAndAnnounced true true false = false := rfl

/- 原文
第二十条　海城市东部山区和岫岩县以水源涵养、保土为主，加强坡耕地、蚕场、板栗园、参场、沟壑等治理，采取封育保护，严格控制矿山开发，采取预防保护、生态修复和综合治理措施。增强保持水土能力，加强沟头防护和治理，修筑各类工程和植物谷坊，稳坡阻滑，配套建设植物过滤带，推广沼气、太阳能综合利用等减少薪柴砍伐的新能源建设，控制泥石流灾害发生。
-/

/- 治理重点。条文列举海城东部山区和岫岩县作为治理地区 -/
def priorityRegion (easternHaicheng xiuyan : Bool) : Bool :=
  easternHaicheng || xiuyan

theorem priorityRegionAccepts : priorityRegion false true = true := rfl

example : priorityRegion false true = true := rfl
example : priorityRegion false false = false := rfl

/- 原文
第二十六条　违反本条例规定，在容易发生水土流失的沟壑边坡、沟头上部及山脊地带，水库库区周边地带，严重沙化区，崩塌、滑坡危险区及泥石流易发区等禁止区域内，从事取土、挖砂、采石等活动造成水土流失的，由水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：
（一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高不得超过一万元；
（二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高不得超过二十万元。
-/

/- 个人和单位罚款标准。按身份、体积分档并应用最高限额 -/
def fine (individual : Bool) (volume : Nat) : Nat :=
  if individual then
    if volume ≤ 20 then 1000 else min (volume * 50) 10000
  else
    if volume ≤ 200 then 20000 else min (volume * 100) 200000

theorem individualAboveThreshold : fine true 21 = 1050 := rfl

example : fine true 20 = 1000 := rfl
example : fine false 200 = 20000 := rfl
example : fine true 300 = 10000 := rfl
example : fine false 2500 = 200000 := rfl

/- 原文
第二十九条　本条例自2016年1月1日起施行。1997年5月16日鞍山市第十一届人民代表大会常务委员会第三十一次会议通过，1997年7月26日辽宁省第八届人民代表大会常委会第二十九次会议批准的《鞍山市实施〈中华人民共和国水土保持法〉规定》同时废止。
-/

/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20160101 ≤ date)

theorem startsOnDate : fromStart 20160101 = true := rfl

example : fromStart 20160101 = true := rfl
example : fromStart 20151231 = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市水土保持条例»
