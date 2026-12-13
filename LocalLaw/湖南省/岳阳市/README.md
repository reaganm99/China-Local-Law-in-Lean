# 岳阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **463 条**，0 件条数待核。已开始 16 件，含 389 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [岳阳历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第十二条　符合下列条件之一且未被确定为历史文化街区的区域，市人民政府可以确定为历史风貌保护区进行保护：
> （一）历史建筑集中成片，具有一定规模的；
> （二）空间布局、景观形态、建筑形式等较完整地体现岳阳某一历史时期地域文化特点的。

[第 12 条 · 历史风貌保护区的认定裁量 · 查看 Lean 形式化](岳阳历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史风貌保护区的认定裁量。未被确定为历史文化街区的区域，达到成片历史建筑规模条件或较完整体现岳阳特定历史时期地域文化特点的，市人民政府可以认定为历史风貌保护区。 -/
def mayDesignateHistoricCharacterArea
    (historicBlock clusteredAtScale representative : Bool) : Bool :=
  !historicBlock && (clusteredAtScale || representative)

theorem historic_block_exclusion (clusteredAtScale representative : Bool) :
    mayDesignateHistoricCharacterArea true clusteredAtScale representative = false := by
  cases clusteredAtScale <;> cases representative <;> rfl

example : mayDesignateHistoricCharacterArea false false true = true := by decide
example : mayDesignateHistoricCharacterArea false false false = false := by decide
```

</details>

> 第二十六条　历史建筑的所有权人或者使用人应当合理使用建筑，负责建筑物的保养和安全防范，保持建筑的原有风貌，接受有关部门的指导、检查和监督。
> 历史建筑的维护和修缮由所有权人负责，维护和修缮应当按市住房和城乡建设部门会同文物主管部门审定的保护方案实施。

[第 26 条 · 历史建筑维护和修缮 · 查看 Lean 形式化](岳阳历史文化名城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑维护和修缮。历史建筑维护和修缮由所有权人负责，工程应当依据市住建部门会同文物主管部门审定的保护方案实施。 -/
def compliantHistoricRepair (ownerResponsible jointlyReviewedPlan followsPlan : Bool) : Bool :=
  ownerResponsible && jointlyReviewedPlan && followsPlan

theorem repair_requires_reviewed_plan (ownerResponsible followsPlan : Bool) :
    compliantHistoricRepair ownerResponsible false followsPlan = false := by
  cases ownerResponsible <;> cases followsPlan <;> rfl

example : compliantHistoricRepair true true true = true := by decide
example : compliantHistoricRepair true true false = false := by decide
```

</details>

### [岳阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B)

2024-09-30公布，自2024-12-01施行。

> 第九条　重点管理区内的养犬人携犬只外出时，应当遵守下列规定：
> （三）不得携犬只乘坐大型公共交通工具，乘坐出租类汽车等小型公共交通工具时，应当经驾驶人、同乘人员同意；

[第 9 条 · 第三项（含条首） · 查看 Lean 形式化](岳阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 前提是该犬只及携犬活动适用本项。此处只判断本项的乘车约束。
inductive Transit where
  | largePublic
  | smallPublic

def meetsTransitRule (vehicle : Transit) (driverConsents allOtherPassengersConsent : Bool) :
    Prop :=
  match vehicle with
  | .largePublic => False
  | .smallPublic => driverConsents = true ∧ allOtherPassengersConsent = true

theorem smallTransitRequiresConsent (driverConsents allOtherPassengersConsent : Bool) :
    meetsTransitRule .smallPublic driverConsents allOtherPassengersConsent ↔
      driverConsents = true ∧ allOtherPassengersConsent = true := by
  rfl

example : meetsTransitRule .smallPublic true true := ⟨rfl, rfl⟩
example : ¬ meetsTransitRule .smallPublic true false := by
  simp [meetsTransitRule]
example : ¬ meetsTransitRule .largePublic true true := by
  simp [meetsTransitRule]
```

</details>

### [岳阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第三十七条　实施本条例第三章规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。

[第 37 条 · 从重处罚裁量 · 查看 Lean 形式化](岳阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从重处罚裁量。第三章规定的不文明行为存在拒不改正或多次违反情形时，可在法定处罚幅度内从重处罚。 -/
def mayAggravate (chapterThree refuses repeated withinRange : Bool) : Bool :=
  chapterThree && (refuses || repeated) && withinRange

theorem aggravation_alternatives (refuses repeated : Bool) :
    mayAggravate true refuses repeated true = (refuses || repeated) := by
  cases refuses <;> cases repeated <;> rfl

example : mayAggravate true false true true = true := by decide
example : mayAggravate true true true false = false := by decide
```

</details>

> 第三十九条　因违反本条例规定应当受到行政罚款处罚的，违法行为人自愿参加相关社会服务，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法从轻、减轻或者免除对违法行为人的处罚。

[第 39 条 · 自愿社会服务及处罚裁量 · 查看 Lean 形式化](岳阳市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿社会服务及处罚裁量。对依本条例应受行政罚款且自愿参加相关社会服务的行为人，执法部门可安排服务，并结合完成情况依法裁量。 -/
def mayArrangeService (finedUnderRegulation volunteers : Bool) : Bool :=
  finedUnderRegulation && volunteers

def mayAdjustPenalty (finedUnderRegulation volunteers basedOnCompletion lawful : Bool) : Bool :=
  mayArrangeService finedUnderRegulation volunteers && basedOnCompletion && lawful

theorem service_requires_voluntariness (finedUnderRegulation : Bool) :
    mayArrangeService finedUnderRegulation false = false := by
  cases finedUnderRegulation <;> rfl

example : mayAdjustPenalty true true true true = true := by decide
example : mayAdjustPenalty true true false true = false := by decide
```

</details>

### [岳阳市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790)

索引公布日 2021-10-11，施行日 2021-10-11。

> 第十三条　市、县（市、区）自然资源和规划主管部门应当征求城市管理、公安机关交通管理等主管部门以及社会各界意见，综合考虑城市功能布局、土地开发建设强度、道路疏通能力等因素，科学合理确定建筑物停车设施配建标准，报同级人民政府批准后实施。
> 建筑物停车设施配建标准应当向社会公布，并根据城市交通发展和城市停车需求变化建立相应调整机制。

[第 13 条 · 停车设施配建标准实施 · 查看 Lean 形式化](岳阳市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施配建标准实施。标准的形成须征求有关部门和社会各界意见，综合考虑法定因素，实施须经同级人民政府批准。 -/
def mayImplementStandard
    (departmentsConsulted publicConsulted factorsConsidered approved : Bool) : Bool :=
  departmentsConsulted && publicConsulted && factorsConsidered && approved

theorem standard_requires_approval (d p f : Bool) :
    mayImplementStandard d p f false = false := by
  cases d <;> cases p <;> cases f <;> rfl

example : mayImplementStandard true true true true = true := by decide
example : mayImplementStandard true false true true = false := by decide
```

</details>

> 第十九条　待建工地、空闲厂区、桥下空间、边角空地等闲置场所，可以用于设置临时公共停车场，临时公共停车场的设置由城市管理主管部门会同自然资源和规划、公安机关交通管理等相关主管部门审定。

[第 19 条 · 闲置场所设置临时公共停车场 · 查看 Lean 形式化](岳阳市机动车停车条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置场所设置临时公共停车场。以闲置场所设置临时公共停车场须经城市管理主管部门会同相关主管部门审定。 -/
def maySetUpTemporaryPublicLot (idle jointlyApproved : Bool) : Bool :=
  idle && jointlyApproved

theorem temporary_lot_requires_joint_review :
    maySetUpTemporaryPublicLot true false = false := by decide

example : maySetUpTemporaryPublicLot true true = true := by decide
example : maySetUpTemporaryPublicLot false true = false := by decide
```

</details>

> 第二十条　本条例实施前已建成的住宅小区配建的停车设施不能满足业主停车需求的，在不影响通行、消防和安全且符合国家相关法律、法规强制性规定的前提下，依照《中华人民共和国民法典》相关规定经业主同意，可以利用业主共有场地设置临时停车设施。

[第 20 条 · 已建成住宅小区的临时停车设施 · 查看 Lean 形式化](岳阳市机动车停车条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成住宅小区的临时停车设施。施行前已建成的小区停车供给不足时，可在交通、消防、安全、国家强制性规定及业主同意等条件具备的情况下利用业主共有场地。 -/
def mayUseSharedSite
    (builtBeforeEffect insufficient shared clearPassage fireUnaffected safe nationalRules consent : Bool) : Bool :=
  builtBeforeEffect && insufficient && shared && clearPassage && fireUnaffected &&
    safe && nationalRules && consent

theorem shared_site_requires_owner_consent :
    mayUseSharedSite true true true true true true true false = false := by decide

example : mayUseSharedSite true true true true true true true true = true := by decide
example : mayUseSharedSite false true true true true true true true = false := by decide
```

</details>

### [岳阳市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc)

索引公布日 2026-02-03。

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [岳阳历史文化名城保护条例](原文/岳阳历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L15) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L12) · [12](岳阳历史文化名城保护条例.lean#L11) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 数量上限](条文补录101.lean#L13) · [第 21 条 · 数量上限](条文补录101.lean#L24) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [26](岳阳历史文化名城保护条例.lean#L29) · [第 27 条 · 普遍禁止](条文补录701.lean#L14) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 层级履行核对](条文补录4701.lean#L13) · [第 32 条 · 加强工作](条文补录1701.lean#L12) · [第 33 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 34 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 授权范围和办理记录](条文补录10901.lean#L12) |
| [岳阳市养犬管理条例](原文/岳阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B) | 15 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 日数余量](条文补录001.lean#L121) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 7 条 · 日数余量](条文补录001.lean#L137) · [第 8 条 · 分项义务](条文补录301.lean#L82) · [9](岳阳市养犬管理条例.lean#L11) · [第 10 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 13 条 · 罚款上限](条文补录101.lean#L74) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 15 条 · 施行日](条文补录001.lean#L153) |
| [岳阳市文明行为促进条例](原文/岳阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 19 条 · 并列三项任务](条文补录1101.lean#L117) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 21 条 · 加强工作](条文补录1701.lean#L77) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 24 条 · 村居委员会职责](条文补录701.lean#L79) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L372) · [第 28 条 · 罚款区间](条文补录001.lean#L386) · [第 29 条 · 罚款区间](条文补录001.lean#L399) · [第 30 条 · 罚款区间](条文补录001.lean#L412) · [第 31 条 · 主体许可行为](条文补录901.lean#L38) · [第 33 条 · 罚款区间](条文补录001.lean#L429) · [第 34 条 · 罚款区间](数值规则.lean#L98) · [第 35 条 · 罚款区间](条文补录001.lean#L442) · [第 36 条 · 罚款区间](条文补录001.lean#L455) · [37](岳阳市文明行为促进条例.lean#L11) · [39](岳阳市文明行为促进条例.lean#L26) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 41 条 · 另有规定转致核对](条文补录3301.lean#L96) |
| [岳阳市机动车停车条例](原文/岳阳市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 社会公开](条文补录1201.lean#L65) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [13](岳阳市机动车停车条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L154) · [第 15 条 · 条件义务](条文补录401.lean#L288) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 18 条 · 并列义务](条文补录401.lean#L301) · [19](岳阳市机动车停车条例.lean#L28) · [20](岳阳市机动车停车条例.lean#L42) · [第 21 条 · 条件禁止](条文补录401.lean#L314) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 27 条 · 制定编制主体](条文补录2201.lean#L51) · [第 28 条 · 分项义务](条文补录301.lean#L307) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 31 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [第 32 条 · 制定编制主体](条文补录2201.lean#L64) · [第 34 条 · 法律法规转致](条文补录1001.lean#L104) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 36 条 · 罚款区间](数值规则.lean#L111) · [第 37 条 · 限期指令核对](条文补录2601.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L468) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L31) |
| [岳阳市东洞庭湖国家级自然保护区条例](原文/岳阳市东洞庭湖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L41) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 组织活动](条文补录1701.lean#L25) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 12 条 · 分项义务](条文补录301.lean#L35) · [第 13 条 · 职责分工事项](条文补录801.lean#L41) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L23) · [第 20 条 · 及时办理](条文补录1201.lean#L13) · [第 21 条 · 制定编制主体](条文补录2201.lean#L12) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 列举情形之一](条文补录301.lean#L60) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 31 条 · 并列三项任务](条文补录1101.lean#L26) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 33 条 · 义务](行为规范001.lean#L27) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 36 条 · 罚款区间](条文补录001.lean#L14) · [第 37 条 · 罚款区间](条文补录001.lean#L30) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 41 条 · 施行日](条文补录001.lean#L50) |
| [岳阳市人民代表大会及其常务委员会制定地方性法规条例](原文/岳阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 派员职责核对](条文补录2801.lean#L13) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 13 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 15 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 过半数](条文补录101.lean#L35) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 决定审批主体](条文补录2201.lean#L25) · [第 21 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 阶段义务](条文补录501.lean#L28) · [第 28 条 · 征求职责核对](条文补录2801.lean#L52) · [第 29 条 · 数量下限](条文补录101.lean#L48) · [第 30 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 31 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 33 条 · 过半数](条文补录101.lean#L59) · [第 34 条 · 可选决策程序](条文补录3101.lean#L40) · [第 35 条 · 期限余量](数值规则.lean#L24) · [第 36 条 · 日数余量](条文补录001.lean#L63) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 决定审批主体](条文补录2201.lean#L38) · [第 39 条 · 日数余量](条文补录001.lean#L78) · [第 40 条 · 编制文件](条文补录1601.lean#L38) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [第 44 条 · 并列行为核对](条文补录2301.lean#L54) · [第 45 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 47 条 · 报告报送要求](条文补录2401.lean#L11) · [第 48 条 · 期间授权分支核对](条文补录3701.lean#L40) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 50 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 主体许可行为](条文补录901.lean#L12) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 53 条 · 施行日](条文补录14201.lean#L14) |
| [岳阳市住宅物业管理若干规定](原文/岳阳市住宅物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 并列三项任务](条文补录1101.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 5 条 · 可选决策程序](条文补录3101.lean#L54) · [第 6 条 · 期限余量](数值规则.lean#L37) · [第 7 条 · 并列义务](条文补录401.lean#L119) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 义务](行为规范001.lean#L41) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L49) · [第 13 条 · 罚款区间](条文补录001.lean#L91) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 15 条 · 施行日](条文补录001.lean#L108) |
| [岳阳市农村村民住房建设管理条例](原文/岳阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L56) · [第 8 条 · 期限余量](数值规则.lean#L55) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L60) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 15 条 · 任一情形](条文补录001.lean#L166) · [第 16 条 · 工作日数余量](条文补录001.lean#L186) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 工作日数余量](条文补录001.lean#L202) · [第 19 条 · 义务](行为规范001.lean#L64) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 工作日数余量](条文补录001.lean#L215) · [第 22 条 · 分句条件义务](条文补录601.lean#L40) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 并列义务](条文补录401.lean#L158) · [第 25 条 · 义务](行为规范001.lean#L68) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 28 条 · 任一情形](条文补录001.lean#L228) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 30 条 · 日数余量](条文补录001.lean#L246) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 33 条 · 施行日](条文补录14201.lean#L28) |
| [岳阳市危险货物道路运输站场管理规定](原文/岳阳市危险货物道路运输站场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce) | 10 | [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 规定要求核对](条文补录1401.lean#L26) · [第 4 条 · 主体许可行为](条文补录901.lean#L25) · [第 6 条 · 数量下限](条文补录101.lean#L91) · [第 8 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) |
| [岳阳市城市地下管线管理条例](原文/岳阳市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L75) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 10 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L83) · [第 18 条 · 条件禁止](条文补录401.lean#L197) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 20 条 · 并列四项任务](条文补录1101.lean#L52) · [第 21 条 · 分项义务](条文补录301.lean#L102) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [第 24 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 条件义务](条文补录401.lean#L210) · [第 27 条 · 义务](行为规范001.lean#L87) · [第 28 条 · 义务](行为规范001.lean#L91) · [第 29 条 · 责任转致核对](条文补录3301.lean#L54) · [第 30 条 · 罚款区间](条文补录001.lean#L259) · [第 31 条 · 罚款区间](条文补录001.lean#L272) · [第 32 条 · 罚款区间](条文补录001.lean#L285) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [34](施行日期.lean#L1) |
| [岳阳市城市规划区山体水体保护条例](原文/岳阳市城市规划区山体水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 分项义务](条文补录301.lean#L121) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 期限余量](数值规则.lean#L69) · [第 12 条 · 列举情形之一](条文补录301.lean#L140) · [第 13 条 · 义务](行为规范001.lean#L102) · [第 14 条 · 分项禁止](条文补录301.lean#L161) · [第 15 条 · 分项禁止](条文补录301.lean#L185) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 18 条 · 规划方案核对](条文补录1401.lean#L52) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 并列四项任务](条文补录1101.lean#L78) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 23 条 · 并列义务](条文补录401.lean#L249) · [第 24 条 · 义务](行为规范001.lean#L106) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) |
| [岳阳市居家养老服务条例](原文/岳阳市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L231) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 分项义务](条文补录301.lean#L253) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 8 条 · 支持事项](条文补录1501.lean#L40) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 支持事项](条文补录1501.lean#L54) · [第 11 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 支持事项](条文补录1501.lean#L68) · [第 16 条 · 义务](行为规范001.lean#L113) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 义务](行为规范001.lean#L117) · [第 19 条 · 比例下限](条文补录101.lean#L103) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L121) · [第 23 条 · 义务](行为规范001.lean#L125) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 施行日](条文补录001.lean#L298) |
| [岳阳市扬尘污染防治条例](原文/岳阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L273) · [第 3 条 · 并列行为核对](条文补录2301.lean#L82) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 并列两项任务](条文补录1101.lean#L91) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 制定文件](条文补录1601.lean#L103) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 义务](行为规范001.lean#L132) · [第 13 条 · 社会公开](条文补录1201.lean#L52) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L136) · [第 16 条 · 义务](行为规范001.lean#L140) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 清单义务适用](条文补录2001.lean#L55) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 清单义务适用](条文补录2001.lean#L83) · [第 23 条 · 并列行为核对](条文补录2301.lean#L96) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 26 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 清单义务适用](条文补录2001.lean#L97) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 30 条 · 罚款区间](条文补录001.lean#L311) · [第 31 条 · 罚款区间](条文补录001.lean#L327) · [第 32 条 · 罚款区间](数值规则.lean#L85) · [第 33 条 · 罚款区间](条文补录001.lean#L343) · [第 34 条 · 任一情形](条文补录001.lean#L356) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 37 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 38 条 · 施行日](条文补录14201.lean#L42) |
| [岳阳市政府投资建设领域反铺张浪费规定](原文/岳阳市政府投资建设领域反铺张浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931) | 12 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 普遍禁止](条文补录701.lean#L53) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 8 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 9 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 并列义务](条文补录401.lean#L262) · [第 12 条 · 机构身份与应办事项记录](条文补录14202.lean#L10) |
| [岳阳市樟树港辣椒保护条例](原文/岳阳市樟树港辣椒保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L165) · [第 5 条 · 义务](行为规范001.lean#L169) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L173) · [第 9 条 · 并列三项任务](条文补录1101.lean#L143) · [第 10 条 · 义务](行为规范001.lean#L177) · [第 11 条 · 并列三项任务](条文补录1101.lean#L156) · [第 12 条 · 鼓励事项](条文补录1501.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L181) · [第 14 条 · 罚款区间](数值规则.lean#L124) · [第 15 条 · 施行日](条文补录001.lean#L481) |
| [岳阳市铁山水库饮用水水源保护条例](原文/岳阳市铁山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 3 条 · 层级履行核对](条文补录4701.lean#L73) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 8 条 · 普遍禁止](条文补录701.lean#L92) · [第 10 条 · 禁止行为](条文补录001.lean#L494) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 并列原则核对](条文补录1401.lean#L65) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 义务](行为规范001.lean#L188) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 17 条 · 罚款区间](条文补录001.lean#L513) · [第 18 条 · 罚款区间](条文补录001.lean#L526) · [第 19 条 · 罚款区间](数值规则.lean#L139) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 22 条 · 施行日](条文补录001.lean#L539) |
