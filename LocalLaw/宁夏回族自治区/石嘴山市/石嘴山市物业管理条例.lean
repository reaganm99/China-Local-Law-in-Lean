import Std

/- 《石嘴山市物业管理条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2021-09-26，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市物业管理条例»

/- 原文
第九条　建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业管理纠纷。
-/

/- 物业管理纠纷化解机制。多元机制由人民调解、行业调解、行政调解、司法调解构成。 -/
def art9Requirements (peopleMediation : Bool) (industryMediation : Bool) (administrativeMediation : Bool) (judicialMediation : Bool) : Bool :=
  peopleMediation && industryMediation && administrativeMediation && judicialMediation
theorem mediationMechanismIncludesJudicialMediation (peopleMediation : Bool) (industryMediation : Bool) (administrativeMediation : Bool) (judicialMediation : Bool) (h : art9Requirements peopleMediation industryMediation administrativeMediation judicialMediation = true) :
    judicialMediation = true := by
  cases judicialMediation <;> simp_all [art9Requirements]
example : art9Requirements true true true true = true := by decide
example : art9Requirements true true true false = false := by decide

/- 原文
第十六条　在办理物业承接查验手续时，建设单位应当向前期物业服务人移交下列资料：
（一）物业管理区域划分资料；
（二）竣工总平面图，单体建筑、结构、设备的竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（三）设施设备的安装、使用和维护保养等技术资料；
（四）物业质量保修文件和物业使用说明文件；
（五）业主名册**；
（六）物业管理必需的其他资料。
-/

/- 承接查验时建设单位移交的资料。向前期物业服务人移交区域划分、竣工验收、设施设备技术资料、保修和使用文件、业主名册及其他必需资料。 -/
def art16Requirements (area : Bool) (completion : Bool) (facility : Bool) (warranty : Bool) (otherNecessary : Bool) (ownerRegister : Bool) : Bool :=
  area && completion && facility && warranty && otherNecessary && ownerRegister
theorem handoverIncludesOwnerRegister (area : Bool) (completion : Bool) (facility : Bool) (warranty : Bool) (otherNecessary : Bool) (ownerRegister : Bool) (h : art16Requirements area completion facility warranty otherNecessary ownerRegister = true) :
    ownerRegister = true := by
  cases ownerRegister <;> simp_all [art16Requirements]
example : art16Requirements true true true true true true = true := by decide
example : art16Requirements true true true true true false = false := by decide

/- 原文
第十八条　房屋的所有权人为业主。
因买卖、赠与、拆迁补偿、继承、生效的法律文书、合法建造等情形已经合法占有房屋，但尚未依法办理所有权变更登记的，在物业服务管理中享有业主权利，承担业主相应义务。
-/

/- 物业服务管理中的业主权利和义务。所有权人为业主。因条文所述情形已合法占有但尚未依法办理所有权变更登记者享有相应权利并承担相应义务。 -/
def art18OwnerTreatment (owns qualifyingBasis lawfulPossession registered : Bool) : Bool :=
  owns || (qualifyingBasis && lawfulPossession && !registered)
theorem qualifyingPossessorHasOwnerTreatment :
    art18OwnerTreatment false true true false = true := by decide
example : art18OwnerTreatment true false false true = true := by decide
example : art18OwnerTreatment false true false false = false := by decide

/- 原文
第二十七条　业主大会议事规则，应当约定业主大会的议事方式、表决程序，业主委员会的组成、任期、罢免和递补等内容，不得违反法律法规的强制性规定。
-/

/- 业主大会议事规则。应约定业主大会的议事方式、表决程序，以及业主委员会组成、任期、罢免和递补等内容，并遵守法律法规的强制性规定。 -/
def art27Requirements (deliberation : Bool) (voting : Bool) (composition : Bool) (term : Bool) (removal : Bool) (replacement : Bool) (mandatoryCompliance : Bool) : Bool :=
  deliberation && voting && composition && term && removal && replacement && mandatoryCompliance
theorem assemblyRulesRequireMandatoryCompliance (deliberation : Bool) (voting : Bool) (composition : Bool) (term : Bool) (removal : Bool) (replacement : Bool) (mandatoryCompliance : Bool) (h : art27Requirements deliberation voting composition term removal replacement mandatoryCompliance = true) :
    mandatoryCompliance = true := by
  cases mandatoryCompliance <;> simp_all [art27Requirements]
example : art27Requirements true true true true true true true = true := by decide
example : art27Requirements true true true true true true false = false := by decide

/- 原文
第三十八条　物业服务人应当具有独立法人资格，按照物业服务合同约定履行义务，遵守下列规定：
（一）提供物业服务符合国家、自治区和本市规定的标准、规范；
（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（三）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
（四）对管理区域内的共用消防设施进行维护管理，提供消防安全防范服务；
（五）对违法建设、违规出租房屋、私拉电线、占用消防通道等行为进行劝阻、制止，劝阻、制止无效的，及时报告有关行政执法部门；
（六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（七）对业主、物业使用人违反临时管理规约、管理规约的行为进行劝阻、制止，并及时报告业主委员会；
（八）采取必要的安全保障措施，防止从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害等；
（九）不得泄露业主信息；
（十）指导业主和物业使用人进行垃圾分类；
（十一）配合街道办事处、乡（镇）人民政府、行政执法机关和居（村）民委员会做好物业管理相关工作；
（十二）法律法规规定的其他事项。
-/

