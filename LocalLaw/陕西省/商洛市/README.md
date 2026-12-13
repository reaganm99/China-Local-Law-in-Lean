# 商洛市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **507 条**，0 件条数待核。已开始 11 件，含 457 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [商洛市养犬管理条例](原文/商洛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [4](商洛市养犬管理条例.lean#L11) · [第 5 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 6 条 · 日数余量](条文补录001.lean#L308) · [7](商洛市养犬管理条例.lean#L34) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 日数余量](条文补录001.lean#L322) · [第 11 条 · 全部条件](条文补录001.lean#L336) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [13](商洛市养犬管理条例.lean#L48) · [第 14 条 · 工作日数余量](条文补录001.lean#L353) · [第 15 条 · 制度运行与推行核对](条文补录14804.lean#L11) · [16](商洛市养犬管理条例.lean#L66) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 数量上限](条文补录101.lean#L13) · [第 20 条 · 实际情况和需要核对](条文补录14801.lean#L11) · [21](商洛市养犬管理条例.lean#L83) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 26 条 · 罚款区间](条文补录001.lean#L369) · [第 27 条 · 罚款区间](条文补录001.lean#L382) · [第 28 条 · 罚款区间](条文补录001.lean#L395) · [第 29 条 · 罚款区间](条文补录001.lean#L408) · [第 30 条 · 罚款区间](条文补录001.lean#L421) · [第 31 条 · 罚款区间](条文补录001.lean#L437) · [第 32 条 · 罚款区间](条文补录001.lean#L450) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 立即办理](条文补录1201.lean#L39) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 期限余量](数值规则.lean#L27) · [第 38 条 · 施行日](条文补录001.lean#L463) |
| [商洛市制定地方性法规条例](原文/商洛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 决定审批主体](条文补录2201.lean#L38) · [第 11 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 13 条 · 派员职责核对](条文补录2801.lean#L52) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 报告报送要求](条文补录2401.lean#L24) · [第 17 条 · 决定审批主体](条文补录2201.lean#L51) · [第 18 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 19 条 · 过半数](条文补录101.lean#L44) · [第 20 条 · 公告发布主体](条文补录2201.lean#L64) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 24 条 · 可选办理方式](条文补录3101.lean#L40) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 可选行为记录](条文补录9901.lean#L50) · [第 27 条 · 可选行为记录](条文补录9901.lean#L69) · [第 28 条 · 文件送达要求](条文补录2401.lean#L37) · [第 29 条 · 派员职责核对](条文补录2801.lean#L65) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 报告报送要求](条文补录2401.lean#L50) · [32](商洛市制定地方性法规条例.lean#L13) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 过半数](条文补录101.lean#L57) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 公告发布主体](条文补录2201.lean#L77) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 41 条 · 及时办理](条文补录1201.lean#L78) · [第 42 条 · 及时办理](条文补录1201.lean#L91) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 45 条 · 制定编制主体](条文补录2201.lean#L90) · [第 46 条 · 过半数](条文补录101.lean#L72) · [第 47 条 · 公告发布主体](条文补录2201.lean#L103) · [第 48 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 49 条 · 公示公开要求](条文补录2401.lean#L63) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 54 条 · 及时办理](条文补录1201.lean#L104) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 56 条 · 制定编制主体](条文补录2201.lean#L116) · [第 57 条 · 督促职责核对](条文补录2801.lean#L78) · [第 58 条 · 义务](行为规范001.lean#L70) · [第 59 条 · 并列行为核对](条文补录2301.lean#L26) · [第 60 条 · 日数余量](条文补录001.lean#L542) · [第 61 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 62 条 · 清单义务适用](条文补录2001.lean#L13) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 64 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 65 条 · 数量下限](条文补录101.lean#L85) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 67 条 · 条件义务](条文补录401.lean#L132) · [第 68 条 · 阶段义务](条文补录501.lean#L41) · [第 69 条 · 义务](行为规范001.lean#L74) · [第 70 条 · 可选办理方式](条文补录3101.lean#L68) · [第 71 条 · 义务](行为规范001.lean#L78) · [第 72 条 · 义务](行为规范001.lean#L82) · [第 73 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 76 条 · 施行日](条文补录14201.lean#L28) |
| [商洛市海绵城市建设管理条例](原文/商洛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [3](商洛市海绵城市建设管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 会同办理](条文补录1201.lean#L130) · [第 8 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L197) · [11](商洛市海绵城市建设管理条例.lean#L23) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L81) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 14 条 · 组织活动](条文补录1701.lean#L77) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 17 条 · 及时办理](条文补录1201.lean#L143) · [18](商洛市海绵城市建设管理条例.lean#L44) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 禁止行为](条文补录001.lean#L796) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 22 条 · 并列两项任务](条文补录1101.lean#L65) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 24 条 · 组织活动](条文补录1701.lean#L90) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L60) · [29](商洛市海绵城市建设管理条例.lean#L61) · [30](商洛市海绵城市建设管理条例.lean#L79) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L68) · [33](商洛市海绵城市建设管理条例.lean#L94) · [第 34 条 · 施行日](条文补录001.lean#L813) |
| [商洛市陕南民歌保护传承发展条例](原文/商洛市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L80) · [4](商洛市陕南民歌保护传承发展条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 9 条 · 编制文件](条文补录1601.lean#L116) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [11](商洛市陕南民歌保护传承发展条例.lean#L25) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [13](商洛市陕南民歌保护传承发展条例.lean#L42) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 15 条 · 分项义务](条文补录301.lean#L339) · [第 16 条 · 加强工作](条文补录1701.lean#L116) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L143) · [18](商洛市陕南民歌保护传承发展条例.lean#L62) · [第 19 条 · 组织活动](条文补录1701.lean#L129) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 主体许可行为](条文补录901.lean#L77) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 28 条 · 施行日](条文补录001.lean#L842) |
| [商洛市住宅物业管理条例](原文/商洛市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 日数余量](条文补录001.lean#L35) · [第 24 条 · 分项义务](条文补录301.lean#L52) · [第 25 条 · 分项禁止](条文补录301.lean#L76) · [第 26 条 · 任一情形](条文补录001.lean#L52) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 28 条 · 日数余量](条文补录001.lean#L71) · [第 29 条 · 任一情形](条文补录001.lean#L87) · [第 30 条 · 公示公开要求](条文补录2401.lean#L11) · [第 31 条 · 日数余量](条文补录001.lean#L104) · [第 32 条 · 可选行为记录](条文补录9901.lean#L12) · [第 33 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 34 条 · 条件许可行为](条文补录901.lean#L25) · [第 35 条 · 并列三项任务](条文补录1101.lean#L13) · [第 36 条 · 听取职责核对](条文补录2801.lean#L13) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L16) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L118) · [第 42 条 · 日数余量](条文补录001.lean#L147) · [第 43 条 · 义务](行为规范001.lean#L20) · [第 44 条 · 日数余量](条文补录001.lean#L169) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 制定编制主体](条文补录2201.lean#L12) · [第 48 条 · 阶段义务](条文补录501.lean#L15) · [第 50 条 · 禁止行为](条文补录001.lean#L197) · [第 51 条 · 义务](行为规范001.lean#L24) · [第 53 条 · 义务](行为规范001.lean#L28) · [第 54 条 · 日数余量](条文补录001.lean#L218) · [第 55 条 · 日数余量](条文补录001.lean#L234) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 57 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 58 条 · 前件合读与行使权利](条文补录15301.lean#L11) · [第 59 条 · 分句条件义务](条文补录601.lean#L27) · [第 60 条 · 义务](行为规范001.lean#L32) · [第 61 条 · 条件义务](条文补录401.lean#L41) · [第 62 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 63 条 · 义务](行为规范001.lean#L36) · [第 64 条 · 可选委托记录](条文补录9901.lean#L31) · [第 65 条 · 条件义务](条文补录401.lean#L54) · [第 66 条 · 条件义务](条文补录401.lean#L67) · [第 67 条 · 条件义务](条文补录401.lean#L80) · [第 68 条 · 义务](行为规范001.lean#L40) · [第 69 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 71 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 72 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 73 条 · 分项义务](条文补录301.lean#L95) · [第 74 条 · 分项义务](条文补录301.lean#L116) · [第 75 条 · 分项义务](条文补录301.lean#L141) · [第 77 条 · 工作日数余量](条文补录001.lean#L254) · [第 78 条 · 罚款区间](条文补录001.lean#L269) · [第 79 条 · 罚款区间](条文补录001.lean#L282) · [第 80 条 · 罚款区间](条文补录001.lean#L295) · [第 82 条 · 及时办理](条文补录1201.lean#L13) · [第 83 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 84 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 86 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 87 条 · 义务](行为规范001.lean#L44) · [第 88 条 · 施行日](条文补录14401.lean#L14) |
| [商洛市农村居民饮水安全管理条例](原文/商洛市农村居民饮水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14803.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 配合职责核对](条文补录2801.lean#L26) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 组织活动](条文补录1701.lean#L25) · [第 13 条 · 分项禁止](条文补录301.lean#L177) · [第 14 条 · 分项禁止](条文补录301.lean#L199) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 17 条 · 会同办理](条文补录1201.lean#L52) · [第 19 条 · 规定要求核对](条文补录1401.lean#L13) · [第 20 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 24 条 · 禁止](行为规范001.lean#L55) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L222) · [第 27 条 · 分项义务](条文补录301.lean#L246) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 分项义务](条文补录301.lean#L268) · [第 30 条 · 义务](行为规范001.lean#L59) · [第 31 条 · 决定审批主体](条文补录2201.lean#L25) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 33 条 · 义务](行为规范001.lean#L63) · [第 34 条 · 比例下限](条文补录101.lean#L29) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 37 条 · 会同办理](条文补录1201.lean#L65) · [第 38 条 · 罚款区间](条文补录001.lean#L476) · [第 39 条 · 罚款区间](数值规则.lean#L40) · [第 40 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L490) · [第 42 条 · 罚款区间](条文补录001.lean#L507) · [第 43 条 · 罚款区间](条文补录001.lean#L525) · [第 44 条 · 分句条件义务](条文补录601.lean#L79) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 法律法规转致](条文补录1001.lean#L39) · [第 47 条 · 施行日](条文补录14201.lean#L14) |
| [商洛市城市排水管理条例](原文/商洛市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L89) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 期限余量](数值规则.lean#L55) · [第 16 条 · 办理管理主体](条文补录2201.lean#L129) · [第 17 条 · 另有约定例外核对](条文补录8001.lean#L26) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L93) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L97) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 25 条 · 并列两项任务](条文补录1101.lean#L52) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 28 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 29 条 · 罚款区间](条文补录001.lean#L555) · [第 30 条 · 罚款区间](条文补录001.lean#L568) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 施行日](条文补录14201.lean#L45) |
| [商洛市大气污染防治条例](原文/商洛市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 规定要求核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L104) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 条件权利行使](条文补录901.lean#L38) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L108) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 12 条 · 加强工作](条文补录1701.lean#L51) · [第 13 条 · 层级职责核对](条文补录4701.lean#L43) · [第 14 条 · 义务](行为规范001.lean#L112) · [第 15 条 · 主体权利行使](条文补录901.lean#L51) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [第 17 条 · 登记备案要求](条文补录2401.lean#L76) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 23 条 · 明示途径核对](条文补录2701.lean#L25) · [第 24 条 · 鼓励职责核对](条文补录2801.lean#L104) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 义务](行为规范001.lean#L116) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 条件禁止](条文补录401.lean#L171) · [第 31 条 · 分句条件禁止](条文补录601.lean#L105) · [第 32 条 · 分句条件义务](条文补录601.lean#L118) · [第 33 条 · 义务](行为规范001.lean#L120) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 35 条 · 义务](行为规范001.lean#L124) · [第 36 条 · 分句条件义务](条文补录601.lean#L131) · [第 37 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 40 条 · 义务](行为规范001.lean#L128) · [第 41 条 · 义务](行为规范001.lean#L132) · [第 42 条 · 义务](行为规范001.lean#L136) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 45 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 49 条 · 义务](行为规范001.lean#L140) · [第 50 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 51 条 · 并列义务](条文补录401.lean#L184) · [第 52 条 · 罚款区间](条文补录001.lean#L582) · [第 53 条 · 罚款区间](条文补录001.lean#L596) · [第 54 条 · 罚款区间](条文补录001.lean#L610) · [第 55 条 · 罚款区间](条文补录001.lean#L623) · [第 56 条 · 任一情形](条文补录001.lean#L637) · [第 57 条 · 倍数罚款](条文补录101.lean#L97) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 59 条 · 罚款区间](条文补录001.lean#L654) · [第 60 条 · 罚款区间](条文补录001.lean#L671) · [第 61 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 63 条 · 责令事项核对](条文补录2601.lean#L12) · [第 64 条 · 罚款区间](条文补录001.lean#L692) · [第 65 条 · 罚款区间](条文补录001.lean#L708) · [第 66 条 · 罚款区间](条文补录001.lean#L721) · [第 67 条 · 罚款区间](条文补录001.lean#L742) · [第 68 条 · 罚款区间](条文补录001.lean#L756) · [第 69 条 · 罚款区间](条文补录001.lean#L770) · [第 70 条 · 罚款区间](数值规则.lean#L69) · [第 71 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 72 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 73 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 74 条 · 施行日](条文补录14201.lean#L59) |
| [商洛市文明行为促进条例](原文/商洛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 31 条 · 开展活动](条文补录1701.lean#L64) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L170) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 施行日](条文补录001.lean#L783) |
| [商洛市烟花爆竹燃放管理条例](原文/商洛市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L323) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 并列义务](条文补录401.lean#L210) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 罚款区间](条文补录001.lean#L826) · [第 17 条 · 罚款区间](数值规则.lean#L83) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 法律法规转致](条文补录1001.lean#L104) · [第 22 条 · 施行日](条文补录14401.lean#L28) |
| [商洛市非物质文化遗产保护条例](原文/商洛市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 决定审批主体](条文补录2201.lean#L142) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 日数余量](条文补录001.lean#L855) · [第 9 条 · 并列两项任务](条文补录1101.lean#L91) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 并列三项任务](条文补录1101.lean#L104) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 组织职责核对](条文补录2801.lean#L156) · [第 16 条 · 并列义务](条文补录401.lean#L249) · [第 17 条 · 并列两项任务](条文补录1101.lean#L117) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 22 条 · 并列两项任务](条文补录1101.lean#L130) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 24 条 · 组织活动](条文补录1701.lean#L142) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L96) · [28](施行日期.lean#L1) |
