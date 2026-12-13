# 金华市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 766 / 766 个可计条号，其中 742 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [金华两头乌猪产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0)

索引公布日 2025-04-18，施行日 2025-05-01。

> 第二十一条　市、县（市、区）人民政府应当设立金华两头乌产业基金或者专项资金，重点支持保种育种、生态养殖、精深加工、产品开发、冷链物流、品牌保护等，推动金华两头乌全产业链发展。

[第 21 条 · 市、县（市、区）人民政府的产业资金安排 · 查看 Lean 形式化](金华两头乌猪产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府的产业资金安排。产业基金与专项资金可择一设立 -/
def industryFundingSetUp (industryFund specialFunding : Bool) : Bool :=
  industryFund || specialFunding

theorem specialFundingSuffices (industryFund : Bool) :
    industryFundingSetUp industryFund true = true := by
  cases industryFund <;> decide

example : industryFundingSetUp true false = true := by decide
example : industryFundingSetUp false false = false := by decide
```

</details>

> 第二十四条　本条例涉及的鼓励和支持性规定，市人民政府应当制定具体措施，向社会公布并向市人大常委会报告，并依法备案。

[第 24 条 · 市人民政府落实鼓励和支持性规定 · 查看 Lean 形式化](金华两头乌猪产业发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府落实鼓励和支持性规定。具体措施须制定、公布、向市人大常委会报告并依法备案 -/
def supportMeasuresCompleted (formulated published reported lawfullyFiled : Bool) : Bool :=
  formulated && published && reported && lawfullyFiled

theorem filingRemainsNecessary (formulated published reported : Bool) :
    supportMeasuresCompleted formulated published reported false = false := by
  cases formulated <;> cases published <;> cases reported <;> decide

example : supportMeasuresCompleted true true true true = true := by decide
example : supportMeasuresCompleted true true false true = false := by decide
```

</details>

### [金华双龙风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce)

索引公布日 2022-03-29，施行日 2022-06-01。

> 第十八条　进入金华双龙风景名胜区内的车辆应当按照指定的路线行驶，在规定的区域停放。
> 公安机关交通管理部门可以根据道路和交通流量的具体情况，适时对机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会预警、公告。

[第 18 条 · 第一款，进入景区的车辆 · 查看 Lean 形式化](金华双龙风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，进入景区的车辆。行驶路线和停放区域分别符合指定与规定。 -/
def compliesWithVehicleRouting (followsRoute parksInArea : Bool) : Bool :=
  followsRoute && parksInArea

theorem routeAloneDoesNotSuffice :
    compliesWithVehicleRouting true false = false := by decide

example : compliesWithVehicleRouting true true = true := by decide
example : compliesWithVehicleRouting false true = false := by decide
```

</details>

> 第十九条　在金华双龙风景名胜区内从事经营活动，应当在指定地点、区域和注册登记的经营范围内依法、文明、诚信经营，不得擅自摆摊设点，不得在指定的地点、区域外揽客、兜售商品或者提供服务。
> 金华双龙风景名胜区管理机构应当与经营者签订合同，依法确定各自的权利义务。

[第 19 条 · 第一款，景区经营的地点、区域和经营范围 · 查看 Lean 形式化](金华双龙风景名胜区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，景区经营的地点、区域和经营范围。经营须符合指定地点、指定区域及注册登记经营范围。 -/
def compliesWithBusinessScope (designatedSite designatedArea registeredScope : Bool) : Bool :=
  designatedSite && designatedArea && registeredScope

theorem designatedSiteCannotReplaceRegisteredScope :
    compliesWithBusinessScope true true false = false := by decide

example : compliesWithBusinessScope true true true = true := by decide
example : compliesWithBusinessScope true false true = false := by decide
```

</details>

### [金华市“后陈经验”传承发展条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c)

索引公布日 2025-12-15，施行日 2026-01-01。

> 第十五条　每年6月17日所在周为“后陈经验”宣传周。
> 各级人民政府和有关部门应当在宣传周期间，通过媒体宣传、成果展示、专题研讨等多种形式，开展“后陈经验”传播推广活动，提升“后陈经验”认知度与影响力。

[第 15 条 · 宣传周期间的传播推广义务 · 查看 Lean 形式化](金华市“后陈经验”传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传周期间的传播推广义务。各级人民政府或有关部门应在含6月17日的一周内开展推广活动 -/
def promotionDuty (government relevantDepartment weekContainsJune17 : Bool) : Bool :=
  (government || relevantDepartment) && weekContainsJune17

theorem promotionDutyRequiresDesignatedWeek (government relevantDepartment : Bool) :
    promotionDuty government relevantDepartment false = false := by
  simp [promotionDuty]

example : promotionDuty false true true = true := by decide
example : promotionDuty true false false = false := by decide
example : promotionDuty false false true = false := by decide
```

</details>

> 第十七条　各级人民政府和有关部门对在“后陈经验”传承发展、理论研究和创新实践中做出突出贡献的单位和个人，应当按照有关规定给予褒扬和激励。

[第 17 条 · 对突出贡献者的褒扬和激励 · 查看 Lean 形式化](金华市“后陈经验”传承发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对突出贡献者的褒扬和激励。各级人民政府和有关部门依规定褒扬和激励在所列领域作出突出贡献的单位和个人 -/
def recognitionDuty (government relevantDepartment eligibleRecipient
    inheritanceDevelopment theoreticalResearch innovativePractice outstanding : Bool) : Bool :=
  (government || relevantDepartment) && eligibleRecipient &&
    (inheritanceDevelopment || theoreticalResearch || innovativePractice) && outstanding

theorem recognitionRequiresOutstandingContribution
    (government relevantDepartment eligibleRecipient
      inheritanceDevelopment theoreticalResearch innovativePractice : Bool) :
    recognitionDuty government relevantDepartment eligibleRecipient
      inheritanceDevelopment theoreticalResearch innovativePractice false = false := by
  simp [recognitionDuty]

example : recognitionDuty true false true false true false true = true := by decide
example : recognitionDuty true false true false true false false = false := by decide
example : recognitionDuty true false true false false false true = false := by decide
```

</details>

### [金华市企业科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504)

索引公布日 2025-06-10，施行日 2025-07-01。

> 第十四条　企事业单位、高等学校、科研机构可以与科技人员书面约定科技成果的归属、使用权、收益分配等，法律、行政法规另有规定的除外。
> 鼓励企业以分红、股权期权激励等形式与企业科技人才分享创新收益。

[第 14 条 · 第一款书面约定及例外 · 查看 Lean 形式化](金华市企业科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款书面约定及例外。主体及相对人符合列举范围时，以书面作出约定；法律、行政法规另有规定的除外 -/
def canAgreeByArticle14 (eligibleUnit technologyPersonnel written otherProvision : Bool) : Bool :=
  eligibleUnit && technologyPersonnel && written && !otherProvision

theorem otherProvisionExcludesAgreement (unit personnel written : Bool) :
    canAgreeByArticle14 unit personnel written true = false := by
  simp [canAgreeByArticle14]

example : canAgreeByArticle14 true true true false = true := by decide
example : canAgreeByArticle14 true true false false = false := by decide
```

</details>

> 第二十条　全市财政科技投入应当高于省科技创新发展五年规划要求的全省财政科技投入年均增长水平。财政性科技资金应当向重点产业、关键核心技术领域倾斜。
> 市人民政府设立自然科学基金，与省自然科学基金设立区域联合基金，支持开展前沿基础研究和应用基础研究。

[第 20 条 · 首句财政科技投入比较 · 查看 Lean 形式化](金华市企业科技创新促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句财政科技投入比较。将全市财政科技投入水平和省五年规划要求的全省年均增长水平按同一尺度表示，要求严格高于 -/
def meetsInvestmentRequirement (cityLevel benchmark : Int) : Prop :=
  benchmark < cityLevel

theorem atOrBelowBenchmarkFailsRequirement (cityLevel benchmark : Int)
    (h : cityLevel ≤ benchmark) : ¬ meetsInvestmentRequirement cityLevel benchmark := by
  unfold meetsInvestmentRequirement
  omega

example : meetsInvestmentRequirement 51 50 := by
  unfold meetsInvestmentRequirement
  decide
example : ¬ meetsInvestmentRequirement 50 50 := by
  unfold meetsInvestmentRequirement
  decide
```

</details>

> 第二十六条　对严重违反科学技术活动管理规范的组织和个人，按照规定记入科研诚信严重失信行为数据库，并在科技项目申报、政府采购、财政资金支持、表彰奖励等方面依法依规实施联合惩戒。

[第 26 条 · 全文 · 查看 Lean 形式化](金华市企业科技创新促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。严重违反科技活动管理规范的组织和个人按规定记入科研诚信严重失信数据库，并在所列方面依法依规实施联合惩戒。 -/
def seriousIntegrityEntry26 (organization individual seriousViolation : Bool) : Bool :=
  (organization || individual) && seriousViolation

def jointDiscipline26 (entry lawful coveredField : Bool) : Bool :=
  entry && lawful && coveredField

theorem seriousOrganizationEntry26 : seriousIntegrityEntry26 true false true = true := rfl
example : seriousIntegrityEntry26 false true true = true := rfl
example : seriousIntegrityEntry26 true false false = false := rfl
example : jointDiscipline26 true true true = true := rfl
example : jointDiscipline26 true false true = false := rfl
```

</details>

### [金华市传统村落保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889)

索引公布日 2019-06-14，施行日 2019-10-01。

> 第六条　传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列工作职责:
> （一）组织编制传统村落保护发展规划；
> （二）制定传统村落保护实施方案，并组织实施；
> （三）做好传统村落消防安全、白蚁等病虫害防治工作；
> （四）依法劝阻、制止违反传统村落保护发展规划的行为；
> （五）指导村民委员会做好传统村落保护工作。

[第 6 条 · 日常管理 · 查看 Lean 形式化](金华市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常管理。选取编制规划、制定并组织实施方案、指导村委会三项职责 -/
def selectedDuties (plans scheme implements guides : Bool) : Bool :=
  plans && scheme && implements && guides

theorem selectedDutiesRequireImplementation (plans scheme guides : Bool) :
    selectedDuties plans scheme false guides = false := by
  simp [selectedDuties]

example : selectedDuties true true true true = true := by decide
example : selectedDuties true true false true = false := by decide
```

</details>

> 第三十八条　传统村落被依法认定为历史文化名村的，应当遵守历史文化名村保护相关法律、法规的规定。
> 在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护相关法律、法规的规定。
> 本市行政区域内在传统村落以外，符合本条例规定的传统建筑认定条件的建筑物、构筑物，可以参照本条例传统建筑的有关规定执行。

[第 38 条 · 传统建筑参照保护 · 查看 Lean 形式化](金华市传统村落保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统建筑参照保护。市域内村落外且符合认定条件的建筑物或构筑物可以参照有关规定 -/
def mayApplyByReference (inCity outsideVillage buildingOrStructure qualifies : Bool) : Bool :=
  inCity && outsideVillage && buildingOrStructure && qualifies

theorem referenceDependsOnRecognition (qualifies : Bool) :
    mayApplyByReference true true true qualifies = qualifies := by
  simp [mayApplyByReference]

example : mayApplyByReference true true true true = true := by decide
example : mayApplyByReference true false true true = false := by decide
```

</details>

### [金华市养犬管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f)

2018年6月29日市人大常委会通过，2018年7月27日省人大常委会批准。

> 第十条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定居住场所。
> 个人在重点管理区内饲养犬只的，每一户籍和每一固定居住场所限养一只。个人饲养的母犬繁殖幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只予以处理。
> 个人办理养犬登记的，应当提供下列材料：
> （一）个人身份证明和居民户口簿；
> （二）房产证明或者房屋租赁合同;
> （三）犬只的狂犬病免疫证明。
> 因辅助、导盲、导听等需要饲养大型服务犬的，还应当提供残疾证和服务犬的相关专业训练证明或者工作证明。

[第 10 条 · 第二款首句 · 查看 Lean 形式化](金华市养犬管理规定.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def withinLimits (byHousehold byResidence : Nat) : Prop :=
  byHousehold ≤ 1 ∧ byResidence ≤ 1

theorem oneMore (household residence : Nat) :
    withinLimits (household + 1) (residence + 1) ↔
      household = 0 ∧ residence = 0 := by
  unfold withinLimits
  omega

example : ¬ withinLimits 1 2 := by unfold withinLimits; omega
example : ¬ withinLimits 2 1 := by unfold withinLimits; omega
example : withinLimits 1 1 := by unfold withinLimits; omega
```

</details>

### [金华市农村生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十二条　农村生活垃圾初步分类投放责任人应当按照要求摆放、清洁、维护生活垃圾分类收集容器，并依照本条例第十条第一项的规定将生活垃圾分类投放到相应的垃圾收集容器内，保持责任区内环境卫生整洁、有序。

[第 12 条 · 容器管理和初步分类投放 · 查看 Lean 形式化](金华市农村生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 容器管理和初步分类投放。对初步分类投放责任人逐项检查容器摆放、清洁、维护、分类投放和责任区环境 -/
def art12Compliant (placed cleaned maintained sorted tidy : Bool) : Bool :=
  placed && cleaned && maintained && sorted && tidy

theorem art12_maintenance_required (placed cleaned sorted tidy : Bool) :
    art12Compliant placed cleaned false sorted tidy = false := by
  cases placed <;> cases cleaned <;> rfl

example : art12Compliant true true true true true = true := rfl
example : art12Compliant true true false true true = false := rfl
```

</details>

> 第二十条　农村（社区）的生活垃圾分类收集、运输、处理费用通过政府补助、村（居）民委员会筹措等方式筹集。
> 农村（社区）的生活垃圾分类收集、运输、处理费用，应当专款专用，定期公开收支情况，接受村（居）民和社会监督。

[第 20 条 · 分类费用使用及监督 · 查看 Lean 形式化](金华市农村生活垃圾分类管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类费用使用及监督。对分类收集、运输和处理费用要求专款专用、定期公开收支并接受村（居）民和社会监督 -/
def art20FundsCompliant (earmarked periodicDisclosure residentOversight publicOversight : Bool) : Bool :=
  earmarked && periodicDisclosure && residentOversight && publicOversight

theorem art20_public_oversight_required (earmarked periodicDisclosure : Bool) :
    art20FundsCompliant earmarked periodicDisclosure true false = false := by
  cases earmarked <;> cases periodicDisclosure <;> rfl

example : art20FundsCompliant true true true true = true := rfl
example : art20FundsCompliant true true true false = false := rfl
```

</details>

### [金华市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001)

索引公布日 2016-04-14。

> 第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行五日前将地方性法规草案及有关材料发给常务委员会组成人员。
> 常务委员会会议审议地方性法规草案时，应当邀请有关的市人大代表列席会议；可以邀请相关领域的全国、省人民代表大会代表列席会议；可以组织公民旁听。

[第 29 条 · 常委会会议审议 · 查看 Lean 形式化](金华市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议审议。列入议程且无特殊情况时须提前至少五日分发；审议时须邀请有关市人大代表。 -/
def article29DeliveryOK (onAgenda specialCase sentToMembers : Bool)
    (daysBeforeMeeting : Nat) : Bool :=
  !onAgenda || specialCase || (sentToMembers && decide (5 ≤ daysBeforeMeeting))

def article29MustInviteCityRepresentatives (draftUnderReview : Bool) : Bool :=
  draftUnderReview

theorem ordinary_four_day_delivery_fails :
    article29DeliveryOK true false true 4 = false := by decide

example : article29DeliveryOK true false true 5 = true := by decide
example : article29DeliveryOK true false false 7 = false := by decide
example : article29DeliveryOK true true false 0 = true := by decide
example : article29MustInviteCityRepresentatives true = true := by decide
```

</details>

> 第三十一条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 31 条 · 常委会一次审议 · 查看 Lean 形式化](金华市制定地方性法规条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会一次审议。调整事项比较单一或只作部分修改，各方面意见比较一致，并由主任会议决定时，可以一次审议后表决。 -/
def article31SingleReviewAllowed (narrowIssue partialAmendment broadAgreement
    directorsApproved : Bool) : Bool :=
  (narrowIssue || partialAmendment) && broadAgreement && directorsApproved

def article31HearReviewReport (singleReview legalCommitteeIsSponsor : Bool) : Bool :=
  singleReview && !legalCommitteeIsSponsor

theorem disagreement_blocks_single_review (narrowIssue partialAmendment : Bool) :
    article31SingleReviewAllowed narrowIssue partialAmendment false true = false := by
  cases narrowIssue <;> cases partialAmendment <;> decide

example : article31SingleReviewAllowed false true true true = true := by decide
example : article31SingleReviewAllowed true false true false = false := by decide
example : article31HearReviewReport true true = false := by decide
example : article31HearReviewReport true false = true := by decide
```

</details>

### [金华市城市市容和环境卫生管理规定](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda)

索引公布日 2019-04-09，施行日 2019-05-01。

> 第四条　本规定的行政处罚，除本规定有特别规定的以外，依法由综合行政执法部门实施。

[第 4 条 · 行政处罚实施机关的通常规则 · 查看 Lean 形式化](金华市城市市容和环境卫生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚实施机关的通常规则。本规定的行政处罚在本规定无特别规定时，依法由综合行政执法部门实施 -/
def usesDefaultEnforcement (penaltyUnderRegulation specialProvision : Bool) : Bool :=
  penaltyUnderRegulation && !specialProvision

theorem defaultEnforcement :
    usesDefaultEnforcement true false = true := rfl

example : usesDefaultEnforcement true true = false := rfl
example : usesDefaultEnforcement false false = false := rfl
```

</details>

> 第十六条　在机动车道、非机动车道公共免费停车泊位持续停放超过三十日的车辆，公安机关交通管理部门或者综合行政执法部门应当根据职责分工，责令车辆所有人或者使用人限期驶离；逾期不驶离或者无法联系车辆所有人、使用人的，由公安机关交通管理部门或者综合行政执法部门将车辆转移至指定场所，并告知或者公告车辆所有人申领。逾期不申领的，由公安机关交通管理部门或者综合行政执法部门依法处理。

[第 16 条 · 超期停车的驶离命令及移车 · 查看 Lean 形式化](金华市城市市容和环境卫生管理规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超期停车的驶离命令及移车。机动车道或非机动车道的公共免费泊位连续停放超过三十日，依职责限期责令驶离。逾期未驶离或无法联系所有人和使用人时执行移车并告知或者公告 -/
inductive ParkingSite where
  | motorLanePublicFree
  | nonmotorLanePublicFree
  | other

def departureOrderApplies (site : ParkingSite) (days : Nat) : Bool :=
  match site with
  | .motorLanePublicFree | .nonmotorLanePublicFree => decide (30 < days)
  | .other => false

def transferAndNotifyApplies (site : ParkingSite) (days : Nat)
    (missedDepartureDeadline ownerReachable userReachable : Bool) : Bool :=
  departureOrderApplies site days &&
    (missedDepartureDeadline || !(ownerReachable || userReachable))

theorem unreachablePartiesTriggerTransfer (site : ParkingSite) (days : Nat)
    (missedDepartureDeadline : Bool) (applies : departureOrderApplies site days = true) :
    transferAndNotifyApplies site days missedDepartureDeadline false false = true := by
  simp [transferAndNotifyApplies, applies]

example : transferAndNotifyApplies .nonmotorLanePublicFree 31 true true false = true := rfl
example : transferAndNotifyApplies .motorLanePublicFree 30 true false false = false := rfl
example : transferAndNotifyApplies .motorLanePublicFree 31 false true false = false := rfl
```

</details>

### [金华市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432)

索引公布日 2021-04-06，施行日 2021-05-01。

> 第十三条　新建、改建公共建筑和新建高架桥、人行天桥、环卫设施等市政公用设施，适宜采取立体绿化的，应当按照相关标准和技术规范实施立体绿化。
> 鼓励对前款以外的新建建（构）筑物和适宜实施立体绿化的既有建（构）筑物、公共空间、边坡等实施立体绿化。
> 立体绿化面积可以按照省的有关规定折算为建设项目附属绿地面积。

[第 13 条 · 第一款规定的建设情形 · 查看 Lean 形式化](金华市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规定的建设情形。适宜立体绿化时，新建或改建公共建筑、新建指定范围市政公用设施须实施 -/
def requiresVerticalGreening (suitable newPublic rebuiltPublic newMunicipal : Bool) : Bool :=
  suitable && (newPublic || rebuiltPublic || newMunicipal)

theorem verticalGreeningProjects :
    requiresVerticalGreening true false true false = true ∧
    requiresVerticalGreening true false false true = true := by decide

example : requiresVerticalGreening true true false false = true := by decide
example : requiresVerticalGreening false true false false = false := by decide
```

</details>

> 第十四条　利用公共绿地地下空间的，不得破坏原有地形地貌、水体等绿化景观，地下设施上缘应当留有保障树木正常生长要求的覆土层，并符合国家、省、市相关标准和技术规范。

[第 14 条 · 公共绿地地下空间利用 · 查看 Lean 形式化](金华市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地地下空间利用。同时保持原景观、留足保障树木生长的覆土层并符合相关标准规范 -/
def undergroundGreenSpaceComplies (landscapePreserved soilAdequate standardsMet : Bool) : Bool :=
  landscapePreserved && soilAdequate && standardsMet

theorem adequateSoilRequired (landscapePreserved standardsMet : Bool) :
    undergroundGreenSpaceComplies landscapePreserved false standardsMet = false := by
  cases landscapePreserved <;> rfl

example : undergroundGreenSpaceComplies true true true = true := by decide
example : undergroundGreenSpaceComplies true true false = false := by decide
```

</details>

### [金华市大气污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第八条　对超过重点大气污染物排放总量控制指标或者未完成市人民政府下达的大气环境质量改善目标的县（市、区），市人民政府应当责令该县（市、区）人民政府主要负责人说明情况，明确整改措施和完成时限。

[第 8 条 · 县级控制指标及改善目标 · 查看 Lean 形式化](金华市大气污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级控制指标及改善目标。超过重点污染物排放总量控制指标或未完成市政府下达的改善目标时，市政府应责令县级政府主要负责人说明情况，明确整改措施和完成时限。 -/
def rectificationTrigger (exceedsTotalCap meetsQualityGoal : Bool) : Bool :=
  exceedsTotalCap || !meetsQualityGoal

theorem noRectificationTrigger_iff (exceedsTotalCap meetsQualityGoal : Bool) :
    rectificationTrigger exceedsTotalCap meetsQualityGoal = false ↔
      exceedsTotalCap = false ∧ meetsQualityGoal = true := by
  cases exceedsTotalCap <;> cases meetsQualityGoal <;> decide

example : rectificationTrigger true true = true := by decide
example : rectificationTrigger false false = true := by decide
example : rectificationTrigger false true = false := by decide
```

</details>

> 第十九条　全装修成品住房应当使用符合环境保护标准的绿色建筑、装修材料和技术。全装修成品住房交付之前，其室内空气质量应当达到国家和省规定的相关标准和要求。

[第 19 条 · 全装修成品住房的环保要求 · 查看 Lean 形式化](金华市大气污染防治规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全装修成品住房的环保要求。住房须使用符合环境保护标准的绿色建筑、装修材料和技术，交付前的室内空气质量须达到国家及省规定的标准和要求。 -/
def housingEnvironmentalRequirements
    (greenMaterialsAndTechConform meetsNationalAirRules meetsProvincialAirRules : Bool) : Bool :=
  greenMaterialsAndTechConform && meetsNationalAirRules && meetsProvincialAirRules

theorem housingEnvironmentalRequirements_whenMaterialsConform
    (meetsNationalAirRules meetsProvincialAirRules : Bool) :
    housingEnvironmentalRequirements true meetsNationalAirRules meetsProvincialAirRules = true ↔
      meetsNationalAirRules = true ∧ meetsProvincialAirRules = true := by
  cases meetsNationalAirRules <;> cases meetsProvincialAirRules <;> decide

example : housingEnvironmentalRequirements true true true = true := by decide
example : housingEnvironmentalRequirements true true false = false := by decide
example : housingEnvironmentalRequirements false true true = false := by decide
```

</details>

### [金华市婺剧保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167)

索引公布日 2024-04-09，施行日 2024-05-01。

> 第三条　本条例所称婺剧，俗称“金华戏”，因金华古称婺州而得名，是指以金华话为主音，包含高腔、昆腔、乱弹、徽调、滩簧和时调等多种声腔，具有独特脸谱、服装、道具和表演风格的传统地方戏剧。

[第 3 条 · 婺剧的定义 · 查看 Lean 形式化](金华市婺剧保护传承发展条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婺剧的定义。以金华话为主音，并具有多种声腔和独特的脸谱、服装、道具及表演风格的传统地方戏剧。 -/
def isWuOpera (traditionalLocalOpera jinhuaPrimary multipleVocalStyles distinctiveFeatures : Bool) : Bool :=
  traditionalLocalOpera && jinhuaPrimary && multipleVocalStyles && distinctiveFeatures

theorem wuOperaRequiresJinhuaSpeech (primary : Bool) :
    isWuOpera true primary true true = primary := by
  cases primary <;> rfl

example : isWuOpera true true true true = true := by decide
example : isWuOpera true false true true = false := by decide
```

</details>

> 第七条　婺剧促进会、戏剧家协会等社会团体应当研究、交流、推广婺剧，建立健全行业规范，加强行业自律，为婺剧院团和演职人员提供创作、表演、培训、权益保护等服务。

[第 7 条 · 行业社会团体的服务 · 查看 Lean 形式化](金华市婺剧保护传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业社会团体的服务。编码创作、表演、培训和权益保护四项所列服务。 -/
def listedIndustryServices (creation performance training rightsProtection : Bool) : Bool :=
  creation && performance && training && rightsProtection

theorem supportIncludesRightsProtection {creation performance training rightsProtection : Bool}
    (h : listedIndustryServices creation performance training rightsProtection = true) :
    rightsProtection = true := by
  simp [listedIndustryServices] at h
  exact h.2

example : listedIndustryServices true true true true = true := by decide
example : listedIndustryServices true true true false = false := by decide
```

</details>

> 第二十一条　文化旅游主管部门、婺剧院团可以引进、征集、购买新编婺剧剧目，促进婺剧文化的推广和传播。
> 国有婺剧院团应当发挥示范作用，编制剧目创作规划，整理改编传统剧目、新编历史剧目、创作现代剧目，加强对民营婺剧院团的业务指导。
> 国有婺剧院团应当联合专业院校、科研机构、代表性传承人等单位和个人开展婺剧理论研究，推动婺剧创新实践。

[第 21 条 · 国有婺剧院团创作工作 · 查看 Lean 形式化](金华市婺剧保护传承发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有婺剧院团创作工作。编码编制规划、整理改编传统剧目、新编历史剧目和创作现代剧目的要求。 -/
def stateOwnedTroupeCreation (plan traditional historical modern : Bool) : Bool :=
  plan && traditional && historical && modern

theorem planAloneInsufficient (plan : Bool) :
    stateOwnedTroupeCreation plan false false false = false := by
  cases plan <;> rfl

example : stateOwnedTroupeCreation true true true true = true := by decide
example : stateOwnedTroupeCreation true true false true = false := by decide
```

</details>

### [金华市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d)

索引公布日 2022-11-27，施行日 2023-01-01。

> 第十一条　乡镇（街道）应当至少配置一处居家养老服务中心用房，单处建筑面积一般不少于五百平方米。
> 村（社区）至少配置一处居家养老服务照料中心用房，单处建筑面积一般不少于二百平方米。
> 新建住宅小区应当按照每百户（不足百户的按照百户计，下同）建筑面积不少于三十平方米，且单处不少于三百平方米的标准配套建设居家养老服务用房。
> 已建成住宅小区按照每百户建筑面积不少于二十平方米，且单处不少于二百平方米的标准配置居家养老服务用房。
> 五百米服务半径内，可以集中多个住宅小区的配建指标，统一配置居家养老服务设施用房。老年人比较集中的社区应当适当提高配置标准。

[第 11 条 · 新建住宅小区养老用房 · 查看 Lean 形式化](金华市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅小区养老用房。按向上取整的百户单位计算三十平方米指标，同时校验单处三百平方米底线 -/
def newResidentialAreaOk (households totalArea smallestSiteArea : Nat) : Prop :=
  30 * ((households + 99) / 100) ≤ totalArea ∧ 300 ≤ smallestSiteArea

theorem newResidentialAreaFor901To1000 (households totalArea smallestSiteArea : Nat)
    (lower : 901 ≤ households) (upper : households ≤ 1000)
    (enoughArea : 300 ≤ totalArea) (enoughSiteArea : 300 ≤ smallestSiteArea) :
    newResidentialAreaOk households totalArea smallestSiteArea := by
  unfold newResidentialAreaOk
  constructor <;> omega

example : newResidentialAreaOk 901 300 300 := by unfold newResidentialAreaOk; decide
example : ¬ newResidentialAreaOk 1001 300 300 := by unfold newResidentialAreaOk; decide
example : ¬ newResidentialAreaOk 1000 300 299 := by unfold newResidentialAreaOk; decide
```

</details>

> 第十六条　市、县（市、区）人民政府应当为本市户籍、居住在本市符合条件的老年人提供下列服务：
> （一）为六十五周岁以上老年人每年免费提供一次健康体检，免费提供生活方式和健康状况评估、健康指导等服务；
> （二）为八十周岁以上老年人发放高龄津贴，对一百周岁以上老年人给予长寿保健补助；
> （三）为经济困难且生活不能自理老年人，根据失能程度给予护理补贴或者购买护理服务；
> （四）为最低生活保障、最低生活保障边缘的老年人家庭和失能或者部分失能的八十周岁以上老年人家庭给予适老化改造补助；
> （五）为特困、最低生活保障、最低生活保障边缘等家庭的老年人参加城乡居民基本医疗保险、大病保险、惠民型商业补充医疗保险、长期护理保险、购买意外伤害保险提供缴费补贴；
> （六）国家、省和市规定的其他服务。
> 市、县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目，提高服务标准，扩大服务保障对象范围。

[第 16 条 · 高龄津贴和长寿保健补助 · 查看 Lean 形式化](金华市居家养老服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高龄津贴和长寿保健补助。在本市户籍、本市居住和其他适用条件下，分别检验八十周岁和一百周岁的年龄门槛 -/
def seniorAllowance (localHukou localResidence otherwiseEligible : Prop) (age : Nat) : Prop :=
  localHukou ∧ localResidence ∧ otherwiseEligible ∧ 80 ≤ age

def longevitySubsidy (localHukou localResidence otherwiseEligible : Prop) (age : Nat) : Prop :=
  localHukou ∧ localResidence ∧ otherwiseEligible ∧ 100 ≤ age

theorem longevityImpliesSeniorAllowance {localHukou localResidence otherwiseEligible : Prop}
    {age : Nat} (eligible : longevitySubsidy localHukou localResidence otherwiseEligible age) :
    seniorAllowance localHukou localResidence otherwiseEligible age := by
  obtain ⟨hukou, residence, other, ageThreshold⟩ := eligible
  exact ⟨hukou, residence, other, Nat.le_trans (by decide) ageThreshold⟩

example : longevitySubsidy True True True 100 := by unfold longevitySubsidy; decide
example : ¬ longevitySubsidy True True True 99 := by unfold longevitySubsidy; decide
example : ¬ seniorAllowance True False True 80 := by unfold seniorAllowance; decide
```

</details>

### [金华市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc)

索引公布日 2020-08-12，施行日 2020-08-12。

> 第十条　公民应当遵守下列公共卫生文明行为规范：
> （一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （二）配合疾病预防控制机构、医疗机构有关传染病的调查、检验、采集样本、隔离治疗等预防、控制措施，如实提供有关情况；
> （三）不在公共交通工具、室内公共场所和其他禁止吸烟的公共场所内吸烟，在非禁止吸烟场所吸烟时合理避开他人；
> （四）不随地吐痰、便溺，不乱倒垃圾、污水、粪便；
> （五）文明如厕，即时冲刷，保持清洁；
> （六）不向水体、河道及沿岸等丢弃或者堆放废弃物；
> （七）不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物。

[第 10 条 · 第（三）至（七）项 · 查看 Lean 形式化](金华市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）至（七）项。公民应遵守禁烟及公共环境卫生文明规范，禁止向水体、河道及其沿岸丢弃或堆放废弃物。 -/
def smokingBreach10 (citizen smoking transit indoorPublic otherSmokeFree avoidedOthers : Bool) : Bool :=
  citizen && smoking && (transit || indoorPublic || otherSmokeFree || !avoidedOthers)

def sanitationBreach10
    (citizen spitting publicExcretion wrongfulDumping uncleanToilet riverWaste litter : Bool) : Bool :=
  citizen && (spitting || publicExcretion || wrongfulDumping || uncleanToilet || riverWaste || litter)

theorem publicTransitSmokingBreach10 : smokingBreach10 true true true false false true = true := rfl
example : smokingBreach10 true true false false false false = true := rfl
example : smokingBreach10 true true false false false true = false := rfl
example : sanitationBreach10 true false false false false true false = true := rfl
example : sanitationBreach10 true false false false false false false = false := rfl
```

</details>

> 第十六条　文明就餐，在餐饮服务机构就餐时，两人以上倡导使用公筷公勺或者分餐。餐饮服务机构应当配备公筷公勺或者提供分餐服务。

[第 16 条 · 第二句，餐饮服务机构义务 · 查看 Lean 形式化](金华市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句，餐饮服务机构义务。餐饮服务机构须配备公筷公勺或者提供分餐服务 -/
def meetsDiningServiceDuty (publicChopsticks publicSpoons separatePortions : Bool) : Bool :=
  (publicChopsticks && publicSpoons) || separatePortions

theorem separatePortionsSatisfyDiningDuty (publicChopsticks publicSpoons : Bool) :
    meetsDiningServiceDuty publicChopsticks publicSpoons true = true := by
  simp [meetsDiningServiceDuty]

example : meetsDiningServiceDuty true true false = true := by decide
example : meetsDiningServiceDuty true false false = false := by decide
example : meetsDiningServiceDuty false true false = false := by decide
```

</details>

> 第三十八条　本条例规定市、县（市、区）人民政府及有关部门、单位建立健全相关制度、机制或者制定具体实施办法的，应当自本条例施行之日起六个月内制定。

[第 38 条 · 条例规定的制度、机制或实施办法的制定期限 · 查看 Lean 形式化](金华市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例规定的制度、机制或实施办法的制定期限。对条例规定的制定事项，以施行日起六个月的届满日为截止日 -/
def meetsFormulationDeadline (requiredByRegulation : Bool)
    (formulationDay sixMonthDeadlineDay : Nat) : Bool :=
  !requiredByRegulation || decide (formulationDay ≤ sixMonthDeadlineDay)

theorem coveredMeasureAfterDeadlineFails (formulationDay sixMonthDeadlineDay : Nat)
    (late : sixMonthDeadlineDay < formulationDay) :
    meetsFormulationDeadline true formulationDay sixMonthDeadlineDay = false := by
  simp [meetsFormulationDeadline, Nat.not_le_of_lt late]

example : meetsFormulationDeadline true 150 151 = true := by decide
example : meetsFormulationDeadline true 151 151 = true := by decide
example : meetsFormulationDeadline true 152 151 = false := by decide
```

</details>

### [金华市无偿施救规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4)

索引公布日 2020-08-12，施行日 2020-09-12。

> 第四条　无偿施救人因实施紧急救助行为造成受助人损害的，依法不承担民事责任。

[第 4 条 · 紧急无偿施救的民事责任 · 查看 Lean 形式化](金华市无偿施救规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急无偿施救的民事责任。无偿施救人因紧急救助行为造成受助人损害时依法免负民事责任。 -/
def civilImmunityUnderArticle4 (gratuitous emergency causedRecipientHarm : Bool) : Bool :=
  gratuitous && emergency && causedRecipientHarm

theorem immunityInEmergencyRequiresGratuitousAid (gratuitous : Bool) :
    civilImmunityUnderArticle4 gratuitous true true = gratuitous := by
  cases gratuitous <;> rfl

example : civilImmunityUnderArticle4 true true true = true := by decide
example : civilImmunityUnderArticle4 true false true = false := by decide
```

</details>

> 第五条　知道无偿施救情况的单位和个人，依法有义务出庭作证。对无偿施救行为提供合法有效证据予以证明的，有关部门可以对证人予以奖励。

[第 5 条 · 无偿施救证人的奖励资格 · 查看 Lean 形式化](金华市无偿施救规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿施救证人的奖励资格。对无偿施救行为提供合法有效证据予以证明的，有关部门可以奖励证人。 -/
def mayRewardRescueWitness (lawful valid provesGratuitousRescue : Bool) : Bool :=
  lawful && valid && provesGratuitousRescue

theorem rewardEligibilityOfRescueWitness :
    mayRewardRescueWitness true true true = true := rfl

example : mayRewardRescueWitness true false true = false := rfl
example : mayRewardRescueWitness true true false = false := rfl
```

</details>

> 第六条　对依法确认为见义勇为的无偿施救人的奖励和保障，适用见义勇为法律法规的相关规定。
> 市、县（市、区）人民政府应当设立无偿施救专项资金，用于除前款规定外的无偿施救人和证人的奖励，以及对因无偿施救行为造成无偿施救人人身损害不能获得赔偿、补偿部分的补助。具体办法由市、县（市、区）人民政府制定。

[第 6 条 · 无偿施救人人身损害的专项资金补助范围 · 查看 Lean 形式化](金华市无偿施救规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿施救人人身损害的专项资金补助范围。专项资金用于补助因无偿施救造成无偿施救人人身损害而不能获得赔偿、补偿的部分，按条文第二款的适用范围判断。 -/
def rescueInjuryWithinFundScope
    (withinSecondParagraph injuryCausedByGratuitousRescue hasUncoveredInjury : Bool) : Bool :=
  withinSecondParagraph && injuryCausedByGratuitousRescue && hasUncoveredInjury

theorem fundSubsidyForUncoveredRescueInjury :
    rescueInjuryWithinFundScope true true true = true := rfl

example : rescueInjuryWithinFundScope true true false = false := rfl
example : rescueInjuryWithinFundScope false true true = false := rfl
```

</details>

### [金华市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十四条　市、县（市、区）人民政府应当根据功能区水质保护要求，依法划定畜禽养殖禁养区、限养区、宜养区，科学规划和布局畜禽养殖。规模化畜禽养殖场以及畜禽养殖户不得在禁养区从事畜禽养殖活动。
> 农业农村主管部门应当指导畜禽养殖场（户）采取循环经济模式等科学养殖技术，做好废弃物的综合消纳利用和无害化处理。
> 本条所称畜禽养殖户，是指畜禽存栏数量未达到省规定的规模标准，从事经营性养殖活动的单位和个人。

[第 14 条 · 畜禽养殖禁养区 · 查看 Lean 形式化](金华市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖禁养区。规模化畜禽养殖场，以及开展经营性养殖但存栏未达到省规定规模标准的养殖户，在禁养区不得从事畜禽养殖。 -/
def coveredByBreedingBan (inProhibitedZone scaledFarm commercial : Bool)
    (stock provincialThreshold : Nat) : Bool :=
  inProhibitedZone && (scaledFarm || (commercial && decide (stock < provincialThreshold)))

theorem scaledFarmCoveredInProhibitedZone (commercial : Bool) (stock threshold : Nat) :
    coveredByBreedingBan true true commercial stock threshold = true := by
  rfl

example : coveredByBreedingBan true false true 99 100 = true := by decide
example : coveredByBreedingBan false true true 100 100 = false := by decide
example : coveredByBreedingBan true false false 99 100 = false := by decide
```

</details>

> 第十六条　自然资源主管部门应当科学规划、合理布局本行政区域内制砂场（点），乡（镇）人民政府、街道办事处应当加强日常监管。从事制砂的企业事业单位和其他生产经营者应当建设洗砂废水处理设施，废水经处理后循环利用或者达标排放。

[第 16 条 · 制砂经营者洗砂废水 · 查看 Lean 形式化](金华市水环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制砂经营者洗砂废水。制砂经营者应建设洗砂废水处理设施，并在废水经处理后循环利用或者达标排放。 -/
def sandWashingRequirements (facility treated recycled compliantDischarge : Bool) : Bool :=
  facility && treated && (recycled || compliantDischarge)

theorem recyclingDoesNotReplaceTreatmentFacility (discharge : Bool) :
    sandWashingRequirements false true true discharge = false := by
  rfl

example : sandWashingRequirements true true false true = true := by decide
example : sandWashingRequirements true true true false = true := by decide
example : sandWashingRequirements true false true false = false := by decide
example : sandWashingRequirements true true false false = false := by decide
```

</details>

### [金华市海绵城市规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1)

索引公布日 2023-12-05，施行日 2024-03-01。

> 第七条　市、县（市）人民政府编制或者修改国土空间总体规划，应当编制海绵城市篇章，明确江河、湖库、湿地、坑塘等水生态保护要求，确定海绵城市建设目标和内涝防治标准、年径流总量控制率等重要控制指标。

[第 7 条 · 国土空间总体规划海绵城市篇章 · 查看 Lean 形式化](金华市海绵城市规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土空间总体规划海绵城市篇章。市或县（市）政府编制或修改总体规划时，应编制篇章并明确保护要求、目标及控制指标 -/
def spongeChapterSatisfied (cityOrCounty drafting revising chapter
    ecology goal floodStandard runoffRate otherIndicators : Bool) : Bool :=
  !(cityOrCounty && (drafting || revising)) ||
    (chapter && ecology && goal && floodStandard && runoffRate && otherIndicators)

theorem missingRunoffTarget (drafting revising chapter ecology goal floodStandard other : Bool)
    (h : (drafting || revising) = true) :
    spongeChapterSatisfied true drafting revising chapter ecology goal floodStandard false other = false := by
  cases drafting <;> cases revising <;> simp_all [spongeChapterSatisfied]

example : spongeChapterSatisfied true false true true true true true true true = true := by decide
example : spongeChapterSatisfied true false true true true true true false true = false := by decide
```

</details>

> 第十条　新建、改建、扩建建设项目，应当按照下列要求因地制宜建设海绵城市设施：
> （一）建筑与小区采用绿化屋顶、透水路面、雨水花园等，配套建设雨水收集利用设施，提高雨水积存和滞蓄能力；
> （二）道路、广场和停车场采用透水路面、生物滞留、雨水调蓄等，增强雨水消纳能力；
> （三）公园和绿地采用雨水花园、下凹式绿地、雨水湿地等，提升周边区域雨水滞蓄能力；
> （四）城市排水防涝设施与河流排涝工程有效衔接，科学布局排水系统、雨水调蓄空间，提高内涝防治水平；
> （五）小微企业园配建雨水收集、蓄存和利用等设施，减少非透水性硬质铺装面积，工矿企业因地制宜配置海绵城市设施；
> （六）法律、法规规定的其他建设要求。

[第 10 条 · 建筑与小区的海绵城市设施 · 查看 Lean 形式化](金华市海绵城市规划建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑与小区的海绵城市设施。新建、改建或扩建的建筑与小区须因地制宜采用适当措施并配套雨水收集利用设施 -/
def buildingSpongeSatisfied (building newBuild rebuild expand localMeasures rainwater : Bool) : Bool :=
  !(building && (newBuild || rebuild || expand)) || (localMeasures && rainwater)

theorem buildingRequiresRainwaterFacilities (newBuild rebuild expand rainwater : Bool)
    (h : (newBuild || rebuild || expand) = true) :
    buildingSpongeSatisfied true newBuild rebuild expand true rainwater = rainwater := by
  simp [buildingSpongeSatisfied, h]

example : buildingSpongeSatisfied true false true false true true = true := by decide
example : buildingSpongeSatisfied true false true false true false = false := by decide
```

</details>

### [金华市火腿产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a)

索引公布日 2026-10-13，施行日 2026-11-07。

> 第二条　本市行政区域内火腿产业的传承、发展及其相关监督管理等活动，适用本条例。
> 本条例所称火腿，是指在本市行政区域内生产，以猪后腿为原料，经腌制、风干、发酵等工艺加工而成，具有独特地方风味和品质特征的肉制品，包括地理标志产品金华火腿、依法使用“金华市金华火腿”地理标志证明商标和“金华”注册商标的火腿以及其他符合相关质量标准的火腿。
> 本条例所称火腿产业，是指以火腿及相关制品为核心，集养殖、屠宰、加工、销售、品牌建设和文化推广等生产经营与服务所形成的产业集群。

[第 2 条 · 首款地域及活动范围 · 查看 Lean 形式化](金华市火腿产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款地域及活动范围。本市行政区域内火腿产业的传承、发展和相关监督管理等活动适用本条例 -/
inductive HamIndustryActivity where
  | preservation
  | development
  | relatedSupervision
  | unrelated

def appliesToEnumeratedHamIndustryActivity
    (inCity : Bool) (activity : HamIndustryActivity) : Bool :=
  inCity && (match activity with
    | .preservation | .development | .relatedSupervision => true
    | .unrelated => false)

theorem outsideCityIsOutsideEnumeratedScope (activity : HamIndustryActivity) :
    appliesToEnumeratedHamIndustryActivity false activity = false := by
  rfl

example : appliesToEnumeratedHamIndustryActivity true .relatedSupervision = true := rfl
example : appliesToEnumeratedHamIndustryActivity false .development = false := rfl
example : appliesToEnumeratedHamIndustryActivity true .unrelated = false := rfl
```

</details>

> 第三十三条　本条例自2026年11月7日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261107 day

theorem boundary : ¬ started 20261106 ∧ started 20261107 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [金华市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第八条　房屋所有权人为业主。

[第 8 条 · 业主身份 · 查看 Lean 形式化](金华市物业管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主身份。房屋所有权人具有业主身份。 -/
structure PropertyRelation where
  holdsTitle : Bool
  occupiesAsTenant : Bool

def qualifiesAsOwner (person : PropertyRelation) : Bool := person.holdsTitle

theorem ownershipDeterminesOwnerStatusForTenants (holdsTitle : Bool) :
    qualifiesAsOwner ⟨holdsTitle, true⟩ = holdsTitle := rfl

example : qualifiesAsOwner ⟨true, false⟩ = true := by decide
example : qualifiesAsOwner ⟨false, true⟩ = false := by decide
```

</details>

> 第十一条　业主大会筹备组应当做好以下筹备工作，并自成立之日起三个月内组织召开首次业主大会会议：
> （一）确认业主身份、业主人数以及所拥有的专有部分面积；
> （二）确定首次业主大会会议召开的时间、地点、形式和内容；
> （三）草拟管理规约、业主大会议事规则；
> （四）依法确定首次业主大会计票规则、表决方式等；
> （五）制定业主委员会委员、候选人产生办法；
> （六）制定业主委员会选举办法；
> （七）完成召开首次业主大会会议的其他准备工作。

[第 11 条 · 首次业主大会会议 · 查看 Lean 形式化](金华市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次业主大会会议。按成立后经过的月数与七项筹备事项完成情况检验会议筹备 -/
structure FirstMeetingPreparation where
  ownersConfirmed : Bool
  meetingArrangementsSet : Bool
  governingDocumentsDrafted : Bool
  votingProcedureSet : Bool
  candidateSelectionSet : Bool
  electionProcedureSet : Bool
  remainingPreparationsComplete : Bool

def firstMeetingPrepared (elapsedMonths : Nat) (p : FirstMeetingPreparation) : Bool :=
  decide (elapsedMonths ≤ 3) && p.ownersConfirmed && p.meetingArrangementsSet &&
    p.governingDocumentsDrafted && p.votingProcedureSet && p.candidateSelectionSet &&
    p.electionProcedureSet && p.remainingPreparationsComplete

theorem firstMeetingMissingOwnerConfirmation (months : Nat) (p : FirstMeetingPreparation)
    (h : p.ownersConfirmed = false) : firstMeetingPrepared months p = false := by
  simp [firstMeetingPrepared, h]

example : firstMeetingPrepared 3 ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : firstMeetingPrepared 4 ⟨true, true, true, true, true, true, true⟩ = false := by decide
example : firstMeetingPrepared 2 ⟨false, true, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第五十二条　本条例规定的公示、公告，应当在物业服务区域内显著位置公开张贴，也可以通过微信等信息平台予以发布。

[第 52 条 · 公示和公告 · 查看 Lean 形式化](金华市物业管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公示和公告。区域内显著位置张贴属于必行方式，信息平台发布属于可选方式 -/
structure PropertyNotice where
  postedProminentlyInServiceArea : Bool
  publishedOnInformationPlatform : Bool

def noticePostingSatisfied (notice : PropertyNotice) : Bool :=
  notice.postedProminentlyInServiceArea

theorem onlinePublicationAloneInsufficient :
    noticePostingSatisfied ⟨false, true⟩ = false := by decide

example : noticePostingSatisfied ⟨true, false⟩ = true := by decide
example : noticePostingSatisfied ⟨false, false⟩ = false := by decide
```

</details>

### [金华市电梯安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79)

索引公布日 2017-10-25，施行日 2018-01-01。

> 第十一条　推行电梯安全管理智能化系统建设，逐步纳入智慧城市建设范围。
> 新安装的乘客电梯，应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置，公众聚集场所和住宅小区使用的乘客电梯还应当配备视频监控设施。
> 本条例实施前已投入使用的乘客电梯，没有安装运行管理智能化装置或者视频监控设施的，应当在改造或者重大修理时予以安装。

[第 11 条 · 第二款的新增乘客电梯配置义务 · 查看 Lean 形式化](金华市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的新增乘客电梯配置义务。新安装的乘客电梯须配置智能化装置，在公众聚集场所或住宅小区使用的还须配备视频监控设施 -/
def requiredNewLiftEquipment (newPassengerLift publicGatheringPlace residentialComplex : Bool) :
    Bool × Bool :=
  (newPassengerLift, newPassengerLift && (publicGatheringPlace || residentialComplex))

theorem newPassengerLiftInListedLocationNeedsBoth (publicGatheringPlace residentialComplex : Bool)
    (listed : (publicGatheringPlace || residentialComplex) = true) :
    requiredNewLiftEquipment true publicGatheringPlace residentialComplex = (true, true) := by
  change (true, publicGatheringPlace || residentialComplex) = (true, true)
  rw [listed]

example : requiredNewLiftEquipment true false true = (true, true) := by decide
example : requiredNewLiftEquipment true false false = (true, false) := by decide
example : requiredNewLiftEquipment false true false = (false, false) := by decide
```

</details>

> 第十二条　电梯管理责任人按照下列规定确定：
> （一）电梯安装后，建设单位尚未将其移交给电梯所有权人的，建设单位为电梯管理责任人；
> （二）委托物业服务企业或者其他管理人的，受委托的物业服务企业或者其他管理人为电梯管理责任人；
> （三）自行管理的，所有权人为电梯管理责任人；电梯属于共有的，共有人可以协商确定电梯管理责任人；
> （四）以出租、出借或者其他方式转移配有电梯的场所使用权的，电梯实际使用者为电梯管理责任人；当事人另有约定的除外。
> 按照前款规定仍然无法确定电梯管理责任人的，由所在地乡（镇）人民政府、街道办事处会同当地特种设备安全监督管理、住房和城乡建设、安全监督管理等部门，协调确定电梯管理责任人。
> 未确定管理责任人的电梯，不得投入使用；已经投入使用的，应当暂停使用。

[第 12 条 · 第三款的未确定管理责任人后果 · 查看 Lean 形式化](金华市电梯安全条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的未确定管理责任人后果。管理责任人未确定时，尚未投入使用的不得投入，已经投入使用的应当暂停 -/
inductive UnassignedLiftUseRestriction where
  | prohibitStart
  | suspendUse
  deriving DecidableEq

def unassignedLiftUseRestriction (managerDetermined alreadyInUse : Bool) :
    Option UnassignedLiftUseRestriction :=
  if managerDetermined then none
  else if alreadyInUse then some .suspendUse
  else some .prohibitStart

theorem unassignedLiftAlreadyInUseMustPause (managerDetermined : Bool)
    (unassigned : managerDetermined = false) :
    unassignedLiftUseRestriction managerDetermined true = some .suspendUse := by
  simp [unassignedLiftUseRestriction, unassigned]

example : unassignedLiftUseRestriction false true = some .suspendUse := by decide
example : unassignedLiftUseRestriction false false = some .prohibitStart := by decide
example : unassignedLiftUseRestriction true true = none := by decide
```

</details>

### [金华市禁止销售燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3)

索引公布日 2019-10-15，施行日 2020-01-01。

> 第四条　禁止燃放区域外，禁止在下列地点燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、文物保护点、历史文化街区、历史建筑、传统村落、传统建筑；
> （三）易燃易爆物品生产、储存单位，消防安全重点单位；
> （四）军事设施保护区；
> （五）山林等重点防火区；
> （六）医疗机构、幼儿园、学校、福利机构；
> （七）输变电设施安全保护区；
> （八）车站、码头、飞机场等场所以及铁路线路安全保护区；
> （九）商品交易市场；
> （十）法律、法规和县级以上地方人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 4 条 · 禁放区域外法定禁放地点的法律效果 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域外法定禁放地点的法律效果。在禁放区域以外，若地点列入本条法定类别，仍禁止燃放。 -/
def prohibitedByArticle4 (outsideZone listedPlace : Bool) : Bool :=
  outsideZone && listedPlace

theorem listedPlaceProhibitedOutsideZone (listedPlace : Bool) :
    prohibitedByArticle4 true listedPlace = listedPlace := rfl

example : prohibitedByArticle4 true true = true := by decide
example : prohibitedByArticle4 true false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当加强对禁止销售、燃放烟花爆竹工作的组织领导，统筹协调禁止销售、燃放烟花爆竹工作中的重大事项。
> 乡（镇）人民政府、街道办事处负责宣传引导和督促本辖区单位和个人遵守本规定，做好禁止销售、燃放烟花爆竹的有关工作。
> 村（居）民委员会、业主委员会、物业服务企业等组织配合做好禁止销售、燃放烟花爆竹管理的相关工作。

[第 5 条 · 政府与基层组织的职责分工 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府与基层组织的职责分工。市及县级政府负责组织领导和重大事项协调，乡镇政府及街道负责属地宣传引导和督促，列举的基层组织配合管理 -/
inductive GovernanceActor where
  | cityGovernment | countyLevelGovernment | townGovernment | subdistrictOffice
  | villageOrResidentsCommittee | ownersCommittee | propertyServiceEnterprise

structure GovernanceDuties where
  leadAndCoordinate : Bool
  localOutreachAndSupervision : Bool
  assistManagement : Bool
  deriving DecidableEq

def governanceDuties : GovernanceActor → GovernanceDuties
  | .cityGovernment | .countyLevelGovernment => ⟨true, false, false⟩
  | .townGovernment | .subdistrictOffice => ⟨false, true, false⟩
  | .villageOrResidentsCommittee | .ownersCommittee | .propertyServiceEnterprise =>
      ⟨false, false, true⟩

theorem governmentCoordinationAndLocalOutreach :
    (governanceDuties .cityGovernment).leadAndCoordinate = true ∧
    (governanceDuties .countyLevelGovernment).leadAndCoordinate = true ∧
    (governanceDuties .townGovernment).localOutreachAndSupervision = true ∧
    (governanceDuties .subdistrictOffice).localOutreachAndSupervision = true :=
  ⟨rfl, rfl, rfl, rfl⟩

example : (governanceDuties .ownersCommittee).assistManagement = true := rfl
example : (governanceDuties .ownersCommittee).leadAndCoordinate = false := rfl
```

</details>

> 第六条　公安机关负责烟花爆竹的公共安全管理，依法查处违法燃放烟花爆竹和非经营者违法存放烟花爆竹等行为。
> 应急管理部门负责烟花爆竹的安全生产监督管理，依法查处违法销售烟花爆竹的行为。
> 教育、财政、生态环境、交通运输、农业农村、文广旅游、市场监督管理、综合行政执法等有关部门按照各自的职责，共同做好禁止销售、燃放烟花爆竹管理相关工作。

[第 6 条 · 部门分工 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门分工。公安机关主管公共安全管理，负责两类违法行为的查处；应急管理部门主管安全生产监督管理和违法销售查处；其他部门按各自职责协同。 -/
inductive EnforcementMatter where
  | unlawfulDischarge
  | unlawfulStorageByNonOperator
  | unlawfulSale
  deriving DecidableEq

inductive LeadAuthority where
  | publicSecurity
  | emergencyManagement
  deriving DecidableEq

def leadAuthority : EnforcementMatter → LeadAuthority
  | .unlawfulDischarge | .unlawfulStorageByNonOperator => .publicSecurity
  | .unlawfulSale => .emergencyManagement

theorem saleHandledByEmergencyManagement (matter : EnforcementMatter) :
    leadAuthority matter = .emergencyManagement ↔ matter = .unlawfulSale := by
  cases matter <;> decide

example : leadAuthority .unlawfulStorageByNonOperator = .publicSecurity := by decide
example : leadAuthority .unlawfulDischarge ≠ .emergencyManagement := by decide
```

</details>

> 第七条　国家机关、企业事业单位、社会团体和其他组织，应当开展禁止销售、燃放烟花爆竹管理的宣传、教育活动，做好本单位禁止销售、燃放烟花爆竹工作。
> 电视、广播、报刊、网络等新闻媒体，应当开展禁止销售、燃放烟花爆竹的公益性宣传。

[第 7 条 · 单位宣传教育和媒体公益宣传 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位宣传教育和媒体公益宣传。单位组织须宣传教育并做好本单位工作，新闻媒体须开展公益宣传，兼具两类身份时并列记录两类义务 -/
structure PublicityDuties where
  education : Bool
  internalWork : Bool
  publicInterestPublicity : Bool
  deriving DecidableEq

def publicityDuties (isCoveredOrganization isNewsMedium : Bool) : PublicityDuties :=
  ⟨isCoveredOrganization, isCoveredOrganization, isNewsMedium⟩

theorem combinedPublicityDuties :
    publicityDuties true true = ⟨true, true, true⟩ := rfl

example : publicityDuties true false = ⟨true, true, false⟩ := rfl
example : publicityDuties false true = ⟨false, false, true⟩ := rfl
```

</details>

> 第九条　禁止燃放区域、地点范围内，非烟花爆竹经营者不得存放烟花爆竹。

[第 9 条 · 禁放范围内非经营者的法律义务 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放范围内非经营者的法律义务。禁放区域或地点内，非烟花爆竹经营者受存放禁令约束。 -/
def storageProhibitedUnderArticle9 (zone place fireworksOperator : Bool) : Bool :=
  (zone || place) && !fireworksOperator

theorem eitherRestrictedPlaceTriggersNonOperatorRule (zone place : Bool) :
    storageProhibitedUnderArticle9 zone place false = (zone || place) := by
  cases zone <;> cases place <;> rfl

example : storageProhibitedUnderArticle9 false true false = true := by decide
example : storageProhibitedUnderArticle9 true false true = false := by decide
```

</details>

> 第十条　禁止燃放区域、地点范围内，承办庆典、殡仪等服务的经营者，应当书面告知服务对象禁止燃放烟花爆竹的规定。

[第 10 条 · 服务经营者的书面告知义务 · 查看 Lean 形式化](金华市禁止销售燃放烟花爆竹管理规定.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务经营者的书面告知义务。禁放区域或地点范围内，提供庆典、殡仪等服务的经营者须向服务对象书面告知禁放规定。 -/
def owesWrittenNotice (zone place coveredServiceProvider : Bool) : Bool :=
  (zone || place) && coveredServiceProvider

theorem coveredProviderMustNotifyInEitherRestrictedArea (zone place : Bool) :
    owesWrittenNotice zone place true = (zone || place) := by
  cases zone <;> cases place <;> rfl

example : owesWrittenNotice false true true = true := by decide
example : owesWrittenNotice true false false = false := by decide
```

</details>

### [金华市租赁厂房消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb)

索引公布日 2024-10-14，施行日 2025-01-19。

> 第四条　租赁厂房出租人（以下简称出租人）应当履行下列消防安全职责：
> （一）事先告知承租人租赁厂房火灾危险性类别等消防审批情况；
> （二）在租赁厂房醒目位置设立租赁信息牌，公示出租人、厂房火灾危险性类别等信息，相关信息发生变化的，应当及时更新；
> （三）同一宗用地由两个以上单位使用的，应当确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理，每年至少组织一次联合消防演练；
> （四）法律、法规、规章规定的其他消防安全职责。

[第 4 条 · 第一、二项租赁信息告知与公示 · 查看 Lean 形式化](金华市租赁厂房消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项租赁信息告知与公示。出租人应事先告知承租人相关审批情况、醒目公示租赁信息，并在信息变化后及时更新 -/
def LeasingDisclosure (priorNotice prominentPosting changed timelyUpdate : Bool) : Prop :=
  priorNotice = true ∧ prominentPosting = true ∧ (changed = true → timelyUpdate = true)

theorem leasingDisclosure_iff (priorNotice prominentPosting changed timelyUpdate : Bool) :
    LeasingDisclosure priorNotice prominentPosting changed timelyUpdate ↔
      priorNotice = true ∧ prominentPosting = true ∧
        (changed = false ∨ timelyUpdate = true) := by
  cases changed <;> simp [LeasingDisclosure]

example : LeasingDisclosure true true false false := by simp [LeasingDisclosure]
example : ¬ LeasingDisclosure true true true false := by simp [LeasingDisclosure]
```

</details>

> 第六条　承租人将租赁厂房转租的，对转租部分同时承担出租人的消防安全职责。出租人、承租人对转租责任另有约定的，从其约定。

[第 6 条 · 转租责任的默认配置 · 查看 Lean 形式化](金华市租赁厂房消防安全管理规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转租责任的默认配置。对转租部分，承租人默认同时承担出租人职责，有另行约定时按约定配置 -/
def DefaultSubleaseDuty (sublet appliesToPortion agreedOtherwise : Bool) : Bool :=
  sublet && appliesToPortion && !agreedOtherwise

theorem defaultSubleaseDuty_iff (sublet appliesToPortion agreedOtherwise : Bool) :
    DefaultSubleaseDuty sublet appliesToPortion agreedOtherwise = true ↔
      sublet = true ∧ appliesToPortion = true ∧ agreedOtherwise = false := by
  simp [DefaultSubleaseDuty, Bool.and_eq_true, and_assoc]

example : DefaultSubleaseDuty true true false = true := rfl
example : DefaultSubleaseDuty true true true = false := rfl
example : DefaultSubleaseDuty true false false = false := rfl
```

</details>

> 第八条　按照国家标准、行业标准不需要配备火灾自动报警系统的租赁厂房，出租人应当设置具有联动响应功能的逃生警报装置。

[第 8 条 · 出租人义务及例外 · 查看 Lean 形式化](金华市租赁厂房消防安全管理规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租人义务及例外。租赁厂房按国家及行业标准无需配备自动报警系统时，出租人负有设置联动响应逃生警报装置的义务。 -/
def mustProvideEscapeAlarm8 (lessor leasedFactory automaticAlarmRequired : Bool) : Bool :=
  lessor && leasedFactory && !automaticAlarmRequired
theorem leasedPlantAlarm8 : mustProvideEscapeAlarm8 true true false = true := rfl
example : mustProvideEscapeAlarm8 true true false = true := rfl
example : mustProvideEscapeAlarm8 true true true = false := rfl
example : mustProvideEscapeAlarm8 false true false = false := rfl
```

</details>

### [金华市红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf)

索引公布日 2023-06-25，施行日 2023-07-01。

> 第三条　本条例所称红色资源，是指中国共产党领导全国各族人民，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代实践中所形成的具有历史文化价值和教育纪念意义的下列资源：
> （一）重要的旧址、遗址、纪念设施和场所等不可移动资源；
> （二）重要的档案、著作、手稿、报刊、声像资料以及其他实物等可移动资源；
> （三）具有代表性的其他资源。

[第 3 条 · 红色资源的法定定义 · 查看 Lean 形式化](金华市红色资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源的法定定义。实践来源、历史文化价值、教育纪念意义和所列资源类别须一并满足 -/
inductive ResourceCategory where
  | importantImmovable | importantMovable | representativeOther | outsideList

def listedResource : ResourceCategory → Bool
  | .outsideList => false
  | _ => true

def redResource (fromCoveredPractice historicalValue memorialMeaning : Bool)
    (category : ResourceCategory) : Bool :=
  fromCoveredPractice && historicalValue && memorialMeaning && listedResource category

theorem noRedResourceWithoutMemorialMeaning
    (fromCoveredPractice historicalValue : Bool) (category : ResourceCategory) :
    redResource fromCoveredPractice historicalValue false category = false := by
  simp [redResource]

example : redResource true true true .representativeOther = true := by decide
example : redResource true true false .importantMovable = false := by decide
example : redResource true true true .outsideList = false := by decide
```

</details>

> 第十一条　红色资源实行保护责任人制度。
> 红色资源的所有权人为保护责任人，所有权人、使用权人、实际管理人另有约定的，从其约定。红色资源权属不明的，由县（市、区）人民政府指定其所在地乡（镇）人民政府、街道办事处或者确定相关自然人、法人和非法人组织为保护责任人。市、县（市、区）人民政府可以依法通过购买、租赁或者接受捐赠等方式对红色资源进行保护利用。
> 保护责任人应当对红色资源提供妥善的保存环境，进行日常保养和维护，采取防火、防盗、防自然损坏等措施，及时消除安全隐患。

[第 11 条 · 保护责任人确定 · 查看 Lean 形式化](金华市红色资源保护利用条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护责任人确定。权属明确时原则上由所有权人负责，有另行约定的依约定。权属不明时由县级人民政府指定或确定 -/
inductive ResponsibilityBasis where
  | owner | agreement | countyDesignation
  deriving DecidableEq

def responsibilityBasis (ownershipKnown separateAgreement : Bool) : ResponsibilityBasis :=
  if ownershipKnown then
    if separateAgreement then .agreement else .owner
  else .countyDesignation

theorem agreementControlsWhenOwnershipKnown (ownershipKnown separateAgreement : Bool)
    (known : ownershipKnown = true) (agreed : separateAgreement = true) :
    responsibilityBasis ownershipKnown separateAgreement = .agreement := by
  simp [responsibilityBasis, known, agreed]

example : responsibilityBasis true true = .agreement := by decide
example : responsibilityBasis true false = .owner := by decide
example : responsibilityBasis false false = .countyDesignation := by decide
```

</details>

### [金华市轨道交通运营管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0)

索引公布日 2021-08-24，施行日 2021-10-01。

> 第十三条　轨道交通运营单位应当履行下列义务，为乘客提供良好的乘车环境：
> （一）建立公共卫生管理制度，落实卫生管理、疫情防控和污染防治等措施，保持车站和车厢整洁、卫生；
> （二）合理设置自动售票设施和人工售票窗口，规范提供售（检）票服务；
> （三）保持售票、检票、电梯、车辆、通风、照明等设施完好；
> （四）保持出入口、通道畅通，无障碍设施完好；
> （五）在车站配备自动体外除颤器、医疗急救箱等必要的救护设备，在列车上配备急救箱、急救包等必要的救护设备；
> （六）合理配置车站卫生间和母婴设施；
> （七）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座；
> （八）维护车站秩序，安排工作人员巡查，及时制止违法、违规行为；
> （九）使用轨道交通安全监控设备时有效保护乘客隐私；
> （十）法律、法规规定的其他义务。

[第 13 条 · 第二项与第四项所列的场站服务要求 · 查看 Lean 形式化](金华市轨道交通运营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项与第四项所列的场站服务要求。核对合理设置自动售票设施、人工售票窗口、规范提供售检票服务、出入口与通道畅通、无障碍设施完好 -/
def stationTicketingAndAccess
    (machines windows ticketService entrances passages accessibleFacilities : Bool) : Bool :=
  machines && windows && ticketService && entrances && passages && accessibleFacilities

theorem ticketingAndAccessRequireWindowAndAccessibility
    (machines windows ticketService entrances passages accessibleFacilities : Bool)
    (h : stationTicketingAndAccess machines windows ticketService entrances passages
      accessibleFacilities = true) :
    windows = true ∧ accessibleFacilities = true := by
  simp [stationTicketingAndAccess] at h
  exact ⟨h.1.1.1.1.2, h.2⟩

example : stationTicketingAndAccess true true true true true true = true := by decide
example : stationTicketingAndAccess true false true true true true = false := by decide
example : stationTicketingAndAccess true true true true false true = false := by decide
```

</details>

> 第十九条　在车站、列车车厢和其他轨道交通设施内，禁止下列影响或者可能影响轨道交通公共秩序、公共场所容貌和公共环境卫生的行为：
> （一）擅自在车站内摆摊设点；
> （二）擅自在车站或者列车内兜售或者派发物品、报纸、广告、宣传品等；
> （三）在车站或者列车车厢内随地吐痰、便溺、吐口香糖，乱扔果皮（核）、纸屑、包装物等废弃物；
> （四）在车站、列车或者其他轨道交通设施上任意涂写、刻画、张贴、悬挂物品等；
> （五）在车站或者列车内躺卧、乞讨、卖艺等；
> （六）在车站或者列车内使用滑板、溜冰鞋、平衡车等；
> （七）其他影响或者可能影响轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。

[第 19 条 · 第一项与第二项 · 查看 Lean 形式化](金华市轨道交通运营管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项与第二项。车站内擅自摆摊设点，以及车站或者列车内擅自兜售或者派发所列物品，属于所选两项禁止行为 -/
inductive FacilityLocation where
  | station | train | other
  deriving DecidableEq

def prohibitedTrading (location : FacilityLocation)
    (authorized stall saleOrDistribution : Bool) : Prop :=
  authorized = false ∧
    ((location = .station ∧ stall = true) ∨
      ((location = .station ∨ location = .train) ∧ saleOrDistribution = true))

theorem trainProhibitionRequiresUnauthorizedDistributionOrSale
    (authorized stall saleOrDistribution : Bool)
    (h : prohibitedTrading .train authorized stall saleOrDistribution) :
    authorized = false ∧ saleOrDistribution = true := by
  simpa [prohibitedTrading] using h

example : prohibitedTrading .station false true false := by unfold prohibitedTrading; decide
example : ¬ prohibitedTrading .train false true false := by unfold prohibitedTrading; decide
example : ¬ prohibitedTrading .station true false true := by unfold prohibitedTrading; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [金华两头乌猪产业发展促进条例](原文/金华两头乌猪产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列四项任务](条文补录1101.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 并列行为核对](条文补录2301.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 并列四项任务](条文补录1101.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 并列四项任务](条文补录1101.lean#L52) · [21](金华两头乌猪产业发展促进条例.lean#L11) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 23 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [24](金华两头乌猪产业发展促进条例.lean#L26) · [第 25 条 · 责任转致核对](条文补录3301.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L14) · [第 28 条 · 何时开始施行](条文补录001.lean#L27) |
| [金华双龙风景名胜区条例](原文/金华双龙风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 7 条 · 规划方案核对](条文补录1401.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 及时办理](条文补录1201.lean#L13) · [第 13 条 · 禁止行为](条文补录001.lean#L40) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 17 条 · 义务](行为规范001.lean#L47) · [18](金华双龙风景名胜区条例.lean#L11) · [19](金华双龙风景名胜区条例.lean#L26) · [第 20 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L51) · [第 22 条 · 责任转致核对](条文补录3301.lean#L26) · [第 23 条 · 罚款区间](数值规则.lean#L24) · [第 24 条 · 罚款区间](条文补录001.lean#L64) · [第 25 条 · 罚款区间](条文补录001.lean#L77) · [第 26 条 · 罚款区间](条文补录001.lean#L90) · [第 27 条 · 罚款区间](条文补录001.lean#L103) · [第 28 条 · 罚款区间](条文补录001.lean#L116) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L129) |
| [金华市“后陈经验”传承发展条例](原文/金华市“后陈经验”传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L62) · [第 12 条 · 义务](行为规范001.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L70) · [第 14 条 · 义务](行为规范001.lean#L74) · [15](金华市“后陈经验”传承发展条例.lean#L11) · [第 16 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [17](金华市“后陈经验”传承发展条例.lean#L28) · [第 18 条 · 何时开始施行](条文补录001.lean#L142) |
| [金华市企业科技创新促进条例](原文/金华市企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 3 条 · 层级履行核对](条文补录4701.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 支持事项](条文补录1501.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L97) · [14](金华市企业科技创新促进条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 会同分工核对](条文补录4401.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 并列两项任务](条文补录1101.lean#L78) · [20](金华市企业科技创新促进条例.lean#L27) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 24 条 · 并列三项任务](条文补录1101.lean#L91) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L38) · [26](金华市企业科技创新促进条例.lean#L58) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 28 条 · 何时开始施行](条文补录001.lean#L155) |
| [金华市传统村落保护条例](原文/金华市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L90) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 并列四项任务](条文补录1101.lean#L104) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [6](金华市传统村落保护条例.lean#L11) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L107) · [第 10 条 · 制定编制主体](条文补录2201.lean#L12) · [第 11 条 · 事后授权分支核对](条文补录3701.lean#L12) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L37) · [第 16 条 · 及时办理](条文补录1201.lean#L26) · [第 17 条 · 会同办理](条文补录1201.lean#L39) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 22 条 · 禁止行为](条文补录001.lean#L168) · [第 23 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 24 条 · 会同办理](条文补录1201.lean#L52) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 26 条 · 鼓励事项](条文补录1501.lean#L26) · [第 27 条 · 制定编制主体](条文补录2201.lean#L25) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 罚款区间](条文补录001.lean#L185) · [第 36 条 · 罚款区间](条文补录001.lean#L198) · [第 37 条 · 任一情形](条文补录001.lean#L213) · [38](金华市传统村落保护条例.lean#L31) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [金华市养犬管理规定](原文/金华市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [第 9 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [10](金华市养犬管理规定.lean#L16) · [第 11 条 · 义务](行为规范001.lean#L81) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L231) · [第 16 条 · 分项义务](条文补录301.lean#L129) · [第 17 条 · 主体许可行为](条文补录901.lean#L25) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 直接负责事项](条文补录801.lean#L56) · [第 20 条 · 工作日数余量](条文补录001.lean#L247) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 责任转致核对](条文补录3301.lean#L54) · [第 23 条 · 罚款区间](条文补录001.lean#L262) · [第 24 条 · 同版引款前件](条文补录10201.lean#L12) · [第 25 条 · 罚款区间](条文补录001.lean#L275) · [第 26 条 · 罚款区间](条文补录001.lean#L288) · [第 27 条 · 罚款区间](条文补录001.lean#L302) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [金华市农村生活垃圾分类管理条例](原文/金华市农村生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L88) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L29) · [12](金华市农村生活垃圾分类管理条例.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L150) · [第 14 条 · 可选办理方式](条文补录3101.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 标准规范核对](条文补录1401.lean#L39) · [第 17 条 · 分项义务](条文补录301.lean#L169) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L92) · [20](金华市农村生活垃圾分类管理条例.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 22 条 · 义务](行为规范001.lean#L96) · [第 23 条 · 罚款区间](数值规则.lean#L54) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 25 条 · 何时开始施行](条文补录14201.lean#L42) |
| [金华市制定地方性法规条例](原文/金华市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 5 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L103) · [第 7 条 · 条件义务](条文补录401.lean#L80) · [第 8 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L26) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 24 条 · 过半数](条文补录101.lean#L26) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [29](金华市制定地方性法规条例.lean#L11) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [31](金华市制定地方性法规条例.lean#L32) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 33 条 · 派员职责核对](条文补录2801.lean#L39) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 38 条 · 数量下限](条文补录101.lean#L39) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 过半数](条文补录101.lean#L51) · [第 43 条 · 可选决策程序](条文补录3101.lean#L82) · [第 44 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 45 条 · 可选办理方式](条文补录3101.lean#L96) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 47 条 · 条件许可行为](条文补录901.lean#L64) · [第 48 条 · 报告报送要求](条文补录2401.lean#L24) · [第 49 条 · 登记备案要求](条文补录2401.lean#L37) · [第 50 条 · 及时办理](条文补录1201.lean#L65) · [第 51 条 · 期限余量](数值规则.lean#L67) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 54 条 · 决定审批主体](条文补录2201.lean#L51) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 过半数](条文补录101.lean#L67) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 条件义务](条文补录401.lean#L145) · [第 59 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 60 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 64 条 · 登记备案要求](条文补录2401.lean#L50) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 可选行为记录](条文补录9901.lean#L12) · [第 67 条 · 主体许可行为](条文补录901.lean#L77) · [第 68 条 · 列举情形之一](条文补录301.lean#L190) · [第 69 条 · 何时开始施行](条文补录14201.lean#L56) |
| [金华市城市市容和环境卫生管理规定](原文/金华市城市市容和环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [4](金华市城市市容和环境卫生管理规定.lean#L11) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [第 8 条 · 并列义务](条文补录401.lean#L171) · [第 9 条 · 制定编制主体](条文补录2201.lean#L64) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 14 条 · 罚款区间](条文补录001.lean#L315) · [第 15 条 · 罚款区间](数值规则.lean#L80) · [16](金华市城市市容和环境卫生管理规定.lean#L25) · [第 17 条 · 罚款区间](条文补录001.lean#L329) · [第 18 条 · 罚款上限](条文补录101.lean#L80) · [第 19 条 · 并列两项任务](条文补录1101.lean#L130) · [第 20 条 · 罚款区间](条文补录001.lean#L343) · [第 21 条 · 罚款上限](条文补录101.lean#L96) · [第 22 条 · 责任转致核对](条文补录3301.lean#L68) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 24 条 · 何时开始施行](条文补录14201.lean#L73) |
| [金华市城市绿化条例](原文/金华市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 主体许可行为](条文补录901.lean#L90) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L110) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [13](金华市城市绿化条例.lean#L11) · [14](金华市城市绿化条例.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L197) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 组织职责核对](条文补录2801.lean#L65) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 并列义务](条文补录401.lean#L210) · [第 20 条 · 期限余量](数值规则.lean#L94) · [第 21 条 · 条件许可行为](条文补录901.lean#L103) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 26 条 · 社会公开](条文补录1201.lean#L78) · [第 27 条 · 及时办理](条文补录1201.lean#L91) · [第 28 条 · 禁止](行为规范001.lean#L118) · [第 29 条 · 工作日数余量](条文补录001.lean#L357) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 31 条 · 禁止行为](条文补录001.lean#L374) · [第 32 条 · 义务](行为规范001.lean#L122) · [第 33 条 · 义务](行为规范001.lean#L126) · [第 34 条 · 责任转致核对](条文补录3301.lean#L96) · [第 35 条 · 罚款区间](条文补录001.lean#L396) · [第 36 条 · 罚款区间](条文补录001.lean#L409) · [第 37 条 · 倍数罚款](条文补录101.lean#L115) · [第 38 条 · 倍数罚款](条文补录101.lean#L130) · [第 39 条 · 罚款区间](条文补录001.lean#L423) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 41 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 42 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 43 条 · 何时开始施行](条文补录14201.lean#L87) |
| [金华市大气污染防治规定](原文/金华市大气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 办理程度核对](条文补录2501.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L133) · [第 7 条 · 义务](行为规范001.lean#L137) · [8](金华市大气污染防治规定.lean#L11) · [第 9 条 · 主体权利行使](条文补录901.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L141) · [第 11 条 · 罚款区间](条文补录001.lean#L439) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 罚款区间](条文补录001.lean#L456) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [19](金华市大气污染防治规定.lean#L28) · [第 20 条 · 罚款区间](数值规则.lean#L108) · [第 21 条 · 层级权限核对](条文补录4701.lean#L73) · [第 22 条 · 罚款区间](条文补录001.lean#L471) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 24 条 · 配合职责核对](条文补录2801.lean#L91) · [第 25 条 · 责任转致核对](条文补录3301.lean#L110) · [第 26 条 · 任一情形](条文补录001.lean#L486) · [第 27 条 · 何时开始施行](条文补录14201.lean#L101) |
| [金华市婺剧保护传承发展条例](原文/金华市婺剧保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L210) · [3](金华市婺剧保护传承发展条例.lean#L55) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [7](金华市婺剧保护传承发展条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 按项核对列明范围](条文补录9301.lean#L80) · [第 11 条 · 登记备案要求](条文补录2401.lean#L63) · [第 12 条 · 义务](行为规范001.lean#L148) · [第 13 条 · 支持事项](条文补录1501.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L152) · [第 15 条 · 并列两项任务](条文补录1101.lean#L143) · [第 16 条 · 义务](行为规范001.lean#L156) · [第 17 条 · 并列两项任务](条文补录1101.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L160) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [21](金华市婺剧保护传承发展条例.lean#L28) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 23 条 · 支持事项](条文补录1501.lean#L68) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 28 条 · 并列两项任务](条文补录1101.lean#L182) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 责任转致核对](条文补录3301.lean#L124) · [第 31 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 32 条 · 何时开始施行](条文补录001.lean#L505) |
| [金华市居家养老服务条例](原文/金华市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 分项义务](条文补录301.lean#L250) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 10 条 · 义务](行为规范001.lean#L167) · [11](金华市居家养老服务条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 14 条 · 标准规范核对](条文补录1401.lean#L52) · [第 15 条 · 两项禁止](条文补录601.lean#L40) · [16](金华市居家养老服务条例.lean#L34) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 层级履行核对](条文补录4701.lean#L88) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 义务](行为规范001.lean#L171) · [第 24 条 · 支持事项](条文补录1501.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L175) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 31 条 · 前件和对应事项之期间办理](条文补录19501.lean#L62) · [第 32 条 · 义务](行为规范001.lean#L179) · [第 33 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L183) · [第 35 条 · 义务](行为规范001.lean#L187) · [第 36 条 · 义务](行为规范001.lean#L191) · [第 37 条 · 责任转致核对](条文补录3301.lean#L138) · [第 38 条 · 罚款区间](条文补录001.lean#L518) · [第 39 条 · 罚款区间](数值规则.lean#L123) · [第 40 条 · 任一情形](条文补录001.lean#L531) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 42 条 · 何时开始施行](条文补录001.lean#L548) |
| [金华市文明行为促进条例](原文/金华市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L270) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 村居委员会职责](条文补录701.lean#L118) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L198) · [第 9 条 · 分项义务](条文补录301.lean#L286) · [10](金华市文明行为促进条例.lean#L55) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [16](金华市文明行为促进条例.lean#L11) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 29 条 · 办理程度核对](条文补录2501.lean#L65) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 31 条 · 法律法规转致](条文补录1001.lean#L13) · [第 32 条 · 罚款上限](条文补录101.lean#L145) · [第 33 条 · 罚款区间](条文补录001.lean#L561) · [第 34 条 · 罚款区间](数值规则.lean#L136) · [第 35 条 · 罚款区间](条文补录001.lean#L575) · [第 36 条 · 制定编制主体](条文补录2201.lean#L77) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [38](金华市文明行为促进条例.lean#L27) · [第 39 条 · 何时开始施行](条文补录14201.lean#L115) |
| [金华市无偿施救规定](原文/金华市无偿施救规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 条件许可行为](条文补录901.lean#L129) · [4](金华市无偿施救规定.lean#L51) · [5](金华市无偿施救规定.lean#L11) · [6](金华市无偿施救规定.lean#L25) · [第 7 条 · 并列两项任务](条文补录1101.lean#L208) · [第 8 条 · 周期办理](条文补录1201.lean#L104) · [第 9 条 · 办理管理主体](条文补录2201.lean#L90) · [第 10 条 · 何时开始施行](条文补录14201.lean#L129) |
| [金华市水环境保护条例](原文/金华市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L309) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 分句条件义务](条文补录601.lean#L79) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L205) · [第 8 条 · 条件义务](条文补录401.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L209) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 12 条 · 义务](行为规范001.lean#L213) · [第 13 条 · 义务](行为规范001.lean#L217) · [14](金华市水环境保护条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L221) · [16](金华市水环境保护条例.lean#L30) · [第 17 条 · 加强工作](条文补录1701.lean#L64) · [第 18 条 · 义务](行为规范001.lean#L225) · [第 19 条 · 鼓励事项](条文补录1501.lean#L152) · [第 20 条 · 义务](行为规范001.lean#L229) · [第 21 条 · 条件义务](条文补录401.lean#L249) · [第 22 条 · 禁止](行为规范001.lean#L233) · [第 23 条 · 义务](行为规范001.lean#L237) · [第 24 条 · 普遍禁止](条文补录701.lean#L131) · [第 25 条 · 义务](行为规范001.lean#L241) · [第 26 条 · 加强工作](条文补录1701.lean#L77) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 编制文件](条文补录1601.lean#L207) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 31 条 · 加强工作](条文补录1701.lean#L90) · [第 32 条 · 并列两项任务](条文补录1101.lean#L221) · [第 33 条 · 责任转致核对](条文补录3301.lean#L152) · [第 34 条 · 罚款区间](数值规则.lean#L149) · [第 35 条 · 罚款区间](条文补录001.lean#L588) · [第 36 条 · 任一情形](条文补录001.lean#L601) · [第 37 条 · 何时开始施行](条文补录14201.lean#L143) |
| [金华市海绵城市规划建设管理条例](原文/金华市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L325) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 并列三项任务](条文补录1101.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L233) · [7](金华市海绵城市规划建设管理条例.lean#L11) · [第 8 条 · 规划方案核对](条文补录1401.lean#L65) · [第 9 条 · 制定文件](条文补录1601.lean#L246) · [10](金华市海绵城市规划建设管理条例.lean#L29) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L248) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 主体许可行为](条文补录901.lean#L142) · [第 15 条 · 层级履行核对](条文补录4701.lean#L103) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 义务](行为规范001.lean#L252) · [第 19 条 · 并列三项任务](条文补录1101.lean#L247) · [第 20 条 · 并列两项任务](条文补录1101.lean#L260) · [第 21 条 · 法律法规转致](条文补录1001.lean#L26) · [第 22 条 · 罚款区间](数值规则.lean#L162) · [第 23 条 · 罚款区间](条文补录001.lean#L619) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 26 条 · 何时开始施行](条文补录001.lean#L633) |
| [金华市火腿产业发展促进条例](原文/金华市火腿产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [2](金华市火腿产业发展促进条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 并列三项任务](条文补录1101.lean#L273) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 义务与禁止](条文补录601.lean#L118) · [第 10 条 · 分句条件义务](条文补录601.lean#L131) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 禁止行为](条文补录001.lean#L646) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 17 条 · 并列两项任务](条文补录1101.lean#L286) · [第 18 条 · 层级履行核对](条文补录4701.lean#L118) · [第 19 条 · 并列四项任务](条文补录1101.lean#L299) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 21 条 · 并列两项任务](条文补录1101.lean#L312) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 24 条 · 明示途径核对](条文补录2701.lean#L12) · [第 25 条 · 分项禁止](条文补录301.lean#L342) · [第 26 条 · 加强工作](条文补录1701.lean#L116) · [第 27 条 · 义务](行为规范001.lean#L263) · [第 28 条 · 责任转致核对](条文补录3301.lean#L166) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L664) · [第 31 条 · 罚款区间](条文补录001.lean#L677) · [第 32 条 · 义务](行为规范001.lean#L267) · [33](施行日期.lean#L1) |
| [金华市物业管理条例](原文/金华市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L274) · [8](金华市物业管理条例.lean#L73) · [第 9 条 · 日数余量](条文补录001.lean#L691) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L40) · [11](金华市物业管理条例.lean#L11) · [第 12 条 · 公示公开要求](条文补录2401.lean#L76) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 14 条 · 期限余量](数值规则.lean#L175) · [第 15 条 · 数量下限](条文补录101.lean#L156) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 17 条 · 分项义务](条文补录301.lean#L379) · [第 18 条 · 分项禁止](条文补录301.lean#L403) · [第 19 条 · 日数余量](条文补录001.lean#L707) · [第 20 条 · 并列两项任务](条文补录1101.lean#L325) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 22 条 · 列举情形之一](条文补录301.lean#L427) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 24 条 · 日数余量](条文补录001.lean#L726) · [第 25 条 · 日数余量](条文补录001.lean#L740) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 29 条 · 禁止行为](条文补录001.lean#L755) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 32 条 · 主体许可行为](条文补录901.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L278) · [第 34 条 · 日数余量](条文补录001.lean#L772) · [第 35 条 · 阶段义务](条文补录501.lean#L80) · [第 36 条 · 并列两项任务](条文补录1101.lean#L338) · [第 37 条 · 分项禁止](条文补录301.lean#L445) · [第 38 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 39 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L282) · [第 41 条 · 及时办理](条文补录1201.lean#L117) · [第 42 条 · 工作日数余量](条文补录001.lean#L792) · [第 43 条 · 责任转致核对](条文补录3301.lean#L180) · [第 44 条 · 罚款区间](条文补录001.lean#L814) · [第 45 条 · 罚款区间](条文补录001.lean#L827) · [第 46 条 · 罚款区间](条文补录001.lean#L840) · [第 47 条 · 罚款区间](条文补录001.lean#L853) · [第 48 条 · 罚款区间](条文补录001.lean#L867) · [第 49 条 · 罚款区间](条文补录001.lean#L880) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 51 条 · 义务](行为规范001.lean#L286) · [52](金华市物业管理条例.lean#L45) · [第 53 条 · 何时开始施行](条文补录14201.lean#L157) |
| [金华市电梯安全条例](原文/金华市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L474) · [第 3 条 · 并列四项任务](条文补录1101.lean#L351) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 义务](行为规范001.lean#L293) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L297) · [第 8 条 · 义务](行为规范001.lean#L301) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [11](金华市电梯安全条例.lean#L11) · [12](金华市电梯安全条例.lean#L32) · [第 13 条 · 数量下限](条文补录101.lean#L173) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 15 条 · 列举情形之一](条文补录301.lean#L492) · [第 16 条 · 禁止行为](条文补录001.lean#L893) · [第 17 条 · 数量下限](条文补录101.lean#L196) · [第 18 条 · 条件义务](条文补录401.lean#L288) · [第 19 条 · 义务](行为规范001.lean#L305) · [第 20 条 · 义务](行为规范001.lean#L309) · [第 21 条 · 义务](行为规范001.lean#L313) · [第 22 条 · 及时办理](条文补录1201.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L317) · [第 24 条 · 责任转致核对](条文补录3301.lean#L194) · [第 25 条 · 罚款区间](条文补录001.lean#L911) · [第 26 条 · 罚款区间](数值规则.lean#L190) · [第 27 条 · 罚款区间](条文补录001.lean#L924) · [第 28 条 · 罚款区间](条文补录001.lean#L938) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 30 条 · 何时开始施行](条文补录001.lean#L952) |
| [金华市禁止销售燃放烟花爆竹管理规定](原文/金华市禁止销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3) | 16 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L513) · [第 3 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [4](金华市禁止销售燃放烟花爆竹管理规定.lean#L75) · [5](金华市禁止销售燃放烟花爆竹管理规定.lean#L11) · [6](金华市禁止销售燃放烟花爆竹管理规定.lean#L99) · [7](金华市禁止销售燃放烟花爆竹管理规定.lean#L44) · [第 8 条 · 条件义务](条文补录401.lean#L301) · [9](金华市禁止销售燃放烟花爆竹管理规定.lean#L128) · [10](金华市禁止销售燃放烟花爆竹管理规定.lean#L143) · [第 11 条 · 及时办理](条文补录1201.lean#L143) · [第 12 条 · 罚款区间](条文补录001.lean#L965) · [第 13 条 · 罚款区间](数值规则.lean#L203) · [第 14 条 · 罚款区间](条文补录001.lean#L978) · [第 15 条 · 任一情形](条文补录001.lean#L991) · [第 16 条 · 何时开始施行](条文补录14401.lean#L14) |
| [金华市租赁厂房消防安全管理规定](原文/金华市租赁厂房消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 并列三项任务](条文补录1101.lean#L364) · [4](金华市租赁厂房消防安全管理规定.lean#L11) · [第 5 条 · 清单义务适用](条文补录2001.lean#L13) · [6](金华市租赁厂房消防安全管理规定.lean#L32) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [8](金华市租赁厂房消防安全管理规定.lean#L59) · [第 9 条 · 义务](行为规范001.lean#L324) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 罚款区间](数值规则.lean#L216) · [第 12 条 · 何时开始施行](条文补录001.lean#L1008) |
| [金华市红色资源保护利用条例](原文/金华市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](金华市红色资源保护利用条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 直接负责事项](条文补录801.lean#L191) · [第 8 条 · 加强工作](条文补录1701.lean#L142) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 数量下限](条文补录101.lean#L216) · [11](金华市红色资源保护利用条例.lean#L39) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 14 条 · 职责分工事项](条文补录801.lean#L206) · [第 15 条 · 可选办理方式](条文补录3101.lean#L124) · [第 16 条 · 义务](行为规范001.lean#L331) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L335) · [第 21 条 · 义务](行为规范001.lean#L339) · [第 22 条 · 条件许可行为](条文补录901.lean#L168) · [第 23 条 · 支持职责核对](条文补录2801.lean#L117) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 25 条 · 责任转致核对](条文补录3301.lean#L208) · [第 26 条 · 罚款区间](数值规则.lean#L232) · [第 27 条 · 罚款区间](条文补录001.lean#L1021) · [第 28 条 · 何时开始施行](条文补录001.lean#L1037) |
| [金华市轨道交通运营管理条例](原文/金华市轨道交通运营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L546) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L346) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 适用语境与履行义务](条文补录14802.lean#L28) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 10 条 · 义务](行为规范001.lean#L350) · [第 11 条 · 义务](行为规范001.lean#L354) · [第 12 条 · 义务](行为规范001.lean#L358) · [13](金华市轨道交通运营管理条例.lean#L11) · [第 14 条 · 推进职责核对](条文补录2801.lean#L130) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 16 条 · 义务与禁止](条文补录601.lean#L183) · [第 17 条 · 条件义务](条文补录401.lean#L314) · [第 18 条 · 条件义务](条文补录401.lean#L327) · [19](金华市轨道交通运营管理条例.lean#L42) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 期限余量](数值规则.lean#L245) · [第 22 条 · 义务](行为规范001.lean#L362) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L366) · [第 26 条 · 义务](行为规范001.lean#L370) · [第 27 条 · 义务](行为规范001.lean#L374) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 29 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 31 条 · 立即办理](条文补录1201.lean#L156) · [第 32 条 · 义务](行为规范001.lean#L378) · [第 33 条 · 禁止行为](条文补录001.lean#L1050) · [第 34 条 · 禁止行为](条文补录001.lean#L1068) · [第 35 条 · 义务](行为规范001.lean#L382) · [第 36 条 · 义务](行为规范001.lean#L386) · [第 37 条 · 义务](行为规范001.lean#L390) · [第 38 条 · 立即办理](条文补录1201.lean#L169) · [第 39 条 · 义务](行为规范001.lean#L394) · [第 40 条 · 责任转致核对](条文补录3301.lean#L222) · [第 41 条 · 罚款区间](条文补录001.lean#L1093) · [第 42 条 · 罚款区间](条文补录001.lean#L1112) · [第 43 条 · 罚款区间](条文补录001.lean#L1125) · [第 44 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L11) · [第 45 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 47 条 · 何时开始施行](条文补录001.lean#L1141) |
