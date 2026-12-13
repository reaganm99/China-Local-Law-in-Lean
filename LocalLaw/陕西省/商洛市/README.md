# 商洛市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 507 / 507 个可计条号，其中 496 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [商洛市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558)

索引公布日 2025-09-25，施行日 2025-09-25。

> 第十条　已领取房屋所有权证的，房屋所有权证上记载的房屋所有权人为业主。
> 尚未进行房屋权属登记，但基于买卖、赠与、拆迁补偿等已经合法占有该房屋的人，在物业管理活动中视为业主。
> 业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，享有权利、承担义务，不得以放弃权利为由拒不履行义务。

[第 10 条 · 视为业主 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 视为业主。尚未登记且基于买卖、赠与、拆迁补偿等合法占有房屋的，在物业管理活动中视为业主 -/
def deemedOwner (propertyManagement unregistered lawfulPossession qualifyingBasis : Bool) : Bool := propertyManagement && unregistered && lawfulPossession && qualifyingBasis
theorem deemedOwnerCase (propertyManagement unregistered qualifyingBasis : Bool) : deemedOwner propertyManagement unregistered false qualifyingBasis = false := by simp [deemedOwner]
example : deemedOwner true true true true = true := by decide
example : deemedOwner true true false true = false := by decide
```

</details>

> 第四十五条　物业服务企业应当建立和保存与业主权益相关的下列物业服务档案和资料：
> （一）小区共有部分经营管理档案；
> （二）小区监控系统、电梯、水泵、消防设施等共有部分、共用设施设备档案及其管理、运行、维修、养护记录；
> （三）水箱清洗记录及水箱水质检测报告；
> （四）住宅装饰装修相关资料；
> （五）业主名册及联系方式；
> （六）签订的供水、供电、垃圾清运等书面协议；
> （七）物业服务活动中形成的与业主权益相关的其他资料。

[第 45 条 · 第一项及第六项 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项及第六项。物业服务企业应建立并保存共有部分经营管理档案和所签供水等书面协议 -/
def selectedPropertyRecordsCompliant (createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord keptServiceAgreementsRecord : Bool) : Bool := createdCommonOperationArchive && keptCommonOperationArchive && createdServiceAgreementsRecord && keptServiceAgreementsRecord
theorem selectedPropertyRecordsCompliantCase (createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord : Bool) : selectedPropertyRecordsCompliant createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord false = false := by simp [selectedPropertyRecordsCompliant]
example : selectedPropertyRecordsCompliant true true true true = true := by decide
example : selectedPropertyRecordsCompliant true true true false = false := by decide
```

</details>

> 第四十九条　物业服务企业应当将下列信息在物业服务区域内显著位置公示并及时更新：
> （一）物业企业法定代表人、物业管理项目负责人的基本情况、联系方式，客服、工程维修电话；
> （二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
> （三）物业服务费用和经营设施收益收支情况；
> （四）电梯、消防、监控、安防等专项设施设备的日常维修保养单位的名称、运行维护费、资质、联系方式和应急处置方案等；
> （五）受委托代收代缴事项；
> （六）水、电、热、电梯等公共能耗总量、明细及费用分摊方式；
> （七）共用部位和共用设施设备经营所得收益明细；
> （八）法律、法规规定及物业服务合同约定应当公示的其他信息。

[第 49 条 · 第二项及公示方式 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项及公示方式。物业合同服务内容、标准、收费等信息在物业服务区域内显著位置公示并及时更新 -/
def contractDisclosureCompliant (contractTermsPosted conspicuousOnSite timelyUpdated : Bool) : Bool := contractTermsPosted && conspicuousOnSite && timelyUpdated
theorem contractDisclosureCompliantCase (contractTermsPosted conspicuousOnSite : Bool) : contractDisclosureCompliant contractTermsPosted conspicuousOnSite false = false := by simp [contractDisclosureCompliant]
example : contractDisclosureCompliant true true true = true := by decide
example : contractDisclosureCompliant true true false = false := by decide
```

</details>

> 第五十二条　本市实行物业服务重大事件报告制度，物业服务区域内发生下列情形之一的，物业服务企业应当及时采取应急措施，向县（区）物业管理行政主管部门及相关单位报告，并协助做好救助工作：
> （一）发生火灾、爆炸或者自然灾害等危及人身安全、建筑物安全的；
> （二）建筑物及其附属设施设备发生安全隐患，且在八小时以内难以排除，严重危及业主、使用人及建筑物安全的；
> （三）物业服务人员擅自撤离物业服务区域，造成物业服务中断，严重影响业主和使用人正常生活的；
> （四）发生群体性突发事件，影响社会稳定的；
> （五）发生重大伤亡事件的；
> （六）其他影响业主、物业使用人正常生活的事件。

[第 52 条 · 第三项报告情形 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项报告情形。物业服务人员擅自撤离，造成服务中断且严重影响正常生活时，触发本条报告义务 -/
def withdrawalReportTriggered (inServiceArea unauthorizedWithdrawal serviceInterrupted dailyLifeSeriouslyAffected : Bool) : Bool := inServiceArea && unauthorizedWithdrawal && serviceInterrupted && dailyLifeSeriouslyAffected
theorem withdrawalReportTriggeredCase (inServiceArea unauthorizedWithdrawal dailyLifeSeriouslyAffected : Bool) : withdrawalReportTriggered inServiceArea unauthorizedWithdrawal false dailyLifeSeriouslyAffected = false := by simp [withdrawalReportTriggered]
example : withdrawalReportTriggered true true true true = true := by decide
example : withdrawalReportTriggered true true false true = false := by decide
```

</details>

> 第七十条　发生下列危及人身财产、房屋使用安全等紧急情况，需要立即对物业服务区域内共有部分、共用设施设备进行维修和更新、改造的，依照国家和省、市应急使用维修资金的有关规定办理。
> （一）电梯故障；
> （二）消防设施故障；
> （三）屋顶、外墙渗漏；
> （四）二次供水水泵运行中断；
> （五）排水设施堵塞、爆裂；
> （六）楼体外立面存在脱落危险；
> （七）其他危及人身财产、房屋使用安全的紧急情况。

[第 70 条 · 第三项及维修资金程序 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项及维修资金程序。屋顶或外墙渗漏形成紧急情况且需立即维修共有部分或共用设施设备的，依应急使用维修资金规定办理 -/
def leakEmergencyFundingProcedure (emergency roofOrExteriorLeak immediateCommonRepair : Bool) : Bool := emergency && roofOrExteriorLeak && immediateCommonRepair
theorem leakEmergencyFundingProcedureCase (emergency roofOrExteriorLeak : Bool) : leakEmergencyFundingProcedure emergency roofOrExteriorLeak false = false := by simp [leakEmergencyFundingProcedure]
example : leakEmergencyFundingProcedure true true true = true := by decide
example : leakEmergencyFundingProcedure true true false = false := by decide
```

</details>

> 第七十六条　市、县（区）相关部门应当按照各自职责，负责下列工作：
> （一）发展改革部门会同住房和城乡建设部门、市场监督管理部门负责实行政府指导价的物业服务收费政策的制定；
> （二）公安机关负责监督检查治安管理等相关工作；
> （三）司法行政部门依法负责或者指导物业管理矛盾纠纷人民调解、行业性专业性调解和行政调解工作，会同有关部门开展业务培训；
> （四）民政部门负责指导社区居民委员会、村民委员会发挥对业主大会、业主委员会、物业管理委员会和物业服务企业的指导和监督作用；
> （五）应急管理部门负责消防和其他应急救援工作，消防救援机构负责具体实施；
> （六）卫生健康部门负责突发公共卫生事件的预防和应对处置；
> （七）自然资源部门负责对违反规划建筑的认定；
> （八）生态环境部门负责监督检查污染环境的行为；
> （九）城市管理综合执法部门负责依法查处违规搭建，损坏绿地，任意涂写刻画、贴挂广告等影响城市市容环境的行为；
> （十）市场监督管理部门负责监督检查价格公示、违规收费、特种设备安全、市场计量等行为；
> （十一）国防动员部门负责查处破坏、侵占人民防空工程设施的行为，监督检查使用单位履行人民防空工程设施维护管理责任；
> （十二）水、电、气、暖、通信等公共服务监管部门负责做好相关监督检查工作；
> （十三）其他有关部门按照各自职责，做好物业服务区域内的相关监督管理工作。

[第 76 条 · 第一项部门职责 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项部门职责。对实行政府指导价的物业服务收费政策，由发展改革部门会同住建、市场监管部门制定 -/
def guidedPricingPolicyTask (propertyServicePricing governmentGuidedPrice : Bool) : Bool := propertyServicePricing && governmentGuidedPrice
theorem guidedPricingPolicyTaskCase (propertyServicePricing : Bool) : guidedPricingPolicyTask propertyServicePricing false = false := by simp [guidedPricingPolicyTask]
example : guidedPricingPolicyTask true true = true := by decide
example : guidedPricingPolicyTask true false = false := by decide
```

</details>

> 第八十一条　违反本条例第十六条第一款、第二款，第十七条，第三十六条第二款、第三款，第四十条第一款、第三款，第四十一条第三款，第四十二条，第四十五条，第四十七条第三款，第四十八条第三款，第五十四条第二款，第五十五条，第五十八条第一款第一项、第二项、第三项、第四项、第五项、第六项、第七项、第八项、第九项、第十项、第十一项，第五十九条第二款、第三款、第四款，第六十二条第二款，第六十七条，第六十八条第二款规定，由有权机关依照《陕西省物业服务管理条例》的规定处罚。

[第 81 条 · 所列违法行为的转致处罚 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列违法行为的转致处罚。违反本条所列规定，由有权机关依照陕西省物业服务管理条例处罚 -/
def provincialPenaltyReferral (listedProvision violationEstablished : Bool) : Bool := listedProvision && violationEstablished
theorem provincialPenaltyReferralCase (violationEstablished : Bool) : provincialPenaltyReferral false violationEstablished = false := by simp [provincialPenaltyReferral]
example : provincialPenaltyReferral true true = true := by decide
example : provincialPenaltyReferral false true = false := by decide
```

</details>

> 第八十五条　本条例中有关专业用语的含义：
> （一）专用部位：是指门户以内的业主使用的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；
> （二）专用设备：是指门户以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表等设备；
> （三）共用部位：是指属于业主共有共用的房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、公共门厅、公共走廊、公共楼梯间、内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室等；
> （四）共用设施设备：是指物业服务区域内业主共同使用的绿地、道路、化粪池、污水井、雨水井、垃圾中转站、水泵、水箱、电梯、业主楼层间的供排水总管、信报箱、消防设施、安防设施、公共照明设施、监控设施、避雷设施、公用天线、露天停车场、非机动车库、公益性文体、公用设施设备用房等设施设备；
> （五）专有部分：是指建筑区划内具有构造上的独立性，能够明确区分，或者具有利用上的独立性，可以排他使用，或者能够登记成为特定业主所有权的房屋（包括整栋建筑物），以及车位、摊位等特定空间。规划上专属于特定房屋，且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等；
> （六）公共收益，是指公共区域的广告收益、停车收益、租赁摊位收益、利用公共配套设施的经营收入、部分通信运营管理费、因小区公共设施损坏所得赔偿、物业服务用房等利用物业服务区域内业主共有部分、共用设施设备经营所取得的收益。

[第 85 条 · 第五项中的露台 · 查看 Lean 形式化](商洛市住宅物业管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项中的露台。露台在规划上专属于特定房屋且建设单位售房时已按规划列入该房屋买卖合同的，纳入专有部分 -/
def terraceExclusivePart (plannedForSpecificHome includedInSaleContractAsPlanned : Bool) : Bool := plannedForSpecificHome && includedInSaleContractAsPlanned
theorem terraceExclusivePartCase (plannedForSpecificHome : Bool) : terraceExclusivePart plannedForSpecificHome false = false := by simp [terraceExclusivePart]
example : terraceExclusivePart true true = true := by decide
example : terraceExclusivePart true false = false := by decide
```

</details>

### [商洛市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0)

索引公布日 2023-01-17，施行日 2023-08-01。

> 第四条　市、县（区）人民政府应当加强对养犬管理工作的领导，建立由公安、城管、农业农村、卫健、住建、市场监管、宣传等相关部门参与的养犬管理工作协调机制，明确责任分工，加强协作配合，及时解决养犬管理工作中的问题。将养犬管理工作经费纳入本级财政预算。
> 县级以上人民政府有关行政主管部门按照职责分工做好养犬管理工作：
> （一）公安机关是养犬管理工作的行政主管部门，对养犬管理工作实施统一监督管理。负责养犬登记管理，捕杀狂犬、野犬，收容救助犬只，查处违法养犬行为等工作;
> （二）城市管理部门负责查处管辖区域内因养犬影响公共环境卫生的行为，监督指导公共场所犬只禁入标志的设置;
> （三）农业农村部门负责犬只免疫、检疫、疫情处置、犬尸无害化处理等工作，对犬只诊疗机构、犬只经营活动机构进行监管;
> （四）卫生健康部门负责犬伤病人处置，患者救治、人用狂犬疫苗注射、人类狂犬病预防、疫情监测及宣传教育工作；
> （五）住房和城乡建设部门负责监督指导物业服务企业做好养犬管理工作；
> （六）市场监管部门依照职责对涉犬经营单位进行监督管理，对违法违规经营行为进行查处；
> （七）发改、财政、教育、宣传等有关行政主管部门在职责范围内做好养犬管理工作。
> 镇人民政府和街道办事处应当依法落实属地管理职责，做好辖区内养犬管理工作。

[第 4 条 · 协调和财政预算 · 查看 Lean 形式化](商洛市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调和财政预算。市、县（区）人民政府应建立养犬管理协调机制、明确分工，并把经费纳入本级财政预算。 -/
def coordinationDutiesMet (mechanism responsibilities localBudget : Bool) : Bool :=
  mechanism && responsibilities && localBudget

theorem coordination_duties_require_budget (mechanism responsibilities : Bool) :
    coordinationDutiesMet mechanism responsibilities false = false := by
  cases mechanism <;> cases responsibilities <;> decide
example : coordinationDutiesMet true true true = true := by decide
example : coordinationDutiesMet true false true = false := by decide
```

</details>

> 第七条　 **任何单位和个人有权举报、投诉违反本条例规定的行为。养犬管理相关部门应当公布举报投诉电话、信箱、网络平台、电子邮箱等受理途径，接到举报或者投诉后按照职责划分及时处理，对举报人的相关信息予以保密，并将处理情况反馈举报人。

[第 7 条 · 举报投诉处理 · 查看 Lean 形式化](商洛市养犬管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉处理。相关部门应公布受理途径。接到举报或投诉后应按职责及时处理、保密并反馈。 -/
def complaintHandled (channelsPublished received timely confidential feedback : Bool) : Bool :=
  channelsPublished && (!received || (timely && confidential && feedback))

theorem received_report_requires_feedback (channels timely confidential : Bool) :
    complaintHandled channels true timely confidential false = false := by
  cases channels <;> cases timely <;> cases confidential <;> decide
example : complaintHandled true true true true true = true := by decide
example : complaintHandled true true true false true = false := by decide
```

</details>

> 第十三条　养犬人申请养犬登记的，应当填写养犬登记申请表，并递交下列材料：
> （一）养犬人的身份证明;
> （二）养犬场所证明;
> （三）有效的犬只免疫证明;
> （四）符合规定的犬只照片；
> 饲养从境外进口的犬只，应当提供出入境检验检疫机构出具的入境检疫证明。

[第 13 条 · 登记申请材料 · 查看 Lean 形式化](商洛市养犬管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记申请材料。登记须提交申请表、身份证明、场所证明、有效的犬只免疫证明及符合规定的照片。进口犬只须另交入境检疫证明。 -/
def registrationPapersComplete (form identity premises validImmunizationCertificate photo imported entryCertificate : Bool) : Bool :=
  form && identity && premises && validImmunizationCertificate && photo && (!imported || entryCertificate)

theorem imported_dog_requires_entry_certificate :
    registrationPapersComplete true true true true true true false = false := by decide
example : registrationPapersComplete true true true true true false false = true := by decide
example : registrationPapersComplete true true false true true true true = false := by decide
```

</details>

> 第十六条　经登记的犬只，因搬迁、出售、赠与等原因发生变更的，养犬、购犬和受赠的个人或单位应当在十五日内到公安机关办理变更登记手续。
> 犬只死亡、失踪或放弃饲养的，养犬人应当在十五日内持养犬登记证到原受理公安机关办理注销手续。

[第 16 条 · 变更和注销登记 · 查看 Lean 形式化](商洛市养犬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更和注销登记。变更及注销均须于十五日内办理。注销须持登记证向原受理公安机关办理。 -/
def timelyRegistrationChange (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 15)

def cancellationRequirementsMet (elapsedDays : Nat) (certificate originalOffice : Bool) : Bool :=
  timelyRegistrationChange elapsedDays && certificate && originalOffice

theorem cancellation_on_day_fifteen_is_timely :
    cancellationRequirementsMet 15 true true = true := by decide
example : cancellationRequirementsMet 16 true true = false := by decide
example : cancellationRequirementsMet 14 true false = false := by decide
```

</details>

> 第二十一条　开办犬只诊疗机构，应当取得动物诊疗许可证，办理营业执照，依法开展诊疗活动，合理收取犬只诊疗费用。
> 从事犬只养殖、销售、美容、寄养等经营活动的机构，应当具有专门场所，具备法律法规规定的动物防疫、注册登记和环境卫生条件，建立犬只经营台账。销售犬只的，应当如实记录购买人信息和销售犬只的品种、数量等信息，告知购买人养犬管理的相关规定。
> 经营、运输犬只的，以及将犬只用于科研、展示、演出和比赛等用途的单位和个人，应当向当地动物卫生监督机构申报检疫，取得检疫证明。
> 从事犬只相关经营活动，应当远离居民生活区和学校、幼儿园等区域，防止犬只扰民和破坏环境卫生。

[第 21 条 · 销售记录和告知 · 查看 Lean 形式化](商洛市养犬管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售记录和告知。销售犬只须如实记录购买人信息、犬只品种及数量等信息，并告知养犬管理规定。 -/
def saleRequirementsMet (buyerRecorded breedRecorded quantityRecorded informedBuyer : Bool) : Bool :=
  buyerRecorded && breedRecorded && quantityRecorded && informedBuyer

theorem sale_requires_notice :
    saleRequirementsMet true true true false = false := by decide
example : saleRequirementsMet true true true true = true := by decide
example : saleRequirementsMet true false true true = false := by decide
```

</details>

### [商洛市农村居民饮水安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十一条　市、县（区）、镇人民政府、街道办事处应当在饮水水源保护区的边界设立符合国家标准的地理界标和明显的警示标志，设置符合保护区建设要求的隔离防护设施。

[第 11 条 · 边界标示 · 查看 Lean 形式化](商洛市农村居民饮水安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 边界标示。饮水水源保护区边界应设符合国家标准的地理界标和明显警示标志 -/
def boundaryMarkingCompliant (nationalStandardMarkers conspicuousWarningSigns : Bool) : Bool := nationalStandardMarkers && conspicuousWarningSigns
theorem boundaryMarkingCompliantCase (nationalStandardMarkers : Bool) : boundaryMarkingCompliant nationalStandardMarkers false = false := by simp [boundaryMarkingCompliant]
example : boundaryMarkingCompliant true true = true := by decide
example : boundaryMarkingCompliant true false = false := by decide
```

</details>

> 第十二条　在农村居民饮水水源准保护区内，禁止下列行为：
> （一）新建扩建制药、化工、造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等对水体污染严重的建设项目；
> （二）改建建设项目，增加排污量；
> （三）破坏水源涵养林、护岸林以及与水源保护相关的植被；
> （四）向水域倾倒工业废渣、垃圾、粪便及其他废弃物；
> （五）设置易溶性、有毒有害废弃物暂存和转运站；
> （六）使用剧毒、高残留农药；
> （七）使用炸药、毒药捕杀鱼类和其他生物；
> （八）使用不符合国家规定防污条件的运载工具，运载油类、粪便及其他有毒有害物品通过水源保护区。
> 禁止运输危险化学品的车辆通过饮水地表水水源保护区；确需通过的，依照国家和省有关规定执行。

[第 12 条 · 第二项 · 查看 Lean 形式化](商洛市农村居民饮水安全管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。农村居民饮水水源准保护区内禁止增加排污量的建设项目改建 -/
def pollutionIncreasingRebuildProhibited (inQuasiProtectionZone rebuild higherPollutantDischarge : Bool) : Bool := inQuasiProtectionZone && rebuild && higherPollutantDischarge
theorem pollutionIncreasingRebuildProhibitedCase (inQuasiProtectionZone rebuild : Bool) : pollutionIncreasingRebuildProhibited inQuasiProtectionZone rebuild false = false := by simp [pollutionIncreasingRebuildProhibited]
example : pollutionIncreasingRebuildProhibited true true true = true := by decide
example : pollutionIncreasingRebuildProhibited true true false = false := by decide
```

</details>

> 第十八条　有符合水质、水量要求的水源，应规划建造集中供水工程；有条件的，应优先选择联片集中供水或管网延伸供水方式。其中水源和供水范围，可跨行政区域进行规划。
> 受水源、地形、居住、电力、经济等条件限制，不适宜建造集中供水工程时，可根据当地实际情况规划建造分散供水工程。

[第 18 条 · 集中供水规划条件 · 查看 Lean 形式化](商洛市农村居民饮水安全管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中供水规划条件。水源同时符合水质和水量要求的，应规划建造集中供水工程 -/
def centralSupplyPlanningRequired (qualityQualified quantityQualified : Bool) : Bool := qualityQualified && quantityQualified
theorem centralSupplyPlanningRequiredCase (qualityQualified : Bool) : centralSupplyPlanningRequired qualityQualified false = false := by simp [centralSupplyPlanningRequired]
example : centralSupplyPlanningRequired true true = true := by decide
example : centralSupplyPlanningRequired true false = false := by decide
```

</details>

> 第二十三条　在农村居民饮水安全工程公共供水管道及其附属设施的安全保护范围内，任何单位和个人不得从事下列活动：
> （一）修建建筑物、构筑物；
> （二）挖沟、挖坑、采砂、取土；
> （三）爆破、打桩、顶进；
> （四）修建畜禽饲养场、厕所、渗水坑、污水沟道，堆放垃圾、粪便等污染物；
> （五）排放有毒有害物质；
> （六）其他危害农村居民饮水安全工程设施和水质的活动。
> 公共供水管道及其附属设施安全保护范围由市、县（区）供水主管部门划定。

[第 23 条 · 安全保护范围划定 · 查看 Lean 形式化](商洛市农村居民饮水安全管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全保护范围划定。公共供水管道及其附属设施的安全保护范围，由市或县（区）供水主管部门划定 -/
def waterScopeDesignationAuthority (isWaterSupplyAuthority cityLevel countyOrDistrictLevel : Bool) : Bool := isWaterSupplyAuthority && (cityLevel || countyOrDistrictLevel)
theorem waterScopeDesignationAuthorityCase (cityLevel : Bool) : waterScopeDesignationAuthority true cityLevel true = true := by simp [waterScopeDesignationAuthority]
example : waterScopeDesignationAuthority true true false = true := by decide
example : waterScopeDesignationAuthority false true false = false := by decide
```

</details>

> 第三十五条　当检验结果超出水质指标限值时，应立即重复测定，并增加检测频率。水质检测结果连续超标时，卫生健康、生态环境和水行政主管部门应共同会商，查明原因，并按各自职责分工采取有效措施，确保水质达标。

[第 35 条 · 首次检验超标的程序 · 查看 Lean 形式化](商洛市农村居民饮水安全管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次检验超标的程序。检验结果超标时须立即重复测定并增加检测频率 -/
def exceedanceResponseCompliant (limitExceeded repeatedImmediately frequencyIncreased : Bool) : Bool := !limitExceeded || (repeatedImmediately && frequencyIncreased)
theorem exceedanceResponseCompliantCase (repeatedImmediately : Bool) : exceedanceResponseCompliant true repeatedImmediately false = false := by simp [exceedanceResponseCompliant]
example : exceedanceResponseCompliant true true true = true := by decide
example : exceedanceResponseCompliant true true false = false := by decide
```

</details>

### [商洛市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78)

按索引 2025-04-14 公布版本，2025-04-14 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
> 公民、法人和其他组织可以对法规草案或者法规草案审议稿提出书面意见和建议，送法制工作委员会。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](商洛市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

> 第五十一条　市地方性法规，在本市行政区域内适用。

[第 51 条 · 全文 · 查看 Lean 形式化](商洛市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市地方性法规在本市行政区域内适用。 -/
def localRuleTerritorialScope51 (municipalLocalRegulation inMunicipalAdministrativeArea : Bool) : Bool := municipalLocalRegulation && inMunicipalAdministrativeArea
theorem localRuleTerritorialScope51Positive : localRuleTerritorialScope51 true true = true := rfl
example : localRuleTerritorialScope51 true true = true := rfl
example : localRuleTerritorialScope51 true false = false := rfl
```

</details>

> 第七十五条　政府规章的备案审查程序按市人大常委会关于规范性文件备案审查相关规定执行。

[第 75 条 · 全文 · 查看 Lean 形式化](商洛市制定地方性法规条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。政府规章按市人大常委会有关规范性文件备案审查规定执行。 -/
def governmentRuleReview75 (governmentRule filingReview underMunicipalStandingCommitteeNormativeDocumentRules : Bool) : Bool := governmentRule && filingReview && underMunicipalStandingCommitteeNormativeDocumentRules
theorem governmentRuleReview75Positive : governmentRuleReview75 true true true = true := rfl
example : governmentRuleReview75 true true true = true := rfl
example : governmentRuleReview75 true true false = false := rfl
```

</details>

### [商洛市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d)

索引公布日 2024-10-23，施行日 2025-01-01。

> 第十一条　公民应当维护公共环境卫生，积极开展干净商洛建设，自觉遵守下列行为规范：
> （一）维护公共场所干净整洁，爱护、合理使用公共环境卫生设施，文明如厕；
> （二）不得随地吐痰、便溺，不得乱倒垃圾、污水、粪便，不得随意丢弃瓜果皮、包装物、纸屑、口香糖等废弃物；
> （三）不得在树木、地面、建（构）筑物或者楼道、楼梯、电梯、电线杆、户外管线等处随意张贴、涂写、刻画、喷涂；
> （四）在公共场所咳嗽、打喷嚏时应遮掩口鼻，患有流感等传染性呼吸道疾病时或者在传染性呼吸道疾病流行期间应佩戴口罩；
> （五）自觉遵守相关控制吸烟的规定，不在室内公共场所、公共电梯间和公共交通工具内吸烟（含电子烟及其他烟草制品）。在非禁止吸烟场所或区域吸烟时应当合理避让他人，不乱弹烟灰，不乱扔烟头；
> （六）其他应当遵守的公共卫生文明行为规范。

[第 11 条 · 第二项公共卫生规范 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项公共卫生规范。禁止随意丢弃废弃物 -/
def litteringProhibited (discardedWaste discardedIndiscriminately : Bool) : Bool := discardedWaste && discardedIndiscriminately
theorem litteringProhibitedCase (discardedIndiscriminately : Bool) : litteringProhibited false discardedIndiscriminately = false := by simp [litteringProhibited]
example : litteringProhibited true true = true := by decide
example : litteringProhibited true false = false := by decide
```

</details>

> 第十三条　居民应当共同维护社区公共文明，自觉遵守下列文明行为规范：
> （一）文明饲养宠物，做好卫生、防疫、安全、防噪等措施，不得妨碍他人正常生活；不得虐待、伤害、遗弃宠物，不得虐待、伤害无主动物；
> （二）合理使用共用区域，不得乱搭乱建、乱堆乱放，不得私拉电线、缆线、管线，不得在公共绿地开垦私人菜地、养殖家禽家畜；
> （三）采取有效措施避免建（构）筑物或者其他设施的附属物、悬挂物、搁置物掉落造成损害，不得高空抛物，不得在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全、影响市容市貌的物品；
> （四）在室内进行装饰、装修作业，应当遵守国家相关规定，采取噪声控制措施，减轻对周围居民的干扰；室内健身、娱乐活动，应当采取有效措施控制音量，不得影响他人正常生活；
> （五）规范有序停放车辆，不得擅自占用他人车位，不得占用和堵塞安全出口、疏散通道、消防通道、人行通道等公共通道，不得妨碍其他车辆和行人通行，不得影响消防安全；
> （六）规范电动摩托车、电动自行车停放充电，不得在建筑内的公共门厅、疏散走道、连廊、楼梯间、安全出口以及消防车道、消防车登高操作场地停放电动自行车或为电动自行车充电；电动摩托车、电动自行车或动力蓄电池不得上楼入户，不得违反用电安全要求私拉电线和插座为电动摩托车、电动自行车充电；
> （七）其他应当遵守的社区文明行为规范。

[第 13 条 · 第四项室内装修 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项室内装修。室内装饰装修作业应遵守国家相关规定并采取噪声控制措施 -/
def indoorRenovationCompliant (indoorRenovation nationalRulesFollowed noiseControlTaken : Bool) : Bool := !indoorRenovation || (nationalRulesFollowed && noiseControlTaken)
theorem indoorRenovationCompliantCase (nationalRulesFollowed : Bool) : indoorRenovationCompliant true nationalRulesFollowed false = false := by simp [indoorRenovationCompliant]
example : indoorRenovationCompliant true true true = true := by decide
example : indoorRenovationCompliant true true false = false := by decide
```

</details>

> 第十五条　公民应当积极参与生态文明建设，自觉遵守下列行为规范：
> （一）保护秦岭生态环境，严格执行《陕西省秦岭生态环境保护条例》等法律法规，当好秦岭生态卫士，筑牢国家重要生态安全屏障，促进人与自然和谐共生；
> （二）保护大气环境，不得露天焚烧秸秆、树叶、垃圾等产生烟尘污染和有毒有害气体的物质；不得在禁止的时段和区域内燃放烟花爆竹，不得施放孔明灯；
> （三）保护水资源和南水北调中线工程重点水源涵养区，不得向水体排放污染物；不得在禁止区域内从事游泳、洗涤、垂钓和其他可能污染水体的活动；
> （四）保护林木资源，积极参加植树造林、护林防火、养绿护绿等活动；严格保护古树名木、古树后续资源等；
> （五）保护野生动植物及其栖息、生长环境，禁止违法猎捕、运输、交易、食用野生动物，禁止非法采集野生植物；遇到受伤野生动物积极联系相关部门开展救助；不得随意引入、丢弃或放生外来物种；
> （六）保护牛背梁、金丝峡、木王、天竺山等自然保护区、森林公园、风景名胜区、地质公园、湿地公园；
> （七）其他应当遵守的生态文明行为规范。

[第 15 条 · 第三项禁止区域内的活动 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项禁止区域内的活动。不得在禁止区域内游泳、洗涤或垂钓 -/
def waterAreaActivityProhibited (prohibitedArea swimming washing fishing : Bool) : Bool := prohibitedArea && (swimming || washing || fishing)
theorem waterAreaActivityProhibitedCase (swimming washing fishing : Bool) : waterAreaActivityProhibited false swimming washing fishing = false := by simp [waterAreaActivityProhibited]
example : waterAreaActivityProhibited true false true false = true := by decide
example : waterAreaActivityProhibited false true false true = false := by decide
```

</details>

> 第二十条　公民应当文明就医行医，自觉遵守下列行为规范：
> （一）遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，文明候诊，保持诊疗场所的整洁和安静；
> （二）患有传染病的，应当如实向医疗机构提供相关情况，依法配合相关检验检疫、隔离治疗、健康管理等措施；
> （三）尊重和理解医务人员，通过合法途径处理医患纠纷，不得侮辱、威胁、恐吓、故意伤害医务人员，不得扰乱医疗秩序；
> （四）医务人员应当恪守职业道德规范，尊重、关心、爱护患者，依法保护患者隐私和个人信息；
> （五）其他应当遵守的医疗文明行为规范。

[第 20 条 · 第一项候诊与诊疗场所秩序 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项候诊与诊疗场所秩序。应文明候诊并保持诊疗场所整洁和安静 -/
def waitingConductCompliant (civilWaiting cleanPremises quietPremises : Bool) : Bool := civilWaiting && cleanPremises && quietPremises
theorem waitingConductCompliantCase (civilWaiting cleanPremises : Bool) : waitingConductCompliant civilWaiting cleanPremises false = false := by simp [waitingConductCompliant]
example : waitingConductCompliant true true true = true := by decide
example : waitingConductCompliant true true false = false := by decide
```

</details>

> 第二十一条　公民应当文明使用网络，自觉遵守下列行为规范：
> （一）遵守网络安全规则，文明使用网络，理性表达，尊重他人权益，不得使用低俗下流语言；
> （二）不得在网络上攻击、侮辱、诽谤、谩骂、威胁他人或者虚构事实侵犯他人合法权益；
> （三）抵制网络谣言和不良信息，不得编造、散布和传播具有迷信、色情、庸俗、暴力等内容的不良信息及歪曲事实；
> （四）尊重他人隐私，未经授权或同意，不得随意公开或使用他人肖像、身份、家庭住址等个人信息；
> （五）其他应当遵守的网络文明行为规范。

[第 21 条 · 第四项个人信息 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项个人信息。未经授权或同意不得随意公开或使用他人的所列个人信息 -/
def personalInformationConductProhibited (indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized consented : Bool) : Bool := indiscriminateDisclosureOrUse && coveredThirdPartyInformation && !(authorized || consented)
theorem personalInformationConductProhibitedCase (indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized : Bool) : personalInformationConductProhibited indiscriminateDisclosureOrUse coveredThirdPartyInformation authorized true = false := by simp [personalInformationConductProhibited]
example : personalInformationConductProhibited true true false false = true := by decide
example : personalInformationConductProhibited true true false true = false := by decide
```

</details>

> 第二十三条　本市倡导下列文明行为：
> （一）见义勇为，参加抢险救灾、紧急救助，依法制止违法犯罪行为；
> （二）弘扬拥军优属优良传统，关怀、尊重军人军属烈属，积极参与军民共建活动；
> （三）无偿献血，捐献造血干细胞、遗体和人体器官（组织）；
> （四）崇尚科学，尊重知识，增强知识产权保护意识，积极支持和参与科学技术创新、普及活动；
> （五）组织或参与文化教育、生态环保、赛会服务、社会治理、科学普及等各类志愿服务活动；
> （六）组织或参与扶贫济困、扶老助残、救孤助学、赈灾救济、医疗救助等慈善公益活动；
> （七）主动归还遗失物、传播失物认领信息等拾金不昧行为；
> （八）向博物馆、文物馆或者相关部门提供、捐赠文史资料、文物；
> （九）其他有益于促进社会文明的行为规范。

[第 23 条 · 第七项拾金不昧 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项拾金不昧。主动归还遗失物、传播失物认领信息属于本市倡导行为 -/
def lostPropertyConductEncouraged (voluntaryReturn claimNoticeShared : Bool) : Bool := voluntaryReturn || claimNoticeShared
theorem lostPropertyConductEncouragedCase (claimNoticeShared : Bool) : lostPropertyConductEncouraged true claimNoticeShared = true := by simp [lostPropertyConductEncouraged]
example : lostPropertyConductEncouraged false true = true := by decide
example : lostPropertyConductEncouraged false false = false := by decide
```

</details>

> 第三十条　车站、高速公路服务区、医疗机构、旅游景区、公园等公共场所的经营者或管理者，应当设置显著的文明提示，按照相关规定配置无障碍通道及引导标识，合理规划母婴室、第三卫生间以及卫生间男女厕位比例，配备公共饮水设备、爱心座椅、轮椅、急救药品等物品，并加强日常维护管理，保证设施、设备和物品完好可用、整洁有序。

[第 30 条 · 文明提示与无障碍配置 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明提示与无障碍配置。所列公共场所的经营者或管理者应设置显著文明提示，并按规定配置无障碍通道和引导标识 -/
def venueSignageCompliant (coveredOperator conspicuousCivilNotice compliantAccessiblePath compliantGuideSigns : Bool) : Bool := !coveredOperator || (conspicuousCivilNotice && compliantAccessiblePath && compliantGuideSigns)
theorem venueSignageCompliantCase (conspicuousCivilNotice compliantAccessiblePath : Bool) : venueSignageCompliant true conspicuousCivilNotice compliantAccessiblePath false = false := by simp [venueSignageCompliant]
example : venueSignageCompliant true true true true = true := by decide
example : venueSignageCompliant true true true false = false := by decide
```

</details>

> 第三十四条　市、县（区）精神文明建设办公室应建立志愿者礼遇表彰制度，对见义勇为、文明实践志愿服务、慈善公益等文明行为依法给予表彰和奖励。
> 单位和个人应对见义勇为、志愿服务、慈善公益等文明行为实践活动提供便利和帮助。

[第 34 条 · 礼遇表彰制度的主体 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 礼遇表彰制度的主体。市、县（区）精神文明建设办公室应建立志愿者礼遇表彰制度 -/
def recognitionSystemRequired (civilizationOffice cityLevel countyOrDistrictLevel : Bool) : Bool := civilizationOffice && (cityLevel || countyOrDistrictLevel)
theorem recognitionSystemRequiredCase (countyOrDistrictLevel : Bool) : recognitionSystemRequired true true countyOrDistrictLevel = true := by simp [recognitionSystemRequired]
example : recognitionSystemRequired true false true = true := by decide
example : recognitionSystemRequired false true false = false := by decide
```

</details>

> 第三十六条　对于违反本条例规定的不文明行为，相关法律法规未规定行政处罚的，可以由现场管理人员予以劝阻制止或由相关行政执法部门予以批评教育。

[第 36 条 · 未设行政处罚时的现场劝阻 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未设行政处罚时的现场劝阻。违反本条例的行为在相关法律法规未规定行政处罚时，可以由现场管理人员劝阻制止 -/
def onSiteInterventionAvailable (ordinanceViolation administrativePenaltyProvided : Bool) : Bool := ordinanceViolation && !administrativePenaltyProvided
theorem onSiteInterventionAvailableCase (ordinanceViolation : Bool) : onSiteInterventionAvailable ordinanceViolation true = false := by simp [onSiteInterventionAvailable]
example : onSiteInterventionAvailable true false = true := by decide
example : onSiteInterventionAvailable true true = false := by decide
```

</details>

> 第三十七条　违反本条例相关规定，不听从劝阻，拒不配合或者以辱骂、威胁、侮辱、推搡、殴打等方式打击报复劝阻人或投诉人、举报人的，依照相关法律法规予以处理，构成违反治安管理行为的，由公安机关给予治安处罚；情节严重，构成犯罪的，依法追究刑事责任。

[第 37 条 · 治安处罚的适用条件 · 查看 Lean 形式化](商洛市文明行为促进条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安处罚的适用条件。该条所指行为构成违反治安管理行为的，由公安机关给予治安处罚 -/
def publicOrderPenaltyApplies (coveredArticleConduct publicOrderViolation : Bool) : Bool := coveredArticleConduct && publicOrderViolation
theorem publicOrderPenaltyAppliesCase (coveredArticleConduct : Bool) : publicOrderPenaltyApplies coveredArticleConduct false = false := by simp [publicOrderPenaltyApplies]
example : publicOrderPenaltyApplies true true = true := by decide
example : publicOrderPenaltyApplies true false = false := by decide
```

</details>

### [商洛市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09)

索引公布日 2024-01-02，施行日 2024-05-01。

> 第三条　海绵城市建设管理应遵循政府主导、社会参与，生态优先、自然循环，规划引领、统筹推进的原则。

[第 3 条 · 建设管理原则 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设管理原则。建设管理须同时体现政府主导、社会参与、生态优先、自然循环、规划引领和统筹推进。 -/
def followsPrinciples (governmentLed participation ecology naturalCycle planning coordination : Bool) : Bool :=
  governmentLed && participation && ecology && naturalCycle && planning && coordination
theorem principles_require_public_participation (g e n p c : Bool) :
    followsPrinciples g false e n p c = false := by simp [followsPrinciples]
example : followsPrinciples true true true true true true = true := by decide
example : followsPrinciples true true true true false true = false := by decide
```

</details>

> 第十一条　新建、改建、扩建城市建设工程项目，应按照下列规定配套建设海绵城市设施：
> （一）海绵城市建设应当优先使用屋顶绿化、透水铺装、下沉式绿地、生物滞留带等绿色设施。不具备使用绿色设施条件的，可以使用雨水调蓄池等设施，但是应当在设计文件中予以说明；
> （二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；
> （三）城市公园和绿地建设应当采取雨水花园、下凹式绿地、人工湿地等低影响开发措施，结合公园浇洒用水需求合理开展雨水回用，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间；
> （四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；
> （五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施，改善城市水环境质量。

[第 11 条 · 绿色设施优先及设计说明 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色设施优先及设计说明。新建、改建、扩建工程不能使用绿色设施而使用替代设施的，应在设计文件中说明。 -/
def designExplanationRequired (covered greenFeasible usesAlternative : Bool) : Bool :=
  covered && !greenFeasible && usesAlternative

def satisfiesDesignExplanation (covered greenFeasible usesAlternative explained : Bool) : Bool :=
  !designExplanationRequired covered greenFeasible usesAlternative || explained

theorem alternative_requires_design_explanation (explained : Bool) :
    satisfiesDesignExplanation true false true explained = explained := by rfl
example : satisfiesDesignExplanation true false true true = true := by decide
example : satisfiesDesignExplanation true false true false = false := by decide
```

</details>

> 第十八条　海绵城市设施运营维护责任主体应当建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对海绵设施进行巡查、维修和养护，确保设施正常运行。
> 因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任主体应当按照海绵城市建设标准予以恢复。

[第 18 条 · 设施维护及恢复 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施维护及恢复。运营维护责任主体须建立制度和规程、配备专人并定期巡查维修养护。维护不当导致设施损坏或失灵时，须按建设标准恢复。 -/
def maintenanceArranged (system procedures designatedPersonnel recurringInspectionRepairCare : Bool) : Bool :=
  system && procedures && designatedPersonnel && recurringInspectionRepairCare

def restoreToConstructionStandard (improperMaintenance damaged functionLost : Bool) : Bool :=
  improperMaintenance && (damaged || functionLost)

theorem functional_failure_requires_restoration (damaged : Bool) :
    restoreToConstructionStandard true damaged true = true := by cases damaged <;> decide
example : restoreToConstructionStandard true true false = true := by decide
example : restoreToConstructionStandard false true true = false := by decide
```

</details>

> 第二十九条　任何单位和个人有权对海绵城市建设活动进行监督，发现违反本条例规定的行为，可以向相关行业主管部门、各级纪检监察机关依法进行举报。

[第 29 条 · 监督举报 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督举报。任何单位和个人均可监督海绵城市建设活动，发现违反本条例行为可向相关行业主管部门或纪检监察机关依法举报。 -/
inductive ReportRecipient where
  | relevantIndustryAuthority | disciplinarySupervisionAuthority | other

def mayReport (observedViolation : Bool) (recipient : ReportRecipient) : Bool :=
  observedViolation && match recipient with
  | .relevantIndustryAuthority | .disciplinarySupervisionAuthority => true
  | .other => false

theorem violation_may_be_reported_to_supervision :
    mayReport true .disciplinarySupervisionAuthority = true := by decide
example : mayReport true .relevantIndustryAuthority = true := by decide
example : mayReport true .other = false := by decide
```

</details>

> 第三十条　违反本条例第十条第三款规定，施工单位在施工中偷工减料的，使用不合格的建筑材料、建筑构配件和设备的，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。

[第 30 条 · 施工违规的罚款比例 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工违规的罚款比例。所列施工违规行为适用工程合同价款百分之二以上百分之四以下罚款。 -/
def fineWithinRange (contractPrice fine : Nat) : Prop :=
  2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem two_percent_is_within_fine_range (priceInHundreds : Nat) :
    fineWithinRange (100 * priceInHundreds) (2 * priceInHundreds) := by
  unfold fineWithinRange
  omega
example : fineWithinRange 10000 400 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 10000 401 := by unfold fineWithinRange; decide
```

</details>

> 第三十三条　本条例相关用语的含义：
> （一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
> （二）海绵城市设施，是指通过“渗、滞、蓄、净、用、排”等形式，采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> 1.透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
> 2.湿塘、蓄水池、雨水罐等集蓄利用设施；
> 3.调节塘、调节池等调节设施；
> 4.植草沟、渗管、渗渠等转输设施；
> 5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。

[第 33 条 · 雨水年径流总量控制率 · 查看 Lean 形式化](商洛市海绵城市建设管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雨水年径流总量控制率。以得到控制的年均降雨量为分子、年均降雨总量为分母，分母为零时模型不返回比值。 -/
def annualRunoffControlRatio (controlled total : Nat) : Option (Nat × Nat) :=
  if total = 0 then none else some (controlled, total)

theorem zero_total_has_no_ratio (controlled : Nat) :
    annualRunoffControlRatio controlled 0 = none := by rfl
example : annualRunoffControlRatio 8 10 = some (8, 10) := by decide
example : annualRunoffControlRatio 8 0 ≠ some (8, 0) := by decide
```

</details>

### [商洛市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第一条　为了加强烟花爆竹燃放管理，保护和改善生态环境，防治大气污染，保障公共安全和人身、财产安全，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境事项 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境事项。目的包括保护和改善生态环境以及防治大气污染 -/
def environmentalPurpose (protectEcology preventAirPollution : Bool) : Bool := protectEcology || preventAirPollution
theorem environmentalPurposeCase (preventAirPollution : Bool) : environmentalPurpose true preventAirPollution = true := by simp [environmentalPurpose]
example : environmentalPurpose false true = true := by decide
example : environmentalPurpose false false = false := by decide
```

</details>

> 第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。

[第 3 条 · 定义中的成品分支 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的成品分支。烟花爆竹制品纳入条例对烟花爆竹的定义 -/
def fireworkArticleCovered (finishedArticle coveredProductionItem : Bool) : Bool := finishedArticle || coveredProductionItem
theorem fireworkArticleCoveredCase (coveredProductionItem : Bool) : fireworkArticleCovered true coveredProductionItem = true := by simp [fireworkArticleCovered]
example : fireworkArticleCovered true false = true := by decide
example : fireworkArticleCovered false false = false := by decide
```

</details>

> 第六条　机关、企事业单位、社会团体、业主委员会、物业服务企业和其他组织应当协助做好烟花爆竹燃放管理工作。
> 无民事行为能力人、限制民事行为能力人的监护人应当加强对被监护人燃放烟花爆竹的教育和监管。
> 广播、电视、报刊、网络等新闻媒体，应当做好烟花爆竹燃放管理的宣传教育工作。

[第 6 条 · 媒体宣传教育 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体宣传教育。广播、电视、报刊、网络等新闻媒体负有宣传教育义务 -/
def mediaOutreachRequired (newsOutlet isManagementOutreach : Bool) : Bool := newsOutlet && isManagementOutreach
theorem mediaOutreachRequiredCase (isManagementOutreach : Bool) : mediaOutreachRequired false isManagementOutreach = false := by simp [mediaOutreachRequired]
example : mediaOutreachRequired true true = true := by decide
example : mediaOutreachRequired false true = false := by decide
```

</details>

> 第七条　本市商州区G40高速引线以西，环南路北段（环西路）以东，龟山山脊线向东延伸至商鞅大道以北，环城北路以南区域以内禁止燃放烟花爆竹。
> 前款规定区域外，市、县（区）人民政府可以根据城市发展实际适时确定禁止燃放区域并向社会公告，同时报送同级人大常委会备案。

[第 7 条 · 另定禁放区域的手续 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 另定禁放区域的手续。在第一款区域之外另设禁放区时，应当向社会公告并向同级人大常委会备案 -/
def outsideBanProcedureComplete (outsideFixedArea publicNotice sameLevelFiling : Bool) : Bool := outsideFixedArea && publicNotice && sameLevelFiling
theorem outsideBanProcedureCompleteCase (outsideFixedArea publicNotice : Bool) : outsideBanProcedureComplete outsideFixedArea publicNotice false = false := by simp [outsideBanProcedureComplete]
example : outsideBanProcedureComplete true true true = true := by decide
example : outsideBanProcedureComplete true true false = false := by decide
```

</details>

> 第八条　禁止在本条例第七条规定区域以外的下列地点燃放烟花爆竹：
> （一）国家机关、重要军事设施；
> （二）医疗机构、学校、幼儿园、养老机构；
> （三）博物馆、文物保护单位、历史建筑保护范围；
> （四）旅游景点、饮用水水源地；
> （五）商场、市场、广场、宾馆、影剧院、网吧、书店、图书馆、展览馆、体育馆、娱乐场所等人员密集场所；
> （六）车站、机场等交通枢纽，轨道交通以及铁路线路安全保护区，机动车停车场；
> （七）城市道路、高架路、过街天桥、立交桥、隧道、地下通道以及其他地下空间；
> （八）建筑物、构筑物的走廊、楼梯、屋顶、阳台、窗口；
> （九）易燃易爆物品生产、储存、销售、使用场所及其外部安全距离区以内；
> （十）输变电、燃气、燃油设施安全保护区内；
> （十一）公园、山林、草原、湿地、绿地、苗圃等自然生态保护区和重点防火区；
> （十二）其他禁止燃放烟花爆竹的地点。

[第 8 条 · 第二、三项所列地点 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三项所列地点。第七条区域以外的学校或博物馆适用本条地点禁放规定 -/
def schoolMuseumBanApplies (outsideArticleSeven school museum : Bool) : Bool := outsideArticleSeven && (school || museum)
theorem schoolMuseumBanAppliesCase (school : Bool) : schoolMuseumBanApplies true school true = true := by simp [schoolMuseumBanApplies]
example : schoolMuseumBanApplies true true false = true := by decide
example : schoolMuseumBanApplies true false false = false := by decide
```

</details>

> 第九条　在禁放区以外，禁止在下列时段内燃放烟花爆竹：
> （一）高考、中考期间；
> （二）重污染天气预警期间；
> （三）市、县（区）人民政府发布的重大活动保障期间。

[第 9 条 · 禁放区外的考试时段 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区外的考试时段。在禁放区外，高考或中考期间触发本条时段禁放规定 -/
def examPeriodBanApplies (outsideBanArea collegeExam highSchoolExam : Bool) : Bool := outsideBanArea && (collegeExam || highSchoolExam)
theorem examPeriodBanAppliesCase (collegeExam : Bool) : examPeriodBanApplies true collegeExam true = true := by simp [examPeriodBanApplies]
example : examPeriodBanApplies true true false = true := by decide
example : examPeriodBanApplies false true true = false := by decide
```

</details>

> 第十条　除本条例第七条、第八条规定的区域和地点外，市、县（区）人民政府可以确定限制燃放烟花爆竹区域并向社会公告，同时报送同级人大常委会备案。

[第 10 条 · 限制燃放区域设定手续 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制燃放区域设定手续。在第七、八条区域和地点外划定限放区时，应当向社会公告并向同级人大常委会备案 -/
def restrictionProcedureComplete (outsideProhibitedSites publicNotice sameLevelFiling : Bool) : Bool := outsideProhibitedSites && publicNotice && sameLevelFiling
theorem restrictionProcedureCompleteCase (outsideProhibitedSites sameLevelFiling : Bool) : restrictionProcedureComplete outsideProhibitedSites false sameLevelFiling = false := by simp [restrictionProcedureComplete]
example : restrictionProcedureComplete true true true = true := by decide
example : restrictionProcedureComplete true false true = false := by decide
```

</details>

> 第十一条　在限制燃放烟花爆竹区域，允许燃放烟花爆竹的时间为农历除夕至正月初五和元宵节，其他时间不得燃放烟花爆竹。

[第 11 条 · 限放区内的节日时段 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限放区内的节日时段。限放区内的本条许可时段是除夕至正月初五和元宵节 -/
def restrictedAreaFestivalWindow (restrictedArea eveThroughFifth lanternFestival : Bool) : Bool := restrictedArea && (eveThroughFifth || lanternFestival)
theorem restrictedAreaFestivalWindowCase (eveThroughFifth : Bool) : restrictedAreaFestivalWindow true eveThroughFifth true = true := by simp [restrictedAreaFestivalWindow]
example : restrictedAreaFestivalWindow true true false = true := by decide
example : restrictedAreaFestivalWindow true false false = false := by decide
```

</details>

> 第十三条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安部门提出申请，依法取得《焰火燃放许可证》后，按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。

[第 13 条 · 大型焰火活动申请手续 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型焰火活动申请手续。主办单位按分级管理规定向公安部门申请并取得许可证 -/
def largeDisplayLicenseProcedure (appliedToCompetentPolice permitObtained : Bool) : Bool := appliedToCompetentPolice && permitObtained
theorem largeDisplayLicenseProcedureCase (appliedToCompetentPolice : Bool) : largeDisplayLicenseProcedure appliedToCompetentPolice false = false := by simp [largeDisplayLicenseProcedure]
example : largeDisplayLicenseProcedure true true = true := by decide
example : largeDisplayLicenseProcedure true false = false := by decide
```

</details>

> 第十八条　违反本条例第十四条规定，提供庆典、婚庆、殡仪、宴席、物业等服务的经营者和机动车销售企业，未履行告知、劝阻或者报告义务，发生燃放烟花爆竹行为的，由公安机关予以警告。

[第 18 条 · 警告触发条件 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警告触发条件。列举经营主体未履行第十四条适用义务并发生燃放行为时由公安机关予以警告 -/
def operatorWarningTriggered (coveredOperator dutyOmitted dischargeOccurred : Bool) : Bool := coveredOperator && dutyOmitted && dischargeOccurred
theorem operatorWarningTriggeredCase (coveredOperator dutyOmitted : Bool) : operatorWarningTriggered coveredOperator dutyOmitted false = false := by simp [operatorWarningTriggered]
example : operatorWarningTriggered true true true = true := by decide
example : operatorWarningTriggered true true false = false := by decide
```

</details>

> 第十九条　公安等行政管理部门及其工作人员，在烟花爆竹燃放管理工作中有下列行为之一的，由其上级部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）违法实施行政许可的；
> （二）不受理、不及时核查处理举报的；
> （三）不依法查处违法燃放烟花爆竹的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的。

[第 19 条 · 责令改正的报告处理分支 · 查看 Lean 形式化](商洛市烟花爆竹燃放管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正的报告处理分支。管理部门及其工作人员不受理或不及时核查处理举报时，由上级部门或者监察机关责令改正 -/
def reportHandlingCorrection (managementActor rejectedReport delayedReportReview : Bool) : Bool := managementActor && (rejectedReport || delayedReportReview)
theorem reportHandlingCorrectionCase (rejectedReport : Bool) : reportHandlingCorrection true rejectedReport true = true := by simp [reportHandlingCorrection]
example : reportHandlingCorrection true true false = true := by decide
example : reportHandlingCorrection true false false = false := by decide
```

</details>

### [商洛市陕南民歌保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0)

索引公布日 2024-12-04，施行日 2025-03-01。

> 第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。

[第 4 条 · 保护传承发展原则 · 查看 Lean 形式化](商洛市陕南民歌保护传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护传承发展原则。保护传承发展须坚持党的领导、政府主导、社会参与、区域协作、依法保障。 -/
def followsProtectionPrinciples (partyLeadership governmentLeadership participation regionalCollaboration legalSafeguards : Bool) : Bool :=
  partyLeadership && governmentLeadership && participation && regionalCollaboration && legalSafeguards

theorem principles_require_regional_collaboration (p g s l : Bool) :
    followsProtectionPrinciples p g s false l = false := by
  simp [followsProtectionPrinciples]
example : followsProtectionPrinciples true true true true true = true := by decide
example : followsProtectionPrinciples true false true true true = false := by decide
```

</details>

> 第十一条　市文化主管部门应当建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播。
> 陕南民歌档案及相关数据信息应当公开，便于公众查阅，依法应当保密的除外。

[第 11 条 · 数据库和档案公开 · 查看 Lean 形式化](商洛市陕南民歌保护传承发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数据库和档案公开。市文化主管部门须建立资源数据库及共享交流平台。档案和相关数据原则上公开，依法保密的除外。 -/
def infrastructureEstablished (database sharingPlatform : Bool) : Bool :=
  database && sharingPlatform

def archiveDisclosureRequired (archiveOrRelatedData legallyConfidential : Bool) : Bool :=
  archiveOrRelatedData && !legallyConfidential

theorem confidential_archive_is_exempt (covered : Bool) :
    archiveDisclosureRequired covered true = false := by cases covered <;> decide
example : archiveDisclosureRequired true false = true := by decide
example : archiveDisclosureRequired false false = false := by decide
```

</details>

> 第十三条　市、县（区）教育主管部门应当会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动。
> 市、县（区）教育主管部门可以根据实际情况，将陕南民歌列入音乐教师岗前培训内容，推动陕南民歌后备人才培养。
> 支持相关高等学校、职业学校建设陕南民歌人才培养基地。鼓励陕南民歌表演团体和高等学校、职业学校开展人才联合培养。支持有条件的陕南民歌表演团体开展培训活动。

[第 13 条 · 教育普及与教师培训 · 查看 Lean 形式化](商洛市陕南民歌保护传承发展条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育普及与教师培训。市、县（区）教育主管部门应会同文化主管部门开展普及，并可根据实际情况将民歌列入音乐教师岗前培训。 -/
structure EducationProgram where
  culturalDepartmentParticipates : Bool
  outreachConducted : Bool
  includedInTeacherTraining : Bool

def jointOutreachFulfilled (program : EducationProgram) : Bool :=
  program.culturalDepartmentParticipates && program.outreachConducted

theorem joint_outreach_can_be_met_without_training :
    jointOutreachFulfilled ⟨true, true, false⟩ = true := by decide
example : jointOutreachFulfilled ⟨true, true, true⟩ = true := by decide
example : jointOutreachFulfilled ⟨false, true, true⟩ = false := by decide
```

</details>

> 第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。

[第 18 条 · 参与及税收优惠 · 查看 Lean 形式化](商洛市陕南民歌保护传承发展条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与及税收优惠。公民、法人和其他组织以捐赠、资助等方式参与保护传承发展的，税收优惠依法适用。 -/
def eligibleForTaxBenefit (participates satisfiesTaxLaw : Bool) : Bool :=
  participates && satisfiesTaxLaw

theorem tax_benefit_requires_legal_conditions (participates : Bool) :
    eligibleForTaxBenefit participates false = false := by cases participates <;> decide
example : eligibleForTaxBenefit true true = true := by decide
example : eligibleForTaxBenefit false true = false := by decide
```

</details>

### [商洛市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc)

索引公布日 2024-12-04。

> 第二十八条　本条例自2025年4月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250401 day

theorem boundary : ¬ started 20250331 ∧ started 20250401 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [商洛市住宅物业管理条例](原文/商洛市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [10](商洛市住宅物业管理条例.lean#L11) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 日数余量](条文补录001.lean#L35) · [第 24 条 · 分项义务](条文补录301.lean#L52) · [第 25 条 · 分项禁止](条文补录301.lean#L76) · [第 26 条 · 任一情形](条文补录001.lean#L52) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 28 条 · 日数余量](条文补录001.lean#L71) · [第 29 条 · 任一情形](条文补录001.lean#L87) · [第 30 条 · 公示公开要求](条文补录2401.lean#L11) · [第 31 条 · 日数余量](条文补录001.lean#L104) · [第 32 条 · 可选行为记录](条文补录9901.lean#L12) · [第 33 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 34 条 · 条件许可行为](条文补录901.lean#L25) · [第 35 条 · 并列三项任务](条文补录1101.lean#L13) · [第 36 条 · 听取职责核对](条文补录2801.lean#L13) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L16) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L118) · [第 42 条 · 日数余量](条文补录001.lean#L147) · [第 43 条 · 义务](行为规范001.lean#L20) · [第 44 条 · 日数余量](条文补录001.lean#L169) · [45](商洛市住宅物业管理条例.lean#L23) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 制定编制主体](条文补录2201.lean#L12) · [第 48 条 · 阶段义务](条文补录501.lean#L15) · [49](商洛市住宅物业管理条例.lean#L40) · [第 50 条 · 禁止行为](条文补录001.lean#L197) · [第 51 条 · 义务](行为规范001.lean#L24) · [52](商洛市住宅物业管理条例.lean#L58) · [第 53 条 · 义务](行为规范001.lean#L28) · [第 54 条 · 日数余量](条文补录001.lean#L218) · [第 55 条 · 日数余量](条文补录001.lean#L234) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 57 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 58 条 · 前件合读与行使权利](条文补录15301.lean#L11) · [第 59 条 · 分句条件义务](条文补录601.lean#L27) · [第 60 条 · 义务](行为规范001.lean#L32) · [第 61 条 · 条件义务](条文补录401.lean#L41) · [第 62 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 63 条 · 义务](行为规范001.lean#L36) · [第 64 条 · 可选委托记录](条文补录9901.lean#L31) · [第 65 条 · 条件义务](条文补录401.lean#L54) · [第 66 条 · 条件义务](条文补录401.lean#L67) · [第 67 条 · 条件义务](条文补录401.lean#L80) · [第 68 条 · 义务](行为规范001.lean#L40) · [第 69 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [70](商洛市住宅物业管理条例.lean#L74) · [第 71 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 72 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 73 条 · 分项义务](条文补录301.lean#L95) · [第 74 条 · 分项义务](条文补录301.lean#L116) · [第 75 条 · 分项义务](条文补录301.lean#L141) · [76](商洛市住宅物业管理条例.lean#L91) · [第 77 条 · 工作日数余量](条文补录001.lean#L254) · [第 78 条 · 罚款区间](条文补录001.lean#L269) · [第 79 条 · 罚款区间](条文补录001.lean#L282) · [第 80 条 · 罚款区间](条文补录001.lean#L295) · [81](商洛市住宅物业管理条例.lean#L114) · [第 82 条 · 及时办理](条文补录1201.lean#L13) · [第 83 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 84 条 · 另有规定援引核对](条文补录8001.lean#L11) · [85](商洛市住宅物业管理条例.lean#L124) · [第 86 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 87 条 · 义务](行为规范001.lean#L44) · [第 88 条 · 何时开始施行](条文补录14401.lean#L14) |
| [商洛市养犬管理条例](原文/商洛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [4](商洛市养犬管理条例.lean#L11) · [第 5 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 6 条 · 日数余量](条文补录001.lean#L308) · [7](商洛市养犬管理条例.lean#L34) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 日数余量](条文补录001.lean#L322) · [第 11 条 · 全部条件](条文补录001.lean#L336) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [13](商洛市养犬管理条例.lean#L48) · [第 14 条 · 工作日数余量](条文补录001.lean#L353) · [第 15 条 · 制度运行与推行核对](条文补录14804.lean#L11) · [16](商洛市养犬管理条例.lean#L66) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 数量上限](条文补录101.lean#L13) · [第 20 条 · 实际情况和需要核对](条文补录14801.lean#L11) · [21](商洛市养犬管理条例.lean#L83) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 26 条 · 罚款区间](条文补录001.lean#L369) · [第 27 条 · 罚款区间](条文补录001.lean#L382) · [第 28 条 · 罚款区间](条文补录001.lean#L395) · [第 29 条 · 罚款区间](条文补录001.lean#L408) · [第 30 条 · 罚款区间](条文补录001.lean#L421) · [第 31 条 · 罚款区间](条文补录001.lean#L437) · [第 32 条 · 罚款区间](条文补录001.lean#L450) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 立即办理](条文补录1201.lean#L39) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 期限余量](数值规则.lean#L27) · [第 38 条 · 何时开始施行](条文补录001.lean#L463) |
| [商洛市农村居民饮水安全管理条例](原文/商洛市农村居民饮水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14803.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 配合职责核对](条文补录2801.lean#L26) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 组织活动](条文补录1701.lean#L25) · [11](商洛市农村居民饮水安全管理条例.lean#L11) · [12](商洛市农村居民饮水安全管理条例.lean#L21) · [第 13 条 · 分项禁止](条文补录301.lean#L177) · [第 14 条 · 分项禁止](条文补录301.lean#L199) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 17 条 · 会同办理](条文补录1201.lean#L52) · [18](商洛市农村居民饮水安全管理条例.lean#L40) · [第 19 条 · 规定要求核对](条文补录1401.lean#L13) · [第 20 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L51) · [23](商洛市农村居民饮水安全管理条例.lean#L51) · [第 24 条 · 禁止](行为规范001.lean#L55) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L222) · [第 27 条 · 分项义务](条文补录301.lean#L246) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 分项义务](条文补录301.lean#L268) · [第 30 条 · 义务](行为规范001.lean#L59) · [第 31 条 · 决定审批主体](条文补录2201.lean#L25) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 33 条 · 义务](行为规范001.lean#L63) · [第 34 条 · 比例下限](条文补录101.lean#L29) · [35](商洛市农村居民饮水安全管理条例.lean#L68) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 37 条 · 会同办理](条文补录1201.lean#L65) · [第 38 条 · 罚款区间](条文补录001.lean#L476) · [第 39 条 · 罚款区间](数值规则.lean#L40) · [第 40 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L490) · [第 42 条 · 罚款区间](条文补录001.lean#L507) · [第 43 条 · 罚款区间](条文补录001.lean#L525) · [第 44 条 · 分句条件义务](条文补录601.lean#L79) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 法律法规转致](条文补录1001.lean#L39) · [第 47 条 · 何时开始施行](条文补录14201.lean#L14) |
| [商洛市制定地方性法规条例](原文/商洛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 决定审批主体](条文补录2201.lean#L38) · [第 11 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 13 条 · 派员职责核对](条文补录2801.lean#L52) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 报告报送要求](条文补录2401.lean#L24) · [第 17 条 · 决定审批主体](条文补录2201.lean#L51) · [第 18 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 19 条 · 过半数](条文补录101.lean#L44) · [第 20 条 · 公告发布主体](条文补录2201.lean#L64) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 24 条 · 可选办理方式](条文补录3101.lean#L40) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 可选行为记录](条文补录9901.lean#L50) · [第 27 条 · 可选行为记录](条文补录9901.lean#L69) · [第 28 条 · 文件送达要求](条文补录2401.lean#L37) · [第 29 条 · 派员职责核对](条文补录2801.lean#L65) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 报告报送要求](条文补录2401.lean#L50) · [32](商洛市制定地方性法规条例.lean#L13) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 过半数](条文补录101.lean#L57) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 公告发布主体](条文补录2201.lean#L77) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 41 条 · 及时办理](条文补录1201.lean#L78) · [第 42 条 · 及时办理](条文补录1201.lean#L91) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 45 条 · 制定编制主体](条文补录2201.lean#L90) · [第 46 条 · 过半数](条文补录101.lean#L72) · [第 47 条 · 公告发布主体](条文补录2201.lean#L103) · [第 48 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 49 条 · 公示公开要求](条文补录2401.lean#L63) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [51](商洛市制定地方性法规条例.lean#L45) · [第 52 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L8) · [第 53 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 54 条 · 及时办理](条文补录1201.lean#L104) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 56 条 · 制定编制主体](条文补录2201.lean#L116) · [第 57 条 · 督促职责核对](条文补录2801.lean#L78) · [第 58 条 · 义务](行为规范001.lean#L70) · [第 59 条 · 并列行为核对](条文补录2301.lean#L26) · [第 60 条 · 日数余量](条文补录001.lean#L542) · [第 61 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 62 条 · 清单义务适用](条文补录2001.lean#L13) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 64 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 65 条 · 数量下限](条文补录101.lean#L85) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 67 条 · 条件义务](条文补录401.lean#L132) · [第 68 条 · 阶段义务](条文补录501.lean#L41) · [第 69 条 · 义务](行为规范001.lean#L74) · [第 70 条 · 可选办理方式](条文补录3101.lean#L68) · [第 71 条 · 义务](行为规范001.lean#L78) · [第 72 条 · 义务](行为规范001.lean#L82) · [第 73 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [75](商洛市制定地方性法规条例.lean#L55) · [第 76 条 · 何时开始施行](条文补录14201.lean#L28) |
| [商洛市文明行为促进条例](原文/商洛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [11](商洛市文明行为促进条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L157) · [13](商洛市文明行为促进条例.lean#L27) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [15](商洛市文明行为促进条例.lean#L44) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [20](商洛市文明行为促进条例.lean#L61) · [21](商洛市文明行为促进条例.lean#L76) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [23](商洛市文明行为促进条例.lean#L91) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L130) · [30](商洛市文明行为促进条例.lean#L110) · [第 31 条 · 开展活动](条文补录1701.lean#L64) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L170) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [34](商洛市文明行为促进条例.lean#L120) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L54) · [36](商洛市文明行为促进条例.lean#L131) · [37](商洛市文明行为促进条例.lean#L141) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 何时开始施行](条文补录001.lean#L783) |
| [商洛市海绵城市建设管理条例](原文/商洛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [3](商洛市海绵城市建设管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 会同办理](条文补录1201.lean#L130) · [第 8 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L197) · [11](商洛市海绵城市建设管理条例.lean#L23) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L81) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 14 条 · 组织活动](条文补录1701.lean#L77) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 17 条 · 及时办理](条文补录1201.lean#L143) · [18](商洛市海绵城市建设管理条例.lean#L44) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 禁止行为](条文补录001.lean#L796) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 22 条 · 并列两项任务](条文补录1101.lean#L65) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 24 条 · 组织活动](条文补录1701.lean#L90) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L60) · [29](商洛市海绵城市建设管理条例.lean#L61) · [30](商洛市海绵城市建设管理条例.lean#L79) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L68) · [33](商洛市海绵城市建设管理条例.lean#L94) · [第 34 条 · 何时开始施行](条文补录001.lean#L813) |
| [商洛市烟花爆竹燃放管理条例](原文/商洛市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1) | 22 | [1](商洛市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L323) · [3](商洛市烟花爆竹燃放管理条例.lean#L21) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 并列义务](条文补录401.lean#L210) · [6](商洛市烟花爆竹燃放管理条例.lean#L31) · [7](商洛市烟花爆竹燃放管理条例.lean#L43) · [8](商洛市烟花爆竹燃放管理条例.lean#L54) · [9](商洛市烟花爆竹燃放管理条例.lean#L76) · [10](商洛市烟花爆竹燃放管理条例.lean#L89) · [11](商洛市烟花爆竹燃放管理条例.lean#L99) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [13](商洛市烟花爆竹燃放管理条例.lean#L109) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 罚款区间](条文补录001.lean#L826) · [第 17 条 · 罚款区间](数值规则.lean#L83) · [18](商洛市烟花爆竹燃放管理条例.lean#L119) · [19](商洛市烟花爆竹燃放管理条例.lean#L129) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 法律法规转致](条文补录1001.lean#L104) · [第 22 条 · 何时开始施行](条文补录14401.lean#L28) |
| [商洛市陕南民歌保护传承发展条例](原文/商洛市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L80) · [4](商洛市陕南民歌保护传承发展条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 9 条 · 编制文件](条文补录1601.lean#L116) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [11](商洛市陕南民歌保护传承发展条例.lean#L25) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [13](商洛市陕南民歌保护传承发展条例.lean#L42) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 15 条 · 分项义务](条文补录301.lean#L339) · [第 16 条 · 加强工作](条文补录1701.lean#L116) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L143) · [18](商洛市陕南民歌保护传承发展条例.lean#L62) · [第 19 条 · 组织活动](条文补录1701.lean#L129) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 主体许可行为](条文补录901.lean#L77) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 28 条 · 何时开始施行](条文补录001.lean#L842) |
| [商洛市城市排水管理条例](原文/商洛市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L89) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 期限余量](数值规则.lean#L55) · [第 16 条 · 办理管理主体](条文补录2201.lean#L129) · [第 17 条 · 另有约定例外核对](条文补录8001.lean#L26) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L93) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L97) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 25 条 · 并列两项任务](条文补录1101.lean#L52) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 28 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 29 条 · 罚款区间](条文补录001.lean#L555) · [第 30 条 · 罚款区间](条文补录001.lean#L568) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录14201.lean#L45) |
| [商洛市大气污染防治条例](原文/商洛市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 规定要求核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L104) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 条件权利行使](条文补录901.lean#L38) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L108) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 12 条 · 加强工作](条文补录1701.lean#L51) · [第 13 条 · 层级职责核对](条文补录4701.lean#L43) · [第 14 条 · 义务](行为规范001.lean#L112) · [第 15 条 · 主体权利行使](条文补录901.lean#L51) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [第 17 条 · 登记备案要求](条文补录2401.lean#L76) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 23 条 · 明示途径核对](条文补录2701.lean#L25) · [第 24 条 · 鼓励职责核对](条文补录2801.lean#L104) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 义务](行为规范001.lean#L116) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 条件禁止](条文补录401.lean#L171) · [第 31 条 · 分句条件禁止](条文补录601.lean#L105) · [第 32 条 · 分句条件义务](条文补录601.lean#L118) · [第 33 条 · 义务](行为规范001.lean#L120) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 35 条 · 义务](行为规范001.lean#L124) · [第 36 条 · 分句条件义务](条文补录601.lean#L131) · [第 37 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 40 条 · 义务](行为规范001.lean#L128) · [第 41 条 · 义务](行为规范001.lean#L132) · [第 42 条 · 义务](行为规范001.lean#L136) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 45 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 49 条 · 义务](行为规范001.lean#L140) · [第 50 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 51 条 · 并列义务](条文补录401.lean#L184) · [第 52 条 · 罚款区间](条文补录001.lean#L582) · [第 53 条 · 罚款区间](条文补录001.lean#L596) · [第 54 条 · 罚款区间](条文补录001.lean#L610) · [第 55 条 · 罚款区间](条文补录001.lean#L623) · [第 56 条 · 任一情形](条文补录001.lean#L637) · [第 57 条 · 倍数罚款](条文补录101.lean#L97) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 59 条 · 罚款区间](条文补录001.lean#L654) · [第 60 条 · 罚款区间](条文补录001.lean#L671) · [第 61 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 63 条 · 责令事项核对](条文补录2601.lean#L12) · [第 64 条 · 罚款区间](条文补录001.lean#L692) · [第 65 条 · 罚款区间](条文补录001.lean#L708) · [第 66 条 · 罚款区间](条文补录001.lean#L721) · [第 67 条 · 罚款区间](条文补录001.lean#L742) · [第 68 条 · 罚款区间](条文补录001.lean#L756) · [第 69 条 · 罚款区间](条文补录001.lean#L770) · [第 70 条 · 罚款区间](数值规则.lean#L69) · [第 71 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 72 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 73 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 74 条 · 何时开始施行](条文补录14201.lean#L59) |
| [商洛市非物质文化遗产保护条例](原文/商洛市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 决定审批主体](条文补录2201.lean#L142) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 日数余量](条文补录001.lean#L855) · [第 9 条 · 并列两项任务](条文补录1101.lean#L91) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 并列三项任务](条文补录1101.lean#L104) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 组织职责核对](条文补录2801.lean#L156) · [第 16 条 · 并列义务](条文补录401.lean#L249) · [第 17 条 · 并列两项任务](条文补录1101.lean#L117) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 22 条 · 并列两项任务](条文补录1101.lean#L130) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 24 条 · 组织活动](条文补录1701.lean#L142) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L96) · [28](施行日期.lean#L1) |
