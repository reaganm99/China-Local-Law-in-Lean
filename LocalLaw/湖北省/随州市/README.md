# 随州市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 445 / 445 个可计条号，其中 433 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [随州市历史文化街区和历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228)

索引公布日 2020-06-16，施行日 2020-09-01。

> 第六条　本市设立历史文化街区和历史建筑保护专家委员会（以下简称专家委员会），负责历史文化街区和历史建筑的确定、保护、调整及撤销等有关事项的论证和评审，为市人民政府及其相关部门决策提供咨询意见。专家委员会由规划、土地、建筑、文物、历史、文化、法律、经济、档案等方面的专家组成，具体组成办法和工作规则由市人民政府制定。

[第 6 条 · 专家委员会咨询 · 查看 Lean 形式化](随州市历史文化街区和历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会咨询。专家委员会为市政府及相关部门在保护等事项上提供咨询。 -/
def expert_consultation_requires_covered_matter_applies (coveredMatter cityDecisionBody : Bool) : Bool := coveredMatter && cityDecisionBody
theorem expert_consultation_requires_covered_matter (b : Bool) : expert_consultation_requires_covered_matter_applies false b = false := by simp [expert_consultation_requires_covered_matter_applies]
example : expert_consultation_requires_covered_matter_applies true true = true := by decide
example : expert_consultation_requires_covered_matter_applies false true = false := by decide
```

</details>

> 第十四条　具有保护价值但尚未确定为历史建筑的建（构）筑物，市住房和城乡建设部门发现或者接到报告后，应当立即到现场进行查勘，经初步确认符合本条例规定的历史建筑确定条件的，可以参照本条例的有关规定采取预先保护措施，再按照本条例第十一条规定的程序报批为历史建筑。

[第 14 条 · 现场查勘 · 查看 Lean 形式化](随州市历史文化街区和历史建筑保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场查勘。发现或收到保护线索后，住建部门立即现场查勘。 -/
def report_triggers_inspection_applies (discovered reported : Bool) : Bool := discovered || reported
theorem report_triggers_inspection  : report_triggers_inspection_applies false true = true := by simp [report_triggers_inspection_applies]
example : report_triggers_inspection_applies false true = true := by decide
example : report_triggers_inspection_applies false false = false := by decide
```

</details>

> 第十八条　在历史文化街区核心保护范围内进行建设活动，应当符合历史文化街区保护规划以及下列规定：
> （一）不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外；
> （二）不得擅自改变历史文化街区空间格局，不得擅自改变其相互依存的自然景观和空间环境以及建筑的外部风貌和使用性质;
> （三）对道路、供水、排水等基础设施进行改建的，应当保持或者延续历史文化街区原有的传统格局；
> （四）拆除不属于历史建筑的其他建（构）筑物的，应当经住房和城乡建设部门会同自然资源和规划部门批准。

[第 18 条 · 拆除审批 · 查看 Lean 形式化](随州市历史文化街区和历史建筑保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除审批。核心保护范围内拆除非历史建筑须经住建部门会同自然资源和规划部门批准。 -/
def demolition_requires_joint_approval_applies (housingApproval planningApproval : Bool) : Bool := housingApproval && planningApproval
theorem demolition_requires_joint_approval (h : Bool) : demolition_requires_joint_approval_applies h false = false := by simp [demolition_requires_joint_approval_applies]
example : demolition_requires_joint_approval_applies true true = true := by decide
example : demolition_requires_joint_approval_applies true false = false := by decide
```

</details>

> 第二十五条　实行历史建筑保护责任人制度。历史建筑保护责任人按照下列规定确定：
> （一）国有历史建筑，由县级以上人民政府指定保护责任人；
> （二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明或者权属不清晰的，由县级以上人民政府指定保护责任人。

[第 25 条 · 政府指定保护责任人 · 查看 Lean 形式化](随州市历史文化街区和历史建筑保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府指定保护责任人。国有历史建筑或非国有建筑所有权人下落不明、权属不清时，由县级以上政府指定。 -/
def unclear_title_triggers_designation_applies (stateOwned ownerMissing unclearTitle : Bool) : Bool := stateOwned || ownerMissing || unclearTitle
theorem unclear_title_triggers_designation (s m : Bool) : unclear_title_triggers_designation_applies s m true = true := by simp [unclear_title_triggers_designation_applies]
example : unclear_title_triggers_designation_applies false false true = true := by decide
example : unclear_title_triggers_designation_applies false false false = false := by decide
```

</details>

### [随州市古银杏树保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab)

索引公布日 2023-04-27，施行日 2023-07-01。

> 第十三条　已建的危害古银杏树正常生长的生产、生活设施，由所在地县（市、区）人民政府古银杏树主管部门责令有关单位或者个人限期采取措施，消除危害。

[第 13 条 · 限期消除危害 · 查看 Lean 形式化](随州市古银杏树保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期消除危害。对已建且危害古银杏正常生长的生产生活设施，由所在地主管部门责令限期采取措施。 -/
def remediation_order_requires_harm_applies (existingFacility harmsGrowth : Bool) : Bool := existingFacility && harmsGrowth
theorem remediation_order_requires_harm (e : Bool) : remediation_order_requires_harm_applies e false = false := by simp [remediation_order_requires_harm_applies]
example : remediation_order_requires_harm_applies true true = true := by decide
example : remediation_order_requires_harm_applies true false = false := by decide
```

</details>

### [随州市城区燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为加强燃放烟花爆竹管理，保障公共安全和公民人身、财产安全，保护和改善生态环境和生活环境，根据《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《烟花爆竹安全管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例保护生态环境、生活环境及人身财产安全。 -/
def environment_is_stated_purpose_applies (environment populationAndProperty : Bool) : Bool := environment || populationAndProperty
theorem environment_is_stated_purpose (s : Bool) : environment_is_stated_purpose_applies true s = true := by simp [environment_is_stated_purpose_applies]
example : environment_is_stated_purpose_applies true false = true := by decide
example : environment_is_stated_purpose_applies false false = false := by decide
```

</details>

> 第二条　本市城区禁止燃放烟花爆竹，具体范围由市人民政府划定并向社会公开。

[第 2 条 · 禁放范围公开 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放范围公开。市政府划定城区禁放范围并公开。 -/
def designation_requires_disclosure_applies (designated disclosed : Bool) : Bool := designated && disclosed
theorem designation_requires_disclosure (d : Bool) : designation_requires_disclosure_applies false d = false := by simp [designation_requires_disclosure_applies]
example : designation_requires_disclosure_applies true true = true := by decide
example : designation_requires_disclosure_applies true false = false := by decide
```

</details>

> 第三条　在禁止燃放烟花爆竹区域内，禁止生产、经营、储存烟花爆竹。
> 禁止非法经由道路运输烟花爆竹，禁止携带烟花爆竹搭乘公共交通工具。

[第 3 条 · 禁放区经营限制 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区经营限制。禁放区域内禁止经营烟花爆竹。 -/
def sale_ban_requires_zone_applies (inZone sellsFireworks : Bool) : Bool := inZone && sellsFireworks
theorem sale_ban_requires_zone (s : Bool) : sale_ban_requires_zone_applies false s = false := by simp [sale_ban_requires_zone_applies]
example : sale_ban_requires_zone_applies true true = true := by decide
example : sale_ban_requires_zone_applies false true = false := by decide
```

</details>

> 第四条　本条例由市人民政府组织实施。
> 县（市、区）人民政府、高新区管委会负责所辖区域内禁止燃放烟花爆竹工作的组织领导。

[第 4 条 · 辖区组织领导 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区组织领导。县级政府和高新区管委会负责其所辖区域的组织领导。 -/
def local_leadership_requires_jurisdiction_applies (localAuthority withinJurisdiction : Bool) : Bool := localAuthority && withinJurisdiction
theorem local_leadership_requires_jurisdiction (a : Bool) : local_leadership_requires_jurisdiction_applies a false = false := by simp [local_leadership_requires_jurisdiction_applies]
example : local_leadership_requires_jurisdiction_applies true true = true := by decide
example : local_leadership_requires_jurisdiction_applies true false = false := by decide
```

</details>

> 第五条　公安机关是禁止燃放烟花爆竹工作的主管部门，负责禁止燃放烟花爆竹的公共安全管理工作。
> 负有应急管理、生态环境、城市管理、市场监督管理等职责的部门和组织，按照各自的职责配合公安机关做好禁止燃放烟花爆竹的工作。

[第 5 条 · 部门配合 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门配合。具有相关管理职责的部门和组织依职责配合公安机关。 -/
def support_follows_assigned_duties_applies (listedFunction withinDuties : Bool) : Bool := listedFunction && withinDuties
theorem support_follows_assigned_duties (f : Bool) : support_follows_assigned_duties_applies f false = false := by simp [support_follows_assigned_duties_applies]
example : support_follows_assigned_duties_applies true true = true := by decide
example : support_follows_assigned_duties_applies true false = false := by decide
```

</details>

> 第六条　禁止燃放烟花爆竹区域内的乡镇人民政府、街道办事处、村（居）民委员会、机关以及其他企事业单位和组织应当履行其辖区、单位禁止燃放烟花爆竹管理职责，设置禁鞭标识，深入开展禁止燃放烟花爆竹宣传教育，及时制止、劝阻违反本条例的行为。
> 禁止燃放烟花爆竹区域内的宾馆、饭店等经营单位应当告知有关人员禁止燃放烟花爆竹管理规定，及时劝阻、举报违反本条例的行为。

[第 6 条 · 经营单位告知 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营单位告知。禁放区宾馆、饭店等经营单位须告知有关人员管理规定。 -/
def operator_notice_requires_zone_applies (operator inZone : Bool) : Bool := operator && inZone
theorem operator_notice_requires_zone (o : Bool) : operator_notice_requires_zone_applies o false = false := by simp [operator_notice_requires_zone_applies]
example : operator_notice_requires_zone_applies true true = true := by decide
example : operator_notice_requires_zone_applies true false = false := by decide
```

</details>

> 第八条　监护人应当履行教育和管理的监护职责，引导被监护人遵守禁止燃放烟花爆竹管理规定。

[第 8 条 · 监护教育管理 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护教育管理。监护人应通过教育和管理引导被监护人遵守规定。 -/
def guardian_guidance_requires_management_applies (educates manages : Bool) : Bool := educates && manages
theorem guardian_guidance_requires_management (e : Bool) : guardian_guidance_requires_management_applies e false = false := by simp [guardian_guidance_requires_management_applies]
example : guardian_guidance_requires_management_applies true true = true := by decide
example : guardian_guidance_requires_management_applies true false = false := by decide
```

</details>

> 第九条　在禁止燃放烟花爆竹区域内燃放烟花爆竹的，由公安机关依法责令停止燃放、收缴其烟花爆竹、予以警告或者罚款，并可以实施信用惩戒，纳入社会诚信档案。
> 在禁止燃放烟花爆竹区域内的宾馆、饭店等公共场所燃放烟花爆竹，宾馆、饭店等经营单位未履行本条例第六条第二款规定责任的，除对违法燃放者进行处罚外，对场所经营责任人并处罚款。

[第 9 条 · 经营责任人并罚 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营责任人并罚。禁放区公共场所发生违法燃放且经营单位未履行第六条第二款责任时，对经营责任人并处罚款。 -/
def venue_fine_requires_duty_failure_applies (incident failedDuty : Bool) : Bool := incident && failedDuty
theorem venue_fine_requires_duty_failure (i : Bool) : venue_fine_requires_duty_failure_applies i false = false := by simp [venue_fine_requires_duty_failure_applies]
example : venue_fine_requires_duty_failure_applies true true = true := by decide
example : venue_fine_requires_duty_failure_applies true false = false := by decide
```

</details>

> 第十一条　被监护人违反本条例规定燃放烟花爆竹的，责令监护人对被监护人进行教育；造成国家、集体、个人财产损失或其他人身伤害的，由其监护人依法承担民事赔偿责任。

[第 11 条 · 责令监护人教育的触发条件 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令监护人教育的触发条件。被监护人违反本条例规定燃放烟花爆竹时责令监护人教育，不以损害发生为前提。民事赔偿另核。 -/
def educationOrder (isWard prohibitedDischarge _damage : Bool) : Bool :=
  isWard && prohibitedDischarge

theorem educationOrder_iff (w v d : Bool) :
    educationOrder w v d = true ↔ w = true ∧ v = true := by
  simp [educationOrder]

example : educationOrder true true false = true := by rfl
example : educationOrder true true true = true := by rfl
example : educationOrder false true true = false := by rfl
example : educationOrder true false true = false := by rfl
```

</details>

> 第十二条　在禁止燃放烟花爆竹区域内生产、经营、储存烟花爆竹的，由应急管理、市场监督管理、公安等部门按照各自职责依法处理。

[第 12 条 · 按职责处理 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按职责处理。有关部门按各自职责依法处理禁放区生产、经营、储存行为。 -/
def department_handling_requires_competence_applies (coveredIncident competent : Bool) : Bool := coveredIncident && competent
theorem department_handling_requires_competence (i : Bool) : department_handling_requires_competence_applies i false = false := by simp [department_handling_requires_competence_applies]
example : department_handling_requires_competence_applies true true = true := by decide
example : department_handling_requires_competence_applies true false = false := by decide
```

</details>

> 第十六条　在禁止燃放烟花爆竹管理工作中负有职责的单位、部门及其工作人员，有下列行为之一的，由其上级行政管理部门或监察机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）不履行禁止燃放烟花爆竹管理职责的；
> （二）对举报人的举报不受理、不及时调查处理的；
> （三）违法实施行政处罚的；
> （四）徇私枉法、以权谋私、贪污受贿的；
> （五）其他违法行为。

[第 16 条 · 责令改正 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。负有职责者不履行管理职责时，由上级行政管理部门或监察机关责令改正。 -/
def correction_requires_duty_holder_applies (dutyHolder omission : Bool) : Bool := dutyHolder && omission
theorem correction_requires_duty_holder (o : Bool) : correction_requires_duty_holder_applies false o = false := by simp [correction_requires_duty_holder_applies]
example : correction_requires_duty_holder_applies true true = true := by decide
example : correction_requires_duty_holder_applies false true = false := by decide
```

</details>

> 第十七条　重大节庆活动确需在禁止燃放烟花爆竹区域内燃放烟花爆竹的，由市人民政府决定并予以公告。

[第 17 条 · 决定与公告 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决定与公告。符合重大节庆确需条件的，由市政府决定并公告。 -/
def festival_decision_requires_announcement_applies (cityDecision announced : Bool) : Bool := cityDecision && announced
theorem festival_decision_requires_announcement (d : Bool) : festival_decision_requires_announcement_applies d false = false := by simp [festival_decision_requires_announcement_applies]
example : festival_decision_requires_announcement_applies true true = true := by decide
example : festival_decision_requires_announcement_applies true false = false := by decide
```

</details>

> 第十八条　在禁止燃放烟花爆竹区域内施放电子礼炮、燃放孔明灯等的，参照燃放烟花爆竹管理。

[第 18 条 · 参照管理范围 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照管理范围。禁放区域内电子礼炮和孔明灯等参照管理。 -/
def analogous_management_requires_zone_applies (inZone listedAct : Bool) : Bool := inZone && listedAct
theorem analogous_management_requires_zone (a : Bool) : analogous_management_requires_zone_applies false a = false := by simp [analogous_management_requires_zone_applies]
example : analogous_management_requires_zone_applies true true = true := by decide
example : analogous_management_requires_zone_applies false true = false := by decide
```

</details>

> 第十九条　本条例自2017年3月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](随州市城区燃放烟花爆竹管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定自2017年3月1日施行，日期采用年月日八位编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def firework_ordinance_start_applies (date : Nat) : Bool := 20170301 ≤ date
theorem firework_ordinance_start  : firework_ordinance_start_applies 20170301 = true := by simp [firework_ordinance_start_applies]
example : firework_ordinance_start_applies 20170301 = true := by decide
example : firework_ordinance_start_applies 20170228 = false := by decide
```

</details>

### [随州市府澴河流域保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128)

索引公布日 2024-12-18，施行日 2025-03-01。

> 第二十七条　市、县（市、区）人民政府农业农村主管部门应当指导农业生产经营者科学使用化肥、农药、农用薄膜，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效、低毒、低残留农药，指导开展农业废弃物回收和集中处理，防治农业面源污染。

[第 27 条 · 农业废弃物回收和集中处理的指导职责 · 查看 Lean 形式化](随州市府澴河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业废弃物回收和集中处理的指导职责。市、县（市、区）人民政府农业农村主管部门应当指导开展农业废弃物回收和集中处理。以部门属性和指导事项分别界定该项职责的主体与范围。 -/
inductive AgriculturalWasteActivity where
  | recovery
  | centralizedTreatment
  | other
  deriving DecidableEq

def agriculturalWasteGuidanceDuty (municipalOrCountyGovernment agricultureDepartment : Bool)
    (activity : AgriculturalWasteActivity) : Bool :=
  municipalOrCountyGovernment && agricultureDepartment &&
    (decide (activity = .recovery) || decide (activity = .centralizedTreatment))

theorem agriculturalWasteGuidanceDuty_iff (municipalOrCountyGovernment agricultureDepartment : Bool)
    (activity : AgriculturalWasteActivity) :
    agriculturalWasteGuidanceDuty municipalOrCountyGovernment agricultureDepartment activity = true ↔
      municipalOrCountyGovernment = true ∧ agricultureDepartment = true ∧
        (activity = .recovery ∨ activity = .centralizedTreatment) := by
  simp [agriculturalWasteGuidanceDuty, and_assoc]

example : agriculturalWasteGuidanceDuty true true .recovery = true := by decide
example : agriculturalWasteGuidanceDuty true true .centralizedTreatment = true := by decide
example : agriculturalWasteGuidanceDuty true false .recovery = false := by decide
example : agriculturalWasteGuidanceDuty true true .other = false := by decide
```

</details>

### [随州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3)

索引公布日 2022-04-18，施行日 2022-07-01。

> 第三十三条　县级以上精神文明建设指导委员会办事机构应当会同有关部门及新闻媒体设立不文明行为曝光平台，对社会反响强烈、群众反映集中的不文明行为依法予以曝光，必要时向其本人和所在单位、村（社区）通报，但涉及国家秘密、商业秘密、个人隐私和未成年个人信息等法律规定不得曝光的信息除外。

[第 33 条 · 曝光平台的信息保护例外 · 查看 Lean 形式化](随州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 曝光平台的信息保护例外。对社会反响强烈、群众反映集中的不文明行为依法予以曝光，但适用法定禁止曝光情形的信息除外。 -/
def disclosureCriteriaMet
    (strongPublicReaction concentratedReports disclosureProhibitedByLaw : Bool) : Bool :=
  strongPublicReaction && concentratedReports && !disclosureProhibitedByLaw

theorem protectedInformationExcludedFromDisclosure :
    disclosureCriteriaMet true true true = false := rfl

example : disclosureCriteriaMet true true false = true := rfl
example : disclosureCriteriaMet false true false = false := rfl
example : disclosureCriteriaMet true false false = false := rfl
```

</details>

### [随州市机动车停车条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039)

索引公布日 2019-06-26，施行日 2019-09-01。

> 第十四条　利用人民防空工程建设停车设施，不得影响战时防空功能。

[第 14 条 · 利用人民防空工程建设停车设施时保护战时防空功能的义务 · 查看 Lean 形式化](随州市机动车停车条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用人民防空工程建设停车设施时保护战时防空功能的义务。工程用于建设停车设施且影响战时防空功能时，违反本条；是否影响作为给定事实。 -/
def wartimeFunctionViolation (usesCivilDefenseWorksForParking affectsWartimeFunction : Bool) : Bool :=
  usesCivilDefenseWorksForParking && affectsWartimeFunction

theorem wartimeFunctionViolationIffAffected
    {usesCivilDefenseWorksForParking affectsWartimeFunction : Bool}
    (covered : usesCivilDefenseWorksForParking = true) :
    wartimeFunctionViolation usesCivilDefenseWorksForParking affectsWartimeFunction = true ↔
      affectsWartimeFunction = true := by
  subst usesCivilDefenseWorksForParking
  rfl

example : wartimeFunctionViolation true true = true := by decide
example : wartimeFunctionViolation true false = false := by decide
example : wartimeFunctionViolation false true = false := by decide
```

</details>

> 第二十一条　居住小区的停车设施不能满足业主停车需求的，按照物业管理相关法律、法规规定，可以统筹利用业主共有场地建设临时停车设施。
> 居住小区确因内部及周边停车设施无法满足停车需求，由城市管理执法部门会同公安机关交通管理、住房和城乡建设、自然资源和规划等相关部门，按照规定在居住小区周边快速路、主干路主道以外的道路设置道路停车泊位，明示临时停放时段。

[第 21 条 · 居住小区周边道路停车泊位 · 查看 Lean 形式化](随州市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住小区周边道路停车泊位。小区内部及周边停车设施确实无法满足需求时，可由有关部门按规定在周边道路设置道路停车泊位，快速路和主干路主道除外，须明示临时停放时段。 -/
def roadsideBayConditionsMet
    (supplyInsufficient surroundingRoad expressway arterialMainLane
      temporaryHoursDisplayed : Bool) : Bool :=
  supplyInsufficient && surroundingRoad && !expressway && !arterialMainLane &&
    temporaryHoursDisplayed

theorem expresswaysAndArterialMainLanesExcluded
    (insufficient surrounding posted expressway arterial : Bool)
    (excluded : expressway = true ∨ arterial = true) :
    roadsideBayConditionsMet insufficient surrounding expressway arterial posted = false := by
  rcases excluded with h | h <;> simp [roadsideBayConditionsMet, h]

example : roadsideBayConditionsMet true true false false true = true := rfl
example : roadsideBayConditionsMet true true false false false = false := rfl
example : roadsideBayConditionsMet true true false true true = false := rfl
```

</details>

> 第三十二条　违反本条例第二十五条规定的，按下列规定处理：
> （一）未在显著位置明示设施名称、服务项目、收费标准、车位数量和监督电话等事项的，由城市管理执法部门责令限期改正；逾期未改正的，处3000元以上8000元以下的罚款；
> （二）擅自改变停车设施用途的，由城市管理执法部门责令限期改正、恢复原状;逾期未改正的，处3000元以上8000元以下的罚款。

[第 32 条 · 停车设施标示或用途违规逾期未改正的罚款 · 查看 Lean 形式化](随州市机动车停车条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施标示或用途违规逾期未改正的罚款。未按规定显著明示有关事项或擅自改变用途，经责令改正逾期未改正的，罚款为三千元以上八千元以下。 -/
def parkingFacilityFineAllowed
    (missingDisplay unauthorizedRepurposing notCorrectedByDeadline : Bool)
    (amount : Nat) : Bool :=
  (missingDisplay || unauthorizedRepurposing) && notCorrectedByDeadline &&
    decide (3000 ≤ amount ∧ amount ≤ 8000)

theorem bothFineEndpointsIncluded (missingDisplay unauthorizedRepurposing : Bool)
    (violation : (missingDisplay || unauthorizedRepurposing) = true) :
    parkingFacilityFineAllowed missingDisplay unauthorizedRepurposing true 3000 = true ∧
    parkingFacilityFineAllowed missingDisplay unauthorizedRepurposing true 8000 = true := by
  simp [parkingFacilityFineAllowed, violation]

example : parkingFacilityFineAllowed true false true 3001 = true := rfl
example : parkingFacilityFineAllowed false true true 8001 = false := rfl
example : parkingFacilityFineAllowed true false false 3000 = false := rfl
```

</details>

### [随州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea)

索引公布日 2026-04-14，施行日 2026-07-01。

> 第十七条　本条例施行前购买的不符合强制性国家标准的电动自行车，实行过渡期管理，其所有人应当自本条例施行之日起三个月内，向公安机关交通管理部门申请办理临时登记，由公安机关交通管理部门发放临时号牌，实行限期退出，过渡期届满不得上道路行驶。具体过渡时限由市人民政府规定。

[第 17 条 · 过渡期管理及临时登记 · 查看 Lean 形式化](随州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过渡期管理及临时登记。施行前购买且不符合强制性国家标准的电动自行车纳入过渡管理，车主应当在施行之日起三个月内申请临时登记。 -/
def transitionVehicle (boughtBeforeEffectiveDate conformsToStandard : Bool) : Bool :=
  boughtBeforeEffectiveDate && !conformsToStandard

def timelyTemporaryRegistration
    (boughtBeforeEffectiveDate conformsToStandard withinThreeMonths : Bool) : Bool :=
  transitionVehicle boughtBeforeEffectiveDate conformsToStandard && withinThreeMonths

theorem timelyTemporaryRegistrationOfTransitionVehicle :
    timelyTemporaryRegistration true false true = true := rfl

example : timelyTemporaryRegistration true false false = false := rfl
example : timelyTemporaryRegistration true true true = false := rfl
```

</details>

> 第三十三条　违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门应当坚持教育为主，指出违法行为，给予口头警告后放行。

[第 33 条 · 轻微违法且未影响道路通行的处理 · 查看 Lean 形式化](随州市电动自行车管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法且未影响道路通行的处理。违反条例且情节轻微、未影响道路通行的，交通管理部门应指出违法行为、给予口头警告后放行。 -/
def oralWarningThenReleaseRequired (violation minor affectedTraffic : Bool) : Bool :=
  violation && minor && !affectedTraffic

theorem roadObstructionPrecludesSimplifiedDisposition (violation minor : Bool) :
    oralWarningThenReleaseRequired violation minor true = false := by
  simp [oralWarningThenReleaseRequired]

example : oralWarningThenReleaseRequired true true false = true := rfl
example : oralWarningThenReleaseRequired true false false = false := rfl
```

</details>

> 第三十八条　违反本条例规定，电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法从轻或者免除罚款处罚。

[第 38 条 · 自愿参与教育或服务后的罚款裁量 · 查看 Lean 形式化](随州市电动自行车管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿参与教育或服务后的罚款裁量。违反条例的电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或参加其他社会服务的，可依法从轻或免除罚款。 -/
def fineMitigationEligible
    (violation voluntary education orderAssistance otherService : Bool) : Bool :=
  violation && voluntary && (education || orderAssistance || otherService)

theorem anyListedVoluntaryActivityQualifies (education orderAssistance otherService : Bool) :
    fineMitigationEligible true true education orderAssistance otherService =
      (education || orderAssistance || otherService) := rfl

example : fineMitigationEligible true true false true false = true := rfl
example : fineMitigationEligible true false true false false = false := rfl
example : fineMitigationEligible true true false false false = false := rfl
```

</details>

> 第四十条　本条例自2026年7月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [随州市矿山生态修复条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第七条　探矿权人在矿产资源勘查活动结束后未申请采矿权的，应当及时对勘查区域进行清理，对废弃的探坑、探井等实施回填、封堵，对破坏的山体、植被等进行修复，消除安全隐患，防止水土流失，保护生态环境。
> 采矿权人承担矿山生态修复责任，其责任不因采矿权终止而免除。
> 未取得采矿许可证擅自采矿的或者超越批准的矿区范围采矿的，非法开采行为人除依法承担相应法律责任外，还应当承担生态修复责任。
> 由于历史原因无法确定修复责任人或者责任人灭失的矿山、政策性关闭时确定由政府修复的矿山（以下统称历史遗留矿山），由矿山所在地的县（市、区）人民政府负责组织实施生态修复。

[第 7 条 · 历史遗留矿山组织修复 · 查看 Lean 形式化](随州市矿山生态修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史遗留矿山组织修复。无法确定责任人、责任人灭失或政策性关闭时确定由政府修复的，由所在地县级政府组织实施。 -/
def policy_designation_triggers_local_restoration_applies (unknownOwner extinctOwner policyDesignation : Bool) : Bool := unknownOwner || extinctOwner || policyDesignation
theorem policy_designation_triggers_local_restoration  : policy_designation_triggers_local_restoration_applies false false true = true := by simp [policy_designation_triggers_local_restoration_applies]
example : policy_designation_triggers_local_restoration_applies false false true = true := by decide
example : policy_designation_triggers_local_restoration_applies false false false = false := by decide
```

</details>

> 第八条　矿山生态修复责任人应当采取下列生态修复措施，使矿山地质环境达到稳定、损毁植被得到复绿、土地得到复垦利用、生态系统功能得到恢复和改善：
> （一）对矿区及其周边采取清除危岩、削坡减荷、坡面防护、客土喷播、修建挡护设施等措施，消除因开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患；
> （二）对可能被损毁的耕地、林地、草地等，进行表土剥离、集中存放，优先用于复垦土地的土壤改良，并采取治理措施处置固体废物，预防或者减少土壤污染；
> （三）对矿区及其周边采取修建拦挡坝、截排水沟、集水池、沉砂池和其他废水处理措施等，减少水土流失和环境污染，对生产废水和生活污水经分别处理达标后排放或者回收利用；
> （四）对植被破坏后裸露的山体等进行生态复绿，对开采活动造成的岩坑、已经塌陷的采空区进行回填、复垦或者综合利用；
> （五）对尾矿库采取防渗漏、防扬散、防溃坝等措施，防止造成环境污染，消除安全隐患，闭库和销库后及时进行土地复垦或者生态复绿；
> （六）其他应当采取的生态修复措施。

[第 8 条 · 固体废物治理 · 查看 Lean 形式化](随州市矿山生态修复条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固体废物治理。矿山生态修复责任人应采取治理措施处置固体废物。 -/
def solid_waste_treatment_follows_responsibility_applies (restorationDuty solidWastePresent : Bool) : Bool := restorationDuty && solidWastePresent
theorem solid_waste_treatment_follows_responsibility (w : Bool) : solid_waste_treatment_follows_responsibility_applies false w = false := by simp [solid_waste_treatment_follows_responsibility_applies]
example : solid_waste_treatment_follows_responsibility_applies true true = true := by decide
example : solid_waste_treatment_follows_responsibility_applies false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [随州市历史文化街区和历史建筑保护条例](原文/随州市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](随州市历史文化街区和历史建筑保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 12 条 · 普遍禁止](条文补录701.lean#L40) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [14](随州市历史文化街区和历史建筑保护条例.lean#L21) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L38) · [第 17 条 · 分项义务](条文补录301.lean#L172) · [18](随州市历史文化街区和历史建筑保护条例.lean#L31) · [第 19 条 · 规划方案核对](条文补录1401.lean#L13) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 义务](行为规范001.lean#L42) · [第 22 条 · 两项禁止](条文补录601.lean#L79) · [第 23 条 · 制定编制主体](条文补录2201.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L46) · [25](随州市历史文化街区和历史建筑保护条例.lean#L45) · [第 26 条 · 义务](行为规范001.lean#L50) · [第 27 条 · 分项义务](条文补录301.lean#L194) · [第 28 条 · 条件义务](条文补录401.lean#L93) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L54) · [第 32 条 · 可选办理方式](条文补录3101.lean#L82) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 34 条 · 罚款区间](条文补录001.lean#L270) · [第 35 条 · 罚款区间](数值规则.lean#L38) · [第 36 条 · 罚款区间](条文补录001.lean#L283) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 何时开始施行](条文补录001.lean#L296) |
| [随州市古银杏树保护条例](原文/随州市古银杏树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L214) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 并列行为核对](条文补录2301.lean#L54) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 条件义务](条文补录401.lean#L106) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 并列五项任务](条文补录1101.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [13](随州市古银杏树保护条例.lean#L11) · [第 14 条 · 工作日数余量](条文补录001.lean#L309) · [第 15 条 · 工作日数余量](条文补录001.lean#L322) · [第 16 条 · 禁止行为](条文补录001.lean#L336) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 规划方案核对](条文补录1401.lean#L26) · [第 19 条 · 组织职责核对](条文补录2801.lean#L65) · [第 20 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 21 条 · 限期指令核对](条文补录2601.lean#L12) · [第 22 条 · 限期指令核对](条文补录2601.lean#L26) · [第 23 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 24 条 · 责令事项核对](条文补录2601.lean#L40) · [第 25 条 · 罚款区间](数值规则.lean#L51) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 制定编制主体](条文补录2201.lean#L38) · [第 29 条 · 何时开始施行](条文补录001.lean#L356) |
| [随州市城区燃放烟花爆竹管理条例](原文/随州市城区燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885) | 19 | [1](随州市城区燃放烟花爆竹管理条例.lean#L11) · [2](随州市城区燃放烟花爆竹管理条例.lean#L21) · [3](随州市城区燃放烟花爆竹管理条例.lean#L31) · [4](随州市城区燃放烟花爆竹管理条例.lean#L42) · [5](随州市城区燃放烟花爆竹管理条例.lean#L53) · [6](随州市城区燃放烟花爆竹管理条例.lean#L64) · [第 7 条 · 条件许可行为](条文补录901.lean#L77) · [8](随州市城区燃放烟花爆竹管理条例.lean#L75) · [9](随州市城区燃放烟花爆竹管理条例.lean#L85) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [11](随州市城区燃放烟花爆竹管理条例.lean#L96) · [12](随州市城区燃放烟花爆竹管理条例.lean#L113) · [第 13 条 · 罚款区间](数值规则.lean#L80) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 15 条 · 条件义务](条文补录401.lean#L158) · [16](随州市城区燃放烟花爆竹管理条例.lean#L123) · [17](随州市城区燃放烟花爆竹管理条例.lean#L138) · [18](随州市城区燃放烟花爆竹管理条例.lean#L148) · [19](随州市城区燃放烟花爆竹管理条例.lean#L158) |
| [随州市府澴河流域保护条例](原文/随州市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 组织实施主体](条文补录2201.lean#L64) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 公示公开要求](条文补录2401.lean#L50) · [第 9 条 · 适应关系核对](条文补录2701.lean#L12) · [第 10 条 · 条件禁止](条文补录401.lean#L171) · [第 11 条 · 义务](行为规范001.lean#L84) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L88) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L92) · [第 20 条 · 义务](行为规范001.lean#L96) · [第 21 条 · 组织活动](条文补录1701.lean#L12) · [第 22 条 · 制定文件](条文补录1601.lean#L51) · [第 23 条 · 标准规范核对](条文补录1401.lean#L65) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [27](随州市府澴河流域保护条例.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L197) · [第 29 条 · 并列两项任务](条文补录1101.lean#L26) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 32 条 · 并列两项任务](条文补录1101.lean#L52) · [第 33 条 · 并列义务](条文补录401.lean#L210) · [第 34 条 · 并列四项任务](条文补录1101.lean#L65) · [第 35 条 · 组织开展活动](条文补录1701.lean#L25) · [第 36 条 · 加强工作](条文补录1701.lean#L38) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 38 条 · 义务](行为规范001.lean#L100) · [第 39 条 · 办理程度核对](条文补录2501.lean#L39) · [第 40 条 · 义务](行为规范001.lean#L104) · [第 41 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L108) · [第 43 条 · 义务](行为规范001.lean#L112) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 45 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 47 条 · 罚款区间](条文补录001.lean#L401) · [第 48 条 · 罚款区间](条文补录001.lean#L414) · [第 49 条 · 罚款区间](数值规则.lean#L94) · [第 50 条 · 罚款区间](条文补录001.lean#L427) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 53 条 · 何时开始施行](条文补录001.lean#L440) |
| [随州市文明行为促进条例](原文/随州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L119) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 17 条 · 制定编制主体](条文补录2201.lean#L77) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L123) · [第 21 条 · 义务](行为规范001.lean#L127) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L131) · [第 24 条 · 义务](行为规范001.lean#L135) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 义务](行为规范001.lean#L139) · [第 27 条 · 制定文件](条文补录1601.lean#L77) · [第 28 条 · 及时办理](条文补录1201.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L143) · [第 30 条 · 同句分段核对权利与权利](条文补录13001.lean#L12) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L147) · [33](随州市文明行为促进条例.lean#L11) · [第 34 条 · 鼓励事项](条文补录1501.lean#L26) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 36 条 · 罚款区间](条文补录001.lean#L453) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L466) · [第 39 条 · 罚款区间](条文补录001.lean#L479) · [第 40 条 · 罚款区间](数值规则.lean#L107) · [第 41 条 · 条件许可行为](条文补录901.lean#L90) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 何时开始施行](条文补录001.lean#L494) |
| [随州市机动车停车条例](原文/随州市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L414) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L177) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 适用语境与履行义务](条文补录14401.lean#L11) · [第 10 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L181) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [14](随州市机动车停车条例.lean#L66) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 县级以上职责](条文补录701.lean#L79) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 20 条 · 任一情形](条文补录001.lean#L568) · [21](随州市机动车停车条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L185) · [第 23 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 25 条 · 分项义务](条文补录301.lean#L430) · [第 26 条 · 分项义务](条文补录301.lean#L450) · [第 27 条 · 分项义务](条文补录301.lean#L469) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 29 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 30 条 · 制定文件](条文补录1601.lean#L103) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L124) · [32](随州市机动车停车条例.lean#L33) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 34 条 · 罚款区间](数值规则.lean#L133) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 何时开始施行](条文补录001.lean#L585) |
| [随州市电动自行车管理条例](原文/随州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L487) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L192) · [第 8 条 · 标准规范核对](条文补录1401.lean#L130) · [第 9 条 · 分项义务](条文补录301.lean#L504) · [第 10 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L30) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 15 条 · 义务](行为规范001.lean#L196) · [第 16 条 · 日数余量](条文补录001.lean#L598) · [17](随州市电动自行车管理条例.lean#L11) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 19 条 · 年满周岁](条文补录101.lean#L126) · [第 20 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 21 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 23 条 · 规定要求核对](条文补录1401.lean#L143) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 条件义务](条文补录401.lean#L249) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 30 条 · 并列两项任务](条文补录1101.lean#L78) · [第 31 条 · 但书及除外情形与一般规则](条文补录23301.lean#L24) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L138) · [33](随州市电动自行车管理条例.lean#L29) · [第 34 条 · 罚款区间](条文补录001.lean#L614) · [第 35 条 · 罚款区间](条文补录001.lean#L628) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 37 条 · 当场办理](条文补录1201.lean#L65) · [38](随州市电动自行车管理条例.lean#L44) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L143) · [40](施行日期.lean#L1) |
| [随州市矿山生态修复条例](原文/随州市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L524) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [7](随州市矿山生态修复条例.lean#L11) · [8](随州市矿山生态修复条例.lean#L24) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 10 条 · 会同办理](条文补录1201.lean#L78) · [第 11 条 · 并列行为核对](条文补录2301.lean#L82) · [第 12 条 · 阶段禁止](条文补录501.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L203) · [第 14 条 · 分句条件义务](条文补录601.lean#L170) · [第 15 条 · 并列义务](条文补录401.lean#L262) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [第 17 条 · 组织职责核对](条文补录2801.lean#L91) · [第 18 条 · 条件许可行为](条文补录901.lean#L103) · [第 19 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 21 条 · 罚款区间](条文补录001.lean#L641) · [第 22 条 · 罚款区间](数值规则.lean#L149) · [第 23 条 · 罚款区间](条文补录001.lean#L655) · [第 24 条 · 罚款区间](条文补录001.lean#L668) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 26 条 · 何时开始施行](条文补录14201.lean#L59) |
| [随州市人民代表大会及其常务委员会立法条例](原文/随州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 日数余量](条文补录001.lean#L14) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 24 条 · 提前量](条文补录101.lean#L26) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 派员职责核对](条文补录2801.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L15) · [第 30 条 · 条件许可行为](条文补录901.lean#L25) · [第 31 条 · 数量下限](条文补录101.lean#L37) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 35 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 37 条 · 过半数](条文补录101.lean#L50) · [第 38 条 · 可选决策程序](条文补录3101.lean#L68) · [第 39 条 · 期限余量](数值规则.lean#L11) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 41 条 · 主体许可行为](条文补录901.lean#L38) · [第 42 条 · 决定审批主体](条文补录2201.lean#L12) · [第 43 条 · 日数余量](条文补录001.lean#L27) · [第 44 条 · 并列行为核对](条文补录2301.lean#L26) · [第 45 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 46 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 47 条 · 日数余量](条文补录001.lean#L40) · [第 48 条 · 条件义务](条文补录401.lean#L28) · [第 49 条 · 条件义务](条文补录401.lean#L41) · [第 50 条 · 报告报送要求](条文补录2401.lean#L37) · [第 51 条 · 条件义务](条文补录401.lean#L54) · [第 52 条 · 日数余量](条文补录001.lean#L55) · [第 53 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 54 条 · 何时开始施行](条文补录14201.lean#L14) |
| [随州市住宅小区物业服务和管理条例](原文/随州市住宅小区物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 分项义务](条文补录301.lean#L57) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L68) · [第 12 条 · 村居委员会职责](条文补录701.lean#L14) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 日数余量](条文补录001.lean#L85) · [第 15 条 · 任一情形](条文补录001.lean#L102) · [第 16 条 · 分项禁止](条文补录301.lean#L79) · [第 17 条 · 日数余量](条文补录001.lean#L120) · [第 18 条 · 过半数](条文补录101.lean#L64) · [第 19 条 · 数量下限](条文补录101.lean#L79) · [第 20 条 · 日数余量](条文补录001.lean#L142) · [第 21 条 · 主体许可行为](条文补录901.lean#L51) · [第 22 条 · 日数余量](条文补录001.lean#L157) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L27) · [第 25 条 · 日数余量](条文补录001.lean#L174) · [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 28 条 · 分项义务](条文补录301.lean#L103) · [第 29 条 · 禁止行为](条文补录001.lean#L191) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 33 条 · 条件许可行为](条文补录901.lean#L64) · [第 34 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 35 条 · 数量上限](条文补录101.lean#L98) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 37 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 38 条 · 分项禁止](条文补录301.lean#L128) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [第 40 条 · 及时办理](条文补录1201.lean#L13) · [第 41 条 · 数量上限](条文补录101.lean#L111) · [第 42 条 · 并列时效核对](条文补录2301.lean#L40) · [第 43 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 44 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 45 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 46 条 · 罚款区间](条文补录001.lean#L213) · [第 47 条 · 任一情形](条文补录001.lean#L226) · [第 48 条 · 罚款区间](条文补录001.lean#L243) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L257) |
| [随州市城乡饮用水水源保护条例](原文/随州市城乡饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 义务](行为规范001.lean#L61) · [第 6 条 · 义务](行为规范001.lean#L65) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 义务](行为规范001.lean#L73) · [第 11 条 · 分项禁止](条文补录301.lean#L231) · [第 12 条 · 分项禁止](条文补录301.lean#L255) · [第 13 条 · 分项禁止](条文补录301.lean#L280) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 16 条 · 禁止](行为规范001.lean#L77) · [第 17 条 · 分项义务](条文补录301.lean#L301) · [第 18 条 · 分项义务](条文补录301.lean#L320) · [第 19 条 · 直接负责事项](条文补录801.lean#L41) · [第 20 条 · 分项义务](条文补录301.lean#L339) · [第 21 条 · 分项义务](条文补录301.lean#L359) · [第 22 条 · 条件义务](条文补录401.lean#L145) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 24 条 · 罚款区间](条文补录001.lean#L369) · [第 25 条 · 罚款区间](数值规则.lean#L64) · [第 26 条 · 罚款区间](条文补录001.lean#L386) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 29 条 · 何时开始施行](条文补录14201.lean#L31) |
| [随州市曾随文化遗址保护条例](原文/随州市曾随文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L154) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L158) · [第 8 条 · 义务](行为规范001.lean#L162) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 10 条 · 禁止行为](条文补录001.lean#L507) · [第 11 条 · 规定要求核对](条文补录1401.lean#L78) · [第 12 条 · 列举情形之一](条文补录301.lean#L395) · [第 13 条 · 日数余量](条文补录001.lean#L525) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 16 条 · 义务](行为规范001.lean#L166) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 义务](行为规范001.lean#L170) · [第 22 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 23 条 · 罚款区间](条文补录001.lean#L538) · [第 24 条 · 罚款区间](数值规则.lean#L120) · [第 25 条 · 罚款区间](条文补录001.lean#L555) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 27 条 · 何时开始施行](条文补录14201.lean#L45) |
