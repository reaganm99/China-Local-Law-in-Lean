# 兰州市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 44 件**　共归档 44 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 2,033 / 2,033 个可计条号，其中 1,989 条涉及具体规则，另有 44 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [兰州市中小学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第一条　为了预防和处理中小学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》、《中华人民共和国侵权责任法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护学生与学校合法权益，维护正常教育教学秩序。 -/
def protectivePurposeApplies (studentRights schoolRights teachingOrder : Bool) : Bool :=
  studentRights && schoolRights && teachingOrder
theorem protectivePurposeTrigger (studentRights schoolRights teachingOrder : Bool) :
    protectivePurposeApplies studentRights schoolRights teachingOrder = true ↔ (studentRights = true) ∧ (schoolRights = true) ∧ (teachingOrder = true) := by
  cases studentRights <;> cases schoolRights <;> cases teachingOrder <;> decide
example : protectivePurposeApplies true true true = true := by decide
example : protectivePurposeApplies true false true = false := by decide
```

</details>

> 第二条　在本市行政区域内中小学校（以下简称学校）教育教学活动期间，在校学生人身伤害事故（以下简称事故）的预防与处理适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市中小学校在校学生于教育教学期间发生人身伤害事故时，适用事故预防与处理规定。 -/
def ordinanceScopeApplies (localSchool enrolledStudent teachingPeriod injury : Bool) : Bool :=
  localSchool && enrolledStudent && teachingPeriod && injury
theorem ordinanceScopeTrigger (localSchool enrolledStudent teachingPeriod injury : Bool) :
    ordinanceScopeApplies localSchool enrolledStudent teachingPeriod injury = true ↔ (localSchool = true) ∧ (enrolledStudent = true) ∧ (teachingPeriod = true) ∧ (injury = true) := by
  cases localSchool <;> cases enrolledStudent <;> cases teachingPeriod <;> cases injury <;> decide
example : ordinanceScopeApplies true true true true = true := by decide
example : ordinanceScopeApplies true true false true = false := by decide
```

</details>

> 第四条　保障学生人身安全、预防事故的发生是各级人民政府及其有关部门、学校举办者、学校、学生及其监护人和社会的共同责任。