/- 物业服务人独立法人资格和合同履行。物业服务人应具有独立法人资格，按物业服务合同约定履行义务。 -/
def art38Requirements (independentLegalPerson : Bool) (performedContract : Bool) : Bool :=
  independentLegalPerson && performedContract
theorem providerRequirementsIncludeContractPerformance (independentLegalPerson : Bool) (performedContract : Bool) (h : art38Requirements independentLegalPerson performedContract = true) :
    performedContract = true := by
  cases performedContract <;> simp_all [art38Requirements]
example : art38Requirements true true = true := by decide
example : art38Requirements true false = false := by decide

/- 原文
第四十八条　物业管理区域内，不得有下列行为:
（一）违法修建建筑物、构筑物，或者违规在建筑物、构筑物上悬挂、张贴、涂写、刻画；
（二）损坏或者擅自变动房屋承重结构、主体结构和房屋外观；
（三）损坏或者擅自占用、改建物业共用部位、共用设施设备、共有部分，移动、改装共用设施设备；
（四）擅自利用共用部位、共用设施设备、共有部分进行经营；
（五）擅自改变房屋设计用途，影响相邻关系人的生活；
（六）擅自改变房屋用途，将住宅改为经营性用房；
（七）违规私拉电线、电缆为电动车辆充电；
（八）存放、铺设超负荷物品；
（九）制造超标噪音；
（十）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险物品；
（十一）从建筑物中抛掷物品；
（十二）随意倾倒或者丢弃垃圾、杂物；
（十三）侵占绿地、损毁树木和人造景观、文体设施；
（十四）违规饲养动物影响他人正常生活；
（十五）法律法规和管理规约禁止的其他行为。
有前款行为的，物业服务人应当及时劝阻、制止，劝阻、制止无效的，应当及时报告有关行政主管部门并协助处理。有关行政主管部门接到报告后，依法处理。
-/

/- 禁止行为发生后的物业服务程序。物业服务人应及时劝阻、制止，劝阻、制止无效时应及时报告主管部门并协助处理。 -/
def art48ReportAndAssist (prohibitedConduct interventionFailed : Bool) : Bool :=
  prohibitedConduct && interventionFailed
theorem ineffectiveInterventionTriggersReport :
    art48ReportAndAssist true true = true := rfl
example : art48ReportAndAssist true true = true := by decide
example : art48ReportAndAssist true false = false := by decide

/- 原文
第五十九条　违反本条例规定，业主、物业使用人有下列行为之一的，由县（区）物业主管部门责令限期改正，恢复原状，并可以按照以下规定给予处罚；给他人造成损失的，责任人应当依法承担赔偿责任：
```{=html}
<!-- --
```
1.  擅自拆改房屋承重结构的，处以五万元以上十万元以下罚款；
2.  擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的，对个人处以一千元以上一万元以下罚款；对单位处以五万元以上二十万元以下罚款；
3.  擅自利用共有部分进行经营活动的，对个人处以一千元以上一万元以下罚款；对单位处以五万元以上二十万元以下罚款。
-/

/- 三类行为对应的可处罚款区间。擅自拆改承重结构五万至十万。擅自占用、挖掘道路或场地并损害共同利益，或擅自利用共有部分经营，个人一千至一万，单位五万至二十万。 -/
inductive Art59Conduct where
  | structureChange
  | roadsAndGrounds
  | commonAreaBusiness
def art59FineRange (conduct : Art59Conduct) (organization : Bool) : Nat × Nat :=
  match conduct with
  | .structureChange => (50000, 100000)
  | .roadsAndGrounds | .commonAreaBusiness =>
      if organization then (50000, 200000) else (1000, 10000)
theorem organizationBusinessUseFineMaximum :
    (art59FineRange .commonAreaBusiness true).2 = 200000 := rfl
example : art59FineRange .roadsAndGrounds false = (1000, 10000) := by decide
example : art59FineRange .structureChange true ≠ (50000, 200000) := by decide

/- 原文
第六十一条　本条例中，下列专业用语的含义是:
（一）共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等；
（二）共用设施设备，包括供排水管道、水箱、水泵、电梯、天线、发电机、变配电设备、照明设施、供电线路、煤气（天然气）管道、消防设备、避雷设施、污水处理设施、安防监控设施、人造景观、信报箱、沟、渠、池、垃圾容器、垃圾转运设施等；
（三）共有部分，包括物业管理区域内的绿地、道路、非经营性车场（车库）、公益性文体设施、共用设施设备用房、物业服务用房（含办公用房、清洁用房、储藏用房、业主活动用房）等。
-/

/- 本条例术语的部分列举项。基础和楼梯间属共用部位，供排水管道和垃圾容器属共用设施设备，绿地和道路属共有部分。 -/
inductive Art61Item where
  | foundation | stairs | waterPipes | wasteContainer | greenSpace | road
def art61Category (item : Art61Item) : Nat :=
  match item with
  | .foundation | .stairs => 1
  | .waterPipes | .wasteContainer => 2
  | .greenSpace | .road => 3
theorem greenSpaceIsCommonProperty : art61Category .greenSpace = 3 := rfl
example : art61Category .waterPipes = 2 := by decide
example : art61Category .stairs ≠ 3 := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市物业管理条例»
