import Std

/- 《邯郸市爱国卫生条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2024-04-05，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例»

/- 原文
第九条　市、县、乡级人民政府应当将健康理念融入各项政策，把全生命周期健康管理理念贯穿城乡规划、建设、管理全过程，在开展卫生创建的基础上，因地制宜开展健康城市、健康县区、健康乡镇（街道）建设。
市、县、乡级人民政府应当逐步推进健康社区（村庄）、健康机关、健康学校、健康企业、健康家庭等健康细胞建设，建设健康步道、健康主题公园、健康教育基地、健康科普一条街等健康支持性环境，促进城乡建设与人民健康协调发展。
-/

/- 第一款中的城乡治理环节。市、县、乡级人民政府须把全生命周期健康管理理念贯穿城乡规划、建设和管理全过程 -/
def integratesHealthThroughout (planning construction management : Bool) : Prop :=
  planning = true ∧ construction = true ∧ management = true

theorem wholeProcessIncludesConstructionAndManagement
    {planning construction management : Bool}
    (integrated : integratesHealthThroughout planning construction management) :
    construction = true ∧ management = true :=
  integrated.2

example : integratesHealthThroughout true true true := by
  unfold integratesHealthThroughout
  decide

example : ¬ integratesHealthThroughout true true false := by
  unfold integratesHealthThroughout
  decide

/- 原文
第二十六条　爱国卫生工作管理人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊，情节轻微的，由其所在单位或者上级主管部门给予处分；涉嫌犯罪的，依法追究刑事责任。
-/

/- 情节轻微的处分。管理人员在爱国卫生工作中滥用职权、玩忽职守或徇私舞弊且情节轻微的，由所在单位或上级主管部门给予处分 -/
def disciplinaryRuleTriggered
    (manager inHealthWork abuse dereliction favoritism minor : Bool) : Prop :=
  manager = true ∧ inHealthWork = true ∧ minor = true ∧
    (abuse = true ∨ dereliction = true ∨ favoritism = true)

theorem minorDerelictionTriggersDisciplinaryRule {abuse favoritism : Bool} :
    disciplinaryRuleTriggered true true abuse true favoritism true :=
  ⟨rfl, rfl, rfl, Or.inr (Or.inl rfl)⟩

example : disciplinaryRuleTriggered true true false false true true := by
  unfold disciplinaryRuleTriggered
  decide

example : ¬ disciplinaryRuleTriggered true false false true false true := by
  unfold disciplinaryRuleTriggered
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例»


/- 《邯郸市爱国卫生条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2024-04-05，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例».Extra8

/- 原文
第八条　在发生重大传染病疫情、突发公共卫生事件和自然灾害时，爱卫会应当组织动员全社会参与爱国卫生活动，落实群防、群控、群治措施。
-/

/- 仅表示自然灾害触发的组织动员职责。自然灾害发生时，爱卫会应当组织并动员社会参与。 -/
def organizationDutyMet (disaster organized mobilized : Bool) : Bool :=
  !disaster || (organized && mobilized)

theorem disaster_without_organization (mobilized : Bool) :
    organizationDutyMet true false mobilized = false := rfl

example : organizationDutyMet true true true = true := rfl
example : organizationDutyMet true true false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例».Extra8


/- 《邯郸市爱国卫生条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2024-04-05，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例».Extra28

/- 原文
第二十八条　本条例所称病媒生物，是指能直接或者间接传播人类疾病，危害、威胁人类健康的生物，包括鼠、蚊、蝇、蟑螂等有害生物。
-/

/- 病媒生物的地方条例定义。能直接或间接传播人类疾病并对健康造成危害或威胁的生物，属于本条例所称病媒生物 -/
def coveredDiseaseVector (direct indirect harmsHealth threatensHealth : Bool) : Bool :=
  (direct || indirect) && (harmsHealth || threatensHealth)

theorem indirectTransmissionAndThreatSuffice :
    coveredDiseaseVector false true false true = true ∧
    coveredDiseaseVector false false false true = false ∧
    coveredDiseaseVector false true false false = false := by decide

example : coveredDiseaseVector true false true false = true := by decide
example : coveredDiseaseVector true false false false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市爱国卫生条例».Extra28