[第 4 条 · 共同责任主体 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同责任主体。政府及相关部门、举办者、学校、学生、监护人及社会均为责任主体。 -/
def sharedDutyApplies (government schoolSponsor school student guardian society : Bool) : Bool :=
  government || schoolSponsor || school || student || guardian || society
theorem sharedDutyTrigger (government schoolSponsor school student guardian society : Bool) :
    sharedDutyApplies government schoolSponsor school student guardian society = true ↔ (government = true) ∨ (schoolSponsor = true) ∨ (school = true) ∨ (student = true) ∨ (guardian = true) ∨ (society = true) := by
  cases government <;> cases schoolSponsor <;> cases school <;> cases student <;> cases guardian <;> cases society <;> decide
example : sharedDutyApplies false false false false true false = true := by decide
example : sharedDutyApplies false false false false false false = false := by decide
```

</details>

> 第十二条　生态环境行政主管部门应当加强对学校及其周边环境的监督管理，防止废气、废水、废渣、粉尘、放射性物质以及噪声、振动和电磁波辐射等污染源对学校、学生造成污染。依法监督学校处置实验室过期、废弃危险化学品。

[第 12 条 · 第一句污染源监管 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句污染源监管。本校或周边的污染源纳入生态环境行政主管部门的防污染监督管理。 -/
def environmentalOversightApplies (schoolArea pollutionSource : Bool) : Bool :=
  schoolArea && pollutionSource
theorem environmentalOversightTrigger (schoolArea pollutionSource : Bool) :
    environmentalOversightApplies schoolArea pollutionSource = true ↔ (schoolArea = true) ∧ (pollutionSource = true) := by
  cases schoolArea <;> cases pollutionSource <;> decide
example : environmentalOversightApplies true true = true := by decide
example : environmentalOversightApplies false true = false := by decide
```

</details>

> 第十三条　应急管理、住房和城乡建设、文化旅游、交通、水务、自然资源、城市管理、市场监管等行政主管部门，应当依照法定职责，加强对学校及其周边地区建设和生产经营活动的监督管理，及时制止并依法查处下列影响学生人身安全的行为：
> （一）进行易燃、易爆、有毒危险品项目建设或者建设、生产、经营有毒、有害物质等危及学校和学生安全的；
> （二）对学校消防安全责任制度落实不到位，未按规定配备消防安全设施、器材，存在火灾隐患的；
> （三）违法依傍学校围墙搭建建（构）筑物或临近校园高空抛物的；
> （四）在校园周边二百米范围内设立歌舞厅、电子游戏室以及提供互联网上网服务的营业性场所，或者经营危害未成年人身心健康的图书、报刊、音像制品、电子出版物行为的；
> （五）在校门前及其两侧五十米范围内堆放杂物、摆摊设点、设置垃圾转运站的，在一百米范围内设置经营性占道棚亭等不符合学生安全通行条件的；
> （六）学校及其周边存在地质灾害、洪涝灾害等影响学校安全的隐患，不采取工程治理或者搬迁避让等措施的；
> （七）法律、法规规定的其他危及学校和学生安全的行为。

[第 13 条 · 第五项校门摆摊 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项校门摆摊。学校校门前及两侧五十米范围内摆摊，主管部门应及时制止并依法查处。 -/
def stallEnforcementApplies (schoolGate withinFifty streetStall : Bool) : Bool :=
  schoolGate && withinFifty && streetStall
theorem stallEnforcementTrigger (schoolGate withinFifty streetStall : Bool) :
    stallEnforcementApplies schoolGate withinFifty streetStall = true ↔ (schoolGate = true) ∧ (withinFifty = true) ∧ (streetStall = true) := by
  cases schoolGate <;> cases withinFifty <;> cases streetStall <;> decide
example : stallEnforcementApplies true true true = true := by decide
example : stallEnforcementApplies true false true = false := by decide
```

</details>

> 第十四条　校园周边的水域管理者，应当按照规定做好水域安全防护设施的建设和管理，危险区域应当在边界设置明显警示标识。

[第 14 条 · 危险水域标识 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险水域标识。校周边水域的危险区域应在边界设置明显警示标识。 -/
def waterWarningApplies (nearCampus dangerousArea : Bool) : Bool :=
  nearCampus && dangerousArea
theorem waterWarningTrigger (nearCampus dangerousArea : Bool) :
    waterWarningApplies nearCampus dangerousArea = true ↔ (nearCampus = true) ∧ (dangerousArea = true) := by
  cases nearCampus <;> cases dangerousArea <;> decide
example : waterWarningApplies true true = true := by decide
example : waterWarningApplies true false = false := by decide
```

</details>

> 第十五条　学校应当建立健全下列安全管理制度：
> （一）建立以校长为第一责任人的学生安全管理责任制，明确专门机构和人员具体负责安全管理工作；
> （二）建立门卫管理、校园巡查等内部安全保卫制度，安排专人担任门卫和其他保卫工作，加强进入学校区域来访人员和车辆的登记和管理，负责校园内安全值勤，防范和制止校园欺凌、校园暴力等违法行为；
> （三）建立校内安全隐患排查、治理和报告制度，发现安全隐患及时进行处理。完善校内校舍排查、水电气设备安全管理、安全事项报告、校园周边隐患排查治理和上报制度；
> （四）落实消防安全制度和消防工作责任制，加强消防设施和器材的日常维护，设置消防安全标志，保障疏散通道、安全出口和消防车通道畅通；
> （五）建立学校卫生防疫和学生食堂安全管理制度，健全饮用水定期检测、学校食堂物资索证、登记制度以及饭菜留验制度，保证食品安全；
> （六）建立实验室安全管理制度，加强实验室易燃易爆、有毒有害等危险物品的购买、保管、使用、登记、注销等环节的管理，规范实验操作流程，定期对实验室的安全防范措施进行检查，定期对过期、废弃危险化学品进行清理，依法规范销毁；
> （七）建立学生大型活动、综合实践安全管理制度和学生请销假制度，对学生请销假进行登记；
> （八）建立住宿学生安全管理制度和安全保护措施，设专人负责管理住宿学生的生活和安全保护工作，对违反校规擅自在校外住宿的学生，应当告知其监护人；
> （九）制定突发事件应急预案，发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，及时启动应急预案，采取防护、抢险、救助等措施，保护学生的人身安全；
> （十）建立安全工作台账，完善学校安全档案管理制度。

[第 15 条 · 第八项住宿告知 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项住宿告知。住宿学生违反校规擅自在校外住宿的，学校应告知监护人。 -/
def guardianLodgingNoticeApplies (boardingStudent unauthorizedOffCampus : Bool) : Bool :=
  boardingStudent && unauthorizedOffCampus
theorem guardianLodgingNoticeTrigger (boardingStudent unauthorizedOffCampus : Bool) :
    guardianLodgingNoticeApplies boardingStudent unauthorizedOffCampus = true ↔ (boardingStudent = true) ∧ (unauthorizedOffCampus = true) := by
  cases boardingStudent <;> cases unauthorizedOffCampus <;> decide
example : guardianLodgingNoticeApplies true true = true := by decide
example : guardianLodgingNoticeApplies true false = false := by decide
```

</details>

> 第十六条　学校应当将学生安全纳入日常管理和教育教学活动，根据不同年龄学生的认知能力、心理和生理特点，开展下列安全教育：
> （一）开设安全教育课程，开展有关法律、法规的宣传教育，增强学生安全防范和依法维权的意识；
> （二）开展交通安全教育，帮助学生掌握基本的交通规则和行为规范；
> （三）开展消防安全教育，帮助学生掌握基本的消防安全知识，增强防火意识和逃生自救能力；
> （四）开展防溺水教育，帮助学生掌握防溺水安全知识；
> （五）开展心理、生理健康知识，传染病预防知识，防性侵、防拐卖知识和毒品危害知识教育，帮助学生提高心理素质，掌握卫生保健知识，提高自我保护能力；
> （六）开展网络安全教育，增强学生抵制网络不良信息诱惑的能力；
> （七）开展食品安全教育，普及食品安全知识，增强学生食品安全意识和自我保护能力；
> （八）开展地震等自然灾害突发事件的应急演练，提高学生避险、逃生、自救和互救能力。

[第 16 条 · 第二项交通安全教育 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项交通安全教育。学校对学生开展交通安全教育，帮助掌握基本规则和行为规范。 -/
def trafficEducationApplies (school pupils : Bool) : Bool :=
  school && pupils
theorem trafficEducationTrigger (school pupils : Bool) :
    trafficEducationApplies school pupils = true ↔ (school = true) ∧ (pupils = true) := by
  cases school <;> cases pupils <;> decide
example : trafficEducationApplies true true = true := by decide
example : trafficEducationApplies false true = false := by decide
```

</details>

> 第十七条　学校在教育教学期间，应当落实以下安全管理和事故预防措施：
> （一）提供符合国家和本省规定的安全、卫生标准的校舍、场地以及其他教育教学和生活设施设备。保证使用中的教育教学和生活设施符合安全标准；
> （二）配备消防设施设备，保持安全通道的畅通；
> （三）对校园内存在的易燃易爆及有毒物品和实验室危险化学药品依法管理；
> （四）组织学生参加与其生理、心理特点相适应的劳动、实习、考察、社会实践和其他集体活动，应当采取必要的安全措施；
> （五）对已知患有不适宜从事教育教学及辅助工作疾病的教职员工，不得安排其担任相应的工作；
> （六）对已知有特异体质或者疾病不适宜参加某种教育教学活动的学生，给予必要的照顾，对在校期间突发疾病的学生及时组织实施救助；
> （七）发现或者知道学生有未到校、擅自离校等与学生人身安全直接相关的情形时，及时告知其监护人，并采取相应措施；
> （八）在教学楼进行教学活动时，应当合理安排学生疏散时间和楼道上下顺序，同时安排人员巡查，防止拥挤踩踏；在易发生拥挤的通道、场所，应当采取必要的防护措施，并设置明显的警示标志。

[第 17 条 · 第七项告知 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项告知。教育教学期间，学校发现或知道学生未到校或擅自离校的，应及时通知其监护人。 -/
def absenceNoticeApplies (duringTeaching knownToSchool absent unauthorizedDeparture : Bool) : Bool :=
  duringTeaching && knownToSchool && (absent || unauthorizedDeparture)
theorem absenceNoticeTrigger (duringTeaching knownToSchool absent unauthorizedDeparture : Bool) :
    absenceNoticeApplies duringTeaching knownToSchool absent unauthorizedDeparture = true ↔ (duringTeaching = true) ∧ (knownToSchool = true) ∧ ((absent = true) ∨ (unauthorizedDeparture = true)) := by
  cases duringTeaching <;> cases knownToSchool <;> cases absent <;> cases unauthorizedDeparture <;> decide
example : absenceNoticeApplies true true false true = true := by decide
example : absenceNoticeApplies true false false true = false := by decide
```

</details>

> 第二十条　学生应当遵守法律法规、规章和学校的管理制度，服从学校的安全教育和管理，不得进行赌博、吸毒、酗酒、寻衅滋事、打架斗殴、相互欺凌、抢夺同学财物、污辱诽谤同学、故意伤害同学身体、携带危险物品进入校园等可能危及自身或者他人安全的活动。

[第 20 条 · 前句校规遵守 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前句校规遵守。学生须遵守学校的管理制度。 -/
def schoolRulesDutyApplies (student schoolManagementRule : Bool) : Bool :=
  student && schoolManagementRule
theorem schoolRulesDutyTrigger (student schoolManagementRule : Bool) :
    schoolRulesDutyApplies student schoolManagementRule = true ↔ (student = true) ∧ (schoolManagementRule = true) := by
  cases student <;> cases schoolManagementRule <;> decide
example : schoolRulesDutyApplies true true = true := by decide
example : schoolRulesDutyApplies true false = false := by decide
```

</details>

> 第三十一条　公安机关对事故处理中的下列行为应当依法予以查处：
> （一）寻衅滋事、侮辱、威胁、恐吓、故意伤害当事人、教职工、学生或者非法限制教职工、学生人身自由的；
> （二）毁灭证据、破坏现场、隐瞒真相、阻扰事故调查处理的；
> （三）围堵学校或者进入学校拉条幅、设灵堂、焚香烧纸、摆花圈、散发传单、喧闹、张贴大字报等聚众闹事的；
> （四）侵占、破坏学校房屋、设施、设备的；
> （五）携带易燃易爆危险物品和管制器具进入学校的；
> （六）制造谣言或者散布网络谣言等其他扰乱学校正常秩序的；
> （七）其他干扰学校正常教育教学工作的。

[第 31 条 · 第二项证据或真相 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项证据或真相。事故处理中的毁灭证据或隐瞒真相行为，应由公安机关依法查处。 -/
def obstructionEnforcementApplies (incidentHandling evidenceDestroyed truthConcealed : Bool) : Bool :=
  incidentHandling && (evidenceDestroyed || truthConcealed)
theorem obstructionEnforcementTrigger (incidentHandling evidenceDestroyed truthConcealed : Bool) :
    obstructionEnforcementApplies incidentHandling evidenceDestroyed truthConcealed = true ↔ (incidentHandling = true) ∧ ((evidenceDestroyed = true) ∨ (truthConcealed = true)) := by
  cases incidentHandling <;> cases evidenceDestroyed <;> cases truthConcealed <;> decide
example : obstructionEnforcementApplies true false true = true := by decide
example : obstructionEnforcementApplies false true true = false := by decide
```

</details>

> 第三十三条　因下列情形之一造成的事故，学校应当依法承担相应的责任：
> （一）学校的校舍、场地、其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施、设备不符合国家规定的标准或者安全要求的；
> （二）学校的安全保卫、消防、设施设备管理等安全管理制度有明显疏漏，或者管理混乱，存在安全隐患，而未及时采取措施的；
> （三）学校向学生提供的食品、饮用水、药品等不符合国家或者行业的有关标准、要求的；
> （四）学校组织学生参加教育教学活动或者校外活动，未对学生进行相应的安全教育，未采取必要的安全措施的；
> （五）学校知道教师或者其他工作人员患有不适宜担任教育教学工作的疾病，但未采取必要措施的；
> （六）学校违反有关规定，组织或者安排未成年学生从事不适宜未成年人参加的劳动、体育运动或者其他活动的；
> （七）学生有特异体质或者特定疾病，不宜参加某种教育教学活动，学校知道但未予以必要的注意的；
> （八）学生在校期间突发疾病或者受到伤害，学校发现但未根据实际情况及时采取相应措施，导致不良后果加重的；
> （九）学校教师或者其他工作人员体罚或者变相体罚学生，或者在履行职责过程中违反工作要求、操作规程、职业道德或者其他有关规定的；
> （十）学校教师或者其他工作人员在负有组织、管理学生的职责期间，发现学生行为具有危险性，但未进行必要的管理、告诫或者制止的；
> （十一）对学生擅自离校等与学生人身安全直接相关的信息，学校发现或者知道，但未及时告知学生的监护人，导致学生因脱离监护人的保护而发生伤害的；
> （十二）学校有未依法履行职责的其他情形的。

[第 33 条 · 第一项设施责任 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项设施责任。学校设施不符合规定标准或安全要求且造成事故的，学校依法承担相应责任。 -/
def facilityLiabilityApplies (schoolFacilities noncompliant causedInjury : Bool) : Bool :=
  schoolFacilities && noncompliant && causedInjury
theorem facilityLiabilityTrigger (schoolFacilities noncompliant causedInjury : Bool) :
    facilityLiabilityApplies schoolFacilities noncompliant causedInjury = true ↔ (schoolFacilities = true) ∧ (noncompliant = true) ∧ (causedInjury = true) := by
  cases schoolFacilities <;> cases noncompliant <;> cases causedInjury <;> decide
example : facilityLiabilityApplies true true true = true := by decide
example : facilityLiabilityApplies true true false = false := by decide
```

</details>

> 第三十四条　因下列情形之一造成的事故，学校已履行了教育和管理职责，行为并无不当的，不承担法律责任：
> （一）地震、雷击、洪水等不可抗力的自然因素造成的；
> （二）来自学校外部的突发性、偶发性侵害造成的；
> （三）学生有特异体质、特定疾病或者异常心理状态，学校不知道或者难以知道的；
> （四）非因学校教职工职务行为过错导致学生自杀、自伤的；
> （五）法律、法规规定学校不应当承担责任的其他情形。

[第 34 条 · 第一项不可抗力 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项不可抗力。不可抗力造成事故且学校已履行教育管理职责、行为无不当的，学校不承担法律责任。 -/
def forceMajeureExemptionApplies (forceMajeure causedIncident dutiesFulfilled properConduct : Bool) : Bool :=
  forceMajeure && causedIncident && dutiesFulfilled && properConduct
theorem forceMajeureExemptionTrigger (forceMajeure causedIncident dutiesFulfilled properConduct : Bool) :
    forceMajeureExemptionApplies forceMajeure causedIncident dutiesFulfilled properConduct = true ↔ (forceMajeure = true) ∧ (causedIncident = true) ∧ (dutiesFulfilled = true) ∧ (properConduct = true) := by
  cases forceMajeure <;> cases causedIncident <;> cases dutiesFulfilled <;> cases properConduct <;> decide
example : forceMajeureExemptionApplies true true true true = true := by decide
example : forceMajeureExemptionApplies true true false true = false := by decide
```

</details>

> 第三十五条　下列情形下发生的事故，学校已履行了教育和管理职责，行为并无不当的，不承担事故责任；事故责任应当按有关法律法规或者其他有关规定认定：
> （一）在学生自行上学、放学、返校、离校途中发生的；
> （二）在学生自行外出或者擅自离校期间发生的；
> （三）在放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的；
> （四）其他在学校管理职责范围外发生的。

[第 35 条 · 第一项自行往返 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L237)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项自行往返。学生自行往返途中发生事故，学校已经尽责且行为无不当的，学校不承担事故责任。 -/
def commuteExemptionApplies (incident independentCommute dutiesFulfilled properConduct : Bool) : Bool :=
  incident && independentCommute && dutiesFulfilled && properConduct
theorem commuteExemptionTrigger (incident independentCommute dutiesFulfilled properConduct : Bool) :
    commuteExemptionApplies incident independentCommute dutiesFulfilled properConduct = true ↔ (incident = true) ∧ (independentCommute = true) ∧ (dutiesFulfilled = true) ∧ (properConduct = true) := by
  cases incident <;> cases independentCommute <;> cases dutiesFulfilled <;> cases properConduct <;> decide
example : commuteExemptionApplies true true true true = true := by decide
example : commuteExemptionApplies true true true false = false := by decide
```

</details>

> 第三十六条　因学校教师或者其他工作人员与其职务无关的个人行为，或者因学生、教师及其他个人故意实施的违法犯罪行为，造成学生人身伤害的，由致害人依法承担相应的责任。

[第 36 条 · 与职务无关个人行为 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L254)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与职务无关个人行为。学校工作人员与职务无关的个人行为造成学生人身伤害，由致害人依法承担相应责任。 -/
def individualLiabilityApplies (schoolStaff personalConduct unrelatedToDuties causedStudentInjury : Bool) : Bool :=
  schoolStaff && personalConduct && unrelatedToDuties && causedStudentInjury
theorem individualLiabilityTrigger (schoolStaff personalConduct unrelatedToDuties causedStudentInjury : Bool) :
    individualLiabilityApplies schoolStaff personalConduct unrelatedToDuties causedStudentInjury = true ↔ (schoolStaff = true) ∧ (personalConduct = true) ∧ (unrelatedToDuties = true) ∧ (causedStudentInjury = true) := by
  cases schoolStaff <;> cases personalConduct <;> cases unrelatedToDuties <;> cases causedStudentInjury <;> decide
example : individualLiabilityApplies true true true true = true := by decide
example : individualLiabilityApplies true true false true = false := by decide
```

</details>

> 第三十九条　对受伤害学生的伤残程度存在争议的，学校或者学生监护人可以委托具有相应鉴定资格的鉴定机构或其他有权鉴定的机构，依据国家规定的人体伤残标准进行鉴定。

[第 39 条 · 委托主体和机构资格 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L267)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托主体和机构资格。对伤残程度有争议时，学校或监护人可委托有权鉴定机构进行鉴定。 -/
def assessmentCommissionApplies (degreeDisputed schoolOrGuardian qualifiedBody : Bool) : Bool :=
  degreeDisputed && schoolOrGuardian && qualifiedBody
theorem assessmentCommissionTrigger (degreeDisputed schoolOrGuardian qualifiedBody : Bool) :
    assessmentCommissionApplies degreeDisputed schoolOrGuardian qualifiedBody = true ↔ (degreeDisputed = true) ∧ (schoolOrGuardian = true) ∧ (qualifiedBody = true) := by
  cases degreeDisputed <;> cases schoolOrGuardian <;> cases qualifiedBody <;> decide
example : assessmentCommissionApplies true true true = true := by decide
example : assessmentCommissionApplies true true false = false := by decide
```

</details>

> 第四十条　学校对事故负有责任的，根据责任大小，按照法定标准予以经济赔偿。

[第 40 条 · 经济赔偿条件 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L280)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济赔偿条件。学校对事故负有责任时，依责任大小按法定标准经济赔偿。 -/
def economicCompensationApplies (school accidentLiability : Bool) : Bool :=
  school && accidentLiability
theorem economicCompensationTrigger (school accidentLiability : Bool) :
    economicCompensationApplies school accidentLiability = true ↔ (school = true) ∧ (accidentLiability = true) := by
  cases school <;> cases accidentLiability <;> decide
example : economicCompensationApplies true true = true := by decide
example : economicCompensationApplies true false = false := by decide
```

</details>

> 第四十三条　根据双方达成的协议、调解协议或者人民法院生效判决，应当由学校负担的赔偿金，学校应当承担，积极履行赔偿义务。

[第 43 条 · 赔偿履行 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L293)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿履行。协议、调解协议或生效裁判确定应由学校承担的赔偿金，由学校履行。 -/
def awardPerformanceApplies (agreement mediationAgreement effectiveJudgment schoolOwes : Bool) : Bool :=
  (agreement || mediationAgreement || effectiveJudgment) && schoolOwes
theorem awardPerformanceTrigger (agreement mediationAgreement effectiveJudgment schoolOwes : Bool) :
    awardPerformanceApplies agreement mediationAgreement effectiveJudgment schoolOwes = true ↔ ((agreement = true) ∨ (mediationAgreement = true) ∨ (effectiveJudgment = true)) ∧ (schoolOwes = true) := by
  cases agreement <;> cases mediationAgreement <;> cases effectiveJudgment <;> cases schoolOwes <;> decide
example : awardPerformanceApplies false false true true = true := by decide
example : awardPerformanceApplies false false true false = false := by decide
```

</details>

> 第四十六条　学生相互之间的行为导致发生事故且学生对事故负有责任的，学校可以按照学籍管理的规定给予处分；情节严重的，移交有关司法部门依法处理。

[第 46 条 · 校纪处分 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L306)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校纪处分。学生相互之间的行为引发事故且学生负有责任，学校可依学籍管理规定处分。 -/
def studentDisciplineApplies (interstudentConduct causedIncident studentLiable : Bool) : Bool :=
  interstudentConduct && causedIncident && studentLiable
theorem studentDisciplineTrigger (interstudentConduct causedIncident studentLiable : Bool) :
    studentDisciplineApplies interstudentConduct causedIncident studentLiable = true ↔ (interstudentConduct = true) ∧ (causedIncident = true) ∧ (studentLiable = true) := by
  cases interstudentConduct <;> cases causedIncident <;> cases studentLiable <;> decide
example : studentDisciplineApplies true true true = true := by decide
example : studentDisciplineApplies true true false = false := by decide
```

</details>

> 第四十九条　本条例下列用语的含义为:
> （一）人身伤害，指死亡或者肢体残疾、组织器官功能障碍及其他影响人身健康的损伤；
> （二）教育教学活动期间，是指在校内教育教学活动期间和寄宿制学校学生住宿期间，以及学校组织安排的社会实践、校外活动期间；
> （三）中小学校，是指本市行政区域内经依法批准设立的公办和民办全日制小学、初级中学、普通高级中学、各类中等职业学校;
> （四）重大事故，是指发生学生死亡一人以上，或者重伤两人以上，以及三人以上集体性受伤害事件。

[第 49 条 · 第二项期间定义 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项期间定义。校内教学、寄宿学生住宿及学校安排的社会实践和校外活动期间均计入。 -/
def teachingPeriodDefinitionApplies (onCampusTeaching boardingStay arrangedOffCampus : Bool) : Bool :=
  onCampusTeaching || boardingStay || arrangedOffCampus
theorem teachingPeriodDefinitionTrigger (onCampusTeaching boardingStay arrangedOffCampus : Bool) :
    teachingPeriodDefinitionApplies onCampusTeaching boardingStay arrangedOffCampus = true ↔ (onCampusTeaching = true) ∨ (boardingStay = true) ∨ (arrangedOffCampus = true) := by
  cases onCampusTeaching <;> cases boardingStay <;> cases arrangedOffCampus <;> decide
example : teachingPeriodDefinitionApplies false true false = true := by decide
example : teachingPeriodDefinitionApplies false false false = false := by decide
```

</details>

> 第五十条　幼儿园的幼儿、其他校外教育机构中的中小学生人身伤害事故预防与处理，参照本条例执行。

[第 50 条 · 参照执行 · 查看 Lean 形式化](兰州市中小学生人身伤害事故预防与处理条例.lean#L336)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行。幼儿园幼儿或其他校外教育机构的中小学生的人身伤害事故预防与处理参照本条例。 -/
def analogousApplicationApplies (kindergartenChild externalPrimarySecondaryStudent injuryIncident : Bool) : Bool :=
  (kindergartenChild || externalPrimarySecondaryStudent) && injuryIncident
theorem analogousApplicationTrigger (kindergartenChild externalPrimarySecondaryStudent injuryIncident : Bool) :
    analogousApplicationApplies kindergartenChild externalPrimarySecondaryStudent injuryIncident = true ↔ ((kindergartenChild = true) ∨ (externalPrimarySecondaryStudent = true)) ∧ (injuryIncident = true) := by
  cases kindergartenChild <;> cases externalPrimarySecondaryStudent <;> cases injuryIncident <;> decide
example : analogousApplicationApplies true false true = true := by decide
example : analogousApplicationApplies false false true = false := by decide
```

</details>

### [兰州市保护城市重点公共绿地的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d)

国家库快照版本 4028abcc612777930161286f67c22d8d。

> 第二条　本规定适用于本市市区形成一定规模或占据重要位置，需要重点保护的城市公共绿地(含相关设施)。具体包括：
> (一)黄河两岸的滨河绿化带；
> (二)东方红广场绿地；
> (三)文明示范街和标志性道路按规划配置的植物景观；
> (四)其他广场、桥头或重要地段超过500平方米的绿地和游园。
> 前款第(三)、(四)项需要明确具体地点的和以后增加列入本规定保护的城市重点公共绿地，由市人民政府确定并向社会公布。

[第 2 条 · 兰州市市区其他广场、桥头或重要地段的绿地和游园 · 查看 Lean 形式化](兰州市保护城市重点公共绿地的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兰州市市区其他广场、桥头或重要地段的绿地和游园。仅模型化第一款第四项的区位和面积条件，面积须严格超过500平方米。 -/
def meetsOtherGreenSpaceCategory (urban eligibleSite greenSpaceOrPark : Bool)
    (squareMeters : Nat) : Bool :=
  urban && eligibleSite && greenSpaceOrPark && decide (500 < squareMeters)

theorem exactlyFiveHundredExcluded (urban eligibleSite greenSpaceOrPark : Bool) :
    meetsOtherGreenSpaceCategory urban eligibleSite greenSpaceOrPark 500 = false := by
  simp [meetsOtherGreenSpaceCategory]

example : meetsOtherGreenSpaceCategory true true true 501 = true := by decide
example : meetsOtherGreenSpaceCategory true false true 501 = false := by decide
```

</details>

> 第五条　严禁任何单位和个人占用、出租、转让城市重点公共绿地，改变其用途或者破坏其地形、地貌、水体、植被等；不得在其保护范围内新建与园林景观无关的建(构)筑物和设施。发生上述情形，由城市园林绿化行政主管部门会同城市规划行政主管部门依照有关规定查处。
> 市政、公用设施建设需要穿越或者临时占用城市重点公共绿地的，须向市城市园林绿化行政主管部门提出申请，经批准并落实恢复绿地和相应的补救措施后方可进行。

[第 5 条 · 市政、公用设施建设确有穿越或临时占用重点公共绿地需要的情形 · 查看 Lean 形式化](兰州市保护城市重点公共绿地的规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政、公用设施建设确有穿越或临时占用重点公共绿地需要的情形。开工前应向市城市园林绿化行政主管部门申请，并获批准、落实恢复和相应补救措施。 -/
def meetsPublicWorksPrerequisites (applied approved restoration remediation : Bool) : Bool :=
  applied && approved && restoration && remediation

theorem remediationRequiredBeforeWork (applied approved restoration : Bool) :
    meetsPublicWorksPrerequisites applied approved restoration false = false := by
  simp [meetsPublicWorksPrerequisites]

example : meetsPublicWorksPrerequisites true true true true = true := by decide
example : meetsPublicWorksPrerequisites true true false true = false := by decide
```

</details>

> 第八条　城市重点公共绿地的日常种植、管护工作，由负责管理的部门向行业和社会招标，确定责任管理单位，并以责任书或合同方式规定相应的权利和义务。

[第 8 条 · 全文 · 查看 Lean 形式化](兰州市保护城市重点公共绿地的规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。部门招标选定重点公共绿地日常种植管护单位，并以责任书或合同明权责。 -/
def publicGreenTenderAndContract8 (keyPublicGreen managementDepartment tendered responsibleUnit responsibilityDocument contract : Bool) : Bool := keyPublicGreen && managementDepartment && tendered && responsibleUnit && (responsibilityDocument || contract)
theorem publicGreenTenderAndContract8Positive : publicGreenTenderAndContract8 true true true true false true = true := rfl
example : publicGreenTenderAndContract8 true true true true false true = true := rfl
example : publicGreenTenderAndContract8 true true true true false false = false := rfl
```

</details>

### [兰州市全民义务植树办法](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60)

索引公布日 2023-12-21，施行日 2024-01-01。

> 第五条　每年4月份为全市集中义务植树时间。

[第 5 条 · 集中义务植树月份 · 查看 Lean 形式化](兰州市全民义务植树办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中义务植树月份。每年四月为全市集中义务植树时间 -/
def isCentralPlantingMonth (month : Nat) : Bool :=
  month == 4

theorem centralPlantingInApril : isCentralPlantingMonth 4 = true := by decide

example : isCentralPlantingMonth 4 = true := by decide
example : isCentralPlantingMonth 5 = false := by decide
```

</details>

### [兰州市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第二条　本市行政区域内公共场所控制吸烟工作(以下简称"控烟工作")，适用本条例。

[第 2 条 · 适用范围为本市行政区域内公共场所控烟工作 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围为本市行政区域内公共场所控烟工作。适用范围为本市行政区域内公共场所控烟工作 -/
def withinSmokingControlScope (inCity publicPlace smokingControl : Bool) : Bool := inCity && publicPlace && smokingControl
theorem withinSmokingControlScopeExamples : withinSmokingControlScope true true true = true ∧ withinSmokingControlScope false true true = false := by decide
example : withinSmokingControlScope true true true = true := by decide
example : withinSmokingControlScope false true true = false := by decide
```

</details>

> 第三条　本市控烟工作遵循政府主导、部门监管、场所负责、公众参与的原则。

[第 3 条 · 控烟四项原则分别覆盖政府、部门、场所和公众 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控烟四项原则分别覆盖政府、部门、场所和公众。控烟四项原则分别覆盖政府、部门、场所和公众 -/
def hasAllControlRoles (governmentLed supervised venueResponsible publicParticipation : Bool) : Bool := governmentLed && supervised && venueResponsible && publicParticipation
theorem hasAllControlRolesExamples : hasAllControlRoles true true true true = true ∧ hasAllControlRoles true true false true = false := by decide
example : hasAllControlRoles true true true true = true := by decide
example : hasAllControlRoles true true false true = false := by decide
```

</details>

> 第九条　禁止吸烟场所包括：
> （一）各级各类医疗卫生机构、计划生育技术服务机构、福利院、养老院、疗养院的室内区域；
> （二）托幼机构、中小学、中等职业学校、少年宫等供未成年人教育或者活动的室内、外区域；除本项所述场所之外的其他供成年人学习、教育和培训机构的室内区域和室外教学区域；
> （三）金融、邮政、通讯企业的室内营业场所和书店、商场（店）、超市的室内区域；
> （四）影剧院、音乐厅、档案馆、图书馆、博物馆（院）、美术馆、陈列馆、展览馆、科技馆、互联网上网服务营业场所和老年文体娱乐活动场所的室内区域；
> （五）各类体育场馆、运动健身场所的室内区域和室外的观众坐席、比赛赛场区域；
> （六）各种公共场所电梯内区域；
> （七）客运公共汽车、长途汽车、电瓶车、出租汽车、轨道交通车辆、轮渡船、火车及其等候和售票的室内区域；
> （八）国家机关、企事业单位、社会团体的室内区域；
> （九）法律、法规、规章规定的其他禁止吸烟的场所。

[第 9 条 · 体育和运动健身场所的室内区域、室外观众席和比赛区禁止吸烟 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育和运动健身场所的室内区域、室外观众席和比赛区禁止吸烟。体育和运动健身场所的室内区域、室外观众席和比赛区禁止吸烟 -/
def sportsAreaSmokingBan (sportsVenue indoors outdoorSpectator outdoorCompetition : Bool) : Bool := sportsVenue && (indoors || outdoorSpectator || outdoorCompetition)
theorem sportsAreaSmokingBanExamples : sportsAreaSmokingBan true false true false = true ∧ sportsAreaSmokingBan true false false false = false := by decide
example : sportsAreaSmokingBan true false true false = true := by decide
example : sportsAreaSmokingBan true false false false = false := by decide
```

</details>

> 第十三条　鼓励本条例规定以外的公共场所和工作场所禁止吸烟。

[第 13 条 · 鼓励在条例规定以外的公共场所和工作场所禁止吸烟 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励在条例规定以外的公共场所和工作场所禁止吸烟。鼓励在条例规定以外的公共场所和工作场所禁止吸烟 -/
def encouragesAdditionalBan (alreadySpecified publicPlace workplace : Bool) : Bool := !alreadySpecified && (publicPlace || workplace)
theorem encouragesAdditionalBanExamples : encouragesAdditionalBan false false true = true ∧ encouragesAdditionalBan true true false = false := by decide
example : encouragesAdditionalBan false false true = true := by decide
example : encouragesAdditionalBan true true false = false := by decide
```

</details>

> 第十五条　任何单位和个人有权要求在禁止吸烟场所和限制吸烟场所的非吸烟室或者非划定吸烟区的吸烟者立即停止吸烟，有权要求控制吸烟场所的经营者或者管理者履行禁止吸烟管理职责，对不履行管理职责的，可以举报和投诉。

[第 15 条 · 可要求禁烟场所或限烟场所非吸烟区的吸烟者立即停止 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可要求禁烟场所或限烟场所非吸烟区的吸烟者立即停止。可要求禁烟场所或限烟场所非吸烟区的吸烟者立即停止 -/
def mayRequestSmokingStop (smoking prohibitedPlace restrictedPlace smokingRoomOrArea : Bool) : Bool := smoking && (prohibitedPlace || (restrictedPlace && !smokingRoomOrArea))
theorem mayRequestSmokingStopExamples : mayRequestSmokingStop true false true false = true ∧ mayRequestSmokingStop true false true true = false := by decide
example : mayRequestSmokingStop true false true false = true := by decide
example : mayRequestSmokingStop true false true true = false := by decide
```

</details>

> 第十六条　烟草制品销售者应当在营业场所显著位置设置吸烟有害健康和禁止向未成年人出售烟草制品的明显标识。禁止向未成年人出售烟草制品，对难以判断购买者年龄的，烟草制品销售者应当要求其出示身份证件。

[第 16 条 · 烟草购买者年龄难以判断时销售者应当索要身份证件 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟草购买者年龄难以判断时销售者应当索要身份证件。烟草购买者年龄难以判断时销售者应当索要身份证件 -/
def requiresBuyerIdentification (tobaccoSeller ageUnclear : Bool) : Bool := tobaccoSeller && ageUnclear
theorem requiresBuyerIdentificationExamples : requiresBuyerIdentification true true = true ∧ requiresBuyerIdentification true false = false := by decide
example : requiresBuyerIdentification true true = true := by decide
example : requiresBuyerIdentification true false = false := by decide
```

</details>

> 第二十条　市、县（区）卫生健康行政主管部门应当对禁止吸烟场所的烟草烟雾浓度进行监测，并将监测的结果向社会公布，监测结果作为其文明单位评比的重要依据之一。

[第 20 条 · 市或县区卫健主管部门对禁烟场所负有监测及公开职责 · 查看 Lean 形式化](兰州市公共场所控制吸烟条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市或县区卫健主管部门对禁烟场所负有监测及公开职责。市或县区卫健主管部门对禁烟场所负有监测及公开职责 -/
def hasPublicMonitoringDuty (healthDepartment cityLevel countyDistrictLevel prohibitedPlace : Bool) : Bool := healthDepartment && (cityLevel || countyDistrictLevel) && prohibitedPlace
theorem hasPublicMonitoringDutyExamples : hasPublicMonitoringDuty true false true true = true ∧ hasPublicMonitoringDuty true false true false = false := by decide
example : hasPublicMonitoringDuty true false true true = true := by decide
example : hasPublicMonitoringDuty true false true false = false := by decide
```

</details>

### [兰州市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1)

国家库快照版本 4028abcc6127779301612805195646c1。

> 第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
> 军事机关、公安机关以及动物园、科研机构等单位因特定工作需要饲养犬只的，按照有关法律、法规的规定执行。

[第 2 条 · 本市犬只饲养、经营、管理以及特定工作饲养的适用规则 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市犬只饲养、经营、管理以及特定工作饲养的适用规则。本市犬只饲养、经营、管理以及特定工作饲养的适用规则 -/
def ordinaryDogRegulationApplies (inCity coveredActivity specialWorkingDog : Bool) : Bool := inCity && coveredActivity && !specialWorkingDog
theorem ordinaryDogRegulationAppliesExamples : ordinaryDogRegulationApplies true true false = true ∧ ordinaryDogRegulationApplies true true true = false := by decide
example : ordinaryDogRegulationApplies true true false = true := by decide
example : ordinaryDogRegulationApplies true true true = false := by decide
```

</details>

> 第十五条　卫生计生行政部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和患者的诊治工作。
> 人用狂犬病等免疫点的设置和服务应当方便群众、及时有效。

[第 15 条 · 疾病预防宣传教育列为卫生计生部门职能 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疾病预防宣传教育列为卫生计生部门职能。疾病预防宣传教育列为卫生计生部门职能 -/
def hasPreventionEducationDuty (healthFamilyPlanningDepartment preventionEducation : Bool) : Bool := healthFamilyPlanningDepartment && preventionEducation
theorem hasPreventionEducationDutyExamples : hasPreventionEducationDuty true true = true ∧ hasPreventionEducationDuty false true = false := by decide
example : hasPreventionEducationDuty true true = true := by decide
example : hasPreventionEducationDuty false true = false := by decide
```

</details>

> 第十八条　严格管理区实行犬只登记、年审和免疫制度；一般管理区实行免疫制度。
> 犬只的免疫费用由养犬人自行负担。

[第 18 条 · 严格管理区实行犬只登记及年审 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区实行犬只登记及年审。严格管理区实行犬只登记及年审 -/
def requiresRegistrationAndReview (strictZone dogKept : Bool) : Bool := strictZone && dogKept
theorem requiresRegistrationAndReviewExamples : requiresRegistrationAndReview true true = true ∧ requiresRegistrationAndReview false true = false := by decide
example : requiresRegistrationAndReview true true = true := by decide
example : requiresRegistrationAndReview false true = false := by decide
```

</details>

> 第二十九条　养犬人应当遵守下列规定:
> （一）按照本条例规定，按时携带犬只进行免疫、电子标识植入和登记；
> （二）不得在集体宿舍和合租屋内饲养犬只；
> （三）不得因犬吠影响他人正常生活；
> （四）不得放任、驱使犬只恐吓、伤害他人；
> （五）不得组织、参与"斗犬"活动；
> （六）不得遗弃、虐待或者擅自处死犬只；
> （七）不得擅自掩埋或者随意抛弃犬只尸体；
> （八）不得放任犬只在道路上乱跑影响交通秩序和安全；
> （九）不得携带禁养犬进入严格管理区；
> （十）不得伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件；
> （十一）法律、法规的有关规定。

[第 29 条 · 集体宿舍和合租屋禁止饲养犬只 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体宿舍和合租屋禁止饲养犬只。集体宿舍和合租屋禁止饲养犬只 -/
def prohibitedDogHousing (keepsDog dormitory sharedRental : Bool) : Bool := keepsDog && (dormitory || sharedRental)
theorem prohibitedDogHousingExamples : prohibitedDogHousing true false true = true ∧ prohibitedDogHousing true false false = false := by decide
example : prohibitedDogHousing true false true = true := by decide
example : prohibitedDogHousing true false false = false := by decide
```

</details>

> 第三十二条　本条例第三十条第（八）项、第三十一条不适用于携带导盲犬的盲人和携带扶助犬的肢体重残人。

[第 32 条 · 导盲犬随盲人或扶助犬随肢体重残人时适用指定条款例外 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 导盲犬随盲人或扶助犬随肢体重残人时适用指定条款例外。导盲犬随盲人或扶助犬随肢体重残人时适用指定条款例外 -/
def hasAssistanceDogException (blind guideDog significantPhysicalDisability assistanceDog : Bool) : Bool := (blind && guideDog) || (significantPhysicalDisability && assistanceDog)
theorem hasAssistanceDogExceptionExamples : hasAssistanceDogException false false true true = true ∧ hasAssistanceDogException true false false true = false := by decide
example : hasAssistanceDogException false false true true = true := by decide
example : hasAssistanceDogException true false false true = false := by decide
```

</details>

> 第三十四条　养犬人未遵守携带犬只外出规定,致使犬只伤亡的，由养犬人自行承担损失。

[第 34 条 · 未遵守外出规定致犬伤亡时由养犬人自行承担损失 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未遵守外出规定致犬伤亡时由养犬人自行承担损失。未遵守外出规定致犬伤亡时由养犬人自行承担损失 -/
def ownerBearsOutingLoss (violatedOutingRules causedDogInjuryOrDeath : Bool) : Bool := violatedOutingRules && causedDogInjuryOrDeath
theorem ownerBearsOutingLossExamples : ownerBearsOutingLoss true true = true ∧ ownerBearsOutingLoss false true = false := by decide
example : ownerBearsOutingLoss true true = true := by decide
example : ownerBearsOutingLoss false true = false := by decide
```

</details>

> 第三十五条　携带外地犬只进入本市养犬严格管理区的，应当携带犬只免疫、检疫证明和养犬登记证书；未办理犬只免疫、检疫证明和养犬登记证书的，应当到本市有关部门办理相关证明。

[第 35 条 · 外地犬进入严格管理区而缺所需证书时须向本市有关部门办理 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外地犬进入严格管理区而缺所需证书时须向本市有关部门办理。外地犬进入严格管理区而缺所需证书时须向本市有关部门办理 -/
def mustObtainCityDocuments (nonLocal entersStrictZone immunizationCertificate quarantineCertificate registration : Bool) : Bool := nonLocal && entersStrictZone && !(immunizationCertificate && quarantineCertificate && registration)
theorem mustObtainCityDocumentsExamples : mustObtainCityDocuments true true true false true = true ∧ mustObtainCityDocuments true true true true true = false := by decide
example : mustObtainCityDocuments true true true false true = true := by decide
example : mustObtainCityDocuments true true true true true = false := by decide
```

</details>

> 第三十九条　犬只死亡的，养犬人或者犬只诊疗机构应当将犬只尸体送往犬只留检所，由犬只留检所对犬只尸体进行无害化处理。

[第 39 条 · 犬只死亡后送交犬只留检所的主体范围 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只死亡后送交犬只留检所的主体范围。犬只死亡后送交犬只留检所的主体范围 -/
def mustSendToHoldingFacility (dogDied keeper veterinaryFacility : Bool) : Bool := dogDied && (keeper || veterinaryFacility)
theorem mustSendToHoldingFacilityExamples : mustSendToHoldingFacility true false true = true ∧ mustSendToHoldingFacility false true false = false := by decide
example : mustSendToHoldingFacility true false true = true := by decide
example : mustSendToHoldingFacility false true false = false := by decide
```

</details>

> 第四十条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送到犬只留检所，进行传染病检验，并将检验情况报送公安机关载入犬只登记电子档案。

[第 40 条 · 伤人犬由养犬人在二十四小时内送交犬只留检所 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伤人犬由养犬人在二十四小时内送交犬只留检所。伤人犬由养犬人在二十四小时内送交犬只留检所 -/
def meetsHoldingDeliveryDeadline (injuredPerson deliveredToHoldingFacility : Bool) (elapsedHours : Nat) : Bool := injuredPerson && deliveredToHoldingFacility && decide (elapsedHours ≤ 24)
theorem meetsHoldingDeliveryDeadlineExamples : meetsHoldingDeliveryDeadline true true 24 = true ∧ meetsHoldingDeliveryDeadline true true 25 = false := by decide
example : meetsHoldingDeliveryDeadline true true 24 = true := by decide
example : meetsHoldingDeliveryDeadline true true 25 = false := by decide
```

</details>

> 第四十一条　从事犬只经营活动的，应当符合国家规定的动物防疫条件和经营条件，依法办理相关许可、登记、证明，并接受工商和畜牧兽医管理部门的监督检查。
> 从事犬只诊疗活动的，还应当依法取得畜牧兽医部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医资格。
> 犬只救助机构不得从事犬只繁殖、经营活动。

[第 41 条 · 犬只救助机构不得从事繁殖和经营 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只救助机构不得从事繁殖和经营。犬只救助机构不得从事繁殖和经营 -/
def prohibitsRescueBusinessActivity (rescueInstitution breeding business : Bool) : Bool := rescueInstitution && (breeding || business)
theorem prohibitsRescueBusinessActivityExamples : prohibitsRescueBusinessActivity true false true = true ∧ prohibitsRescueBusinessActivity true false false = false := by decide
example : prohibitsRescueBusinessActivity true false true = true := by decide
example : prohibitsRescueBusinessActivity true false false = false := by decide
```

</details>

> 第四十五条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明和电子标识植入的证明。
> 未按照规定对适龄犬只进行狂犬病免疫的，禁止用于经营销售。
> 犬只出生不满三个月交易的可以不受本条第一款中有关电子标识植入证明的限制。

[第 45 条 · 犬只交易中电子标识证明的三个月年龄界限 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只交易中电子标识证明的三个月年龄界限。犬只交易中电子标识证明的三个月年龄界限 -/
def requiresMarketIdentificationProof (marketTransaction : Bool) (ageMonths : Nat) : Bool := marketTransaction && decide (3 ≤ ageMonths)
theorem requiresMarketIdentificationProofExamples : requiresMarketIdentificationProof true 3 = true ∧ requiresMarketIdentificationProof true 2 = false := by decide
example : requiresMarketIdentificationProof true 3 = true := by decide
example : requiresMarketIdentificationProof true 2 = false := by decide
```

</details>

> 第四十六条　犬只交易市场应当实行定期休市消毒或者市场区域轮休消毒制度。

[第 46 条 · 犬只交易市场可采用定期休市消毒或区域轮休消毒制度 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只交易市场可采用定期休市消毒或区域轮休消毒制度。犬只交易市场可采用定期休市消毒或区域轮休消毒制度 -/
def hasRequiredMarketArrangement (market periodicClosure rotatingAreas : Bool) : Bool := market && (periodicClosure || rotatingAreas)
theorem hasRequiredMarketArrangementExamples : hasRequiredMarketArrangement true false true = true ∧ hasRequiredMarketArrangement true false false = false := by decide
example : hasRequiredMarketArrangement true false true = true := by decide
example : hasRequiredMarketArrangement true false false = false := by decide
```

</details>

> 第五十二条　本条例中的养犬人是指饲养犬只的个人或者单位。
> 本条例中的犬只电子标识，俗称"电子芯片"，
> 大小约为半个大米粒，由犬只医疗机构的专业人员用专用器具植入犬只耳后脖颈部位的皮下，一次植入，终身携带，内有只读和可改写的犬只身份编号，用于犬只管理具有安全、科学、方便的功能。该电子标识是养犬管理和服务电子信息系统的组成部分。
> 本条例中的黄河风情线是指位于黄河城区段两岸，南至南滨河路非机动车道北边缘线，北至北滨河路非机动车道南边缘线，实际已经建成的供市民休闲游览的区域。

[第 52 条 · 养犬人包括实际饲养犬只的个人或单位 · 查看 Lean 形式化](兰州市养犬管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人包括实际饲养犬只的个人或单位。养犬人包括实际饲养犬只的个人或单位 -/
def isDogKeeper (keepsDog individual organization : Bool) : Bool := keepsDog && (individual || organization)
theorem isDogKeeperExamples : isDogKeeper true false true = true ∧ isDogKeeper false true false = false := by decide
example : isDogKeeper true false true = true := by decide
example : isDogKeeper false true false = false := by decide
```

</details>

### [兰州市南北两山绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d)

索引公布日 2018-05-07，施行日 2018-05-07。

> 第四十五条　直接为南北两山绿化服务的工程设施是指：
> （一）护林、森林病虫害防治、森林防火、木材检疫设施；
> （二）培育、生产、贮存种子、苗木的设施；
> （三）林业科研、试验、示范设施；
> （四）管护及办公设施；
> （五）供水、供电、供热、供气、通讯、道路等基础设施；
> （六）环境整治、地质灾害隐患消除设施。

[第 45 条 · 直接为两山绿化服务的设施范围 · 查看 Lean 形式化](兰州市南北两山绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接为两山绿化服务的设施范围。符合所列用途且直接服务南北两山绿化的设施纳入术语范围 -/
def mountainGreeningDirectServiceFacilities (servesNorthAndSouthMountainGreening forestryStewardship seedlingServices research administration infrastructure environmentalRemediation : Bool) : Bool :=
  servesNorthAndSouthMountainGreening && (forestryStewardship || seedlingServices || research || administration || infrastructure || environmentalRemediation)

theorem mountainGreeningDirectServiceFacilitiesBoundary :
    mountainGreeningDirectServiceFacilities true true true true true true true = true ∧ mountainGreeningDirectServiceFacilities false true true true true true true = false := by decide

example : mountainGreeningDirectServiceFacilities true true true true true true true = true := by decide
example : mountainGreeningDirectServiceFacilities false true true true true true true = false := by decide
```

</details>

### [兰州市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef)

索引公布日 2024-12-20，施行日 2024-12-20。

> 第六十条　法规的施行日期由该法规作出规定，并在公告中载明。新制定法规的施行日期除必需即时生效的外，一般应当与公布时间相隔一至三个月。

[第 60 条 · 全文 · 查看 Lean 形式化](兰州市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。施行日由法规规定并在公告载明，新法规除必需即时生效外通常与公布相隔一至三个月。 -/
def ordinaryCommencementComplies60
    (specifiedInRegulation announced mustTakeImmediateEffect : Bool) (monthsAfterPublication : Nat) : Bool :=
  specifiedInRegulation && announced &&
    (if mustTakeImmediateEffect then decide (monthsAfterPublication = 0)
     else decide (1 ≤ monthsAfterPublication ∧ monthsAfterPublication ≤ 3))
theorem ordinaryCommencement60 : ordinaryCommencementComplies60 true true false 1 = true := by decide
example : ordinaryCommencementComplies60 true true false 3 = true := by decide
example : ordinaryCommencementComplies60 true true true 0 = true := by decide
example : ordinaryCommencementComplies60 true true false 0 = false := by decide
example : ordinaryCommencementComplies60 true true false 4 = false := by decide
```

</details>

### [兰州市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第三十条　地下空间的开发和利用应当与本市经济和技术发展水平相适应，遵循统筹安排、综合开发、合理利用的原则，在符合城乡规划、保证公共安全的前提下，充分考虑防灾减灾、人民防空、地下交通和地下管线等需要，并履行规划审批手续。

[第 30 条 · 地下空间开发利用规划审批 · 查看 Lean 形式化](兰州市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间开发利用规划审批。地下空间开发利用符合城乡规划和公共安全并考虑所列公共需要，依法履行审批手续 -/
def undergroundDevelopmentPlanningGate (undergroundDevelopment compatibleWithPlanning publicSafetyAdequate publicNeedsConsidered planningApproval : Bool) : Bool :=
  undergroundDevelopment && compatibleWithPlanning && publicSafetyAdequate && publicNeedsConsidered && planningApproval

theorem undergroundDevelopmentPlanningGateBoundary :
    undergroundDevelopmentPlanningGate true true true true true = true ∧ undergroundDevelopmentPlanningGate true true true true false = false := by decide

example : undergroundDevelopmentPlanningGate true true true true true = true := by decide
example : undergroundDevelopmentPlanningGate true true true true false = false := by decide
```

</details>

> 第七十九条　按照《甘肃省城乡规划条例》的规定和省人民政府的批准，红古区具有县的规划管理职责。

[第 79 条 · 红古区县级规划职责 · 查看 Lean 形式化](兰州市城乡规划条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红古区县级规划职责。根据省条例及省政府批准，红古区承担县的规划管理职责 -/
def hongguCountyPlanningDuty (hongguDistrict planningAdministration provincialApproval : Bool) : Bool :=
  hongguDistrict && planningAdministration && provincialApproval

theorem hongguCountyPlanningDutyBoundary :
    hongguCountyPlanningDuty true true true = true ∧ hongguCountyPlanningDuty true true false = false := by decide

example : hongguCountyPlanningDuty true true true = true := by decide
example : hongguCountyPlanningDuty true true false = false := by decide
```

</details>

### [兰州市城市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29)

索引公布日 2017-08-07，施行日 2017-11-01。

> 第一条　为了促进畅交通、治污染和公共汽车（含以电力、天然气以及其他燃料为动力的公共电车、公共燃气车等，以下统称为"公共汽车"）客运事业的发展，规范公共汽车客运活动，保障运营安全，提高服务质量，维护公共汽车客运当事人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](兰州市城市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。发展公交客运、提高服务质量并维护客运当事人合法权益。 -/
def transportPurposeApplies (serviceGrowth serviceQuality lawfulInterests : Bool) : Bool :=
  serviceGrowth && serviceQuality && lawfulInterests
theorem transportPurposeTrigger (serviceGrowth serviceQuality lawfulInterests : Bool) :
    transportPurposeApplies serviceGrowth serviceQuality lawfulInterests = true ↔ (serviceGrowth = true) ∧ (serviceQuality = true) ∧ (lawfulInterests = true) := by
  cases serviceGrowth <;> cases serviceQuality <;> cases lawfulInterests <;> decide
example : transportPurposeApplies true true true = true := by decide
example : transportPurposeApplies true true false = false := by decide
```

</details>

> 第二十三条　公共汽车客运实行特许经营。特许经营权应当通过招投标的方式取得；以招投标方式无法确定的，由道路运输管理机构从已取得运营权的运营企业中择优选择。

[第 23 条 · 招投标落空时的选择 · 查看 Lean 形式化](兰州市城市公共汽车客运管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招投标落空时的选择。招投标无法确定时，道路运输管理机构在已取得运营权的运营企业中择优选择。 -/
def alternativeSelectionApplies (tenderUnable existingOperator meritSelection : Bool) : Bool :=
  tenderUnable && existingOperator && meritSelection
theorem alternativeSelectionTrigger (tenderUnable existingOperator meritSelection : Bool) :
    alternativeSelectionApplies tenderUnable existingOperator meritSelection = true ↔ (tenderUnable = true) ∧ (existingOperator = true) ∧ (meritSelection = true) := by
  cases tenderUnable <;> cases existingOperator <;> cases meritSelection <;> decide
example : alternativeSelectionApplies true true true = true := by decide
example : alternativeSelectionApplies true false true = false := by decide
```

</details>

> 第二十八条　从事公共汽车客运经营的车辆，应符合国家、行业标准和下列规定：
> （一）车辆性能符合国家规定的安全技术标准，污染物排放符合相关标准；
> （二）车辆整洁、设施完好；
> （三）配置智能车载一体化终端、救生锤、灭火器等运营设备和安全设备；
> （四）安装具有车辆行驶轨迹记录功能的车载设备、接入具备车辆数据传输、处理和管理的智能化系统平台；
> （五）设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位；
> （六）在规定位置张贴线路走向示意图、运营收费标准、禁烟标志、乘坐规则和投诉联系方式；
> （七）车载电子刷卡机或者投币箱等收费设施的价格设置正确，使用功能正常；
> （八）法律、法规规定的其他条件。

[第 28 条 · 第六项张贴信息 · 查看 Lean 形式化](兰州市城市公共汽车客运管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项张贴信息。运营车辆在规定位置应张贴路线示意、收费标准、禁烟标志、乘坐规则和投诉联系方式。 -/
def vehiclePostingApplies (route fare noSmoking rules complaints : Bool) : Bool :=
  route && fare && noSmoking && rules && complaints
theorem vehiclePostingTrigger (route fare noSmoking rules complaints : Bool) :
    vehiclePostingApplies route fare noSmoking rules complaints = true ↔ (route = true) ∧ (fare = true) ∧ (noSmoking = true) ∧ (rules = true) ∧ (complaints = true) := by
  cases route <;> cases fare <;> cases noSmoking <;> cases rules <;> cases complaints <;> decide
example : vehiclePostingApplies true true true true true = true := by decide
example : vehiclePostingApplies true true true true false = false := by decide
```

</details>

> 第三十四条　乘客应当遵守下列规定：
> （一）听从驾驶员、乘务员的指引，排队等车，按序乘车，前门上车，后门下车，按规定支付乘车费；
> （二）不得携带易燃、易爆、剧毒、管制刀具等危险品及易污染车厢环境的物品乘车，应当配合驾驶员、乘务员做好安检工作；
> （三）不得有强行上下车、抢夺方向盘、殴打驾驶员等严重影响运营安全及妨碍车辆行驶、停靠的危险行为；
> （四）不得携带重量、体积、占地面积超过乘坐规则规定的物品上车；
> （五）不得在车内吸烟、随地吐痰或者向车内外扔纸屑、果皮等垃圾；
> （六）除导盲犬等残障人士的扶助犬外，不得携带其他宠物乘车；
> （七）不得冒用、串用他人所持有的优惠票卡；
> （八）不得有损坏车内设施或者在车内躺卧、蹬踏座位、将身体任何部位伸出窗外等行为；
> （九）不得在车内从事营销、行乞、卖艺及散发宣传品等活动；
> （十）学龄前儿童以及醉酒者、精神病患者，应当有他人陪同乘车。
> 乘客违反本条前款规定，经劝阻拒不改正的，驾驶员、乘务员可以拒绝为其提供运营服务，并可以向相关部门报告。相关部门接到报告后，应当及时处理。对未按照规定支付乘车费的，驾驶员、乘务员应当要求其补交乘车费。

[第 34 条 · 第二款补交车费 · 查看 Lean 形式化](兰州市城市公共汽车客运管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款补交车费。乘客未按规定支付乘车费的，驾驶员、乘务员应要求其补交。 -/
def unpaidFareRequestApplies (passenger fareUnpaid : Bool) : Bool :=
  passenger && fareUnpaid
theorem unpaidFareRequestTrigger (passenger fareUnpaid : Bool) :
    unpaidFareRequestApplies passenger fareUnpaid = true ↔ (passenger = true) ∧ (fareUnpaid = true) := by
  cases passenger <;> cases fareUnpaid <;> decide
example : unpaidFareRequestApplies true true = true := by decide
example : unpaidFareRequestApplies true false = false := by decide
```

</details>

> 第四十七条　违反本条例规定，乘客有下列行为之一的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
> （一）携带易燃、易爆、剧毒等危险品乘车的；
> （二）强行上下车、抢夺方向盘、殴打驾驶员的；
> （三）故意损坏车内设施的。

[第 47 条 · 第三项设施损坏 · 查看 Lean 形式化](兰州市城市公共汽车客运管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项设施损坏。乘客故意损坏车内设施的，由公安机关依法处罚。 -/
def facilityDamagePenaltyApplies (passenger intentional facilityDamage : Bool) : Bool :=
  passenger && intentional && facilityDamage
theorem facilityDamagePenaltyTrigger (passenger intentional facilityDamage : Bool) :
    facilityDamagePenaltyApplies passenger intentional facilityDamage = true ↔ (passenger = true) ∧ (intentional = true) ∧ (facilityDamage = true) := by
  cases passenger <;> cases intentional <;> cases facilityDamage <;> decide
example : facilityDamagePenaltyApplies true true true = true := by decide
example : facilityDamagePenaltyApplies true false true = false := by decide
```

</details>

### [兰州市城市园林绿化管理办法](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176)

索引公布日 2021-04-14，施行日 2021-04-14。

> 第三条　本办法所称城市绿地，是指公共绿地、居住区绿地、单位附属绿地、防护绿地、生产绿地和城市风景林地。

[第 3 条 · 城市绿地的定义 · 查看 Lean 形式化](兰州市城市园林绿化管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地的定义。城市绿地包括公共、居住区、单位附属、防护、生产绿地及城市风景林地 -/
inductive LandKind where
  | publicGreen | residentialGreen | attachedGreen | protectiveGreen
  | productionGreen | scenicForest | other

def urbanGreenSpace : LandKind → Bool
  | .publicGreen | .residentialGreen | .attachedGreen | .protectiveGreen
  | .productionGreen | .scenicForest => true
  | .other => false

theorem attached_green_space_is_urban : urbanGreenSpace .attachedGreen = true := rfl

example : urbanGreenSpace .scenicForest = true := rfl
example : urbanGreenSpace .other = false := rfl
```

</details>

> 第十三条　本市行政区域内的单位和个人都有责任和义务保护城市绿地、树木花草和园林设施，参加绿化、美化城市的活动，有权制止、检举和控告侵占、危害、破坏城市绿地、树木花草和园林设施的行为。

[第 13 条 · 保护义务与行为救济 · 查看 Lean 形式化](兰州市城市园林绿化管理办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护义务与行为救济。市内单位和个人均负保护义务，对侵占、危害或破坏列明对象的行为有权制止、检举和控告 -/
inductive Actor where
  | organization | person

def greeningParticipationDuty (insideCity : Bool) (_actor : Actor) : Bool :=
  insideCity

inductive GreenAsset where
  | greenSpace | treesAndFlowers | gardenFacility

inductive Response where
  | stop | report | complain

def protectionDuty (insideCity : Bool) : Actor → GreenAsset → Bool
  | .organization, _ | .person, _ => insideCity

def protectedResponse (insideCity encroaches endangers damages : Bool)
    (actor : Actor) (asset : GreenAsset) : Response → Bool
  | .stop | .report | .complain =>
    protectionDuty insideCity actor asset && (encroaches || endangers || damages)

theorem person_can_complain_about_facility_damage :
    protectedResponse true false false true .person .gardenFacility .complain = true := rfl

example : protectedResponse true true false false .organization .greenSpace .stop = true := rfl
example : protectedResponse true false false false .person .treesAndFlowers .report = false := rfl
```

</details>

> 第二十一条　市、区（县）城市园林绿化专业单位，要做好管辖范围内城市绿地、树木花草的养护管理工作，适时松土、浇水、施肥、修剪，去除死树、枯枝。对遭受意外伤害的树木及时采取救护措施，并查明原因和责任。要加强病虫害的预测预报及防治工作。
> 各种树木、花卉和种子未经检疫或检疫不合格的，不得调入、调出本市。

[第 21 条 · 专业养护职责与调运检疫条件 · 查看 Lean 形式化](兰州市城市园林绿化管理办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业养护职责与调运检疫条件。专业单位负责辖区养护，对意外受伤树木及时救护并查明原因和责任。两种调运方向均受检疫条件约束 -/
inductive MaintenanceTask where
  | loosenSoil | water | fertilize | prune | removeDeadTrees | removeDeadBranches
  | forecastPests | preventAndControlPests

def maintenanceDuty (professionalUnit withinJurisdiction : Bool) (_task : MaintenanceTask) : Bool :=
  professionalUnit && withinJurisdiction

example : maintenanceDuty true true .removeDeadBranches = true := rfl
example : maintenanceDuty true false .water = false := rfl

inductive TransferDirection where
  | inward | outward

inductive CoveredPlant where
  | tree | flower | seed

def accidentResponseDuty (withinJurisdiction accidentalTreeInjury : Bool) : Bool :=
  withinJurisdiction && accidentalTreeInjury

def transferProhibited (_direction : TransferDirection) (_plant : CoveredPlant)
    (inspected passed : Bool) : Bool :=
  !(inspected && passed)

theorem uninspected_items_barred_both_directions (direction : TransferDirection)
    (plant : CoveredPlant) (passed : Bool) :
    transferProhibited direction plant false passed = true := rfl

example : accidentResponseDuty true true = true := rfl
example : accidentResponseDuty false true = false := rfl
example : transferProhibited .outward .seed true false = true := rfl
example : transferProhibited .inward .flower true true = false := rfl
```

</details>

### [兰州市城市市容和环境卫生管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第四条　城市市容和环境卫生工作实行统一领导，分级负责，专业人员管理与公众参与、社会监督相结合的原则。

[第 4 条 · 城市市容和环境卫生工作的原则 · 查看 Lean 形式化](兰州市城市市容和环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市容和环境卫生工作的原则。统一领导、分级负责、专业人员管理、公众参与及社会监督均属于条文所列原则 -/
def satisfiesWorkPrinciples (unifiedLeadership tieredResponsibility professionalManagement
    publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && professionalManagement &&
    publicParticipation && socialOversight

theorem social_oversight_is_required (leadership tiers professionals publicInput : Bool) :
    satisfiesWorkPrinciples leadership tiers professionals publicInput false = false := by
  simp [satisfiesWorkPrinciples]

example : satisfiesWorkPrinciples true true true true true = true := rfl
example : satisfiesWorkPrinciples true true true false true = false := rfl
```

</details>

### [兰州市文明城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb)

索引公布日 2025-08-13，施行日 2025-09-01。

> 第三十九条　倡导鼓励个人依法无偿献血，自愿捐献造血干细胞、人体组织和器官。

[第 39 条 · 无偿献血和自愿捐献倡议 · 查看 Lean 形式化](兰州市文明城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血和自愿捐献倡议。倡导鼓励个人依法无偿献血及自愿捐献条列人体材料 -/
def voluntaryDonationsSupported (individual lawful bloodDonation unpaid listedDonation voluntary : Bool) : Bool :=
  individual && lawful && ((bloodDonation && unpaid) || (listedDonation && voluntary))

theorem voluntaryDonationsSupportedBoundary :
    voluntaryDonationsSupported true true true true true true = true ∧ voluntaryDonationsSupported true false true true true true = false := by decide

example : voluntaryDonationsSupported true true true true true true = true := by decide
example : voluntaryDonationsSupported true false true true true true = false := by decide
```

</details>

### [兰州市无公害蔬菜管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99)

索引公布日 2021-04-14，施行日 2021-04-14。

> 第十九条　鼓励无公害蔬菜生产者使用生物农药、生态肥料、有机肥料、微生物肥料和可降解地膜等农业投入品。

[第 19 条 · 无公害蔬菜生产者使用可降解地膜的鼓励规定 · 查看 Lean 形式化](兰州市无公害蔬菜管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无公害蔬菜生产者使用可降解地膜的鼓励规定。条文明示鼓励无公害蔬菜生产者使用可降解地膜。 -/
def degradableFilmUseEncouraged (coveredProducer usesDegradableFilm : Bool) : Bool :=
  coveredProducer && usesDegradableFilm

theorem degradableFilmEncouragementRequiresCoveredProducer (usesDegradableFilm : Bool) :
    degradableFilmUseEncouraged false usesDegradableFilm = false := by
  rfl

example : degradableFilmUseEncouraged true true = true := by decide
example : degradableFilmUseEncouraged true false = false := by decide
```

</details>

### [兰州市机动车排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十八条　公安机关交通管理部门对未经定期排放检验或者经检验不符合本市执行排放标准的机动车，不予办理注册或者转入登记。
> 新购置的列入国家环保达标车型目录的轻型汽油车在注册登记时，免予排放检验。

[第 18 条 · 机动车注册、转入登记的排放检验及注册免检条件 · 查看 Lean 形式化](兰州市机动车排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车注册、转入登记的排放检验及注册免检条件。适用排放检验的机动车未经定期检验或检验未达本市标准，公安机关交通管理部门不予注册或转入登记。新购且列入国家环保达标车型目录的轻型汽油车在注册时免予排放检验。 -/
inductive RegistrationKind where
  | initial
  | transfer

inductive EmissionsInspection where
  | missing
  | belowCityStandard
  | meetsCityStandard

def registrationInspectionExempt (kind : RegistrationKind)
    (newlyPurchased inNationalCatalog lightGasolineVehicle : Bool) : Bool :=
  match kind with
  | .initial => newlyPurchased && inNationalCatalog && lightGasolineVehicle
  | .transfer => false

def refuseForEmissions (kind : RegistrationKind) (inspection : EmissionsInspection)
    (newlyPurchased inNationalCatalog lightGasolineVehicle : Bool) : Bool :=
  match inspection with
  | .belowCityStandard => true
  | .meetsCityStandard => false
  | .missing => !(registrationInspectionExempt kind newlyPurchased inNationalCatalog lightGasolineVehicle)

theorem qualifyingVehicleTransferStillRequiresInspection :
    refuseForEmissions .transfer .missing true true true = true := by decide

example : refuseForEmissions .initial .missing true true true = false := by decide
example : refuseForEmissions .initial .missing true false true = true := by decide
example : refuseForEmissions .transfer .belowCityStandard false false false = true := by decide
example : refuseForEmissions .transfer .meetsCityStandard false false false = false := by decide
```

</details>

### [兰州市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf)

索引公布日 2020-08-07，施行日 2020-10-01。

> 第四十一条　实施人工影响天气作业使用的炮弹、火箭弹，应当按照有关法律法规和国家有关规定由当地人民武装部协助运输、存储和管理。

[第 41 条 · 依法定规则提供属地机关协助 · 查看 Lean 形式化](兰州市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法定规则提供属地机关协助。人工影响天气活动涉及本条管理对象时，由当地人民武装部按规定提供管理协助 -/
def weatherOperationAdministrativeAssistance (weatherModificationActivity coveredRegulatedItems localArmedForcesDepartment statutoryManagementAssistance : Bool) : Bool :=
  weatherModificationActivity && coveredRegulatedItems && localArmedForcesDepartment && statutoryManagementAssistance

theorem weatherOperationAdministrativeAssistanceBoundary :
    weatherOperationAdministrativeAssistance true true true true = true ∧ weatherOperationAdministrativeAssistance true true true false = false := by decide

example : weatherOperationAdministrativeAssistance true true true true = true := by decide
example : weatherOperationAdministrativeAssistance true true true false = false := by decide
```

</details>

### [兰州市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c)

索引公布日 2024-06-21，施行日 2024-08-01。

> 第一条　为了加强河道管理，保障防洪安全，保护和改善河道生态环境，发挥河道综合功能，促进黄河流域高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《甘肃省河道管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](兰州市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强河道管理，保护和改善河道生态环境，促进黄河流域高质量发展。 -/
def riverPurposeApplies (riverManagement ecology basinDevelopment : Bool) : Bool :=
  riverManagement && ecology && basinDevelopment
theorem riverPurposeTrigger (riverManagement ecology basinDevelopment : Bool) :
    riverPurposeApplies riverManagement ecology basinDevelopment = true ↔ (riverManagement = true) ∧ (ecology = true) ∧ (basinDevelopment = true) := by
  cases riverManagement <;> cases ecology <;> cases basinDevelopment <;> decide
example : riverPurposeApplies true true true = true := by decide
example : riverPurposeApplies true false true = false := by decide
```

</details>

> 第十六条　有堤防的河道，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区和两岸堤防及护堤地。无堤防的河道，其管理范围根据历史最高洪水位或者设计洪水位确定。
> 市、县（区）人民政府按照本省河湖及水利工程土地划界的有关标准依法划定本行政区域内河道的具体管理范围，向社会公告并设立标志。
> 市、县（区）人民政府水行政主管部门根据堤防的重要程度、堤基土质条件等，经本级人民政府批准，可以在河道管理范围的相连地域划定本行政区域的堤防安全保护区，由本级人民政府向社会公告并设立标志。
> 在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。

[第 16 条 · 第二款河道划界公告 · 查看 Lean 形式化](兰州市河道管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款河道划界公告。市县区政府依法划定行政区域河道的具体管理范围后，应公告并设立标志。 -/
def boundaryPublicationApplies (localGovernment lawfulDelineation : Bool) : Bool :=
  localGovernment && lawfulDelineation
theorem boundaryPublicationTrigger (localGovernment lawfulDelineation : Bool) :
    boundaryPublicationApplies localGovernment lawfulDelineation = true ↔ (localGovernment = true) ∧ (lawfulDelineation = true) := by
  cases localGovernment <;> cases lawfulDelineation <;> decide
example : boundaryPublicationApplies true true = true := by decide
example : boundaryPublicationApplies true false = false := by decide
```

</details>

> 第二十二条　市、县（区）人民政府及其相关部门应当做好河道内的生物物种、植被恢复，珍稀野生动物栖息地修复和历史文化遗址、遗产的保护工作。

[第 22 条 · 河道内文化遗产 · 查看 Lean 形式化](兰州市河道管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道内文化遗产。市县区政府及有关部门应做好河道内历史文化遗址和遗产的保护。 -/
def heritageProtectionApplies (localGovernmentOrDepartment riverArea culturalSiteOrHeritage : Bool) : Bool :=
  localGovernmentOrDepartment && riverArea && culturalSiteOrHeritage
theorem heritageProtectionTrigger (localGovernmentOrDepartment riverArea culturalSiteOrHeritage : Bool) :
    heritageProtectionApplies localGovernmentOrDepartment riverArea culturalSiteOrHeritage = true ↔ (localGovernmentOrDepartment = true) ∧ (riverArea = true) ∧ (culturalSiteOrHeritage = true) := by
  cases localGovernmentOrDepartment <;> cases riverArea <;> cases culturalSiteOrHeritage <;> decide
example : heritageProtectionApplies true true true = true := by decide
example : heritageProtectionApplies true false true = false := by decide
```

</details>

> 第二十七条　河道因修堤筑坝、防汛抢险、涵闸建设、河道整治、防洪道路等工程占地以及取土的，应当按照节约用地的原则，由当地人民政府调剂解决。需办理土地征收征用手续的，依法办理并给予补偿。
> 河道修堤筑坝取土，应当限定在堤防安全保护区以外。

[第 27 条 · 征收征用补偿 · 查看 Lean 形式化](兰州市河道管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收征用补偿。河道工程用地需办理征收征用手续时，应依法办理并给予补偿。 -/
def landCompensationApplies (riverProject acquisitionRequired : Bool) : Bool :=
  riverProject && acquisitionRequired
theorem landCompensationTrigger (riverProject acquisitionRequired : Bool) :
    landCompensationApplies riverProject acquisitionRequired = true ↔ (riverProject = true) ∧ (acquisitionRequired = true) := by
  cases riverProject <;> cases acquisitionRequired <;> decide
example : landCompensationApplies true true = true := by decide
example : landCompensationApplies true false = false := by decide
```

</details>

> 第三十条　市人民政府水行政主管部门负责本市行政区域内除湟水（含大通河）外的黄河一级支流河道管理范围内的小型建设项目，以及其他河道管理范围内的建设项目的审查。

[第 30 条 · 市水行政主管部门审查 · 查看 Lean 形式化](兰州市河道管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市水行政主管部门审查。市管范围内其他河道项目，或非湟水及大通河的黄河一级支流管理范围内小型项目，归市水行政主管部门审查。 -/
def cityProjectReviewApplies (withinCity otherRiverProject firstTierSmallProject excludedRiver : Bool) : Bool :=
  withinCity && (otherRiverProject || (firstTierSmallProject && !excludedRiver))
theorem cityProjectReviewTrigger (withinCity otherRiverProject firstTierSmallProject excludedRiver : Bool) :
    cityProjectReviewApplies withinCity otherRiverProject firstTierSmallProject excludedRiver = true ↔ (withinCity = true) ∧ ((otherRiverProject = true) ∨ ((firstTierSmallProject = true) ∧ (excludedRiver = false))) := by
  cases withinCity <;> cases otherRiverProject <;> cases firstTierSmallProject <;> cases excludedRiver <;> decide
example : cityProjectReviewApplies true false true false = true := by decide
example : cityProjectReviewApplies true false true true = false := by decide
```

</details>

### [兰州市清真食品管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908)

国家库快照版本 4028abcc61277793016127f86dc93908。

> 第二条　本办法适用于在本市行政区域内生产、经营清真食品过程中，对企业和个体工商户按照食用清真食品的少数民族饮食习俗生产、经营行为的监督管理。凡以"清真"或其他相同意义字样标明向消费者提供食品的生产、经营者，均须遵守本办法。

[第 2 条 · 适用范围 · 查看 Lean 形式化](兰州市清真食品管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市生产经营中，清真或同义标示均触发遵守义务 -/
def requiresCompliance (insideCity makesFood sellsFood halalLabel equivalentLabel : Bool) : Bool :=
  insideCity && (makesFood || sellsFood) && (halalLabel || equivalentLabel)

theorem equivalent_label_requires_compliance :
    requiresCompliance true false true false true = true := rfl

example : requiresCompliance true true false true false = true := rfl
example : requiresCompliance false true true true true = false := rfl
```

</details>

### [兰州市烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第一条　为了加强烟花爆竹安全管理，改善大气环境质量，保障公共安全和人身、财产安全，根据国家相关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。改善大气环境质量，保障公共安全和人身、财产安全。 -/
def ordinancePurposeApplies (environmentQuality publicSafety personalPropertySafety : Bool) : Bool :=
  environmentQuality && publicSafety && personalPropertySafety
theorem ordinancePurposeTrigger (environmentQuality publicSafety personalPropertySafety : Bool) :
    ordinancePurposeApplies environmentQuality publicSafety personalPropertySafety = true ↔ (environmentQuality = true) ∧ (publicSafety = true) ∧ (personalPropertySafety = true) := by
  cases environmentQuality <;> cases publicSafety <;> cases personalPropertySafety <;> decide
example : ordinancePurposeApplies true true true = true := by decide
example : ordinancePurposeApplies true false true = false := by decide
```

</details>

> 第三条　本市烟花爆竹安全管理坚持教育引导、严格管控、综合治理的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。烟花爆竹安全管理坚持教育引导、严格管控及综合治理。 -/
def managementPrinciplesApplies (education strictManagement comprehensiveGovernance : Bool) : Bool :=
  education && strictManagement && comprehensiveGovernance
theorem managementPrinciplesTrigger (education strictManagement comprehensiveGovernance : Bool) :
    managementPrinciplesApplies education strictManagement comprehensiveGovernance = true ↔ (education = true) ∧ (strictManagement = true) ∧ (comprehensiveGovernance = true) := by
  cases education <;> cases strictManagement <;> cases comprehensiveGovernance <;> decide
example : managementPrinciplesApplies true true true = true := by decide
example : managementPrinciplesApplies true true false = false := by decide
```

</details>

> 第五条　机关、团体、企事业单位和社会组织，社区居民委员会、村民委员会、业主委员会和物业管理企业，应当协助做好本单位或者本区域燃放烟花爆竹的安全管理工作，宣传、教育和引导公民依法、文明、安全燃放烟花爆竹。

[第 5 条 · 部分协助主体 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分协助主体。居委会、业委会、物业管理企业均有协助安全管理和宣传教育职责。 -/
def communityAssistanceApplies (communityCommittee ownersCommittee propertyCompany : Bool) : Bool :=
  communityCommittee || ownersCommittee || propertyCompany
theorem communityAssistanceTrigger (communityCommittee ownersCommittee propertyCompany : Bool) :
    communityAssistanceApplies communityCommittee ownersCommittee propertyCompany = true ↔ (communityCommittee = true) ∨ (ownersCommittee = true) ∨ (propertyCompany = true) := by
  cases communityCommittee <;> cases ownersCommittee <;> cases propertyCompany <;> decide
example : communityAssistanceApplies false true false = true := by decide
example : communityAssistanceApplies false false false = false := by decide
```

</details>

> 第九条　本市允许经营、燃放的烟花爆竹品种和规格由市应急管理部门会同生态环境、公安、市场监管部门确定，并向社会公布产品目录。
> 禁止经营、储存、运输、燃放未列入前款目录的烟花爆竹产品。
> 违法生产、经营、储存、运输、燃放烟花爆竹的有关信息，纳入本市公共信用信息服务系统。

[第 9 条 · 目录发布 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录发布。市应急管理部门会同有关部门确定产品目录并向社会公布。 -/
def catalogPublicationApplies (cityEmergencyDepartment jointlyDetermined : Bool) : Bool :=
  cityEmergencyDepartment && jointlyDetermined
theorem catalogPublicationTrigger (cityEmergencyDepartment jointlyDetermined : Bool) :
    catalogPublicationApplies cityEmergencyDepartment jointlyDetermined = true ↔ (cityEmergencyDepartment = true) ∧ (jointlyDetermined = true) := by
  cases cityEmergencyDepartment <;> cases jointlyDetermined <;> decide
example : catalogPublicationApplies true true = true := by decide
example : catalogPublicationApplies true false = false := by decide
```

</details>

> 第十二条　本市城关区、七里河区、西固区、安宁区每年农历腊月二十三至正月十五经过批准可以设置烟花爆竹临时零售点，其他时间禁止销售烟花爆竹。
> 榆中县和平镇、皋兰县忠和镇、九和镇，永登县树屏镇区域内靠近城区和在主要交通沿线的村不得设置烟花爆竹长期零售点，设置临时零售点执行前款规定，具体范围由市人民政府确定并公布。

[第 12 条 · 第二款范围公布 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款范围公布。市政府应公布其确定的有关具体村庄范围。 -/
def scopeAnnouncementApplies (municipalGovernment relevantVillageScopeDetermined : Bool) : Bool :=
  municipalGovernment && relevantVillageScopeDetermined
theorem scopeAnnouncementTrigger (municipalGovernment relevantVillageScopeDetermined : Bool) :
    scopeAnnouncementApplies municipalGovernment relevantVillageScopeDetermined = true ↔ (municipalGovernment = true) ∧ (relevantVillageScopeDetermined = true) := by
  cases municipalGovernment <;> cases relevantVillageScopeDetermined <;> decide
example : scopeAnnouncementApplies true true = true := by decide
example : scopeAnnouncementApplies true false = false := by decide
```

</details>

> 第十三条　任何单位和个人未经许可，不得从事烟花爆竹批发和零售活动。
> 烟花爆竹经营者应当遵守安全管理规定，在销售场所明显位置悬挂经营许可证，并按照规定的范围、时间和地点销售烟花爆竹。采购、销售的烟花爆竹应当符合国家的安全质量标准和本市规定的品种、规格。
> 不得向未成年人或者精神异常、行为异常人员销售烟花爆竹。

[第 13 条 · 许可证展示 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可证展示。经营者应在销售场所明显位置悬挂经营许可证。 -/
def licenseDisplayApplies (licensedOperator salesPremises : Bool) : Bool :=
  licensedOperator && salesPremises
theorem licenseDisplayTrigger (licensedOperator salesPremises : Bool) :
    licenseDisplayApplies licensedOperator salesPremises = true ↔ (licensedOperator = true) ∧ (salesPremises = true) := by
  cases licensedOperator <;> cases salesPremises <;> decide
example : licenseDisplayApplies true true = true := by decide
example : licenseDisplayApplies true false = false := by decide
```

</details>

> 第十五条　烟花爆竹零售点的设置应当符合国家和本市有关规定，实行专店或者专柜销售，由专人负责安全管理。
> 烟花爆竹零售场所应当配备必要的安全防护措施，其中长期零售场所应当安装视频监控，并定期保存监控数据。
> 禁止将烟花爆竹零售点与居住场所设置在同一建筑物内。

[第 15 条 · 末款零售场所限制 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款零售场所限制。禁止烟花爆竹零售点与居住场所位于同一建筑。 -/
def residentialCoLocationBanApplies (retailOutlet residence sameBuilding : Bool) : Bool :=
  retailOutlet && residence && sameBuilding
theorem residentialCoLocationBanTrigger (retailOutlet residence sameBuilding : Bool) :
    residentialCoLocationBanApplies retailOutlet residence sameBuilding = true ↔ (retailOutlet = true) ∧ (residence = true) ∧ (sameBuilding = true) := by
  cases retailOutlet <;> cases residence <;> cases sameBuilding <;> decide
example : residentialCoLocationBanApplies true true true = true := by decide
example : residentialCoLocationBanApplies true true false = false := by decide
```

</details>

> 第十六条　烟花爆竹的批发企业、零售经营者和燃放作业单位应当如实记录烟花爆竹经营、燃放情况，鼓励采取信息化手段记录烟花爆竹流向信息。
> 本市可以根据公共安全需要，对个人多次购买或者大批量购买烟花爆竹的实行实名制登记等安全管控措施。

[第 16 条 · 第一款如实记录 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款如实记录。批发企业、零售经营者和燃放作业单位应如实记录其经营或作业情况。 -/
def recordDutyApplies (wholesaler retailer authorizedOrganizer : Bool) : Bool :=
  wholesaler || retailer || authorizedOrganizer
theorem recordDutyTrigger (wholesaler retailer authorizedOrganizer : Bool) :
    recordDutyApplies wholesaler retailer authorizedOrganizer = true ↔ (wholesaler = true) ∨ (retailer = true) ∨ (authorizedOrganizer = true) := by
  cases wholesaler <;> cases retailer <;> cases authorizedOrganizer <;> decide
example : recordDutyApplies false true false = true := by decide
example : recordDutyApplies false false false = false := by decide
```

</details>

> 第十七条　禁止携带烟花爆竹搭乘车、船、飞机等公共交通工具。
> 禁止托运、邮寄、快递烟花爆竹或者在托运、邮寄的行李、包裹和邮件中夹带烟花爆竹。

[第 17 条 · 首款公共交通 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款公共交通。禁止携带烟花爆竹乘坐公共交通工具。 -/
def publicCarriageBanApplies (fireworks publicTransport : Bool) : Bool :=
  fireworks && publicTransport
theorem publicCarriageBanTrigger (fireworks publicTransport : Bool) :
    publicCarriageBanApplies fireworks publicTransport = true ↔ (fireworks = true) ∧ (publicTransport = true) := by
  cases fireworks <;> cases publicTransport <;> decide
example : publicCarriageBanApplies true true = true := by decide
example : publicCarriageBanApplies true false = false := by decide
```

</details>

> 第十八条　除准许经营烟花爆竹的批发企业、零售经营者和燃放作业单位外，禁止其他单位和个人以经营为目的储存烟花爆竹；禁止烟花爆竹零售经营者在经营场所以外储存烟花爆竹。

[第 18 条 · 经营目的储存禁令 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营目的储存禁令。获得条例所列准许的主体以外，不得以经营为目的储存烟花爆竹。 -/
def commercialStorageBanApplies (commercialPurpose fireworksStorage authorizedEntity : Bool) : Bool :=
  commercialPurpose && fireworksStorage && !authorizedEntity
theorem commercialStorageBanTrigger (commercialPurpose fireworksStorage authorizedEntity : Bool) :
    commercialStorageBanApplies commercialPurpose fireworksStorage authorizedEntity = true ↔ (commercialPurpose = true) ∧ (fireworksStorage = true) ∧ (authorizedEntity = false) := by
  cases commercialPurpose <;> cases fireworksStorage <;> cases authorizedEntity <;> decide
example : commercialStorageBanApplies true true false = true := by decide
example : commercialStorageBanApplies true true true = false := by decide
```

</details>

> 第二十条　在本市限制燃放烟花爆竹区域内，农历腊月二十三、除夕、正月初一、初二、初三、初四、初五、十五共计八天，每天从上午七时至晚上二十四时的时间段内可以燃放烟花爆竹，除夕当天可以延长到正月初一的凌晨二时，其余时间禁止燃放烟花爆竹。

[第 20 条 · 法定时段外禁令 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定时段外禁令。限制燃放区域内，法定允许时段外禁止燃放。 -/
def periodRestrictionApplies (restrictionArea statutoryPeriod : Bool) : Bool :=
  restrictionArea && !statutoryPeriod
theorem periodRestrictionTrigger (restrictionArea statutoryPeriod : Bool) :
    periodRestrictionApplies restrictionArea statutoryPeriod = true ↔ (restrictionArea = true) ∧ (statutoryPeriod = false) := by
  cases restrictionArea <;> cases statutoryPeriod <;> decide
example : periodRestrictionApplies true false = true := by decide
example : periodRestrictionApplies true true = false := by decide
```

</details>

> 第二十一条　需要对限制燃放烟花爆竹的区域和时间临时调整的，城关区、七里河区、西固区、安宁区由市人民政府决定并向社会公告，红古区、榆中县、永登县、皋兰县由县（区）人民政府决定并向社会公告，兰州新区、兰州高新技术开发区由各自的管委会决定并向社会公告。

[第 21 条 · 市政府决定与公告 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府决定与公告。城关区、七里河区、西固区、安宁区临时调整的，由市人民政府决定并向社会公告。 -/
def municipalNoticeApplies (temporaryAdjustment groupedUrbanDistrict : Bool) : Bool :=
  temporaryAdjustment && groupedUrbanDistrict
theorem municipalNoticeTrigger (temporaryAdjustment groupedUrbanDistrict : Bool) :
    municipalNoticeApplies temporaryAdjustment groupedUrbanDistrict = true ↔ (temporaryAdjustment = true) ∧ (groupedUrbanDistrict = true) := by
  cases temporaryAdjustment <;> cases groupedUrbanDistrict <;> decide
example : municipalNoticeApplies true true = true := by decide
example : municipalNoticeApplies true false = false := by decide
```

</details>

> 第二十二条　禁止在下列场所燃放烟花爆竹：
> （一）国家机关、风景名胜区、文物保护场所；
> （二）车站、码头、飞机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
> （三）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所安全保护区内；
> （四）输变电设施安全保护区内；
> （五）图书馆、档案馆、医疗机构、幼儿园、中小学校、养老机构、疗养院；
> （六）商场、集贸市场、公共文化设施等人员密集场所;
> （七）公园、林地、绿地、苗圃等重点防火区范围内；
> （八）南北两山绿化区范围内；
> （九）立交桥、过街天桥、隧道、地下人行通道；
> （十）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他场所。
> 前款规定单位、场所的所有权人或者管理人，应当配合乡镇人民政府和街道办事处负责做好禁止燃放烟花爆竹的工作，并设置禁止燃放烟花爆竹的警示标识。

[第 22 条 · 第二款警示标识 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款警示标识。规定禁放场所的所有权人或管理人应设置禁放警示标识。 -/
def siteSignDutyApplies (prohibitedSite ownerOrManager : Bool) : Bool :=
  prohibitedSite && ownerOrManager
theorem siteSignDutyTrigger (prohibitedSite ownerOrManager : Bool) :
    siteSignDutyApplies prohibitedSite ownerOrManager = true ↔ (prohibitedSite = true) ∧ (ownerOrManager = true) := by
  cases prohibitedSite <;> cases ownerOrManager <;> decide
example : siteSignDutyApplies true true = true := by decide
example : siteSignDutyApplies true false = false := by decide
```

</details>

> 第二十三条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照危险等级，实行分级管理，依法向市或者区、县公安部门提出申请，取得《焰火燃放许可证》，应当制定安全管理应急预案，并由符合行业标准规定条件的燃放作业单位燃放。

[第 23 条 · 主办单位行政许可 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L200)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主办单位行政许可。焰火晚会或大型焰火燃放活动的主办单位应依法提出申请取得许可证。 -/
def permitRequirementApplies (eventOrganizer largeFireworksEvent : Bool) : Bool :=
  eventOrganizer && largeFireworksEvent
theorem permitRequirementTrigger (eventOrganizer largeFireworksEvent : Bool) :
    permitRequirementApplies eventOrganizer largeFireworksEvent = true ↔ (eventOrganizer = true) ∧ (largeFireworksEvent = true) := by
  cases eventOrganizer <;> cases largeFireworksEvent <;> decide
example : permitRequirementApplies true true = true := by decide
example : permitRequirementApplies true false = false := by decide
```

</details>

> 第二十五条　重污染天气期间，本市一律禁止燃放烟花爆竹。

[第 25 条 · 重污染天气禁令 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气禁令。本市重污染天气期间一律禁止燃放烟花爆竹。 -/
def pollutionPeriodBanApplies (withinCity heavyPollutionWeather : Bool) : Bool :=
  withinCity && heavyPollutionWeather
theorem pollutionPeriodBanTrigger (withinCity heavyPollutionWeather : Bool) :
    pollutionPeriodBanApplies withinCity heavyPollutionWeather = true ↔ (withinCity = true) ∧ (heavyPollutionWeather = true) := by
  cases withinCity <;> cases heavyPollutionWeather <;> decide
example : pollutionPeriodBanApplies true true = true := by decide
example : pollutionPeriodBanApplies true false = false := by decide
```

</details>

> 第二十七条　在本市允许燃放烟花爆竹的时间段，物业服务企业可以在本服务区域内按规定设置燃放烟花爆竹的集中燃放点，并做好燃放安全提醒和相关防范工作。
> 物业服务组织对于管理区域或者责任范围内违法燃放烟花爆竹的行为，应当当场予以劝阻，劝阻无效的，应当及时向公安部门报告。

[第 27 条 · 第二款报告 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款报告。物业服务组织对管理范围内违法活动劝阻无效的，应及时向公安部门报告。 -/
def propertyReportApplies (propertyService inManagedArea illegalActivity persuasionFailed : Bool) : Bool :=
  propertyService && inManagedArea && illegalActivity && persuasionFailed
theorem propertyReportTrigger (propertyService inManagedArea illegalActivity persuasionFailed : Bool) :
    propertyReportApplies propertyService inManagedArea illegalActivity persuasionFailed = true ↔ (propertyService = true) ∧ (inManagedArea = true) ∧ (illegalActivity = true) ∧ (persuasionFailed = true) := by
  cases propertyService <;> cases inManagedArea <;> cases illegalActivity <;> cases persuasionFailed <;> decide
example : propertyReportApplies true true true true = true := by decide
example : propertyReportApplies true true true false = false := by decide
```

</details>

> 第二十八条　在本市限制燃放烟花爆竹的区域内，举办开工、开业、汽车销售、奠基、婚庆、殡葬等事务的，不得燃放烟花爆竹。
> 承办宴席服务的饭店、酒店、宾馆等经营者，应当提前向宴席举办方告知禁放烟花爆竹的规定。
> 饭店、酒店、宾馆经营者对在其市容卫生责任区域内违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的，应当及时向公安部门报告。

[第 28 条 · 第二款宴席告知 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款宴席告知。承办宴席的经营者应提前向举办方告知禁放规定。 -/
def banNoticeApplies (banquetBusiness banquetOrganizer : Bool) : Bool :=
  banquetBusiness && banquetOrganizer
theorem banNoticeTrigger (banquetBusiness banquetOrganizer : Bool) :
    banNoticeApplies banquetBusiness banquetOrganizer = true ↔ (banquetBusiness = true) ∧ (banquetOrganizer = true) := by
  cases banquetBusiness <;> cases banquetOrganizer <;> decide
example : banNoticeApplies true true = true := by decide
example : banNoticeApplies true false = false := by decide
```

</details>

> 第二十九条　对没收的非法烟花爆竹以及经营单位弃置的废旧烟花爆竹，由公安部门就地封存并组织销毁、处置。

[第 29 条 · 处置主管机关 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处置主管机关。没收的非法烟花爆竹及经营单位弃置的废旧烟花爆竹，由公安部门负责处置。 -/
def policeJurisdictionApplies (confiscatedIllegal abandonedByOperator : Bool) : Bool :=
  confiscatedIllegal || abandonedByOperator
theorem policeJurisdictionTrigger (confiscatedIllegal abandonedByOperator : Bool) :
    policeJurisdictionApplies confiscatedIllegal abandonedByOperator = true ↔ (confiscatedIllegal = true) ∨ (abandonedByOperator = true) := by
  cases confiscatedIllegal <;> cases abandonedByOperator <;> decide
example : policeJurisdictionApplies false true = true := by decide
example : policeJurisdictionApplies false false = false := by decide
```

</details>

> 第三十六条　行政管理部门、乡镇人民政府和街道办事处的工作人员违反本条例，有下列情形之一的，由其所在单位或者上级主管部门或者监察机关责令改正;依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：
> （一）不履行烟花爆竹安全管理职责的；
> （二）对不符合法定条件的烟花爆竹生产、经营、运输、燃放申请予以许可的;
> （三）对违反燃放烟花爆竹管理的行为不依法查处的;
> （四）对举报人的举报不受理、不及时调查处理的;
> （五）有徇私枉法、以权谋私、索贿受贿等行为的；
> （六）有其他违法行政行为的。

[第 36 条 · 第四项责令改正 · 查看 Lean 形式化](兰州市烟花爆竹安全管理条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项责令改正。相关机关工作人员不受理举报或未及时调查处理的，由有权机关责令改正。 -/
def reportNeglectCorrectionApplies (coveredOfficial reportMade refusedAcceptance delayedInvestigation : Bool) : Bool :=
  coveredOfficial && reportMade && (refusedAcceptance || delayedInvestigation)
theorem reportNeglectCorrectionTrigger (coveredOfficial reportMade refusedAcceptance delayedInvestigation : Bool) :
    reportNeglectCorrectionApplies coveredOfficial reportMade refusedAcceptance delayedInvestigation = true ↔ (coveredOfficial = true) ∧ (reportMade = true) ∧ ((refusedAcceptance = true) ∨ (delayedInvestigation = true)) := by
  cases coveredOfficial <;> cases reportMade <;> cases refusedAcceptance <;> cases delayedInvestigation <;> decide
example : reportNeglectCorrectionApplies true true false true = true := by decide
example : reportNeglectCorrectionApplies true true false false = false := by decide
```

</details>

### [兰州市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第十二条　市、县（区）爱卫会下设办公室（以下简称爱卫办），具体承担同级爱卫会的日常工作，负责爱国卫生工作的监督管理和本条例的组织实施。

[第 12 条 · 爱卫办的设立和职责 · 查看 Lean 形式化](兰州市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫办的设立和职责。市、县（区）爱卫会下设办公室，负责同级爱卫会日常工作、爱国卫生监督管理和条例组织实施 -/
inductive CommitteeLevel where
  | city | countyOrDistrict

inductive OfficeFunction where
  | dailyCommitteeWork (sameLevel : Bool)
  | superviseAndManage | organizeImplementation

def officeHandles (_level : CommitteeLevel) : OfficeFunction → Bool
  | .dailyCommitteeWork sameLevel => sameLevel
  | .superviseAndManage | .organizeImplementation => true

theorem patrioticHealthOfficeFunctions (level : CommitteeLevel) :
    officeHandles level (.dailyCommitteeWork true) = true ∧
    officeHandles level .superviseAndManage = true ∧
    officeHandles level .organizeImplementation = true := by
  exact ⟨rfl, rfl, rfl⟩

example : officeHandles .city .organizeImplementation = true := by decide
example : officeHandles .countyOrDistrict (.dailyCommitteeWork false) = false := by decide
```

</details>

> 第四十四条　单位和个人有权制止、举报违反本条例的行为，市、县（区）爱卫办应当及时受理并为举报人保密。

[第 44 条 · 制止、举报及受理保密 · 查看 Lean 形式化](兰州市爱国卫生条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止、举报及受理保密。单位和个人有权制止和举报违反条例的行为，市、县（区）爱卫办应及时受理并为举报人保密 -/
def mayStopOrReport (organizationOrIndividual violatesRegulation : Bool) : Bool :=
  organizationOrIndividual && violatesRegulation

def meetsReportHandlingDuties (acceptedPromptly reporterKeptConfidential : Bool) : Bool :=
  acceptedPromptly && reporterKeptConfidential

theorem reportingRightsAndOfficeDuties :
    mayStopOrReport true true = true ∧
    (∀ timely confidential, meetsReportHandlingDuties timely confidential = true ↔
      timely = true ∧ confidential = true) := by
  constructor
  · decide
  · intro timely confidential
    cases timely <;> cases confidential <;> decide

example : mayStopOrReport true true = true := by decide
example : mayStopOrReport true false = false := by decide
example : meetsReportHandlingDuties true false = false := by decide
```

</details>

> 第四十九条　本条例中的有关爱国卫生工作和社会管理创新专业术语的含义：
> 病媒生物：是指能够将病原体由人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及其他致病生物。
> 网格化管理：是指依托统一的城市管理以及数字化的平台，将城市管理辖区按照一定的标准划分成为单元网格的社会管理形式。
> "门前三包"是指临路（街）所有的单位、门店、住户将担负的市容环境责任三包。主要任务包括："一包"门前市容整洁，无乱设摊点、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；"二包"门前环境卫生整洁，无裸露垃圾、粪便、污水，无污迹，无渣土，无蚊蝇孳生地；"三包"门前责任区内的设施、设备和绿地整洁等。

[第 49 条 · 网格化管理与门前三包 · 查看 Lean 形式化](兰州市爱国卫生条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化管理与门前三包。网格化管理依托统一城市管理和数字化平台，按标准划分管理辖区。临路街单位、门店和住户承担门前市容、环境卫生及设施设备绿地整洁责任 -/
def isGridManagement (unifiedUrbanManagement digitalPlatform dividedByStandards : Bool) : Bool :=
  unifiedUrbanManagement && digitalPlatform && dividedByStandards

def hasFrontageDuties (unitShopOrResident abutsStreet : Bool) : Bool :=
  unitShopOrResident && abutsStreet

def meetsFrontageDuties (orderlyStreetscape cleanEnvironment tidyFacilitiesEquipmentAndGreenery : Bool) : Bool :=
  orderlyStreetscape && cleanEnvironment && tidyFacilitiesEquipmentAndGreenery

theorem gridManagementAndFrontageDuties :
    isGridManagement true true true = true ∧
    hasFrontageDuties true true = true ∧
    meetsFrontageDuties true true true = true := by
  exact ⟨rfl, rfl, rfl⟩

example : hasFrontageDuties true true = true := by decide
example : isGridManagement true false true = false := by decide
example : meetsFrontageDuties true true false = false := by decide
```

</details>

### [兰州市田字型基层治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082)

索引公布日 2026-06-16，施行日 2026-07-01。

> 第十二条　村（居）民小组在村（居）民委员会的组织下开展活动，并接受村（居）民委员会的指导。

[第 12 条 · 村（居）民小组开展活动的组织与指导 · 查看 Lean 形式化](兰州市田字型基层治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民小组开展活动的组织与指导。小组活动由村（居）民委员会组织，小组接受该委员会指导。 -/
def groupActivityMeetsRequirements (committeeOrganizes groupAcceptsCommitteeGuidance : Bool) : Bool :=
  committeeOrganizes && groupAcceptsCommitteeGuidance

theorem guidanceAloneDoesNotSatisfyActivityRequirements :
    groupActivityMeetsRequirements false true = false := by decide

example : groupActivityMeetsRequirements true true = true := by decide
example : groupActivityMeetsRequirements true false = false := by decide
```

</details>

### [兰州市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e)

索引公布日 2021-12-02，施行日 2021-12-02。

> 第十八条　市人民政府通过设立专利补助资金等方式鼓励本市组织、个人申报国内外专利。
> 市人民政府通过设立资助专利技术产业化项目等方式鼓励专利技术的实施。

[第 18 条 · 市人民政府鼓励专利申报与实施的明示措施 · 查看 Lean 形式化](兰州市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府鼓励专利申报与实施的明示措施。专利补助资金面向本市组织和个人的国内外专利申报；专利技术产业化项目资助用于鼓励专利技术实施。 -/
inductive PatentActivity where
  | domesticApplication (localApplicant : Bool)
  | foreignApplication (localApplicant : Bool)
  | implementation

inductive PatentSupportMeasure where
  | applicationSubsidy
  | industrializationProjectFunding

def expresslyEncouragedByMeasure : PatentSupportMeasure → PatentActivity → Bool
  | .applicationSubsidy, .domesticApplication localApplicant => localApplicant
  | .applicationSubsidy, .foreignApplication localApplicant => localApplicant
  | .industrializationProjectFunding, .implementation => true
  | _, _ => false

theorem localIndividualForeignApplicationCovered :
    expresslyEncouragedByMeasure .applicationSubsidy (.foreignApplication true) = true := by decide

example : expresslyEncouragedByMeasure .industrializationProjectFunding .implementation = true := by decide
example : expresslyEncouragedByMeasure .applicationSubsidy (.domesticApplication true) = true := by decide
example : expresslyEncouragedByMeasure .applicationSubsidy (.foreignApplication false) = false := by decide
example : expresslyEncouragedByMeasure .industrializationProjectFunding (.domesticApplication true) = false := by decide
```

</details>

### [兰州市药品和医疗器械流通监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58)

国家库快照版本 4028abcc612777930161280b78d44c58。

> 第一条　为了加强药品和医疗器械流通监督管理，保证药品和医疗器械质量，保障人体健康和生命安全，根据《中华人民共和国药品管理法》、《医疗器械监督管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的覆盖流通监督、质量保障和健康生命安全保障 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的覆盖流通监督、质量保障和健康生命安全保障。立法目的覆盖流通监督、质量保障和健康生命安全保障 -/
def coversCirculationPurposes (oversight quality healthSafety : Bool) : Bool := oversight && quality && healthSafety
theorem coversCirculationPurposesExamples : coversCirculationPurposes true true true = true ∧ coversCirculationPurposes true false true = false := by decide
example : coversCirculationPurposes true true true = true := by decide
example : coversCirculationPurposes true false true = false := by decide
```

</details>

> 第十六条　药品使用单位向患者提供药品应当凭医师的处方，不得以开放式柜台自选、试用、义诊、义卖、咨询等方式销售或者变相销售药品。
> 药品使用单位的内设机构及人员不得私自采购、使用药品。

[第 16 条 · 使用单位向患者供药须凭处方且禁止变相销售，内部不得私采私用 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用单位向患者供药须凭处方且禁止变相销售，内部不得私采私用。使用单位向患者供药须凭处方且禁止变相销售，内部不得私采私用 -/
def supplyMeetsControls (prescribed disguisedSale privatePurchase privateUse : Bool) : Bool := prescribed && !disguisedSale && !privatePurchase && !privateUse
theorem supplyMeetsControlsExamples : supplyMeetsControls true false false false = true ∧ supplyMeetsControls true true false false = false := by decide
example : supplyMeetsControls true false false false = true := by decide
example : supplyMeetsControls true true false false = false := by decide
```

</details>

> 第二十八条　药品和医疗器械经营企业和使用单位的从业人员应当符合有关法律法规的规定，具有相应的学历或者技术职称，参加有关行政主管部门组织的业务考核，其中直接接触药品和医疗器械的从业人员必须每年进行健康检查。

[第 28 条 · 从业人员学历或技术职称及业务考核要求 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业人员学历或技术职称及业务考核要求。从业人员学历或技术职称及业务考核要求 -/
def meetsPersonnelQualifications (education technicalTitle assessment : Bool) : Bool := (education || technicalTitle) && assessment
theorem meetsPersonnelQualificationsExamples : meetsPersonnelQualifications false true true = true ∧ meetsPersonnelQualifications true false false = false := by decide
example : meetsPersonnelQualifications false true true = true := by decide
example : meetsPersonnelQualifications true false false = false := by decide
```

</details>

> 第二十九条　药品和医疗器械的经营、使用不得有以下行为：
> （一）出租、出借、转让经营许可和质量认证文件；
> （二）采用搭售等方式向公众赠送处方药或者甲类非处方药；
> （三）采用邮售、互联网交易的方式向公众销售处方药；
> （四）不凭处方销售处方药；
> （五）为从业人员或者他人以本企业的名义经营药品和医疗器械提供场所或者资质证明文件及票据等便利条件；
> （六）以举办培训班和医疗保健讲座等方式，进行药品和医疗器械异地现货销售活动；
> （七）以食品、保健品以及消毒、灭菌用品等非药品冒充药品销售使用；
> （八）法律、法规禁止的其他行为。

[第 29 条 · 第一项所列许可或认证文件不得出租、出借、转让 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项所列许可或认证文件不得出租、出借、转让。第一项所列许可或认证文件不得出租、出借、转让 -/
def prohibitedCredentialDisposal (licensedDocument rented lent transferred : Bool) : Bool := licensedDocument && (rented || lent || transferred)
theorem prohibitedCredentialDisposalExamples : prohibitedCredentialDisposal true false true false = true ∧ prohibitedCredentialDisposal false false true false = false := by decide
example : prohibitedCredentialDisposal true false true false = true := by decide
example : prohibitedCredentialDisposal false false true false = false := by decide
```

</details>

> 第三十二条　发布药品和医疗器械广告应当依法取得广告批准文号，广告内容应当以法定部门批准的说明书为准，不得擅自篡改。

[第 32 条 · 广告须有批准文号并符合批准说明书且不得擅自篡改 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广告须有批准文号并符合批准说明书且不得擅自篡改。广告须有批准文号并符合批准说明书且不得擅自篡改 -/
def advertisementMeetsControls (approval matchesInstructions unauthorizedAlteration : Bool) : Bool := approval && matchesInstructions && !unauthorizedAlteration
theorem advertisementMeetsControlsExamples : advertisementMeetsControls true true false = true ∧ advertisementMeetsControls true false false = false := by decide
example : advertisementMeetsControls true true false = true := by decide
example : advertisementMeetsControls true false false = false := by decide
```

</details>

> 第三十五条　药品和医疗器械经营企业同时经营其他商品的，应当将药品和医疗器械与其他商品隔离，并将药品和医疗器械分区域、分柜台储存、陈列，并设置明显标识。

[第 35 条 · 兼营时隔离其他商品、分区分柜台储存陈列及设置明显标识 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼营时隔离其他商品、分区分柜台储存陈列及设置明显标识。兼营时隔离其他商品、分区分柜台储存陈列及设置明显标识 -/
def meetsDisplaySeparation (otherGoods separated zones counters labels : Bool) : Bool := !otherGoods || (separated && zones && counters && labels)
theorem meetsDisplaySeparationExamples : meetsDisplaySeparation true true true true true = true ∧ meetsDisplaySeparation true true true false true = false := by decide
example : meetsDisplaySeparation true true true true true = true := by decide
example : meetsDisplaySeparation true true true false true = false := by decide
```

</details>

> 第四十八条　违反本条例第二十四条的规定，重复使用一次性医疗器械的，或者对应当销毁却未进行销毁的，由县级以上药监部门依照《医疗器械监督管理条例》第四十三条的规定处罚。

[第 48 条 · 第二十四条所涉两类违规的处罚机关范围 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条所涉两类违规的处罚机关范围。第二十四条所涉两类违规的处罚机关范围 -/
def article48Enforcement (reuse failedRequiredDisposal countyOrAboveDrugRegulator : Bool) : Bool := (reuse || failedRequiredDisposal) && countyOrAboveDrugRegulator
theorem article48EnforcementExamples : article48Enforcement false true true = true ∧ article48Enforcement true false false = false := by decide
example : article48Enforcement false true true = true := by decide
example : article48Enforcement true false false = false := by decide
```

</details>

> 第四十九条　违反本条例第二十五条规定的，由县级以上药监部门责令停止经营和使用经检验不符合标准的医疗器械，限期改正；逾期不改正的，依照《医疗器械监督管理条例》第三十九条、第四十二条的规定处罚。

[第 49 条 · 违反第二十五条且逾期未改才进入本条引用的处罚分支 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十五条且逾期未改才进入本条引用的处罚分支。违反第二十五条且逾期未改才进入本条引用的处罚分支 -/
def proceedsToArticle49Penalty (violation deadlinePassed corrected : Bool) : Bool := violation && deadlinePassed && !corrected
theorem proceedsToArticle49PenaltyExamples : proceedsToArticle49Penalty true true false = true ∧ proceedsToArticle49Penalty true true true = false := by decide
example : proceedsToArticle49Penalty true true false = true := by decide
example : proceedsToArticle49Penalty true true true = false := by decide
```

</details>

> 第五十二条　违反本条例第二十九条第（一）项、第（五）项规定的，依照《药品管理法》第八十二条的规定予以处罚。

[第 52 条 · 第二十九条第一项或第五项违规触发援引的处罚 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第一项或第五项违规触发援引的处罚。第二十九条第一项或第五项违规触发援引的处罚 -/
def article52PenaltyReferral (violatesFirst violatesFifth : Bool) : Bool := violatesFirst || violatesFifth
theorem article52PenaltyReferralExamples : article52PenaltyReferral false true = true ∧ article52PenaltyReferral false false = false := by decide
example : article52PenaltyReferral false true = true := by decide
example : article52PenaltyReferral false false = false := by decide
```

</details>

> 第五十九条　违反本条例第三十七条的规定，一年内不良从业记录五次以上的，由县级以上药监部门责令停业整顿。

[第 59 条 · 因第三十七条违规一年内不良从业记录达到五次时责令停业整顿 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因第三十七条违规一年内不良从业记录达到五次时责令停业整顿。因第三十七条违规一年内不良从业记录达到五次时责令停业整顿 -/
def poorRecordSuspension (violation : Bool) (annualRecords : Nat) : Bool := violation && decide (5 ≤ annualRecords)
theorem poorRecordSuspensionExamples : poorRecordSuspension true 5 = true ∧ poorRecordSuspension true 4 = false := by decide
example : poorRecordSuspension true 5 = true := by decide
example : poorRecordSuspension true 4 = false := by decide
```

</details>

> 第六十条　违反本条例规定，一年内被处以三次以上罚款的，由县级以上药监部门责令停业整顿。

[第 60 条 · 因违反本条例一年内罚款达到三次时责令停业整顿 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因违反本条例一年内罚款达到三次时责令停业整顿。因违反本条例一年内罚款达到三次时责令停业整顿 -/
def repeatFineSuspension (violation : Bool) (annualFines : Nat) : Bool := violation && decide (3 ≤ annualFines)
theorem repeatFineSuspensionExamples : repeatFineSuspension true 3 = true ∧ repeatFineSuspension true 2 = false := by decide
example : repeatFineSuspension true 3 = true := by decide
example : repeatFineSuspension true 2 = false := by decide
```

</details>

> 第六十一条　药品和医疗器械经营企业和使用单位及其从业人员对药监部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请行政复议或者提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。

[第 61 条 · 复议诉讼期限届满且均未申请或提起又不履行时由原决定机关申请法院强制执行 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复议诉讼期限届满且均未申请或提起又不履行时由原决定机关申请法院强制执行。复议诉讼期限届满且均未申请或提起又不履行时由原决定机关申请法院强制执行 -/
def maySeekCourtEnforcement (overdue reviewFiled suitFiled complied issuingBody : Bool) : Bool := overdue && !reviewFiled && !suitFiled && !complied && issuingBody
theorem maySeekCourtEnforcementExamples : maySeekCourtEnforcement true false false false true = true ∧ maySeekCourtEnforcement true false true false true = false := by decide
example : maySeekCourtEnforcement true false false false true = true := by decide
example : maySeekCourtEnforcement true false true false true = false := by decide
```

</details>

> 第六十二条　药监部门、其他有关部门及其工作人员，在药品和医疗器械流通监督管理工作中有下列行为的，由其上级主管机关或者监察机关依法给予行政处分；构成犯罪的，追究刑事责任：
> （一）违反本条例第四十二条的规定，滥用本条例第二十七条职权的；
> （二）违反本条例第三十一条、第三十二条的规定，对价格违法行为和广告违法行为查处不力的；
> （三）违反本条例第三十七条、第四十一条的规定，对不良从业行为监管不力、对投诉举报处理不力的；
> （四）其他滥用职权、徇私舞弊、玩忽职守的。

[第 62 条 · 列举违规由上级主管机关或监察机关处分 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举违规由上级主管机关或监察机关处分。列举违规由上级主管机关或监察机关处分 -/
def hasDisciplinaryJurisdiction (listedMisconduct superiorAuthority supervisoryBody : Bool) : Bool := listedMisconduct && (superiorAuthority || supervisoryBody)
theorem hasDisciplinaryJurisdictionExamples : hasDisciplinaryJurisdiction true false true = true ∧ hasDisciplinaryJurisdiction true false false = false := by decide
example : hasDisciplinaryJurisdiction true false true = true := by decide
example : hasDisciplinaryJurisdiction true false false = false := by decide
```

</details>

> 第六十三条　本条例所称的药品和医疗器械经营企业，是指依法成立并经营药品和医疗器械的批发企业和零售企业。
> 本条例所称的药品和医疗器械使用单位，是指依法成立并使用药品和医疗器械的医疗机构、计划生育技术服务机构、采供血机构、疾病预防控制机构、医疗美容保健机构和戒毒机构。

[第 63 条 · 经营企业为依法成立且经营药品和医疗器械的批发或零售企业 · 查看 Lean 形式化](兰州市药品和医疗器械流通监督管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营企业为依法成立且经营药品和医疗器械的批发或零售企业。经营企业为依法成立且经营药品和医疗器械的批发或零售企业 -/
def isCoveredDealer (lawfullyFormed tradesDrugsAndDevices wholesale retail : Bool) : Bool := lawfullyFormed && tradesDrugsAndDevices && (wholesale || retail)
theorem isCoveredDealerExamples : isCoveredDealer true true false true = true ∧ isCoveredDealer false true true false = false := by decide
example : isCoveredDealer true true false true = true := by decide
example : isCoveredDealer false true true false = false := by decide
```

</details>

### [兰州市黄河风情线大景区保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7)

索引公布日 2024-08-07，施行日 2024-08-21。

> 第七条　市发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、农业农村、文化和旅游、应急、林草、民族宗教、市场监管、城市管理等有关部门，依照有关法律法规的规定，在各自职责范围内负责大景区的保护管理工作。

[第 7 条 · 市有关部门的保护管理职责 · 查看 Lean 形式化](兰州市黄河风情线大景区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市有关部门的保护管理职责。市有关部门依法在各自职责范围内负责大景区保护管理工作 -/
def handlesScenicProtection (municipalDepartment concerned lawful withinMandate : Bool) : Bool :=
  municipalDepartment && concerned && lawful && withinMandate

theorem scenicProtectionDuty (lawful withinMandate : Bool) :
    handlesScenicProtection true true lawful withinMandate = (lawful && withinMandate) := by
  cases lawful <;> cases withinMandate <;> decide

example : handlesScenicProtection true true true true = true := by decide
example : handlesScenicProtection true true true false = false := by decide
```

</details>

### [兰州牛肉拉面产业促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a)

2026年6月23日通过，2026年9月23日甘肃省人大常委会批准。

> 第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
> 兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。

[第 23 条 · 第二款 · 查看 Lean 形式化](兰州牛肉拉面产业促进条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide
```

</details>

### [兰州经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a)

国家库快照版本 4028abcc61277793016128073e70490a。

> 第二条　兰州经济技术开发区（以下简称开发区）是经国务院批准设立的国家级经济技术开发区。　　开发区实行"一区多园"模式，是以发展高新技术产业、现代制造业、高附加值服务业为主的综合性产业园区，是发展循环经济、培育产业集聚、扩大对外开放的示范园区，是进行管理体制改革和制度创新的特定区域。

[第 2 条 · 开发区定位 · 查看 Lean 形式化](兰州经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区定位。开发区由国务院批准设立，实行一区多园 -/
def recordedZoneStructure (stateCouncilApproval oneZoneMultipleParks : Bool) : Bool :=
  stateCouncilApproval && oneZoneMultipleParks

inductive ZoneObjective where
  | highTechnology | modernManufacturing | highValueServices
  | circularEconomy | industryClusters | externalOpening
  | managementReform | institutionalInnovation

inductive ObjectiveRole where
  | principalIndustry | demonstration | reform

def objectiveRole : ZoneObjective → ObjectiveRole
  | .highTechnology | .modernManufacturing | .highValueServices => .principalIndustry
  | .circularEconomy | .industryClusters | .externalOpening => .demonstration
  | .managementReform | .institutionalInnovation => .reform

example : objectiveRole .circularEconomy = .demonstration := rfl

theorem approved_multi_park_development_zone :
    recordedZoneStructure true true = true := rfl

example : recordedZoneStructure true false = false := rfl
example : recordedZoneStructure false true = false := rfl
```

</details>

> 第十六条　开发区管委会根据市人民政府授权，对开发区建筑市场履行监督管理职责，依法办理施工审批。

[第 16 条 · 建筑市场监督与施工审批 · 查看 Lean 形式化](兰州经济技术开发区条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场监督与施工审批。开发区管委会按市政府授权监督区内建筑市场，依法办理施工审批 -/
def constructionOversight (cityAuthorization insideZone : Bool) : Bool :=
  cityAuthorization && insideZone

def constructionApprovalDuty (cityAuthorization insideZone lawfulProcessing : Bool) : Bool :=
  constructionOversight cityAuthorization insideZone && lawfulProcessing

theorem approval_requires_legal_processing (authorized inside : Bool) :
    constructionApprovalDuty authorized inside false = false := by
  cases authorized <;> cases inside <;> rfl

example : constructionApprovalDuty true true true = true := rfl
example : constructionApprovalDuty false true true = false := rfl
```

</details>

### [兰州高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe)

国家库快照版本 4028abcc61277793016127f7795537fe。

> 第九条　高新区管委会根据有关规定，按照"精简、统一、效能"原则，可以设立相应的职能部门，负责相关管理工作。

[第 9 条 · 高新区管委会设立职能部门 · 查看 Lean 形式化](兰州高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区管委会设立职能部门。依有关规定和精简、统一、效能原则，管委会可设立负责相关管理工作的职能部门 -/
def mayEstablishDepartment (followsRules streamlined unified effective : Bool) : Bool :=
  followsRules && streamlined && unified && effective

theorem functionalDepartmentPermission :
    mayEstablishDepartment true true true true = true := by decide

example : mayEstablishDepartment true true true true = true := by decide
example : mayEstablishDepartment false true true true = false := by decide
```

</details>

> 第十条　高新区管委会应当向社会公开有关的优惠政策、审批事项、收费项目与标准、办事程序、服务承诺以及其他可以向社会公开的政务信息，为高新区的组织和个人提供优质、高效、便捷的服务。

[第 10 条 · 管委会政务公开和服务职责 · 查看 Lean 形式化](兰州高新技术产业开发区条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会政务公开和服务职责。管委会应向社会公开优惠政策、审批事项、收费项目与标准、办事程序、服务承诺和其他可公开政务信息，并为区内组织和个人提供优质、高效、便捷的服务 -/
inductive ZoneInformation where
  | preferentialPolicy | approvalItem | chargeItemAndStandard | procedure | serviceCommitment
  | other (disclosable : Bool)

def requiresPublicDisclosure : ZoneInformation → Bool
  | .other disclosable => disclosable
  | _ => true

inductive ZoneRecipient where
  | organization (inZone : Bool)
  | individual (inZone : Bool)

def qualifiesForZoneService : ZoneRecipient → Bool
  | .organization inZone | .individual inZone => inZone

def meetsZoneServiceStandard (quality efficient convenient : Bool) : Bool :=
  quality && efficient && convenient

theorem committeeTransparencyAndService (disclosable : Bool) :
    requiresPublicDisclosure .chargeItemAndStandard = true ∧
    requiresPublicDisclosure (.other disclosable) = disclosable ∧
    qualifiesForZoneService (.organization true) = true ∧
    qualifiesForZoneService (.individual true) = true ∧
    meetsZoneServiceStandard true true true = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

example : requiresPublicDisclosure .serviceCommitment = true := by decide
example : requiresPublicDisclosure (.other false) = false := by decide
example : meetsZoneServiceStandard true false true = false := by decide
```

</details>

### [连城国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324)

索引公布日 2018-05-07，施行日 2018-05-07。

> 第一条　为加强连城国家级自然保护区的建设和管理，保护自然资源和生物多样性，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。

[第 1 条 · 立法目的包括保护区建设管理及自然资源和生物多样性保护 · 查看 Lean 形式化](连城国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的包括保护区建设管理及自然资源和生物多样性保护。立法目的包括保护区建设管理及自然资源和生物多样性保护 -/
def coversReservePurposes (management resourceProtection biodiversityProtection : Bool) : Bool := management && resourceProtection && biodiversityProtection
theorem coversReservePurposesExamples : coversReservePurposes true true true = true ∧ coversReservePurposes true false true = false := by decide
example : coversReservePurposes true true true = true := by decide
example : coversReservePurposes true false true = false := by decide
```

</details>

> 第二条　连城国家级自然保护区（以下简称保护区）是以保护天然青杄和祁连圆柏为主的森林生态系统保护区。
> 保护区地处兰州市永登县境内，位于东经102°36′至102°55′，北纬36°33′至36°48′，总面积47930公顷。

[第 2 条 · 以角分为单位核对保护区原文的经纬度范围 · 查看 Lean 形式化](连城国家级自然保护区条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以角分为单位核对保护区原文的经纬度范围。以角分为单位核对保护区原文的经纬度范围 -/
def inStatedCoordinateRange (longitude latitude : Nat) : Bool := decide (6156 ≤ longitude ∧ longitude ≤ 6175 ∧ 2193 ≤ latitude ∧ latitude ≤ 2208)
theorem inStatedCoordinateRangeExamples : inStatedCoordinateRange 6156 2208 = true ∧ inStatedCoordinateRange 6155 2208 = false := by decide
example : inStatedCoordinateRange 6156 2208 = true := by decide
example : inStatedCoordinateRange 6155 2208 = false := by decide
```

</details>

> 第七条　保护区管理机构的主要职责：
> （一）贯彻执行有关保护区的法律、法规和具体政策；
> （二）编制保护区建设规划，制定相关管理制度；
> （三）负责保护区内自然环境和自然资源的保护；
> （四）组织、协助开展科学研究和科普工作；
> （五）依法开展森林防火和林业有害生物的防治工作；
> （六）依法查处保护区内破坏自然环境和自然资源的违法行为；
> （七）协助上级政府及其主管部门处理保护区与当地经济建设和居民生产生活的关系；
> （八）在不影响保护区内的自然环境和自然资源的前提下，制定保护区内的旅游规划，并实施管理；
> （九）法律法规赋予的其他职责。

[第 7 条 · 保护区旅游规划与管理以前提不影响自然环境和自然资源为限 · 查看 Lean 形式化](连城国家级自然保护区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区旅游规划与管理以前提不影响自然环境和自然资源为限。保护区旅游规划与管理以前提不影响自然环境和自然资源为限 -/
def tourismPlanningDutyApplies (managementBody affectsEnvironment affectsResources : Bool) : Bool := managementBody && !affectsEnvironment && !affectsResources
theorem tourismPlanningDutyAppliesExamples : tourismPlanningDutyApplies true false false = true ∧ tourismPlanningDutyApplies true false true = false := by decide
example : tourismPlanningDutyApplies true false false = true := by decide
example : tourismPlanningDutyApplies true false true = false := by decide
```

</details>

> 第十二条　保护区内禁止：
> （一）盗伐、滥伐、毁坏林木或者破坏植被；
> （二）采挖野生植物、药材、树脂、种子；
> （三）狩猎、打捞、捕获、收购、贩运野生动物；
> （四）开垦、放牧、开矿、采石、烧荒、挖沙、取土；
> （五）野外用火、排放污水、废气、倾倒固体废弃物；
> （六）擅自移动或者破坏保护设施；
> （七）法律、法规禁止的其他行为。

[第 12 条 · 保护区内禁止擅自移动或破坏保护设施 · 查看 Lean 形式化](连城国家级自然保护区条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内禁止擅自移动或破坏保护设施。保护区内禁止擅自移动或破坏保护设施 -/
def prohibitedFacilityInterference (inReserve unauthorizedMove damage : Bool) : Bool := inReserve && (unauthorizedMove || damage)
theorem prohibitedFacilityInterferenceExamples : prohibitedFacilityInterference true true false = true ∧ prohibitedFacilityInterference false true false = false := by decide
example : prohibitedFacilityInterference true true false = true := by decide
example : prohibitedFacilityInterference false true false = false := by decide
```

</details>

> 第十九条　保护区的保护、建设和管理经费来源：
> （一）国家和地方政府对保护区投入的资金；
> （二）引进的资金；
> （三）国内外组织和个人的捐赠；
> （四）保护区管理机构组织开展参观旅游等活动的收益；
> （五）其他收入。

[第 19 条 · 保护区经费可来自政府资金、引进资金、捐赠、管理机构组织活动收益及其他收入 · 查看 Lean 形式化](连城国家级自然保护区条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区经费可来自政府资金、引进资金、捐赠、管理机构组织活动收益及其他收入。保护区经费可来自政府资金、引进资金、捐赠、管理机构组织活动收益及其他收入 -/
def recognizedFundingSource (government introduced donation managedActivity otherIncome : Bool) : Bool := government || introduced || donation || managedActivity || otherIncome
theorem recognizedFundingSourceExamples : recognizedFundingSource false false true false false = true ∧ recognizedFundingSource false false false false false = false := by decide
example : recognizedFundingSource false false true false false = true := by decide
example : recognizedFundingSource false false false false false = false := by decide
```

</details>

### [兰州市黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53)

索引公布日 2026-10-14。

> 第五十四条　本条例自2026年12月1日起施行。

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [兰州市中小学生人身伤害事故预防与处理条例](原文/兰州市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1) | 51 | [1](兰州市中小学生人身伤害事故预防与处理条例.lean#L11) · [2](兰州市中小学生人身伤害事故预防与处理条例.lean#L24) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [4](兰州市中小学生人身伤害事故预防与处理条例.lean#L37) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 配合职责核对](条文补录2801.lean#L13) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 分项义务](条文补录301.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L95) · [12](兰州市中小学生人身伤害事故预防与处理条例.lean#L50) · [13](兰州市中小学生人身伤害事故预防与处理条例.lean#L63) · [14](兰州市中小学生人身伤害事故预防与处理条例.lean#L83) · [15](兰州市中小学生人身伤害事故预防与处理条例.lean#L96) · [16](兰州市中小学生人身伤害事故预防与处理条例.lean#L119) · [17](兰州市中小学生人身伤害事故预防与处理条例.lean#L140) · [第 18 条 · 分项义务](条文补录301.lean#L59) · [第 19 条 · 并列三项任务](条文补录1101.lean#L13) · [20](兰州市中小学生人身伤害事故预防与处理条例.lean#L161) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 立即办理](条文补录1201.lean#L13) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 27 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 28 条 · 县级以上职责](条文补录701.lean#L14) · [第 29 条 · 办理程度核对](条文补录2501.lean#L13) · [第 30 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [31](兰州市中小学生人身伤害事故预防与处理条例.lean#L174) · [第 32 条 · 报告报送要求](条文补录2401.lean#L24) · [33](兰州市中小学生人身伤害事故预防与处理条例.lean#L194) · [34](兰州市中小学生人身伤害事故预防与处理条例.lean#L219) · [35](兰州市中小学生人身伤害事故预防与处理条例.lean#L237) · [36](兰州市中小学生人身伤害事故预防与处理条例.lean#L254) · [第 37 条 · 任一情形](条文补录001.lean#L14) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [39](兰州市中小学生人身伤害事故预防与处理条例.lean#L267) · [40](兰州市中小学生人身伤害事故预防与处理条例.lean#L280) · [第 41 条 · 事后授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 依法办理主体核对](条文补录5501.lean#L12) · [43](兰州市中小学生人身伤害事故预防与处理条例.lean#L293) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 45 条 · 分句条件义务](条文补录601.lean#L14) · [46](兰州市中小学生人身伤害事故预防与处理条例.lean#L306) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L26) · [49](兰州市中小学生人身伤害事故预防与处理条例.lean#L319) · [50](兰州市中小学生人身伤害事故预防与处理条例.lean#L336) · [第 51 条 · 何时开始施行](条文补录14401.lean#L14) |
| [兰州市保护城市重点公共绿地的规定](原文/兰州市保护城市重点公共绿地的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](兰州市保护城市重点公共绿地的规定.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [5](兰州市保护城市重点公共绿地的规定.lean#L32) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [8](兰州市保护城市重点公共绿地的规定.lean#L58) · [第 9 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 10 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 11 条 · 何时开始施行](条文补录14201.lean#L42) |
| [兰州市全民义务植树办法](原文/兰州市全民义务植树办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 3 条 · 制定文件](条文补录1601.lean#L116) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [5](兰州市全民义务植树办法.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 10 条 · 办理管理主体](条文补录2201.lean#L25) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 12 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 18 条 · 年满周岁](条文补录101.lean#L37) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 20 条 · 何时开始施行](条文补录14201.lean#L73) |
| [兰州市公共场所控制吸烟条例](原文/兰州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](兰州市公共场所控制吸烟条例.lean#L11) · [3](兰州市公共场所控制吸烟条例.lean#L21) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L12) · [9](兰州市公共场所控制吸烟条例.lean#L31) · [第 10 条 · 决定审批主体](条文补录2201.lean#L38) · [第 11 条 · 分项义务](条文补录301.lean#L152) · [第 12 条 · 层级权限核对](条文补录4701.lean#L13) · [13](兰州市公共场所控制吸烟条例.lean#L50) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [15](兰州市公共场所控制吸烟条例.lean#L60) · [16](兰州市公共场所控制吸烟条例.lean#L70) · [第 17 条 · 鼓励事项](条文补录1501.lean#L12) · [第 18 条 · 办理程度核对](条文补录2501.lean#L78) · [第 19 条 · 组织开展活动](条文补录1701.lean#L103) · [20](兰州市公共场所控制吸烟条例.lean#L80) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 22 条 · 责令事项核对](条文补录2601.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 24 条 · 罚款区间](数值规则.lean#L64) · [第 25 条 · 罚款区间](条文补录001.lean#L422) · [第 26 条 · 罚款区间](条文补录001.lean#L435) · [第 27 条 · 罚款区间](条文补录001.lean#L449) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 29 条 · 何时开始施行](条文补录14201.lean#L90) |
| [兰州市养犬管理条例](原文/兰州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](兰州市养犬管理条例.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 并列行为核对](条文补录2301.lean#L40) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 10 条 · 工作日数余量](条文补录001.lean#L462) · [第 11 条 · 分项义务](条文补录301.lean#L171) · [第 12 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L193) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [15](兰州市养犬管理条例.lean#L22) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [18](兰州市养犬管理条例.lean#L33) · [第 19 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L9) · [第 20 条 · 日数余量](条文补录001.lean#L476) · [第 21 条 · 分项义务](条文补录301.lean#L214) · [第 22 条 · 分项义务](条文补录301.lean#L232) · [第 23 条 · 工作日数余量](条文补录001.lean#L489) · [第 24 条 · 制度运行与推行核对](条文补录14806.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L182) · [第 26 条 · 期限余量](数值规则.lean#L77) · [第 27 条 · 日数余量](条文补录001.lean#L505) · [第 28 条 · 日数余量](条文补录001.lean#L518) · [29](兰州市养犬管理条例.lean#L44) · [第 30 条 · 分项义务](条文补录301.lean#L252) · [第 31 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [32](兰州市养犬管理条例.lean#L65) · [第 33 条 · 立即办理](条文补录1201.lean#L143) · [34](兰州市养犬管理条例.lean#L75) · [35](兰州市养犬管理条例.lean#L85) · [第 36 条 · 义务](行为规范001.lean#L186) · [第 37 条 · 正向行为及其限定核对](条文补录14811.lean#L12) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [39](兰州市养犬管理条例.lean#L95) · [40](兰州市养犬管理条例.lean#L105) · [41](兰州市养犬管理条例.lean#L115) · [第 42 条 · 日数余量](条文补录001.lean#L532) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 44 条 · 义务](行为规范001.lean#L190) · [45](兰州市养犬管理条例.lean#L127) · [46](兰州市养犬管理条例.lean#L139) · [第 47 条 · 罚款上限](条文补录101.lean#L48) · [第 48 条 · 罚款区间](条文补录001.lean#L546) · [第 49 条 · 罚款区间](条文补录001.lean#L569) · [第 50 条 · 法律法规转致](条文补录1001.lean#L130) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L143) · [52](兰州市养犬管理条例.lean#L149) · [第 53 条 · 何时开始施行](条文补录14201.lean#L104) |
| [兰州市南北两山绿化管理条例](原文/兰州市南北两山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [第 3 条 · 层级履行核对](条文补录4701.lean#L28) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 两项明确义务](条文补录601.lean#L66) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L232) · [第 10 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 12 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 14 条 · 所列场合的承办核对](条文补录10601.lean#L80) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 周期办理](条文补录1201.lean#L169) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 决定审批主体](条文补录2201.lean#L64) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 22 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 24 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 25 条 · 数量上限](条文补录101.lean#L75) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 31 条 · 规划方案核对](条文补录1401.lean#L91) · [第 32 条 · 禁止行为](条文补录001.lean#L631) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 35 条 · 罚款区间](条文补录001.lean#L654) · [第 36 条 · 罚款区间](条文补录001.lean#L667) · [第 37 条 · 罚款区间](数值规则.lean#L104) · [第 38 条 · 倍数罚款](条文补录101.lean#L86) · [第 39 条 · 倍数罚款](条文补录101.lean#L100) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 41 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 43 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L182) · [45](兰州市南北两山绿化管理条例.lean#L11) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 47 条 · 何时开始施行](条文补录14201.lean#L118) |
| [兰州市地方立法条例](原文/兰州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L291) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 办理管理主体](条文补录2201.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 制定编制主体](条文补录2201.lean#L90) · [第 16 条 · 公示公开要求](条文补录2401.lean#L63) · [第 17 条 · 主体许可行为](条文补录901.lean#L51) · [第 18 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 20 条 · 前件与履行记录](条文补录10701.lean#L102) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 26 条 · 条件许可行为](条文补录901.lean#L64) · [第 27 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 31 条 · 主体许可行为](条文补录901.lean#L77) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 36 条 · 过半数](条文补录101.lean#L114) · [第 37 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L30) · [第 38 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 41 条 · 派员职责核对](条文补录2801.lean#L117) · [第 42 条 · 办理程度核对](条文补录2501.lean#L143) · [第 43 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 45 条 · 阶段义务](条文补录501.lean#L67) · [第 46 条 · 听取职责核对](条文补录2801.lean#L130) · [第 47 条 · 数量下限](条文补录101.lean#L127) · [第 48 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 49 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 52 条 · 条件义务](条文补录401.lean#L145) · [第 53 条 · 过半数](条文补录101.lean#L139) · [第 54 条 · 可选决策程序](条文补录3101.lean#L82) · [第 55 条 · 可选办理方式](条文补录3101.lean#L96) · [第 56 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 57 条 · 公告发布主体](条文补录2201.lean#L103) · [第 58 条 · 义务](行为规范001.lean#L31) · [第 59 条 · 制定编制主体](条文补录2201.lean#L116) · [60](兰州市地方立法条例.lean#L11) · [第 61 条 · 主体许可行为](条文补录901.lean#L90) · [第 62 条 · 直接负责事项](条文补录801.lean#L56) · [第 63 条 · 条件义务](条文补录401.lean#L158) · [第 64 条 · 并列行为核对](条文补录2301.lean#L54) · [第 65 条 · 条件义务](条文补录401.lean#L171) · [第 66 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 67 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 68 条 · 何时开始施行](条文补录14201.lean#L132) |
| [兰州市城乡规划条例](原文/兰州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L313) · [第 3 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 4 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 10 条 · 义务](行为规范001.lean#L239) · [第 11 条 · 普遍义务](条文补录701.lean#L118) · [第 12 条 · 组织实施主体](条文补录2201.lean#L129) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 会同分工核对](条文补录4401.lean#L44) · [第 15 条 · 制定编制主体](条文补录2201.lean#L142) · [第 16 条 · 主体许可行为](条文补录901.lean#L103) · [第 17 条 · 义务](行为规范001.lean#L243) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 条件义务](条文补录401.lean#L184) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 数量下限](条文补录101.lean#L152) · [第 22 条 · 日数余量](条文补录001.lean#L680) · [第 23 条 · 日数余量](条文补录001.lean#L695) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 列举情形之一](条文补录301.lean#L329) · [第 26 条 · 条件义务](条文补录401.lean#L197) · [第 27 条 · 并列行为核对](条文补录2301.lean#L68) · [第 28 条 · 周期办理](条文补录1201.lean#L182) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [30](兰州市城乡规划条例.lean#L11) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 32 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 34 条 · 阶段义务](条文补录501.lean#L80) · [第 35 条 · 条件义务](条文补录401.lean#L210) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 38 条 · 征求职责核对](条文补录2801.lean#L143) · [第 39 条 · 条件义务](条文补录401.lean#L223) · [第 40 条 · 期限余量](数值规则.lean#L117) · [第 41 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 42 条 · 日数余量](条文补录001.lean#L709) · [第 43 条 · 条件许可行为](条文补录901.lean#L116) · [第 44 条 · 日数余量](条文补录001.lean#L723) · [第 45 条 · 如实提供](条文补录1201.lean#L195) · [第 46 条 · 义务](行为规范001.lean#L247) · [第 47 条 · 分句条件义务](条文补录601.lean#L92) · [第 48 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 49 条 · 任一情形](条文补录001.lean#L737) · [第 50 条 · 数量上限](条文补录101.lean#L164) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 52 条 · 条件许可行为](条文补录901.lean#L129) · [第 53 条 · 条件义务](条文补录401.lean#L236) · [第 54 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 55 条 · 条件禁止](条文补录401.lean#L249) · [第 56 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 57 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 58 条 · 义务](行为规范001.lean#L251) · [第 59 条 · 办理程度核对](条文补录2501.lean#L156) · [第 60 条 · 并列行为核对](条文补录2301.lean#L82) · [第 61 条 · 义务](行为规范001.lean#L255) · [第 62 条 · 并列义务](条文补录401.lean#L262) · [第 63 条 · 义务与禁止](条文补录601.lean#L105) · [第 64 条 · 及时办理](条文补录1201.lean#L221) · [第 65 条 · 工作日数余量](条文补录001.lean#L756) · [第 66 条 · 列举情形之一](条文补录301.lean#L349) · [第 67 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 68 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 70 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 71 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 72 条 · 数量下限](条文补录101.lean#L177) · [第 73 条 · 及时办理](条文补录1201.lean#L234) · [第 74 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 75 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 76 条 · 罚款区间](条文补录001.lean#L770) · [第 77 条 · 倍数罚款](条文补录101.lean#L188) · [第 78 条 · 法律法规转致](条文补录1001.lean#L195) · [79](兰州市城乡规划条例.lean#L25) · [第 80 条 · 何时开始施行](条文补录14201.lean#L149) |
| [兰州市城市公共汽车客运管理条例](原文/兰州市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29) | 51 | [1](兰州市城市公共汽车客运管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L372) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 机构身份与职责记录](条文补录14808.lean#L10) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 10 条 · 公示公开要求](条文补录2401.lean#L76) · [第 11 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 义务](行为规范001.lean#L262) · [第 15 条 · 条件义务](条文补录401.lean#L275) · [第 16 条 · 数量上限](条文补录101.lean#L203) · [第 17 条 · 并列行为核对](条文补录2301.lean#L96) · [第 18 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 20 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L50) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 22 条 · 全部条件](条文补录001.lean#L783) · [23](兰州市城市公共汽车客运管理条例.lean#L24) · [第 24 条 · 数量上限](条文补录101.lean#L218) · [第 25 条 · 日数余量](条文补录001.lean#L803) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 27 条 · 数量上限](条文补录101.lean#L231) · [28](兰州市城市公共汽车客运管理条例.lean#L37) · [第 29 条 · 分项义务](条文补录301.lean#L388) · [第 30 条 · 提前量](条文补录101.lean#L242) · [第 31 条 · 任一情形](条文补录001.lean#L817) · [第 32 条 · 分项义务](条文补录301.lean#L411) · [第 33 条 · 义务](行为规范001.lean#L266) · [34](兰州市城市公共汽车客运管理条例.lean#L58) · [第 35 条 · 并列两项任务](条文补录1101.lean#L130) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 37 条 · 并列两项任务](条文补录1101.lean#L143) · [第 38 条 · 会同办理](条文补录1201.lean#L247) · [第 39 条 · 并列两项任务](条文补录1101.lean#L156) · [第 40 条 · 加强工作](条文补录1701.lean#L116) · [第 41 条 · 期限余量](数值规则.lean#L130) · [第 42 条 · 任一情形](条文补录001.lean#L834) · [第 43 条 · 任一情形](条文补录001.lean#L852) · [第 44 条 · 罚款区间](条文补录001.lean#L869) · [第 45 条 · 任一情形](条文补录001.lean#L886) · [第 46 条 · 任一情形](条文补录001.lean#L903) · [47](兰州市城市公共汽车客运管理条例.lean#L82) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 49 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 51 条 · 何时开始施行](条文补录14201.lean#L163) |
| [兰州市城市园林绿化管理办法](原文/兰州市城市园林绿化管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](兰州市城市园林绿化管理办法.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 指定主体实际经办的核对](条文补录14807.lean#L10) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L273) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 并列行为核对](条文补录2301.lean#L110) · [第 12 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [13](兰州市城市园林绿化管理办法.lean#L30) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 20 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [21](兰州市城市园林绿化管理办法.lean#L61) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 23 条 · 罚款区间](数值规则.lean#L144) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 25 条 · 义务](行为规范001.lean#L277) · [第 26 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 27 条 · 何时开始施行](条文补录14201.lean#L177) |
| [兰州市城市市容和环境卫生管理办法](原文/兰州市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [4](兰州市城市市容和环境卫生管理办法.lean#L11) · [第 5 条 · 各级职责](条文补录701.lean#L157) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L42) · [第 7 条 · 标准规范核对](条文补录1401.lean#L117) · [第 8 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 并列时效核对](条文补录2301.lean#L152) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 14 条 · 及时办理](条文补录1201.lean#L273) · [第 15 条 · 禁止](行为规范001.lean#L319) · [第 16 条 · 办理管理主体](条文补录2201.lean#L155) · [第 17 条 · 直接负责事项](条文补录801.lean#L116) · [第 18 条 · 条件义务](条文补录401.lean#L327) · [第 19 条 · 禁止行为](条文补录001.lean#L937) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 21 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 24 条 · 层级履行核对](条文补录4701.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L323) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 27 条 · 条件义务](条文补录401.lean#L340) · [第 28 条 · 禁止](行为规范001.lean#L327) · [第 29 条 · 罚款区间](条文补录001.lean#L957) · [第 30 条 · 罚款区间](条文补录001.lean#L970) · [第 31 条 · 罚款区间](数值规则.lean#L165) · [第 32 条 · 罚款区间](条文补录001.lean#L983) · [第 33 条 · 罚款区间](条文补录001.lean#L996) · [第 34 条 · 罚款区间](条文补录001.lean#L1009) · [第 35 条 · 罚款区间](条文补录001.lean#L1022) · [第 36 条 · 罚款区间](条文补录001.lean#L1035) · [第 37 条 · 罚款区间](条文补录001.lean#L1049) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 39 条 · 条件许可行为](条文补录901.lean#L142) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 42 条 · 按条内指引核对完整前件与行权分支](条文补录18501.lean#L28) · [第 43 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 44 条 · 何时开始施行](条文补录18101.lean#L14) |
| [兰州市文明城市建设促进条例](原文/兰州市文明城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L667) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 并列三项任务](条文补录1101.lean#L403) · [第 10 条 · 并列两项任务](条文补录1101.lean#L416) · [第 11 条 · 层级履行核对](条文补录4701.lean#L193) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 13 条 · 并列四项任务](条文补录1101.lean#L429) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L441) · [第 15 条 · 并列六项任务](条文补录1101.lean#L442) · [第 16 条 · 并列四项任务](条文补录1101.lean#L455) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 18 条 · 并列两项任务](条文补录1101.lean#L468) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 20 条 · 并列两项任务](条文补录1101.lean#L481) · [第 21 条 · 并列三项任务](条文补录1101.lean#L494) · [第 22 条 · 加强工作](条文补录1701.lean#L194) · [第 23 条 · 加强工作](条文补录1701.lean#L207) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 25 条 · 推进职责核对](条文补录2801.lean#L234) · [第 26 条 · 开展活动](条文补录1701.lean#L220) · [第 27 条 · 开展活动](条文补录1701.lean#L233) · [第 28 条 · 并列三项任务](条文补录1101.lean#L507) · [第 29 条 · 推进职责核对](条文补录2801.lean#L247) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 36 条 · 条件许可行为](条文补录901.lean#L155) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L209) · [39](兰州市文明城市建设促进条例.lean#L11) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 41 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 45 条 · 开展活动](条文补录1701.lean#L246) · [第 46 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 47 条 · 开展活动](条文补录1701.lean#L259) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 51 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 52 条 · 主体权利行使](条文补录901.lean#L168) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 55 条 · 何时开始施行](条文补录001.lean#L1450) |
| [兰州市无公害蔬菜管理条例](原文/兰州市无公害蔬菜管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L683) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 并列三项任务](条文补录1101.lean#L520) · [第 5 条 · 并列两项任务](条文补录1101.lean#L533) · [第 6 条 · 并列三项任务](条文补录1101.lean#L546) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 并列主体的权利行使](条文补录14809.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 会同分工核对](条文补录4401.lean#L60) · [第 14 条 · 加强工作](条文补录1701.lean#L272) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 16 条 · 并列两项任务](条文补录1101.lean#L559) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [19](兰州市无公害蔬菜管理条例.lean#L11) · [第 20 条 · 直接负责事项](条文补录801.lean#L161) · [第 21 条 · 公告发布主体](条文补录2201.lean#L168) · [第 22 条 · 条件许可行为](条文补录901.lean#L181) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 24 条 · 办理程度核对](条文补录2501.lean#L195) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 33 条 · 罚款上限](条文补录101.lean#L311) · [第 34 条 · 罚款上限](条文补录101.lean#L322) · [第 35 条 · 罚款区间](数值规则.lean#L234) · [第 36 条 · 罚款区间](条文补录001.lean#L1463) · [第 37 条 · 罚款区间](条文补录001.lean#L1476) · [第 38 条 · 罚款区间](条文补录001.lean#L1489) · [第 39 条 · 罚款上限](条文补录101.lean#L333) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 41 条 · 司法机关追究分支](条文补录1001.lean#L351) · [第 42 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L253) |
| [兰州市机动车排气污染防治条例](原文/兰州市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 并列两项任务](条文补录1101.lean#L572) · [第 5 条 · 义务](行为规范001.lean#L38) · [第 6 条 · 并列两项任务](条文补录1101.lean#L585) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 10 条 · 制定文件](条文补录1601.lean#L493) · [第 11 条 · 义务](行为规范001.lean#L42) · [第 12 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 13 条 · 及时办理](条文补录1201.lean#L442) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 15 条 · 普遍禁止](条文补录701.lean#L196) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [18](兰州市机动车排气污染防治条例.lean#L11) · [第 19 条 · 条件禁止](条文补录401.lean#L496) · [第 20 条 · 分项义务](条文补录301.lean#L699) · [第 21 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 22 条 · 主体许可行为](条文补录901.lean#L194) · [第 23 条 · 会同办理](条文补录1201.lean#L455) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 25 条 · 分项义务](条文补录301.lean#L718) · [第 26 条 · 义务](行为规范001.lean#L46) · [第 27 条 · 义务](行为规范001.lean#L50) · [第 28 条 · 分项义务](条文补录301.lean#L737) · [第 29 条 · 分项义务](条文补录301.lean#L757) · [第 30 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 31 条 · 权利和义务分句分别核对](条文补录10301.lean#L60) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 34 条 · 何时开始施行](条文补录14201.lean#L267) |
| [兰州市气象灾害防御条例](原文/兰州市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf) | 52 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L779) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 7 条 · 协助职责核对](条文补录2801.lean#L286) · [第 8 条 · 义务](行为规范001.lean#L449) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 11 条 · 并列两项任务](条文补录1101.lean#L598) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 13 条 · 清单义务适用](条文补录2001.lean#L97) · [第 14 条 · 条件义务](条文补录401.lean#L522) · [第 15 条 · 并列义务](条文补录401.lean#L535) · [第 16 条 · 普遍禁止](条文补录701.lean#L222) · [第 17 条 · 义务](行为规范001.lean#L453) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 并列四项任务](条文补录1101.lean#L611) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 22 条 · 组织职责核对](条文补录2801.lean#L299) · [第 23 条 · 阶段义务](条文补录501.lean#L132) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 27 条 · 层级履行核对](条文补录4701.lean#L223) · [第 28 条 · 义务](行为规范001.lean#L457) · [第 29 条 · 开展活动](条文补录1701.lean#L311) · [第 30 条 · 并列行为核对](条文补录2301.lean#L208) · [第 31 条 · 义务](行为规范001.lean#L461) · [第 32 条 · 义务](行为规范001.lean#L465) · [第 33 条 · 义务](行为规范001.lean#L469) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 35 条 · 义务](行为规范001.lean#L473) · [第 36 条 · 义务](行为规范001.lean#L477) · [第 37 条 · 任一情形](条文补录001.lean#L1539) · [第 38 条 · 加强工作](条文补录1701.lean#L324) · [第 39 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 40 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [41](兰州市气象灾害防御条例.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L481) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 44 条 · 鼓励事项](条文补录1501.lean#L194) · [第 45 条 · 义务](行为规范001.lean#L485) · [第 46 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 48 条 · 法律法规转致](条文补录1001.lean#L403) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 51 条 · 罚款区间](数值规则.lean#L247) · [第 52 条 · 何时开始施行](条文补录001.lean#L1557) |
| [兰州市河道管理条例](原文/兰州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c) | 41 | [1](兰州市河道管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L797) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 8 条 · 会同职责核对](条文补录2801.lean#L312) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 11 条 · 并列主体义务核对](条文补录14810.lean#L25) · [第 12 条 · 规划方案核对](条文补录1401.lean#L221) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 14 条 · 明确事项核对](条文补录3001.lean#L64) · [第 15 条 · 条件义务](条文补录401.lean#L548) · [16](兰州市河道管理条例.lean#L24) · [第 17 条 · 条件义务](条文补录401.lean#L561) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 19 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 20 条 · 规定要求核对](条文补录1401.lean#L234) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L110) · [22](兰州市河道管理条例.lean#L40) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 25 条 · 规定要求核对](条文补录1401.lean#L247) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L57) · [27](兰州市河道管理条例.lean#L53) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 29 条 · 阶段义务](条文补录501.lean#L145) · [30](兰州市河道管理条例.lean#L67) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 32 条 · 分项禁止](条文补录301.lean#L815) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 35 条 · 并列主体的禁止行为](条文补录14809.lean#L26) · [第 36 条 · 分项义务](条文补录301.lean#L840) · [第 37 条 · 编制文件](条文补录1601.lean#L545) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L1570) |
| [兰州市清真食品管理办法](原文/兰州市清真食品管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908) | 15 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](兰州市清真食品管理办法.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L221) · [第 4 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L492) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L249) · [第 10 条 · 罚款区间](数值规则.lean#L260) · [第 11 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L496) · [第 13 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L25) · [第 14 条 · 办理管理主体](条文补录2201.lean#L194) · [第 15 条 · 何时开始施行](条文补录18101.lean#L28) |
| [兰州市烟花爆竹安全管理条例](原文/兰州市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616) | 38 | [1](兰州市烟花爆竹安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L863) · [3](兰州市烟花爆竹安全管理条例.lean#L24) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L248) · [5](兰州市烟花爆竹安全管理条例.lean#L37) · [第 6 条 · 条件下的两项禁止](条文补录601.lean#L248) · [第 7 条 · 并列义务](条文补录401.lean#L574) · [第 8 条 · 数量上限](条文补录101.lean#L377) · [9](兰州市烟花爆竹安全管理条例.lean#L50) · [第 10 条 · 禁止行为](条文补录001.lean#L1583) · [第 11 条 · 直接负责事项](条文补录801.lean#L236) · [12](兰州市烟花爆竹安全管理条例.lean#L65) · [13](兰州市烟花爆竹安全管理条例.lean#L79) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [15](兰州市烟花爆竹安全管理条例.lean#L94) · [16](兰州市烟花爆竹安全管理条例.lean#L109) · [17](兰州市烟花爆竹安全管理条例.lean#L123) · [18](兰州市烟花爆竹安全管理条例.lean#L137) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [20](兰州市烟花爆竹安全管理条例.lean#L150) · [21](兰州市烟花爆竹安全管理条例.lean#L163) · [22](兰州市烟花爆竹安全管理条例.lean#L176) · [23](兰州市烟花爆竹安全管理条例.lean#L200) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L274) · [25](兰州市烟花爆竹安全管理条例.lean#L213) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [27](兰州市烟花爆竹安全管理条例.lean#L226) · [28](兰州市烟花爆竹安全管理条例.lean#L240) · [29](兰州市烟花爆竹安全管理条例.lean#L255) · [第 30 条 · 罚款区间](条文补录001.lean#L1600) · [第 31 条 · 罚款区间](条文补录001.lean#L1617) · [第 32 条 · 罚款区间](条文补录001.lean#L1636) · [第 33 条 · 罚款区间](条文补录001.lean#L1649) · [第 34 条 · 罚款区间](条文补录001.lean#L1666) · [第 35 条 · 罚款区间](数值规则.lean#L277) · [36](兰州市烟花爆竹安全管理条例.lean#L268) · [第 37 条 · 法律法规转致](条文补录1001.lean#L442) · [第 38 条 · 何时开始施行](条文补录14401.lean#L28) |
| [兰州市爱国卫生条例](原文/兰州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L962) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L238) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L584) · [12](兰州市爱国卫生条例.lean#L11) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 14 条 · 并列五项任务](条文补录1101.lean#L637) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 17 条 · 义务](行为规范001.lean#L534) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 19 条 · 加强工作](条文补录1701.lean#L337) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 21 条 · 规定要求核对](条文补录1401.lean#L286) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L155) · [第 24 条 · 义务](行为规范001.lean#L538) · [第 25 条 · 办理程度核对](条文补录2501.lean#L234) · [第 26 条 · 层级履行核对](条文补录4701.lean#L253) · [第 27 条 · 层级履行核对](条文补录4701.lean#L268) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 30 条 · 并列三项任务](条文补录1101.lean#L650) · [第 31 条 · 明示途径核对](条文补录2701.lean#L194) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 33 条 · 义务](行为规范001.lean#L542) · [第 34 条 · 义务](行为规范001.lean#L546) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 36 条 · 周期办理](条文补录1201.lean#L494) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 39 条 · 义务](行为规范001.lean#L550) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 41 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 42 条 · 期限余量](数值规则.lean#L303) · [第 43 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [44](兰州市爱国卫生条例.lean#L36) · [第 45 条 · 义务](行为规范001.lean#L554) · [第 46 条 · 周期办理](条文补录1201.lean#L507) · [第 47 条 · 法律法规转致](条文补录1001.lean#L455) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L468) · [49](兰州市爱国卫生条例.lean#L60) · [第 50 条 · 何时开始施行](条文补录14201.lean#L312) |
| [兰州市田字型基层治理促进条例](原文/兰州市田字型基层治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1080) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 7 条 · 可选办理方式](条文补录3101.lean#L124) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L592) · [12](兰州市田字型基层治理促进条例.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L623) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 16 条 · 义务](行为规范001.lean#L596) · [第 17 条 · 义务](行为规范001.lean#L600) · [第 18 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L604) · [第 20 条 · 村居委员会职责](条文补录701.lean#L261) · [第 21 条 · 并列四项任务](条文补录1101.lean#L663) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 23 条 · 鼓励事项](条文补录1501.lean#L222) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 28 条 · 引导职责核对](条文补录2801.lean#L364) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 30 条 · 并列两项任务](条文补录1101.lean#L676) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 33 条 · 并列三项任务](条文补录1101.lean#L689) · [第 34 条 · 并列三项任务](条文补录1101.lean#L702) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 37 条 · 义务](行为规范001.lean#L608) · [第 38 条 · 何时开始施行](条文补录001.lean#L2094) |
| [兰州市科学技术进步条例](原文/兰州市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L1098) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 层级履行核对](条文补录4701.lean#L283) · [第 7 条 · 并列两项任务](条文补录1101.lean#L715) · [第 8 条 · 层级履行核对](条文补录4701.lean#L298) · [第 9 条 · 鼓励事项](条文补录1501.lean#L250) · [第 10 条 · 并列三项任务](条文补录1101.lean#L728) · [第 11 条 · 义务](行为规范001.lean#L615) · [第 12 条 · 层级履行核对](条文补录4701.lean#L313) · [第 13 条 · 层级履行核对](条文补录4701.lean#L328) · [第 14 条 · 并列两项任务](条文补录1101.lean#L741) · [第 15 条 · 并列三项任务](条文补录1101.lean#L754) · [第 16 条 · 并列两项任务](条文补录1101.lean#L767) · [第 17 条 · 鼓励支持职责核对](条文补录2801.lean#L390) · [18](兰州市科学技术进步条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 21 条 · 层级履行核对](条文补录4701.lean#L343) · [第 22 条 · 并列行为核对](条文补录2301.lean#L264) · [第 23 条 · 期限余量](数值规则.lean#L330) · [第 24 条 · 义务](行为规范001.lean#L619) · [第 25 条 · 实际情况和需要核对](条文补录7401.lean#L86) · [第 26 条 · 鼓励事项](条文补录1501.lean#L264) · [第 27 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 29 条 · 免费办理](条文补录1201.lean#L533) · [第 30 条 · 并列三项任务](条文补录1101.lean#L780) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 33 条 · 鼓励事项](条文补录1501.lean#L278) · [第 34 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 35 条 · 鼓励事项](条文补录1501.lean#L292) · [第 36 条 · 义务](行为规范001.lean#L623) · [第 37 条 · 并列义务](条文补录401.lean#L678) · [第 38 条 · 义务](行为规范001.lean#L627) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 41 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 42 条 · 层级履行核对](条文补录4701.lean#L358) · [第 43 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 44 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 45 条 · 义务](行为规范001.lean#L631) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 49 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 50 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 54 条 · 义务](行为规范001.lean#L635) · [第 55 条 · 何时开始施行](条文补录14201.lean#L340) |
| [兰州市药品和医疗器械流通监督管理条例](原文/兰州市药品和医疗器械流通监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58) | 64 | [1](兰州市药品和医疗器械流通监督管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1114) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 4 条 · 职责分工事项](条文补录801.lean#L341) · [第 5 条 · 并列三项任务](条文补录1101.lean#L793) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 8 条 · 义务](行为规范001.lean#L649) · [第 9 条 · 义务](行为规范001.lean#L653) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 12 条 · 数量下限](条文补录101.lean#L477) · [第 13 条 · 数量下限](条文补录101.lean#L488) · [第 14 条 · 数量下限](条文补录101.lean#L501) · [第 15 条 · 周期办理](条文补录1201.lean#L585) · [16](兰州市药品和医疗器械流通监督管理条例.lean#L21) · [第 17 条 · 条件义务](条文补录401.lean#L704) · [第 18 条 · 义务](行为规范001.lean#L657) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 20 条 · 数量下限](条文补录101.lean#L512) · [第 21 条 · 数量下限](条文补录101.lean#L524) · [第 22 条 · 分句条件禁止](条文补录601.lean#L404) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 25 条 · 禁止](行为规范001.lean#L661) · [第 26 条 · 禁止](行为规范001.lean#L665) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [28](兰州市药品和医疗器械流通监督管理条例.lean#L32) · [29](兰州市药品和医疗器械流通监督管理条例.lean#L42) · [第 30 条 · 义务](行为规范001.lean#L669) · [第 31 条 · 义务](行为规范001.lean#L673) · [32](兰州市药品和医疗器械流通监督管理条例.lean#L60) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 34 条 · 周期办理](条文补录1201.lean#L598) · [35](兰州市药品和医疗器械流通监督管理条例.lean#L70) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 38 条 · 适用语境与禁止行为](条文补录13801.lean#L317) · [第 39 条 · 及时办理](条文补录1201.lean#L611) · [第 40 条 · 立即办理](条文补录1201.lean#L624) · [第 41 条 · 义务](行为规范001.lean#L677) · [第 42 条 · 数量下限](条文补录101.lean#L535) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 44 条 · 罚款区间](条文补录001.lean#L2127) · [第 45 条 · 罚款区间](条文补录001.lean#L2140) · [第 46 条 · 罚款区间](条文补录001.lean#L2153) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [48](兰州市药品和医疗器械流通监督管理条例.lean#L80) · [49](兰州市药品和医疗器械流通监督管理条例.lean#L90) · [第 50 条 · 倍数罚款](条文补录101.lean#L547) · [第 51 条 · 罚款区间](数值规则.lean#L344) · [52](兰州市药品和医疗器械流通监督管理条例.lean#L100) · [第 53 条 · 倍数罚款](条文补录101.lean#L561) · [第 54 条 · 罚款上限](条文补录101.lean#L575) · [第 55 条 · 倍数罚款](条文补录101.lean#L586) · [第 56 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 57 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [59](兰州市药品和医疗器械流通监督管理条例.lean#L110) · [60](兰州市药品和医疗器械流通监督管理条例.lean#L120) · [61](兰州市药品和医疗器械流通监督管理条例.lean#L130) · [62](兰州市药品和医疗器械流通监督管理条例.lean#L140) · [63](兰州市药品和医疗器械流通监督管理条例.lean#L154) · [第 64 条 · 何时开始施行](条文补录14401.lean#L42) |
| [兰州市黄河风情线大景区保护管理条例](原文/兰州市黄河风情线大景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 3 条 · 决定审批主体](条文补录2201.lean#L259) · [第 4 条 · 并列原则核对](条文补录1401.lean#L377) · [第 5 条 · 义务](行为规范001.lean#L749) · [第 6 条 · 分项义务](条文补录301.lean#L1197) · [7](兰州市黄河风情线大景区保护管理条例.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 列明范围的单向归入](条文补录19401.lean#L92) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 13 条 · 并列公开核对](条文补录2301.lean#L320) · [第 14 条 · 推进职责核对](条文补录2801.lean#L442) · [第 15 条 · 义务](行为规范001.lean#L753) · [第 16 条 · 义务](行为规范001.lean#L757) · [第 17 条 · 阶段义务](条文补录501.lean#L275) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 19 条 · 鼓励事项](条文补录1501.lean#L306) · [第 20 条 · 义务](行为规范001.lean#L761) · [第 21 条 · 会同办理](条文补录1201.lean#L715) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 25 条 · 义务](行为规范001.lean#L765) · [第 26 条 · 义务](行为规范001.lean#L769) · [第 27 条 · 义务](行为规范001.lean#L773) · [第 28 条 · 义务](行为规范001.lean#L777) · [第 29 条 · 义务](行为规范001.lean#L781) · [第 30 条 · 条件禁令分支核对](条文补录3701.lean#L152) · [第 31 条 · 禁止行为](条文补录001.lean#L2362) · [第 32 条 · 义务](行为规范001.lean#L785) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 35 条 · 义务](行为规范001.lean#L789) · [第 36 条 · 义务](行为规范001.lean#L793) · [第 37 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 38 条 · 会同办理](条文补录1201.lean#L728) · [第 39 条 · 制定编制主体](条文补录2201.lean#L272) · [第 40 条 · 义务](行为规范001.lean#L797) · [第 41 条 · 清单义务适用](条文补录2001.lean#L153) · [第 42 条 · 义务](行为规范001.lean#L801) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 44 条 · 义务](行为规范001.lean#L805) · [第 45 条 · 罚款区间](条文补录001.lean#L2385) · [第 46 条 · 同版引款前件](条文补录10201.lean#L30) · [第 47 条 · 罚款区间](数值规则.lean#L385) · [第 48 条 · 罚款区间](条文补录001.lean#L2398) · [第 49 条 · 罚款区间](条文补录001.lean#L2417) · [第 50 条 · 罚款区间](条文补录001.lean#L2430) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 54 条 · 何时开始施行](条文补录001.lean#L2443) |
| [兰州牛肉拉面产业促进条例](原文/兰州牛肉拉面产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L1222) · [第 3 条 · 并列原则核对](条文补录1401.lean#L390) · [第 4 条 · 加强工作](条文补录1701.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L812) · [第 7 条 · 义务](行为规范001.lean#L816) · [第 8 条 · 义务](行为规范001.lean#L820) · [第 9 条 · 加强工作](条文补录1701.lean#L428) · [第 10 条 · 并列义务](条文补录401.lean#L782) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 12 条 · 层级履行核对](条文补录4701.lean#L463) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 14 条 · 并列四项任务](条文补录1101.lean#L845) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 18 条 · 并列三项任务](条文补录1101.lean#L858) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L870) · [第 22 条 · 义务](行为规范001.lean#L824) · [23](兰州牛肉拉面产业促进条例.lean#L16) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 25 条 · 并列两项任务](条文补录1101.lean#L871) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 27 条 · 并列三项任务](条文补录1101.lean#L884) · [第 28 条 · 并列两项任务](条文补录1101.lean#L897) · [第 29 条 · 并列三项任务](条文补录1101.lean#L910) · [第 30 条 · 并列四项任务](条文补录1101.lean#L923) · [第 31 条 · 并列三项任务](条文补录1101.lean#L936) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 35 条 · 层级履行核对](条文补录4701.lean#L478) · [第 36 条 · 鼓励支持职责核对](条文补录2801.lean#L455) · [第 37 条 · 会同办理](条文补录1201.lean#L741) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 39 条 · 并列两项任务](条文补录1101.lean#L949) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 41 条 · 加强工作](条文补录1701.lean#L441) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 46 条 · 何时开始施行](条文补录001.lean#L2456) |
| [兰州经济技术开发区条例](原文/兰州经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](兰州经济技术开发区条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 4 条 · 义务](行为规范001.lean#L57) · [第 5 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L61) · [第 9 条 · 并列原则核对](条文补录1401.lean#L403) · [第 10 条 · 清单职权适用](条文补录2001.lean#L167) · [第 11 条 · 义务](行为规范001.lean#L65) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [16](兰州经济技术开发区条例.lean#L40) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 18 条 · 鼓励事项](条文补录1501.lean#L348) · [第 19 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 22 条 · 前件和对应事项之事后办理](条文补录19501.lean#L98) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 25 条 · 义务](行为规范001.lean#L73) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L624) · [第 28 条 · 何时开始施行](条文补录14201.lean#L382) |
| [兰州高新技术产业开发区条例](原文/兰州高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 4 条 · 职责分工事项](条文补录801.lean#L401) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [9](兰州高新技术产业开发区条例.lean#L11) · [10](兰州高新技术产业开发区条例.lean#L25) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L922) · [第 12 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 14 条 · 条件许可行为](条文补录901.lean#L272) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 18 条 · 条件许可行为](条文补录901.lean#L285) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 22 条 · 条件义务](条文补录401.lean#L795) · [第 23 条 · 义务](行为规范001.lean#L80) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 25 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 26 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 27 条 · 义务](行为规范001.lean#L84) · [第 28 条 · 义务](行为规范001.lean#L88) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 30 条 · 鼓励事项](条文补录1501.lean#L362) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 32 条 · 规划方案核对](条文补录1401.lean#L416) · [第 33 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 34 条 · 何时开始施行](条文补录14201.lean#L396) |
| [连城国家级自然保护区条例](原文/连城国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324) | 27 | [1](连城国家级自然保护区条例.lean#L11) · [2](连城国家级自然保护区条例.lean#L21) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 并列原则核对](条文补录1401.lean#L429) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L416) · [7](连城国家级自然保护区条例.lean#L32) · [第 8 条 · 义务](行为规范001.lean#L831) · [第 9 条 · 表彰奖励适用对象核对](条文补录4801.lean#L72) · [第 10 条 · 办理程度核对](条文补录2501.lean#L286) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L442) · [12](连城国家级自然保护区条例.lean#L51) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 16 条 · 义务](行为规范001.lean#L835) · [第 17 条 · 规定要求核对](条文补录1401.lean#L442) · [第 18 条 · 分句条件义务](条文补录601.lean#L521) · [19](连城国家级自然保护区条例.lean#L68) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 21 条 · 罚款区间](数值规则.lean#L398) · [第 22 条 · 罚款区间](条文补录001.lean#L2469) · [第 23 条 · 罚款区间](条文补录001.lean#L2482) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L206) · [第 26 条 · 条件许可行为](条文补录901.lean#L298) · [第 27 条 · 何时开始施行](条文补录14201.lean#L410) |
| [兰州市什川古梨树保护条例](原文/兰州市什川古梨树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 分项义务](条文补录301.lean#L79) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 10 条 · 并列主体义务核对](条文补录14810.lean#L11) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 义务](行为规范001.lean#L106) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L110) · [第 17 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 18 条 · 及时办理](条文补录1201.lean#L26) · [第 19 条 · 及时办理](条文补录1201.lean#L39) · [第 20 条 · 禁止行为](条文补录001.lean#L32) · [第 21 条 · 工作日数余量](条文补录001.lean#L52) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L67) · [第 28 条 · 罚款区间](条文补录001.lean#L80) · [第 29 条 · 罚款区间](条文补录001.lean#L93) · [第 30 条 · 罚款区间](条文补录001.lean#L106) · [第 31 条 · 罚款区间](数值规则.lean#L24) · [第 32 条 · 罚款区间](条文补录001.lean#L119) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [兰州市供水条例](原文/兰州市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L104) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 会同办理](条文补录1201.lean#L52) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 组织开展活动](条文补录1701.lean#L51) · [第 10 条 · 期限余量](数值规则.lean#L37) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 必经手续要求](条文补录3501.lean#L13) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L117) · [第 21 条 · 标准规范核对](条文补录1401.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L121) · [第 23 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 26 条 · 禁止](行为规范001.lean#L125) · [第 27 条 · 及时办理](条文补录1201.lean#L65) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 30 条 · 普遍禁止](条文补录701.lean#L53) · [第 31 条 · 工作日数余量](条文补录001.lean#L132) · [第 32 条 · 义务](行为规范001.lean#L129) · [第 33 条 · 义务](行为规范001.lean#L133) · [第 34 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L137) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 41 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 42 条 · 提前量](条文补录101.lean#L13) · [第 43 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 44 条 · 条件义务](条文补录401.lean#L41) · [第 45 条 · 立即办理](条文补录1201.lean#L78) · [第 46 条 · 工作日数余量](条文补录001.lean#L146) · [第 47 条 · 条件义务](条文补录401.lean#L54) · [第 48 条 · 义务](行为规范001.lean#L141) · [第 49 条 · 工作日数余量](条文补录001.lean#L159) · [第 50 条 · 义务](行为规范001.lean#L145) · [第 51 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 52 条 · 提前量](条文补录101.lean#L26) · [第 53 条 · 法律法规转致](条文补录1001.lean#L52) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 55 条 · 罚款区间](条文补录001.lean#L175) · [第 56 条 · 任一情形](条文补录001.lean#L188) · [第 57 条 · 任一情形](条文补录001.lean#L204) · [第 58 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 59 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 60 条 · 何时开始施行](条文补录001.lean#L219) |
| [兰州市供热用热条例](原文/兰州市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 12 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 14 条 · 规定要求核对](条文补录1401.lean#L52) · [第 15 条 · 标准规范核对](条文补录1401.lean#L65) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 日数余量](条文补录001.lean#L232) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 22 条 · 日数余量](条文补录001.lean#L245) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L152) · [第 25 条 · 义务](行为规范001.lean#L156) · [第 26 条 · 并列义务](条文补录401.lean#L67) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L160) · [第 29 条 · 条件义务](条文补录401.lean#L80) · [第 30 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L30) · [第 31 条 · 义务](行为规范001.lean#L164) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 34 条 · 逐年办理](条文补录1201.lean#L117) · [第 35 条 · 义务](行为规范001.lean#L168) · [第 36 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 37 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 38 条 · 并列两项任务](条文补录1101.lean#L52) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 40 条 · 罚款区间](条文补录001.lean#L259) · [第 41 条 · 罚款区间](条文补录001.lean#L273) · [第 42 条 · 罚款区间](条文补录001.lean#L286) · [第 43 条 · 罚款区间](条文补录001.lean#L299) · [第 44 条 · 罚款区间](条文补录001.lean#L312) · [第 45 条 · 罚款区间](条文补录001.lean#L325) · [第 46 条 · 罚款区间](条文补录001.lean#L338) · [第 47 条 · 罚款区间](条文补录001.lean#L351) · [第 48 条 · 罚款区间](条文补录001.lean#L364) · [第 49 条 · 罚款区间](条文补录001.lean#L377) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L51) · [第 52 条 · 罚款区间](条文补录001.lean#L390) · [第 53 条 · 处分对象及认定核对](条文补录14804.lean#L11) · [第 54 条 · 何时开始施行](条文补录14201.lean#L28) |
| [兰州市保障重点工程建设若干规定](原文/兰州市保障重点工程建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 会同分工核对](条文补录4401.lean#L28) · [第 6 条 · 禁止行为](条文补录001.lean#L403) · [第 7 条 · 规划方案核对](条文补录1401.lean#L78) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 9 条 · 公示公开要求](条文补录2401.lean#L37) · [第 10 条 · 会同职责核对](条文补录2801.lean#L39) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L175) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 19 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 20 条 · 办理管理主体](条文补录2201.lean#L12) · [第 21 条 · 何时开始施行](条文补录14201.lean#L59) |
| [兰州市养老服务条例](原文/兰州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L275) · [第 3 条 · 适应关系核对](条文补录2701.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L197) · [第 9 条 · 并列两项任务](条文补录1101.lean#L78) · [第 10 条 · 办理程度核对](条文补录2501.lean#L104) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 17 条 · 条件许可行为](条文补录901.lean#L25) · [第 18 条 · 并列三项任务](条文补录1101.lean#L91) · [第 19 条 · 各级职责](条文补录701.lean#L92) · [第 20 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 22 条 · 办理程度核对](条文补录2501.lean#L117) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 25 条 · 期限余量](数值规则.lean#L90) · [第 26 条 · 义务](行为规范001.lean#L201) · [第 27 条 · 义务](行为规范001.lean#L205) · [第 28 条 · 义务](行为规范001.lean#L209) · [第 29 条 · 义务](行为规范001.lean#L213) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 31 条 · 并列两项任务](条文补录1101.lean#L104) · [第 32 条 · 义务](行为规范001.lean#L217) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 36 条 · 主体许可行为](条文补录901.lean#L38) · [第 37 条 · 鼓励事项](条文补录1501.lean#L40) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 42 条 · 鼓励事项](条文补录1501.lean#L54) · [第 43 条 · 义务](行为规范001.lean#L221) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 46 条 · 比例下限](条文补录101.lean#L59) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 48 条 · 鼓励事项](条文补录1501.lean#L82) · [第 49 条 · 村居委员会职责](条文补录701.lean#L105) · [第 50 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 52 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 54 条 · 可选办理方式](条文补录3101.lean#L26) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 57 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 58 条 · 公示公开要求](条文补录2401.lean#L50) · [第 59 条 · 禁止行为](条文补录001.lean#L588) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 61 条 · 并列三项任务](条文补录1101.lean#L117) · [第 62 条 · 义务](行为规范001.lean#L225) · [第 63 条 · 制定文件](条文补录1601.lean#L207) · [第 64 条 · 会同办理](条文补录1201.lean#L156) · [第 65 条 · 工作日数余量](条文补录001.lean#L605) · [第 66 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 68 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 69 条 · 何时开始施行](条文补录001.lean#L618) |
| [兰州市城市安全发展条例](原文/兰州市城市安全发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961) | 74 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L433) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 义务](行为规范001.lean#L284) · [第 10 条 · 办理程度核对](条文补录2501.lean#L169) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 13 条 · 并列两项任务](条文补录1101.lean#L169) · [第 14 条 · 层级履行核对](条文补录4701.lean#L43) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L288) · [第 18 条 · 并列两项任务](条文补录1101.lean#L182) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 21 条 · 并列两项任务](条文补录1101.lean#L195) · [第 22 条 · 并列三项任务](条文补录1101.lean#L208) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 26 条 · 并列三项任务](条文补录1101.lean#L221) · [第 27 条 · 并列四项任务](条文补录1101.lean#L234) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 29 条 · 并列两项任务](条文补录1101.lean#L247) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 33 条 · 及时办理](条文补录1201.lean#L260) · [第 34 条 · 义务](行为规范001.lean#L292) · [第 35 条 · 义务](行为规范001.lean#L296) · [第 36 条 · 并列三项任务](条文补录1101.lean#L260) · [第 37 条 · 义务](行为规范001.lean#L300) · [第 38 条 · 并列两项任务](条文补录1101.lean#L273) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 43 条 · 层级履行核对](条文补录4701.lean#L88) · [第 44 条 · 并列义务](条文补录401.lean#L301) · [第 45 条 · 阶段义务](条文补录501.lean#L106) · [第 46 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 47 条 · 义务](行为规范001.lean#L304) · [第 48 条 · 并列两项任务](条文补录1101.lean#L286) · [第 49 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 51 条 · 层级履行核对](条文补录4701.lean#L103) · [第 52 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 53 条 · 并列两项任务](条文补录1101.lean#L299) · [第 54 条 · 义务](行为规范001.lean#L308) · [第 55 条 · 各级职责](条文补录701.lean#L144) · [第 56 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 57 条 · 健全或完善事项](条文补录1601.lean#L350) · [第 58 条 · 并列三项任务](条文补录1101.lean#L312) · [第 59 条 · 鼓励事项](条文补录1501.lean#L96) · [第 60 条 · 并列两项任务](条文补录1101.lean#L325) · [第 61 条 · 并列义务](条文补录401.lean#L314) · [第 62 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 63 条 · 义务](行为规范001.lean#L312) · [第 64 条 · 并列三项任务](条文补录1101.lean#L338) · [第 65 条 · 并列两项任务](条文补录1101.lean#L351) · [第 66 条 · 督促职责核对](条文补录2801.lean#L169) · [第 67 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 68 条 · 并列两项任务](条文补录1101.lean#L364) · [第 69 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 70 条 · 并列四项任务](条文补录1101.lean#L377) · [第 71 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 72 条 · 法律法规转致](条文补录1001.lean#L234) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 74 条 · 何时开始施行](条文补录001.lean#L924) |
| [兰州市城市节约用水管理办法](原文/兰州市城市节约用水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 6 条 · 义务](行为规范001.lean#L334) · [第 7 条 · 义务](行为规范001.lean#L338) · [第 8 条 · 义务](行为规范001.lean#L342) · [第 9 条 · 义务](行为规范001.lean#L346) · [第 10 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 13 条 · 及时办理](条文补录1201.lean#L299) · [第 14 条 · 及时办理](条文补录1201.lean#L312) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 20 条 · 倍数罚款](条文补录101.lean#L253) · [第 21 条 · 罚款区间](数值规则.lean#L178) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 24 条 · 何时开始施行](条文补录14201.lean#L194) |
| [兰州市大气污染防治条例](原文/兰州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 层级职责核对](条文补录4701.lean#L133) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 6 条 · 逐年办理](条文补录1201.lean#L325) · [第 7 条 · 并列五项任务](条文补录1101.lean#L390) · [第 8 条 · 层级履行核对](条文补录4701.lean#L148) · [第 9 条 · 并列公开核对](条文补录2301.lean#L166) · [第 10 条 · 公示公开要求](条文补录2401.lean#L89) · [第 11 条 · 义务](行为规范001.lean#L353) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 14 条 · 分句条件义务](条文补录601.lean#L170) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 16 条 · 标准规范核对](条文补录1401.lean#L143) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 19 条 · 并列行为核对](条文补录2301.lean#L180) · [第 20 条 · 公示公开要求](条文补录2401.lean#L102) · [第 21 条 · 义务](行为规范001.lean#L357) · [第 22 条 · 如实提供](条文补录1201.lean#L364) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L147) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 25 条 · 并列义务](条文补录401.lean#L366) · [第 26 条 · 条件禁止](条文补录401.lean#L379) · [第 27 条 · 组织职责核对](条文补录2801.lean#L182) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 30 条 · 层级履行核对](条文补录4701.lean#L163) · [第 31 条 · 义务](行为规范001.lean#L361) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 33 条 · 标准规范核对](条文补录1401.lean#L156) · [第 34 条 · 标准规范核对](条文补录1401.lean#L169) · [第 35 条 · 标准规范核对](条文补录1401.lean#L182) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 37 条 · 条件义务](条文补录401.lean#L392) · [第 38 条 · 义务](行为规范001.lean#L365) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 40 条 · 明示途径核对](条文补录2701.lean#L103) · [第 41 条 · 条件义务](条文补录401.lean#L405) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 43 条 · 及时办理](条文补录1201.lean#L377) · [第 44 条 · 组织活动](条文补录1701.lean#L155) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 47 条 · 义务](行为规范001.lean#L369) · [第 48 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 50 条 · 加强工作](条文补录1701.lean#L168) · [第 51 条 · 义务](行为规范001.lean#L373) · [第 52 条 · 义务](行为规范001.lean#L377) · [第 53 条 · 并列义务](条文补录401.lean#L418) · [第 54 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 55 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 57 条 · 登记备案要求](条文补录2401.lean#L115) · [第 58 条 · 会同办理](条文补录1201.lean#L390) · [第 59 条 · 普遍禁止](条文补录701.lean#L170) · [第 60 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 61 条 · 明示途径核对](条文补录2701.lean#L129) · [第 62 条 · 并列义务](条文补录401.lean#L431) · [第 63 条 · 罚款区间](条文补录001.lean#L1062) · [第 64 条 · 罚款区间](条文补录001.lean#L1076) · [第 65 条 · 罚款区间](数值规则.lean#L194) · [第 66 条 · 罚款区间](条文补录001.lean#L1091) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 68 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 69 条 · 何时开始施行](条文补录14201.lean#L211) |
| [兰州市客运出租汽车管理条例](原文/兰州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L449) · [第 3 条 · 并列原则核对](条文补录1401.lean#L195) · [第 4 条 · 义务](行为规范001.lean#L384) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 层级履行核对](条文补录4701.lean#L178) · [第 9 条 · 数量上限](条文补录101.lean#L267) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 11 条 · 期限余量](数值规则.lean#L207) · [第 12 条 · 分项义务](条文补录301.lean#L466) · [第 13 条 · 禁止](行为规范001.lean#L388) · [第 14 条 · 条件义务](条文补录401.lean#L444) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 16 条 · 列举情形之一](条文补录301.lean#L488) · [第 17 条 · 分项义务](条文补录301.lean#L510) · [第 18 条 · 日数余量](条文补录001.lean#L1105) · [第 19 条 · 分项义务](条文补录301.lean#L533) · [第 20 条 · 分句条件义务](条文补录601.lean#L183) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 22 条 · 列举情形之一](条文补录301.lean#L554) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 24 条 · 全部条件](条文补录001.lean#L1119) · [第 25 条 · 日数余量](条文补录001.lean#L1136) · [第 26 条 · 分句条件义务](条文补录601.lean#L196) · [第 27 条 · 日数余量](条文补录001.lean#L1150) · [第 28 条 · 工作日数余量](条文补录001.lean#L1164) · [第 29 条 · 分项义务](条文补录301.lean#L575) · [第 30 条 · 另有约定例外核对](条文补录8001.lean#L71) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 33 条 · 分项义务](条文补录301.lean#L606) · [第 34 条 · 分项义务](条文补录301.lean#L625) · [第 35 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 36 条 · 任一情形](条文补录001.lean#L1192) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 38 条 · 可选办理方式](条文补录3101.lean#L110) · [第 39 条 · 数量下限](条文补录101.lean#L280) · [第 40 条 · 分项义务](条文补录301.lean#L644) · [第 41 条 · 义务](行为规范001.lean#L392) · [第 42 条 · 义务](行为规范001.lean#L396) · [第 43 条 · 义务](行为规范001.lean#L400) · [第 44 条 · 义务](行为规范001.lean#L404) · [第 45 条 · 周期办理](条文补录1201.lean#L403) · [第 46 条 · 工作日数余量](条文补录001.lean#L1209) · [第 47 条 · 义务](行为规范001.lean#L408) · [第 48 条 · 加强工作](条文补录1701.lean#L181) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 50 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L457) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 53 条 · 罚款区间](条文补录001.lean#L1228) · [第 54 条 · 限期指令核对](条文补录2601.lean#L26) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 56 条 · 罚款区间](条文补录001.lean#L1242) · [第 57 条 · 任一情形](条文补录001.lean#L1259) · [第 58 条 · 任一情形](条文补录001.lean#L1277) · [第 59 条 · 罚款区间](条文补录001.lean#L1292) · [第 60 条 · 任一情形](条文补录001.lean#L1309) · [第 61 条 · 罚款区间](条文补录001.lean#L1330) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 63 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 64 条 · 何时开始施行](条文补录14201.lean#L225) |
| [兰州市市政设施管理条例](原文/兰州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 机构身份与职责记录](条文补录15001.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 统筹推进职责核对](条文补录2801.lean#L208) · [第 9 条 · 推进职责核对](条文补录2801.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L415) · [第 11 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 16 条 · 阶段义务](条文补录501.lean#L119) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L419) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 20 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 21 条 · 鼓励事项](条文补录1501.lean#L152) · [第 22 条 · 义务](行为规范001.lean#L423) · [第 23 条 · 义务](行为规范001.lean#L427) · [第 24 条 · 义务](行为规范001.lean#L431) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 26 条 · 分句条件义务](条文补录601.lean#L209) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 28 条 · 立即办理](条文补录1201.lean#L416) · [第 29 条 · 条件义务](条文补录401.lean#L470) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 31 条 · 适用语境与选择办理](条文补录13801.lean#L181) · [第 32 条 · 分句条件义务](条文补录601.lean#L222) · [第 33 条 · 提前量](条文补录101.lean#L300) · [第 34 条 · 禁止行为](条文补录001.lean#L1348) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 37 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 38 条 · 禁止行为](条文补录001.lean#L1366) · [第 39 条 · 两项禁止](条文补录601.lean#L235) · [第 40 条 · 并列行为核对](条文补录2301.lean#L194) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 45 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 46 条 · 规划方案核对](条文补录1401.lean#L208) · [第 47 条 · 办理程度核对](条文补录2501.lean#L182) · [第 48 条 · 条件义务](条文补录401.lean#L483) · [第 49 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 52 条 · 罚款区间](条文补录001.lean#L1385) · [第 53 条 · 罚款区间](条文补录001.lean#L1398) · [第 54 条 · 罚款区间](数值规则.lean#L221) · [第 55 条 · 罚款区间](条文补录001.lean#L1411) · [第 56 条 · 罚款区间](条文补录001.lean#L1424) · [第 57 条 · 罚款区间](条文补录001.lean#L1437) · [第 58 条 · 何时开始施行](条文补录14201.lean#L239) |
| [兰州市殡葬管理办法](原文/兰州市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范001.lean#L438) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L509) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 11 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 13 条 · 数量上限](条文补录101.lean#L344) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 17 条 · 明示同意或批准门槛核对](条文补录6901.lean#L55) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 20 条 · 禁止行为](条文补录001.lean#L1502) · [第 21 条 · 决定审批主体](条文补录2201.lean#L181) · [第 22 条 · 禁止行为](条文补录001.lean#L1520) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 24 条 · 办理程度核对](条文补录2501.lean#L221) · [第 25 条 · 义务](行为规范001.lean#L442) · [第 26 条 · 倍数罚款](条文补录101.lean#L356) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 29 条 · 何时开始施行](条文补录14201.lean#L281) |
| [兰州市燃气管理条例](原文/兰州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L879) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 并列义务](条文补录401.lean#L587) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 并列两项任务](条文补录1101.lean#L624) · [第 7 条 · 主体权利行使](条文补录901.lean#L207) · [第 8 条 · 义务](行为规范001.lean#L503) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 11 条 · 分句条件义务](条文补录601.lean#L287) · [第 12 条 · 阶段义务](条文补录501.lean#L158) · [第 13 条 · 并列行为核对](条文补录2301.lean#L222) · [第 14 条 · 期限余量](数值规则.lean#L290) · [第 15 条 · 义务](行为规范001.lean#L507) · [第 16 条 · 分项义务](条文补录301.lean#L895) · [第 17 条 · 分项义务](条文补录301.lean#L918) · [第 18 条 · 义务](行为规范001.lean#L511) · [第 19 条 · 提前量](条文补录101.lean#L389) · [第 20 条 · 义务](行为规范001.lean#L515) · [第 21 条 · 义务](行为规范001.lean#L519) · [第 22 条 · 禁止行为](条文补录001.lean#L1679) · [第 23 条 · 并列义务](条文补录401.lean#L600) · [第 24 条 · 工作日数余量](条文补录001.lean#L1701) · [第 25 条 · 标准规范核对](条文补录1401.lean#L273) · [第 26 条 · 并列公开核对](条文补录2301.lean#L236) · [第 27 条 · 制定文件](条文补录1601.lean#L558) · [第 28 条 · 及时办理](条文补录1201.lean#L468) · [第 29 条 · 义务](行为规范001.lean#L523) · [第 30 条 · 逐项履行和适用性核对](条文补录7901.lean#L86) · [第 31 条 · 分项禁止](条文补录301.lean#L939) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 34 条 · 义务](行为规范001.lean#L527) · [第 35 条 · 制定文件](条文补录1601.lean#L571) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 38 条 · 罚款区间](条文补录001.lean#L1716) · [第 39 条 · 罚款区间](条文补录001.lean#L1731) · [第 40 条 · 罚款区间](条文补录001.lean#L1751) · [第 41 条 · 罚款区间](条文补录001.lean#L1772) · [第 42 条 · 罚款上限](条文补录101.lean#L401) · [第 43 条 · 罚款区间](条文补录001.lean#L1785) · [第 44 条 · 罚款区间](条文补录001.lean#L1803) · [第 45 条 · 罚款区间](条文补录001.lean#L1817) · [第 46 条 · 罚款区间](条文补录001.lean#L1830) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 50 条 · 何时开始施行](条文补录14201.lean#L295) |
| [兰州市物业管理条例](原文/兰州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L979) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 机构身份与职责记录](条文补录14808.lean#L28) · [第 8 条 · 配合职责核对](条文补录2801.lean#L325) · [第 9 条 · 义务](行为规范001.lean#L561) · [第 10 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 11 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L1850) · [第 14 条 · 日数余量](条文补录001.lean#L1872) · [第 15 条 · 清单义务适用](条文补录2001.lean#L111) · [第 16 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 17 条 · 日数余量](条文补录001.lean#L1885) · [第 18 条 · 分句条件义务](条文补录601.lean#L300) · [第 19 条 · 任一情形](条文补录001.lean#L1902) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 21 条 · 逐年办理](条文补录1201.lean#L520) · [第 22 条 · 日数余量](条文补录001.lean#L1921) · [第 23 条 · 义务](行为规范001.lean#L565) · [第 24 条 · 数量下限](条文补录101.lean#L421) · [第 25 条 · 主体许可行为](条文补录901.lean#L220) · [第 26 条 · 条件义务](条文补录401.lean#L613) · [第 27 条 · 日数余量](条文补录001.lean#L1938) · [第 28 条 · 分项禁止](条文补录301.lean#L996) · [第 29 条 · 任一情形](条文补录001.lean#L1951) · [第 30 条 · 阶段义务](条文补录501.lean#L171) · [第 31 条 · 日数余量](条文补录001.lean#L1968) · [第 32 条 · 日数余量](条文补录001.lean#L1987) · [第 33 条 · 条件禁止](条文补录401.lean#L626) · [第 34 条 · 期限余量](数值规则.lean#L317) · [第 35 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 37 条 · 义务](行为规范001.lean#L569) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 39 条 · 义务](行为规范001.lean#L573) · [第 40 条 · 清单义务适用](条文补录2001.lean#L125) · [第 41 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 42 条 · 日数余量](条文补录001.lean#L2001) · [第 43 条 · 协助职责核对](条文补录2801.lean#L338) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 45 条 · 日数余量](条文补录001.lean#L2015) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 47 条 · 日数余量](条文补录001.lean#L2030) · [第 48 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 49 条 · 制定编制主体](条文补录2201.lean#L207) · [第 50 条 · 分句条件义务](条文补录601.lean#L313) · [第 51 条 · 条件下的义务与禁止](条文补录601.lean#L326) · [第 52 条 · 数量上限](条文补录101.lean#L442) · [第 53 条 · 条件义务](条文补录401.lean#L639) · [第 54 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 55 条 · 分项禁止](条文补录301.lean#L1021) · [第 56 条 · 义务](行为规范001.lean#L577) · [第 57 条 · 并列义务](条文补录401.lean#L652) · [第 58 条 · 义务](行为规范001.lean#L581) · [第 59 条 · 义务](行为规范001.lean#L585) · [第 60 条 · 分句条件义务](条文补录601.lean#L339) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 62 条 · 分项禁止](条文补录301.lean#L1048) · [第 63 条 · 义务限定核对·处置对象](条文补录10001.lean#L75) · [第 64 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 66 条 · 阶段义务](条文补录501.lean#L184) · [第 67 条 · 阶段义务](条文补录501.lean#L197) · [第 68 条 · 两项禁止](条文补录601.lean#L352) · [第 69 条 · 条件义务](条文补录401.lean#L665) · [第 70 条 · 办理管理主体](条文补录2201.lean#L220) · [第 71 条 · 阶段义务](条文补录501.lean#L210) · [第 72 条 · 并列时效核对](条文补录2301.lean#L250) · [第 73 条 · 法律法规转致](条文补录1001.lean#L481) · [第 74 条 · 罚款区间](条文补录001.lean#L2053) · [第 75 条 · 罚款区间](条文补录001.lean#L2066) · [第 76 条 · 同版引条前件](条文补录10201.lean#L12) · [第 77 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 78 条 · 阶段义务](条文补录501.lean#L223) · [第 79 条 · 罚款区间](条文补录001.lean#L2080) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 81 条 · 本法规术语与完整定义的双向比对](条文补录14805.lean#L12) · [第 82 条 · 过半数](条文补录101.lean#L464) · [第 83 条 · 明示前提的承办核对](条文补录10601.lean#L165) · [第 84 条 · 何时开始施行](条文补录14201.lean#L326) |
| [兰州市航道管理条例](原文/兰州市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 及时办理](条文补录1201.lean#L546) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 并列依据核对](条文补录2301.lean#L278) · [第 12 条 · 规定要求核对](条文补录1401.lean#L312) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 14 条 · 明确要求的前件与履行记录](条文补录17201.lean#L84) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 16 条 · 决定审批主体](条文补录2201.lean#L233) · [第 17 条 · 义务](行为规范001.lean#L642) · [第 18 条 · 及时办理](条文补录1201.lean#L559) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 20 条 · 禁止行为](条文补录001.lean#L2107) · [第 21 条 · 条件下的两项禁止](条文补录601.lean#L378) · [第 22 条 · 条件义务](条文补录401.lean#L691) · [第 23 条 · 并列行为核对](条文补录2301.lean#L292) · [第 24 条 · 及时办理](条文补录1201.lean#L572) · [第 25 条 · 阶段义务](条文补录501.lean#L236) · [第 26 条 · 分句条件义务](条文补录601.lean#L391) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 30 条 · 条内完整释义与用语一致性](条文补录19401.lean#L74) · [第 31 条 · 何时开始施行](条文补录14201.lean#L354) |
| [兰州市轨道交通条例](原文/兰州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L1130) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 义务](行为规范001.lean#L684) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 7 条 · 主体权利行使](条文补录901.lean#L233) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 10 条 · 数量下限](条文补录101.lean#L600) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 办理程度核对](条文补录2501.lean#L247) · [第 15 条 · 标准规范核对](条文补录1401.lean#L338) · [第 16 条 · 与字限定与同案行为核对](条文补录14802.lean#L11) · [第 17 条 · 统筹职责核对](条文补录2801.lean#L403) · [第 18 条 · 条件义务](条文补录401.lean#L717) · [第 19 条 · 分句条件义务](条文补录601.lean#L430) · [第 20 条 · 组织实施主体](条文补录2201.lean#L246) · [第 21 条 · 阶段义务](条文补录501.lean#L249) · [第 22 条 · 数量下限](条文补录101.lean#L616) · [第 23 条 · 义务](行为规范001.lean#L688) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 26 条 · 工作日数余量](条文补录001.lean#L2166) · [第 27 条 · 分句条件义务](条文补录601.lean#L443) · [第 28 条 · 义务](行为规范001.lean#L692) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 30 条 · 义务](行为规范001.lean#L696) · [第 31 条 · 清单义务适用](条文补录2001.lean#L139) · [第 32 条 · 周期办理](条文补录1201.lean#L637) · [第 33 条 · 协调关系核对](条文补录2701.lean#L220) · [第 34 条 · 配合职责核对](条文补录2801.lean#L416) · [第 35 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L48) · [第 36 条 · 条件义务](条文补录401.lean#L730) · [第 37 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 38 条 · 期限余量](数值规则.lean#L357) · [第 39 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 40 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L766) · [第 42 条 · 义务](行为规范001.lean#L700) · [第 43 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 45 条 · 分句条件义务](条文补录601.lean#L456) · [第 46 条 · 加强工作](条文补录1701.lean#L363) · [第 47 条 · 义务](行为规范001.lean#L704) · [第 48 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 50 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 51 条 · 义务](行为规范001.lean#L708) · [第 52 条 · 义务](行为规范001.lean#L712) · [第 53 条 · 及时办理](条文补录1201.lean#L650) · [第 54 条 · 立即办理](条文补录1201.lean#L663) · [第 55 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 58 条 · 罚款区间](条文补录001.lean#L2190) · [第 59 条 · 罚款区间](条文补录001.lean#L2203) · [第 60 条 · 罚款区间](条文补录001.lean#L2229) · [第 61 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 62 条 · 罚款区间](条文补录001.lean#L2245) · [第 63 条 · 罚款区间](条文补录001.lean#L2258) · [第 64 条 · 罚款上限](条文补录101.lean#L632) · [第 65 条 · 法律法规转致](条文补录1001.lean#L559) · [第 66 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 67 条 · 何时开始施行](条文补录14201.lean#L368) |
| [兰州市道路交通安全管理若干规定](原文/兰州市道路交通安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 主体许可行为](条文补录901.lean#L246) · [第 6 条 · 任一情形](条文补录001.lean#L2275) · [第 7 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 9 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 11 条 · 分句条件义务](条文补录601.lean#L469) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 14 条 · 阶段义务](条文补录501.lean#L262) · [第 15 条 · 罚款区间](条文补录001.lean#L2293) · [第 16 条 · 分项义务](条文补录301.lean#L1146) · [第 17 条 · 条件义务](条文补录401.lean#L743) · [第 18 条 · 罚款区间](条文补录001.lean#L2318) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 20 条 · 条件许可行为](条文补录901.lean#L259) · [第 21 条 · 及时办理](条文补录1201.lean#L676) · [第 22 条 · 并列义务](条文补录401.lean#L756) · [第 23 条 · 义务与禁止](条文补录601.lean#L482) · [第 24 条 · 罚款区间](数值规则.lean#L371) · [第 25 条 · 义务](行为规范001.lean#L719) · [第 26 条 · 日数余量](条文补录001.lean#L2334) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 30 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 31 条 · 义务](行为规范001.lean#L723) · [第 32 条 · 条件禁止](条文补录401.lean#L769) · [第 33 条 · 分句条件义务](条文补录601.lean#L495) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 35 条 · 何时开始施行](条文补录001.lean#L2349) |
| [兰州市黄河文化保护条例](原文/兰州市黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1169) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L181) · [第 7 条 · 层级履行核对](条文补录4701.lean#L373) · [第 8 条 · 义务](行为规范001.lean#L730) · [第 9 条 · 层级履行核对](条文补录4701.lean#L388) · [第 10 条 · 会同办理](条文补录1201.lean#L689) · [第 11 条 · 数量下限](条文补录101.lean#L644) · [第 12 条 · 义务](行为规范001.lean#L734) · [第 13 条 · 办理程度核对](条文补录2501.lean#L260) · [第 14 条 · 加强工作](条文补录1701.lean#L376) · [第 15 条 · 加强工作](条文补录1701.lean#L389) · [第 16 条 · 并列两项任务](条文补录1101.lean#L806) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 18 条 · 加强工作](条文补录1701.lean#L402) · [第 19 条 · 层级履行核对](条文补录4701.lean#L403) · [第 20 条 · 并列原则核对](条文补录1401.lean#L351) · [第 21 条 · 组织职责核对](条文补录2801.lean#L429) · [第 22 条 · 层级履行核对](条文补录4701.lean#L418) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 27 条 · 明示途径核对](条文补录2701.lean#L233) · [第 28 条 · 层级履行核对](条文补录4701.lean#L433) · [第 29 条 · 规定要求核对](条文补录1401.lean#L364) · [第 30 条 · 层级履行核对](条文补录4701.lean#L448) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 并列六项任务](条文补录1101.lean#L819) · [第 33 条 · 并列两项任务](条文补录1101.lean#L832) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 35 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 39 条 · 制度建立和完善分项核对](条文补录7201.lean#L131) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 义务](行为规范001.lean#L738) · [第 42 条 · 义务](行为规范001.lean#L742) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 45 条 · 并列依据核对](条文补录2301.lean#L306) · [第 46 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 48 条 · 可选事项正反记录核对](条文补录9701.lean#L252) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 51 条 · 会同办理](条文补录1201.lean#L702) · [第 52 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L585) · [54](施行日期.lean#L1) |
