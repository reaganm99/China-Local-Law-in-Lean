# 成都市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 90 件**　共归档 90 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 3,984 / 3,984 个可计条号，其中 3,900 条涉及具体规则，另有 84 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [成都市《中华人民共和国河道管理条例》实施办法](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f)

索引公布日 2021-09-30，施行日 2021-11-01。

> 第一条　为了加强河道管理，保障防洪安全与抗旱需要，改善河道生态环境，弘扬水文化，发挥江河湖泊的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国长江保护法》《中华人民共和国河道管理条例》等法律法规，结合成都市实际，制定本实施办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。依条文列举目的 -/
/- 目的编号：0 河道管理、1 防洪安全与抗旱、2 改善河道生态、3 弘扬水文化、4 发挥江河湖泊综合效益。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3 || objective == 4

theorem statutoryPurposeRule : ∀ objective : Fin 5, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 5 = false := by decide
```

</details>

> 第八条　本市行政区域内的河道实行按水系统一管理和分级管理相结合的原则。除岷江、沱江干流和都江堰河系的蒲阳河（含清白江）、柏条河（含毗河）、走马河（含清水河）、江安河、沙沟河、黑石河等省管河道外，湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江和中心城区的沙河、干河、磨底河、沙河排洪河、西郊河、饮马河、浣花溪、金牛支渠、二道河、石牛堰等为市管河道；其余河道为区（市）县管河道。

[第 8 条 · 管理级别 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理级别。省管河道优先归省，列明的其他市管河道归市，其余由区（市）县管理 -/
/- 2 省管，1 市管，0 区（市）县管。 -/
def riverAuthority (provincial listedMunicipal : Bool) : Nat := if provincial then 2 else if listedMunicipal then 1 else 0

theorem riverAuthorityRule (listedMunicipal : Bool) : riverAuthority true listedMunicipal = 2 := by rfl

example : riverAuthority false true = 1 := by decide
example : riverAuthority false false = 0 := by decide
```

</details>

> 第九条　市和区（市）县人民政府应当按照相关法律法规确定的标准，依法划定河道两侧管理范围和保护范围，应当与国土空间规划相关管控要求、城市规划蓝线相协调；并履行分级管理职责，设置相应的保护标识。划定的河道管理范围和保护范围，应当由本级人民政府统一备案，划定结果向社会公布。
> 有堤防的河段，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防和护堤地。具体管理范围按照下列规定划定:
> （一）岷江干流（含金马河）、沱江干流为堤防外坡脚以外三十米以内，堤防外无坡脚的为堤顶以外三十米以内。
> （二）湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江（锦江、青羊、金牛、武侯、成华等五城区段除外）为堤防外坡脚以外二十米以内，堤防外无坡脚的为堤顶以外二十米以内。
> （三）五城区段河道管理范围：锦江为堤防外坡脚十六米以内；沙河、干河为堤防外坡脚十二米以内；沙河排洪河为堤防外坡脚以外十米以内；西郊河、饮马河、磨底河、浣花溪、金牛支渠、二道河、石牛堰为堤防外坡脚以外五米以内。堤防外无坡脚的按上述距离由堤顶向外划定管理范围。
> （四）其余河道为堤防外坡脚以外十米以内，无堤防外坡脚为堤顶以外十米以内。
> 无堤防的河段，其管理范围根据历史最高洪水位或者设计洪水位确定。

[第 9 条 · 有堤河段外侧管理宽度 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有堤河段外侧管理宽度。按原文河段分组确定有堤河段外侧管理宽度，按外坡脚或缺少外坡脚时的堤顶起算 -/
inductive LeveeReach where
  | mainStem | listedOutside | urbanJin | urbanShaOrGan | urbanFloodChannel | urbanSmall | other
def leveeWidth (reach : LeveeReach) : Nat :=
  match reach with
  | .mainStem => 30
  | .listedOutside => 20
  | .urbanJin => 16
  | .urbanShaOrGan => 12
  | .urbanSmall => 5
  | .urbanFloodChannel | .other => 10

theorem leveeWidthRule : leveeWidth .mainStem = 30 := by rfl

example : leveeWidth .urbanShaOrGan = 12 := by decide
example : leveeWidth .urbanSmall ≠ 10 := by decide
```

</details>

> 第十条　河道保护范围应当按照下列规定确定：
> （一）岷江干流（含金马河）、沱江干流为河道管理范围以外一百米以内；
> （二）湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江（五城区段除外）为河道管理范围以外五十米以内；
> （三）其余河道为河道管理范围以外不小于二十米。

[第 10 条 · 保护宽度 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护宽度。以管理范围外侧宽度计，干流一百米以内，列明普通河段五十米以内，其余至少二十米 -/
inductive ProtectionReach where
  | mainStem | listed | other
def protectionWidth (reach : ProtectionReach) (width : Nat) : Bool :=
  match reach with
  | .mainStem => width ≤ 100
  | .listed => width ≤ 50
  | .other => 20 ≤ width

theorem protectionWidthRule : protectionWidth .other 20 = true := by decide

example : protectionWidth .listed 50 = true := by decide
example : protectionWidth .mainStem 101 = false := by decide
```

</details>

> 第十五条　作为区（市）县边界的河道，或者跨区（市）县的河道，未经有关各方达成协议或者共同的上一级水行政主管部门批准，禁止单方面修建排水、阻水、引水、蓄水工程以及河道整治工程。

[第 15 条 · 单方面工程禁止 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单方面工程禁止。边界或跨区河道的列明工程，在无各方协议及共同上一级主管部门批准时不得单方修建 -/
def unilateralWorkProhibited (crossDistrict coveredWork unilateral agreement approval : Bool) : Bool := crossDistrict && coveredWork && unilateral && !agreement && !approval

theorem unilateralWorkProhibitedRule   : unilateralWorkProhibited true true true false false = true := by simp [unilateralWorkProhibited, *]

example : unilateralWorkProhibited true true true false false = true := by decide
example : unilateralWorkProhibited true true true false true = false := by decide
```

</details>

> 第二十五条　凡对堤防、护岸和其他水工程设施造成损坏、河道淤积的，由责任者负责修复、清淤或者承担相应费用。

[第 25 条 · 损害责任 · 查看 Lean 形式化](成都市《中华人民共和国河道管理条例》实施办法.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损害责任。对所列水工程设施造成损坏或者造成淤积的责任者，承担修复、清淤或者相应费用 -/
def remedyRequired (damage silting : Bool) : Bool := damage || silting

theorem remedyRequiredRule (silting : Bool)  : remedyRequired true silting = true := by simp [remedyRequired, *]

example : remedyRequired false true = true := by decide
example : remedyRequired false false = false := by decide
```

</details>

### [成都市《中华人民共和国渔业法》实施办法](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十七条　市和区（市）县渔业行政主管部门所属的水生动物防疫检疫机构负责水生动物的防疫、检疫工作，防止疾病的侵害和传播。

[第 17 条 · 水生动物防疫检疫的行政职责 · 查看 Lean 形式化](成都市《中华人民共和国渔业法》实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水生动物防疫检疫的行政职责。由市区市县渔业主管部门所属机构负责防疫检疫 -/
def aquaticAnimalAgencyAuthority (affiliatedToMunicipalOrCountyFisheryAuthority aquaticAnimal preventionResponsibility quarantineResponsibility : Bool) : Bool :=
  affiliatedToMunicipalOrCountyFisheryAuthority && aquaticAnimal && (preventionResponsibility || quarantineResponsibility)

theorem aquaticAnimalAgencyAuthorityBoundary :
    aquaticAnimalAgencyAuthority true true true true = true ∧ aquaticAnimalAgencyAuthority true false true true = false := by decide

example : aquaticAnimalAgencyAuthority true true true true = true := by decide
example : aquaticAnimalAgencyAuthority true false true true = false := by decide
```

</details>

### [成都市《中华人民共和国献血法》实施办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e)

国家库快照版本 4028abcc612777930161288700963e7e。

> 第一条　为保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会文明进步，根据《中华人民共和国献血法》等法律、法规，结合成都市实际，制定本实施办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。依条文列举目的 -/
/- 目的编号：0 保障临床用血需要和安全、1 保障献血者和用血者健康、2 弘扬人道主义、3 促进文明进步。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3

theorem statutoryPurposeRule : ∀ objective : Fin 4, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 4 = false := by decide
```

</details>

> 第二条　本市行政区域内的献血、采血、供血、临床用血等活动，应当遵守本实施办法。

[第 2 条 · 地域及活动范围 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动范围。本市发生的列明活动适用本办法 -/
def coveredActivity (inCity bloodService : Bool) : Bool := inCity && bloodService

theorem coveredActivityRule   : coveredActivity true true = true := by simp [coveredActivity, *]

example : coveredActivity true true = true := by decide
example : coveredActivity false true = false := by decide
```

</details>

> 第五条　市和区（市）县卫生行政管理部门主管本行政区域内的无偿献血工作。对本行政区域内的采供血、临床用血和采供血机构进行监督管理。
> 市卫生行政管理部门应当按照全市采供血统一规划要求，在区（市）县人民医院设置储血点。
> 区（市）县卫生行政管理部门应当对本行政区域内的储血点工作运行给予经费保障。
> 财政、规划、建设、公安、交通、城管、教育等有关部门应当在各自的职权范围内，配合卫生行政管理部门做好献血工作。

[第 5 条 · 储血点经费保障 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 储血点经费保障。区（市）县卫生行政管理部门对本区内储血点的工作运行提供经费保障 -/
def localFundingDuty (districtHealthOffice localStorageOperation : Bool) : Bool := districtHealthOffice && localStorageOperation

theorem localFundingDutyRule   : localFundingDuty true true = true := by simp [localFundingDuty, *]

example : localFundingDuty true true = true := by decide
example : localFundingDuty true false = false := by decide
```

</details>

> 第九条　健康适龄公民可凭本人居民身份证等有效证件，参加无偿献血。
> 公民无偿献血后，由市血液中心发给国务院卫生行政管理部门统一制作的《无偿献血证》。
> 任何单位和个人不得非法组织他人出卖血液，不得雇用他人或者冒名献血，不得伪造、转让、租借、涂改《无偿献血证》。

[第 9 条 · 献血证发放 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血证发放。公民完成无偿献血后，由市血液中心发放统一制作的无偿献血证 -/
def certificateDuty (center completedDonation : Bool) : Bool := center && completedDonation

theorem certificateDutyRule   : certificateDuty true true = true := by simp [certificateDuty, *]

example : certificateDuty true true = true := by decide
example : certificateDuty true false = false := by decide
```

</details>

> 第十条　按国家现行规定，公民一次献血量为二百毫升至四百毫升。公民可自愿多次献血，两次献血间隔时间不得少于六个月。

[第 10 条 · 第二句法定条件 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句法定条件。重复献血出于自愿，两次的法定间隔不少于六个月。 -/
def voluntaryRepeatDonationEligible10 (voluntary : Bool) (monthsSinceLastDonation : Nat) : Bool :=
  voluntary && decide (6 ≤ monthsSinceLastDonation)
theorem repeatDonationInterval10 : voluntaryRepeatDonationEligible10 true 6 = true := by decide
example : voluntaryRepeatDonationEligible10 true 5 = false := by decide
example : voluntaryRepeatDonationEligible10 false 6 = false := by decide
```

</details>

> 第十二条　临床用血按照国家和省有关规定缴纳血液采集、分离、检验和储存等费用。

[第 12 条 · 临床用血收费 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血收费。临床用血依国家和省相关规定缴纳规定费用 -/
def clinicalCharge (clinicalUse prescribedCharge : Bool) : Bool := clinicalUse && prescribedCharge

theorem clinicalChargeRule   : clinicalCharge true true = true := by simp [clinicalCharge, *]

example : clinicalCharge true true = true := by decide
example : clinicalCharge false true = false := by decide
```

</details>

> 第十四条　公民在本市临床用血实行先收费再按本实施办法规定退费的办法。符合本实施办法第十三条规定条件的公民在医院用血出院后，凭《无偿献血证》和《居民身份证》或者能证明与献血者有家庭成员关系的有效证件或者证明，以及医院用血申请表的原件、医院住院（含门诊）费用结算票据的有效凭证办理优惠待遇。

[第 14 条 · 退费材料 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退费材料。先收费，符合第十三条条件且出院后，提交献血证、身份证明或关系证明、申请表原件、有效结算票据 -/
def refundMaterialsComplete (eligible discharged certificate identityOrKinship originalApplication receipt : Bool) : Bool := eligible && discharged && certificate && identityOrKinship && originalApplication && receipt

theorem refundMaterialsCompleteRule   : refundMaterialsComplete true true true true true true = true := by simp [refundMaterialsComplete, *]

example : refundMaterialsComplete true true true true true true = true := by decide
example : refundMaterialsComplete true true true true false true = false := by decide
```

</details>

> 第十六条　无偿献血的血液应当用于临床救治病人，不得买卖和转让。科研用血和特殊需要用血，应当报省级卫生行政管理部门批准。

[第 16 条 · 科研及特殊需要审批 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研及特殊需要审批。科研或特殊需要用血应报省级卫生行政管理部门批准 -/
def provincialApprovalRequired (research specialNeed : Bool) : Bool := research || specialNeed

theorem provincialApprovalRequiredRule (specialNeed : Bool)  : provincialApprovalRequired true specialNeed = true := by simp [provincialApprovalRequired, *]

example : provincialApprovalRequired false true = true := by decide
example : provincialApprovalRequired false false = false := by decide
```

</details>

> 第十七条　医疗机构违反本实施办法第十五条规定，由市或者区（市）县卫生行政管理部门责令改正;给患者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。

[第 17 条 · 医疗机构责令改正 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构责令改正。医疗机构违反第十五条时由有管辖权的卫生行政管理部门责令改正 -/
def correctionRequired (medicalInstitution violatedArticle15 : Bool) : Bool := medicalInstitution && violatedArticle15

theorem correctionRequiredRule   : correctionRequired true true = true := by simp [correctionRequired, *]

example : correctionRequired true true = true := by decide
example : correctionRequired true false = false := by decide
```

</details>

> 第二十条　市血液中心违反国家有关操作规程和制度采集血液，由市或者区（市）县卫生行政管理部门责令改正，依法给予行政处罚;给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。

[第 20 条 · 血液中心行政处理 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血液中心行政处理。市血液中心存在违反国家规定的采集行为时，由卫生行政管理部门责令改正并依法给予行政处罚 -/
def centerSanctionRequired (cityBloodCenter violatedCollectionRules : Bool) : Bool := cityBloodCenter && violatedCollectionRules

theorem centerSanctionRequiredRule   : centerSanctionRequired true true = true := by simp [centerSanctionRequired, *]

example : centerSanctionRequired true true = true := by decide
example : centerSanctionRequired true false = false := by decide
```

</details>

> 第二十一条　市血液中心违反本实施办法规定，向医疗机构提供的血液不符合国家规定标准的，由市或者区（市）县卫生行政管理部门责令改正;情节严重，造成经血液途径的疾病传播或者有传播严重危险的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;构成犯罪的，依法追究刑事责任。

[第 21 条 · 不合规供血责令改正 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不合规供血责令改正。市血液中心向医疗机构提供不符合国家规定标准的血液时，由卫生行政管理部门责令改正 -/
def supplyCorrectionRequired (cityBloodCenter suppliedMedicalInstitution noncompliant : Bool) : Bool := cityBloodCenter && suppliedMedicalInstitution && noncompliant

theorem supplyCorrectionRequiredRule   : supplyCorrectionRequired true true true = true := by simp [supplyCorrectionRequired, *]

example : supplyCorrectionRequired true true true = true := by decide
example : supplyCorrectionRequired true false true = false := by decide
```

</details>

> 第二十三条　非本市户籍的居民及港、澳、台同胞，归国华侨，外籍人员在本市参加无偿献血和医疗用血的，参照本实施办法相关条款执行。

[第 23 条 · 参照执行 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行。所列非本市户籍等人员在本市参加所列活动时参照相关条款 -/
def appliesByReference (listedPerson inCity listedActivity : Bool) : Bool := listedPerson && inCity && listedActivity

theorem appliesByReferenceRule   : appliesByReference true true true = true := by simp [appliesByReference, *]

example : appliesByReference true true true = true := by decide
example : appliesByReference true false true = false := by decide
```

</details>

> 第二十四条　本实施办法自2011年6月14日起施行。

[第 24 条 · 施行日期 · 查看 Lean 形式化](成都市《中华人民共和国献血法》实施办法.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。2011年6月14日起施行，以八位年月日整数比较日期下界 -/
def archiveStart (yyyymmdd : Nat) : Bool := 20110614 ≤ yyyymmdd

theorem archiveStartRule : archiveStart 20110614 = true := by decide

example : archiveStart 20110615 = true := by decide
example : archiveStart 20110613 = false := by decide
```

</details>

### [成都市人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e)

索引公布日 2023-12-05，施行日 2023-12-05。

> 第六条　根据市监察委员会主任的提名，市人大常委会任免市监察委员会副主任、委员。

[第 6 条 · 市监察委员会副主任和委员的任免 · 查看 Lean 形式化](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市监察委员会副主任和委员的任免。采用主任提名和市人大常委会任免作为两项条件。 -/
inductive SupervisionOffice where
  | deputyDirector | member

def supervisionAppointmentProcedure (_ : SupervisionOffice)
    (nominatedByDirector decidedByStandingCommittee : Bool) : Bool :=
  nominatedByDirector && decidedByStandingCommittee

theorem supervisionAppointmentProcedure_iff (office : SupervisionOffice) (nomination decision : Bool) :
    supervisionAppointmentProcedure office nomination decision = true ↔ nomination = true ∧ decision = true := by
  simp [supervisionAppointmentProcedure, Bool.and_eq_true]

example : supervisionAppointmentProcedure .deputyDirector true true = true := rfl
example : supervisionAppointmentProcedure .member false true = false := rfl
```

</details>

> 第七条　根据市中级人民法院院长的提名，市人大常委会任免市中级人民法院副院长、审判委员会委员、庭长、副庭长、审判员。
> 根据市中级人民法院院长的提名，市人大常委会任免经批准设立的相关人民法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员。

[第 7 条 · 人民法院相关职务任免 · 查看 Lean 形式化](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民法院相关职务任免。市中级人民法院与经批准设立的相关人民法院均适用市中级人民法院院长提名和市人大常委会任免。院长一职列入后者的范围。 -/
inductive CourtCategory where
  | intermediate | related
  deriving DecidableEq

inductive CourtOffice where
  | president | vicePresident | adjudicationCommitteeMember | divisionChief | deputyDivisionChief | judge
  deriving DecidableEq

def courtAppointmentProcedure (court : CourtCategory) (office : CourtOffice)
    (establishmentApproved nominatedByIntermediatePresident decidedByStandingCommittee : Bool) : Bool :=
  let covered := match court, office with
    | .intermediate, .president => false
    | .intermediate, _ => true
    | .related, _ => establishmentApproved
  covered && nominatedByIntermediatePresident && decidedByStandingCommittee

theorem intermediateCourtPresidentOutsideArticle (approved nominated decided : Bool) :
    courtAppointmentProcedure .intermediate .president approved nominated decided = false := by
  cases nominated <;> cases decided <;> rfl

example : courtAppointmentProcedure .intermediate .judge false true true = true := rfl
example : courtAppointmentProcedure .related .president true true true = true := rfl
example : courtAppointmentProcedure .related .president false true true = false := rfl
```

</details>

> 第二十一条　由市人大常委会任免和决定接受辞职、撤销职务的人员，其任职离职时间以常委会会议通过的时间为准。

[第 21 条 · 任职和离职时点 · 查看 Lean 形式化](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任职和离职时点。对市人大常委会通过的任命、免职、接受辞职和撤销职务事项，以会议通过时点为准。自然数表示抽象时间。 -/
inductive OfficeDecision where
  | appointment | removal | acceptanceOfResignation | revocationOfOffice

def effectiveOfficeTime (_ : OfficeDecision) (meetingPassageTime claimedTime : Nat) : Bool :=
  decide (claimedTime = meetingPassageTime)

theorem effectiveOfficeTime_iff (decision : OfficeDecision) (passage claimed : Nat) :
    effectiveOfficeTime decision passage claimed = true ↔ claimed = passage := by
  simp [effectiveOfficeTime]

example : effectiveOfficeTime .appointment 20 20 = true := rfl
example : effectiveOfficeTime .acceptanceOfResignation 20 21 = false := rfl
```

</details>

> 第二十八条　根据区（市）县人大常委会的报请，市人大常委会批准撤换区（市）县人民法院院长。
> 根据市人民检察院检察长的提请，市人大常委会批准罢免区（市）县人民检察院检察长的职务。

[第 28 条 · 区（市）县法院院长撤换与检察院检察长罢免 · 查看 Lean 形式化](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区（市）县法院院长撤换与检察院检察长罢免。法院院长撤换由区（市）县人大常委会报请，检察长罢免由市检察院检察长提请，两类事项均由市人大常委会批准。 -/
inductive LocalOfficeRemoval where
  | replacementOfCourtPresident | dismissalOfChiefProcurator

def localOfficeRemovalProcedure (action : LocalOfficeRemoval)
    (requestedByLocalStandingCommittee proposedByMunicipalChiefProcurator approvedByMunicipalStandingCommittee : Bool) : Bool :=
  let properRequest := match action with
    | .replacementOfCourtPresident => requestedByLocalStandingCommittee
    | .dismissalOfChiefProcurator => proposedByMunicipalChiefProcurator
  properRequest && approvedByMunicipalStandingCommittee

theorem procuratorRemovalProcedure_iff (localRequest proposal approval : Bool) :
    localOfficeRemovalProcedure .dismissalOfChiefProcurator localRequest proposal approval = true ↔
      proposal = true ∧ approval = true := by
  simp [localOfficeRemovalProcedure, Bool.and_eq_true]

example : localOfficeRemovalProcedure .replacementOfCourtPresident true false true = true := rfl
example : localOfficeRemovalProcedure .dismissalOfChiefProcurator true false true = false := rfl
```

</details>

### [成都市人民代表大会常务委员会执法检查条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2)

施行日 2014-01-01。

> 第一条　为了增强监督工作实效，保证法律、法规在本市行政区域内的遵守和执行，根据《中华人民共和国各级人民代表大会常务委员会监督法》和《四川省\<中华人民共和国各级人民代表大会常务委员会监督法\>实施办法》的相关规定，结合成都市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。依条文列举目的 -/
/- 目的编号：0 增强监督工作实效、1 保证法律和法规在本市遵守及执行。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1

theorem statutoryPurposeRule : ∀ objective : Fin 2, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 2 = false := by decide
```

</details>

> 第二条　市人民代表大会常务委员会（以下简称市人大常委会）每年选择若干关系本市改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对法律、法规的实施情况，组织执法检查。

[第 2 条 · 检查议题 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查议题。从事关改革发展稳定大局和群众切身利益且社会普遍关注的重大问题中选取年度检查议题 -/
def inspectionTopic (major citywideInterest publicConcern : Bool) : Bool := major && citywideInterest && publicConcern

theorem inspectionTopicRule   : inspectionTopic true true true = true := by simp [inspectionTopic, *]

example : inspectionTopic true true true = true := by decide
example : inspectionTopic true true false = false := by decide
```

</details>

> 第五条　市人大常委会组织执法检查组开展执法检查工作。
> 市人民代表大会有关专门委员会或者市人大常委会有关工作机构（以下简称市人大专门委员会或者常委会工作机构）具体负责执法检查的组织实施工作。
> 本市其他国家机关和社会团体、企业事业单位、个人应当配合执法检查工作，并提供必要协助。
> 2.  计划

[第 5 条 · 配合检查 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配合检查。本市机关、组织及个人应当配合执法检查并提供必要协助 -/
def cooperationRequired (localCoveredParty lawfulInspection : Bool) : Bool := localCoveredParty && lawfulInspection

theorem cooperationRequiredRule   : cooperationRequired true true = true := by simp [cooperationRequired, *]

example : cooperationRequired true true = true := by decide
example : cooperationRequired false true = false := by decide
```

</details>

> 第九条　年度执法检查计划经主任会议通过或者调整后，由市人大常委会办公厅印发常委会组成人员、有关专门委员会和常委会工作机构，以书面形式通知市人民政府及相关部门或者市人民法院、市人民检察院，通报市人大代表，并通过市人大常委会门户网站和其他新闻媒体向社会公布。
> 市人大常委会向市人民代表大会报告工作时，应当报告执法检查计划的执行情况。
> 3.  实施

[第 9 条 · 计划印发和公布 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划印发和公布。主任会议通过或调整年度计划后，办公厅依条文印发、书面通知、通报并公布 -/
def releasePlan (annualPlan approved adjusted : Bool) : Bool := annualPlan && (approved || adjusted)

theorem releasePlanRule (adjusted : Bool)  : releasePlan true true adjusted = true := by simp [releasePlan, *]

example : releasePlan true false true = true := by decide
example : releasePlan true false false = false := by decide
```

</details>

> 第十六条　市人大常委会可以委托区（市）县人大常委会对相关法律、法规在其行政区域内的实施情况进行检查。
> 受委托的区（市）县人大常委会应当对相关法律、法规的实施情况进行检查，并提出执法检查报告，报送市人大常委会。
> 4.  审议

[第 16 条 · 受托检查与报告 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托检查与报告。区（市）县人大常委会接受市人大常委会委托后应检查并提出报告报送委托机关 -/
def inspectionReportDue (districtStandingCommittee delegated : Bool) : Bool := districtStandingCommittee && delegated

theorem inspectionReportDueRule   : inspectionReportDue true true = true := by simp [inspectionReportDue, *]

example : inspectionReportDue true true = true := by decide
example : inspectionReportDue true false = false := by decide
```

</details>

> 第二十四条　下列文件材料，由市人大常委会办公厅向市人民代表大会代表通报并依法向社会公布：
> （一）执法检查报告；
> （二）审议意见书以及研究处理情况报告；
> （三）市人大常委会作出的决议、决定以及执行情况报告。

[第 24 条 · 通报及公布材料 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通报及公布材料。执法检查报告、审议意见及处理报告、常委会决定及执行报告均须通报代表并依法公布 -/
inductive InspectionDocument where
  | inspection | deliberation | response | resolution | implementation | other
def publishToRepresentativesAndPublic (document : InspectionDocument) : Bool :=
  match document with
  | .inspection | .deliberation | .response | .resolution | .implementation => true
  | .other => false

theorem publishToRepresentativesAndPublicRule : publishToRepresentativesAndPublic .inspection = true := by rfl

example : publishToRepresentativesAndPublic .implementation = true := by decide
example : publishToRepresentativesAndPublic .other = false := by decide
```

</details>

> 第二十五条　违反本条例规定，有下列情形之一的，给予通报批评、责令限期改正；逾期不改正的，责成有关机关对责任人员给予行政处分：
> （一）无正当理由未提交或者未按规定期限提交审议意见书研究处理情况报告的；
> （二）未按照市人大常委会决议、决定规定的内容和时限报告决议、决定执行情况的；
> （三）拒绝、阻碍或者干扰执法检查的。
> 违反本条例规定，拒不执行市人大常委会决议、决定的，责成责任机关及其负责人作出书面检查，责成有关机关对责任人员给予行政处分。
> 5.  附 则

[第 25 条 · 逾期不改的责任 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改的责任。存在第一款所列违规情形且逾期不改正的，责成有关机关对责任人员给予行政处分 -/
def disciplineForUncorrectedViolation (listedViolation missedCorrectionDeadline : Bool) : Bool := listedViolation && missedCorrectionDeadline

theorem disciplineForUncorrectedViolationRule   : disciplineForUncorrectedViolation true true = true := by simp [disciplineForUncorrectedViolation, *]

example : disciplineForUncorrectedViolation true true = true := by decide
example : disciplineForUncorrectedViolation true false = false := by decide
```

</details>

> 第二十六条　市人大常委会受上级人大常委会委托，对相关法律、法规在本市行政区域内的实施情况进行检查的，按照本条例第三、四章的规定执行，上级人大常委会另有不同要求的除外。

[第 26 条 · 执行程序 · 查看 Lean 形式化](成都市人民代表大会常务委员会执法检查条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行程序。市人大常委会接受上级委托开展检查且上级无不同要求，按第三、四章执行 -/
def applyLocalProcedure (upperDelegation differentRequirements : Bool) : Bool := upperDelegation && !differentRequirements

theorem applyLocalProcedureRule   : applyLocalProcedure true false = true := by simp [applyLocalProcedure, *]

example : applyLocalProcedure true false = true := by decide
example : applyLocalProcedure true true = false := by decide
```

</details>

### [成都市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb)

索引公布日 2025-06-04，施行日 2025-06-04。

> 第六十一条　本市依托“互联网+监管”系统，推进各部门监管业务协同开展，推行远程监管、移动监管、预警防控等非现场监管，加强监管信息的归集、共享和应用，为开展“双随机、一公开”监管、重点监管、信用监管、协同监管等提供支撑，实现事前、事中、事后监管相结合，防范化解苗头性和跨行业、跨区域风险。

[第 61 条 · 政务监管协同和信息归集共享 · 查看 Lean 形式化](成都市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务监管协同和信息归集共享。本市基于监管系统推进部门协同及依法共享，支撑条列监管方式 -/
def businessOversightCoordination (municipalOversight crossDepartmentCoordination aggregatesAndSharesInformation supportsListedOversight : Bool) : Bool :=
  municipalOversight && crossDepartmentCoordination && aggregatesAndSharesInformation && supportsListedOversight

theorem businessOversightCoordinationBoundary :
    businessOversightCoordination true true true true = true ∧ businessOversightCoordination true true true false = false := by decide

example : businessOversightCoordination true true true true = true := by decide
example : businessOversightCoordination true true true false = false := by decide
```

</details>

### [成都市供水管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5)

2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准。

> 第三十三条　供水单位不得擅自停止供水。
> 因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
> 因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
> 供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。

[第 33 条 · 第三款第二句 · 查看 Lean 形式化](成都市供水管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega
```

</details>

### [成都市公共厕所管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5)

索引公布日 2022-07-29，施行日 2022-12-01。

> 第三十条　城市管理综合行政执法部门及有关行政执法机关，按照各自职责对违反本条例的行为实施行政处罚。

[第 30 条 · 公共厕所违法行政处罚部门 · 查看 Lean 形式化](成都市公共厕所管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共厕所违法行政处罚部门。城管综合执法及其他机关按职责处罚条例违法行为 -/
def publicToiletAdministrativePenaltyCompetence (urbanManagementEnforcement otherCompetentAuthority withinAssignedDuties violationOfRegulation : Bool) : Bool :=
  (urbanManagementEnforcement || otherCompetentAuthority) && withinAssignedDuties && violationOfRegulation

theorem publicToiletAdministrativePenaltyCompetenceBoundary :
    publicToiletAdministrativePenaltyCompetence true true true true = true ∧ publicToiletAdministrativePenaltyCompetence true true true false = false := by decide

example : publicToiletAdministrativePenaltyCompetence true true true true = true := by decide
example : publicToiletAdministrativePenaltyCompetence true true true false = false := by decide
```

</details>

### [成都市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31)

索引公布日 2022-10-25，施行日 2023-01-01。

> 第一条　为了减少吸烟造成的危害，维护公众健康权益，创造良好公共环境，提高城市文明水平，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规，结合成都市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。依条文列举目的 -/
/- 目的编号：0 减少吸烟危害、1 维护公众健康权益、2 创造良好公共环境、3 提高文明水平。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3

theorem statutoryPurposeRule : ∀ objective : Fin 4, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 4 = false := by decide
```

</details>

> 第五条　市和区（市）县卫生健康主管部门在本级人民政府领导下，组织协调、监督管理公共场所控制吸烟工作。
> 市和区（市）县教育、民政、人力资源和社会保障、住建、城市管理、交通运输、公园城市、商务、文广旅、市场监管、体育、机关事务、烟草专卖等部门在各自职责范围内做好本行业公共场所控制吸烟监督管理工作。

[第 5 条 · 行业监管分工 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业监管分工。列明部门在本级及其职责范围内承担本行业公共场所控烟监督管理 -/
def sectorDuty (listedDepartment withinSector : Bool) : Bool := listedDepartment && withinSector

theorem sectorDutyRule   : sectorDuty true true = true := by simp [sectorDuty, *]

example : sectorDuty true true = true := by decide
example : sectorDuty true false = false := by decide
```

</details>

> 第十条　国家机关、医疗卫生机构以及为未成年人提供教育、教学、活动和服务的场所内不得销售烟草制品（含电子烟等新型烟草制品，下同）。
> 禁止利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品。

[第 10 条 · 烟草销售禁止 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟草销售禁止。在列明场所销售烟草制品，或者以自动售货形式销售或变相销售烟草制品的，属于禁止情形 -/
def tobaccoSaleProhibited (tobacco coveredVenue automated : Bool) : Bool := tobacco && (coveredVenue || automated)

theorem tobaccoSaleProhibitedRule (automated : Bool)  : tobaccoSaleProhibited true true automated = true := by simp [tobaccoSaleProhibited, *]

example : tobaccoSaleProhibited true false true = true := by decide
example : tobaccoSaleProhibited true false false = false := by decide
```

</details>

> 第十七条　控制吸烟工作的监督管理按照下列规定实施：
> （一）教育、人力资源和社会保障部门按照各自职责负责学校、托儿所、幼儿园和文化教育、职业技能培训机构的控制吸烟监督管理工作；
> （二）民政部门负责社会福利机构、养老机构、未成年人救助保护机构及其作为主管部门的社会组织的控制吸烟监督管理工作；
> （三）交通运输部门负责客运汽车、城市轨道交通等公共交通工具、车站以及相关公共场所的控制吸烟监督管理工作；
> （四）公园城市部门负责公园、园林等场所的控制吸烟监督管理工作；
> （五）市场监督管理部门负责餐饮服务、商品批发零售、药品批发零售等公共场所内的控制吸烟监督管理工作，并加强烟草广告监督管理；
> （六）商务部门负责商业综合体、商场、超市、农贸市场、按摩保健、洗浴、足浴等场所的控制吸烟监督管理工作；
> （七）文广旅部门负责文化、营业性娱乐场所、宾馆、旅店、互联网上网服务营业场所、旅游、文博单位以及其职责范围内有关场所的控制吸烟监督管理工作；
> （八）体育部门负责运动、健身等公共体育场所的控制吸烟监督管理工作；
> （九）住建部门负责写字楼、商住楼等物业服务区域内的控制吸烟监督管理工作；
> （十）城市管理部门负责其管辖范围内公共场所的控制吸烟监督管理工作；
> （十一）机关事务管理部门负责其管理范围内国家机关办公场所的控制吸烟监督管理工作；
> （十二）烟草专卖部门负责烟草销售场所的控制吸烟监督管理工作；
> （十三）卫生健康主管部门负责对各类医疗卫生机构，以及本款第一项至第十二项规定以外其他公共场所的控制吸烟监督管理工作。
> 本条例规定的行政处罚事项，纳入综合行政执法的，由综合行政执法部门负责实施。

[第 17 条 · 控烟行政处罚实施 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控烟行政处罚实施。处罚事项纳入综合行政执法时由综合行政执法部门实施 -/
def penaltyOffice (consolidated : Bool) : Option String :=
  if consolidated then some "综合行政执法部门" else none

theorem penaltyOfficeRule : penaltyOffice true = some "综合行政执法部门" := by rfl

example : (penaltyOffice true).isSome = true := by decide
example : penaltyOffice false = none := by decide
```

</details>

> 第十八条　12345政务服务热线受理有关公共场所控制吸烟的投诉举报，并按照权限转交有关部门及时处理。

[第 18 条 · 投诉举报转办 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报转办。热线受理公共场所控烟投诉举报并依权限转交相应部门 -/
def forwardComplaint (publicVenue smokingControlComplaint : Bool) : Bool := publicVenue && smokingControlComplaint

theorem forwardComplaintRule   : forwardComplaint true true = true := by simp [forwardComplaint, *]

example : forwardComplaint true true = true := by decide
example : forwardComplaint true false = false := by decide
```

</details>

> 第二十二条　对阻碍国家机关工作人员依法执行公务的，由公安机关按照《中华人民共和国治安管理处罚法》等法律、法规予以处理。

[第 22 条 · 妨碍依法执行公务处理 · 查看 Lean 形式化](成都市公共场所控制吸烟条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍依法执行公务处理。阻碍国家机关工作人员依法执行公务的由公安机关依法处理 -/
def policeDisposition (stateOfficer lawfulDuty obstruction : Bool) : Bool := stateOfficer && lawfulDuty && obstruction

theorem policeDispositionRule   : policeDisposition true true true = true := by simp [policeDisposition, *]

example : policeDisposition true true true = true := by decide
example : policeDisposition true false true = false := by decide
```

</details>

### [成都市公共场所治安管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07)

施行日 2007-03-01。

> 第五条　公共场所日常治安管理，由其所在地公安派出所负责。

[第 5 条 · 第五条日常治安管理职责分配 · 查看 Lean 形式化](成都市公共场所治安管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条日常治安管理职责分配。公共场所由所在地的公安派出所负责日常治安管理 -/
def responsibleStation (stationFor : Nat → Nat) (venueLocality : Nat) : Nat :=
  stationFor venueLocality

theorem responsibleStation_usesVenueLocality
    (stationFor : Nat → Nat) (first second : Nat) (different : stationFor first ≠ stationFor second) :
    responsibleStation stationFor first ≠ responsibleStation stationFor second := by
  exact different

example : responsibleStation (· + 10) 2 = 12 := by decide
example : responsibleStation (· + 10) 2 ≠ 13 := by decide
```

</details>

> 第七条　公共场所应当达到下列安全要求：
> （一）建筑物和各项设施符合有关的安全技术规范，出入口和疏散通道标志明显，符合安全要求；
> （二）消防设施设置符合有关消防法律、法规和规章的规定；
> （三）有足够的照明设备和应付突然停电的应急设施，电器设备符合安全标准；
> （四）其他法律、法规和规章规定的公共场所应具备的安全条件。
> 售票处、财会室、机房、车房、播映室、配电室、锅炉房、库房、贵重物品储藏室、物品寄存处等公共场所除应当符合前款要求外，还应当按规定配置安全技术防范设施。
> 水上活动场所除应当符合本条第一款要求外，还应当配备救护设施和合格的救护人员。
> 从事按摩、洗浴经营活动的公共场所，其保安人员配备、包厢（包间）设置、灯关亮度等安全技术防范措施，参照国家关于公共娱乐场所的有关规定执行。

[第 7 条 · 第七条水上活动场所附加配备义务 · 查看 Lean 形式化](成都市公共场所治安管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条水上活动场所附加配备义务。水上活动场所除符合第一款适用条件外，还应配备救护设施与合格救护人员 -/
def waterVenueCompliance (generalConditions rescueFacilities qualifiedPersonnel : Bool) : Bool :=
  qualifiedPersonnel && generalConditions && rescueFacilities

theorem waterVenueCompliance_requiresQualifiedPersonnel (conditions facilities : Bool) :
    waterVenueCompliance conditions facilities false = false := by rfl

example : waterVenueCompliance true true true = true := by decide
example : waterVenueCompliance true true false = false := by decide
```

</details>

### [成都市公园条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa)

施行日 2006-09-01。

> 第三十条　防火区、禁烟区和禁止游泳、钓鱼等区域应设置明显的禁止标志。

[第 30 条 · 限制区域禁止标识义务 · 查看 Lean 形式化](成都市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域禁止标识义务。防火、禁烟、禁止游泳或钓鱼等区域设置明显禁止标志 -/
def parkRestrictedAreaSigns (fireProtectionZone smokeFreeZone swimmingOrFishingProhibitedZone prominentProhibitionSign : Bool) : Bool :=
  (fireProtectionZone || smokeFreeZone || swimmingOrFishingProhibitedZone) && prominentProhibitionSign

theorem parkRestrictedAreaSignsBoundary :
    parkRestrictedAreaSigns true true true true = true ∧ parkRestrictedAreaSigns true true true false = false := by decide

example : parkRestrictedAreaSigns true true true true = true := by decide
example : parkRestrictedAreaSigns true true true false = false := by decide
```

</details>

> 第三十一条　除老年人、残疾人的自用轮椅和婴幼儿车外，其他车辆未经允许不得进入公园。

[第 31 条 · 车辆入园批准与代步器具例外 · 查看 Lean 形式化](成都市公园条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆入园批准与代步器具例外。老年残疾人自用轮椅及婴幼儿车除外，其余车辆未经允许不得入园 -/
def parkVehicleEntryRestrictions (vehicle entersPark authorized elderlyOrDisabledPersonalWheelchair babyCarriage : Bool) : Bool :=
  vehicle && entersPark && !authorized && !elderlyOrDisabledPersonalWheelchair && !babyCarriage

theorem parkVehicleEntryRestrictionsBoundary :
    parkVehicleEntryRestrictions true true false false false = true ∧ parkVehicleEntryRestrictions true true true false false = false := by decide

example : parkVehicleEntryRestrictions true true false false false = true := by decide
example : parkVehicleEntryRestrictions true true true false false = false := by decide
```

</details>

### [成都市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd)

索引公布日 2026-06-01，施行日 2026-08-01。

> 第三条　本市行政区域的养犬管理划分为限养区和非限养区。
> 限养区指锦江区、青羊区、金牛区、武侯区、成华区行政区域全域和其他县（市、区）人民政府确定并公布的限制养犬区域。
> 非限养区为限养区以外的其他区域。

[第 3 条 · 区域划分 · 查看 Lean 形式化](成都市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域划分。五个指定区全域和其他县（市、区）政府确定并公布的区域属于限养区。 -/
inductive DogDistrict where
  | jinjiang | qingyang | jinniu | wuhou | chenghua | other
def isRestrictedDogArea (district : DogDistrict)
    (designatedByLocalGovernment officiallyPublished : Bool) : Bool :=
  match district with
  | .other => designatedByLocalGovernment && officiallyPublished
  | _ => true
theorem designationWithoutPublicationInsufficient (designated : Bool) :
    isRestrictedDogArea .other designated false = false := by
  cases designated <;> decide
example : isRestrictedDogArea .qingyang false false = true := by decide
example : isRestrictedDogArea .other false true = false := by decide
```

</details>

> 第四条　养犬管理实行政府监管、养犬人负责、基层组织参与、社会公众监督相结合的原则。

[第 4 条 · 养犬管理原则 · 查看 Lean 形式化](成都市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理原则。政府监管、养犬人负责、基层组织参与和社会公众监督相结合。 -/
def dogManagementPrinciples (government keeper grassroots publicOversight : Bool) : Bool :=
  government && keeper && grassroots && publicOversight
theorem publicOversightRequired (government keeper grassroots : Bool) :
    dogManagementPrinciples government keeper grassroots false = false := by
  cases government <;> cases keeper <;> cases grassroots <;> decide
example : dogManagementPrinciples true true true true = true := by decide
example : dogManagementPrinciples true true false true = false := by decide
```

</details>

> 第六条　市和县（市、区）人民政府公安机关是养犬管理工作的主管机关，负责开展犬只的登记管理，依法查处违法养犬行为。

[第 6 条 · 养犬管理主管机关 · 查看 Lean 形式化](成都市养犬管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理主管机关。市和县（市、区）政府公安机关主管养犬管理，负责登记管理及依法查处违法养犬。 -/
inductive DogAuthority where
  | cityPolice | countyPolice | other
inductive DogDuty where
  | registration | unlawfulDogKeepingEnforcement | other
def assignedDogDuty (authority : DogAuthority) (duty : DogDuty) : Bool :=
  match authority, duty with
  | .cityPolice, .registration | .countyPolice, .registration
  | .cityPolice, .unlawfulDogKeepingEnforcement
  | .countyPolice, .unlawfulDogKeepingEnforcement => true
  | _, _ => false
theorem countyPoliceManageRegistration :
    assignedDogDuty .countyPolice .registration = true := by decide
example : assignedDogDuty .cityPolice .unlawfulDogKeepingEnforcement = true := by decide
example : assignedDogDuty .other .registration = false := by decide
```

</details>

> 第四十四条　养犬人因违反本条例规定，被没收犬只、撤销或者吊销养犬登记的，或者两年内累计受到行政处罚三次以上的，市、县（市、区）人民政府公安机关五年内不予办理养犬登记。

[第 44 条 · 五年内不予登记 · 查看 Lean 形式化](成都市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内不予登记。以违反本条例为前提，符合没收犬只、撤销或吊销养犬登记、两年内累计受行政处罚至少三次任一情形时，五年内不予办理。时间窗口由外部认定。 -/
def dogRegistrationDenied (violation withinFiveYears confiscated revoked cancelled : Bool)
    (penaltiesWithinTwoYears : Nat) : Bool :=
  violation && withinFiveYears &&
    (confiscated || revoked || cancelled || decide (3 ≤ penaltiesWithinTwoYears))
theorem threePenaltiesReachThreshold :
    dogRegistrationDenied true true false false false 3 = true := by decide
example : dogRegistrationDenied true true true false false 0 = true := by decide
example : dogRegistrationDenied true true false false false 2 = false := by decide
example : dogRegistrationDenied true false true false false 3 = false := by decide
```

</details>

### [成都市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5)

索引公布日 2022-10-09，施行日 2022-10-09。

> 第三十七条　在养老机构依法设立的医疗机构从业的医师、护士、医技人员等卫生专业技术人员，在职业资格、注册考核、职称评定以及职业技能鉴定等方面，享受与在其他医疗机构执业的同类专业技术人员同等的待遇。

[第 37 条 · 养老机构医疗人员的同等待遇 · 查看 Lean 形式化](成都市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构医疗人员的同等待遇。养老机构依法设立医疗机构内的专业人员在资格注册考核职称鉴定等享有同等待遇 -/
def elderCareMedicalStaffEqualTreatment (healthProfessional legallyEstablishedMedicalUnitInElderCare qualification registrationAssessment professionalTitle skillCertification : Bool) : Bool :=
  healthProfessional && legallyEstablishedMedicalUnitInElderCare && (qualification || registrationAssessment || professionalTitle || skillCertification)

theorem elderCareMedicalStaffEqualTreatmentBoundary :
    elderCareMedicalStaffEqualTreatment true true true true true true = true ∧ elderCareMedicalStaffEqualTreatment true false true true true true = false := by decide

example : elderCareMedicalStaffEqualTreatment true true true true true true = true := by decide
example : elderCareMedicalStaffEqualTreatment true false true true true true = false := by decide
```

</details>

### [成都市古树名木保护管理规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064)

索引公布日 2021-03-31，施行日 2021-06-01。

> 第十一条　古树名木主管部门应当按照"一树一档"要求，建立古树名木图文档案；每五年开展一次普查，每年组织一次检查，对古树名木信息实施动态管理。

[第 11 条 · 一树一档及普查检查频次 · 查看 Lean 形式化](成都市古树名木保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一树一档及普查检查频次。主管部门一树一档管理，每五年普查一次且每年检查一次 -/
def ancientTreeRecordsCompliant (oneFilePerTree : Bool) (surveyYears inspectionYears : Nat) : Bool :=
  oneFilePerTree && decide (surveyYears ≤ 5 ∧ inspectionYears ≤ 1)

theorem ancientTreeReviewIntervals :
    ancientTreeRecordsCompliant true 5 1 = true ∧
    ancientTreeRecordsCompliant true 6 1 = false ∧
    ancientTreeRecordsCompliant true 5 2 = false := by decide

example : ancientTreeRecordsCompliant true 4 1 = true := by decide
example : ancientTreeRecordsCompliant false 4 1 = false := by decide
```

</details>

### [成都市地下空间开发利用管理条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34)

索引公布日 2022-04-06，施行日 2022-06-01。

> 第十五条　涉及地下空间的市政公用设施、防灾设施、轨道交通、人民防空等各类专项规划，应当与地下空间开发利用专项规划相互衔接。

[第 15 条 · 设施专项规划和地下空间规划衔接 · 查看 Lean 形式化](成都市地下空间开发利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施专项规划和地下空间规划衔接。涉及地下空间的市政防灾轨道交通人防等专项规划与地下空间开发利用专项规划相互衔接 -/
def undergroundPlansAlignment (undergroundSpaceRelated listedSectorPlan coordinatesWithUndergroundDevelopmentPlan : Bool) : Bool :=
  undergroundSpaceRelated && listedSectorPlan && coordinatesWithUndergroundDevelopmentPlan

theorem undergroundPlansAlignmentBoundary :
    undergroundPlansAlignment true true true = true ∧ undergroundPlansAlignment true true false = false := by decide

example : undergroundPlansAlignment true true true = true := by decide
example : undergroundPlansAlignment true true false = false := by decide
```

</details>

### [成都市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953)

索引公布日 2024-04-17，施行日 2024-04-17。

> 第七十一条　常务委员会办公厅加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。

[第 71 条 · 常委会办公厅的立法宣传责任 · 查看 Lean 形式化](成都市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会办公厅的立法宣传责任。办公厅以多种形式发布信息介绍情况回应关切 -/
def legislativeCommunicationComplete (informationPublished situationExplained concernsAnswered : Bool) : Bool :=
  informationPublished && situationExplained && concernsAnswered

theorem legislativeCommunicationDuty :
    legislativeCommunicationComplete true true true = true := by decide

example : legislativeCommunicationComplete true true true = true := by decide
example : legislativeCommunicationComplete true true false = false := by decide
```

</details>

> 第七十二条　法规的名称为条例、规定、实施办法、决定等。

[第 72 条 · 地方性法规的列举称谓 · 查看 Lean 形式化](成都市地方立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规的列举称谓。名称可为条例、规定、实施办法或决定等 -/
inductive LegislativeName where
  | ordinance | provision | implementingMeasure | decision | unlisted

def explicitlyListedLegislativeName : LegislativeName → Bool
  | .unlisted => false
  | _ => true

theorem localRegulationListedNames :
    explicitlyListedLegislativeName .ordinance = true ∧ explicitlyListedLegislativeName .decision = true := by decide

example : explicitlyListedLegislativeName .implementingMeasure = true := by decide
example : explicitlyListedLegislativeName .unlisted = false := by decide
```

</details>

> 第七十六条　本条例中十日以内期限的规定是指工作日，不含法定节假日。

[第 76 条 · 短期法定期限的工作日规则 · 查看 Lean 形式化](成都市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 短期法定期限的工作日规则。本条例规定的10日以内期限为工作日，法定节假日不计入 -/
def legislationDeadlineUsesWorkingDays (prescribedDays : Nat) : Bool :=
  decide (prescribedDays ≤ 10)

theorem legislationDeadlineWorkingDayBoundary :
    legislationDeadlineUsesWorkingDays 10 = true ∧ legislationDeadlineUsesWorkingDays 11 = false := by decide

example : legislationDeadlineUsesWorkingDays 1 = true := by decide
example : legislationDeadlineUsesWorkingDays 12 = false := by decide
```

</details>

### [成都市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446)

索引公布日 2018-10-11，施行日 2018-10-11。

> 第三条　本市城乡规划包括城市规划、镇（乡）规划和村规划。城市规划、镇（乡）规划分为总体规划和控制性详细规划。

[第 3 条 · 城乡规划分类 · 查看 Lean 形式化](成都市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划分类。城乡规划包括城市、镇（乡）、村规划。总体规划和控制性详细规划两类划分适用于城市规划和镇（乡）规划。 -/
inductive PlanningArea where
  | city | townOrTownship | village
inductive PlanningLevel where
  | overall | controlledDetail
def listedPlanningDivision (area : PlanningArea) (_level : PlanningLevel) : Bool :=
  match area with
  | .city | .townOrTownship => true
  | .village => false
theorem urbanControlledDetail :
    listedPlanningDivision .city .controlledDetail = true := by decide
example : listedPlanningDivision .townOrTownship .overall = true := by decide
example : listedPlanningDivision .village .overall = false := by decide
```

</details>

> 第四十二条　建筑项目建设工程规划许可管理要素分为规定性要素和指导性要素。
> 规定性要素包括：用地范围、用地面积、用地性质、容积率、建筑密度、绿地率、建筑高度、建筑退界、公共设施配套要求、项目设施配套要求、地下空间开发利用要求等。
> 指导性要素包括：建筑体量、风格、风貌、色彩和景观环境要求等。

[第 42 条 · 规划许可管理要素 · 查看 Lean 形式化](成都市城乡规划条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划许可管理要素。对列举的规定性及指导性要素分类，未列举要素不作归类。 -/
inductive PermitElement where
  | siteExtent | siteArea | landUse | floorAreaRatio | buildingDensity | greenSpaceRatio
  | buildingHeight | buildingSetback | publicFacilities | projectFacilities | undergroundSpace
  | buildingMass | style | appearance | color | landscapeEnvironment | other
inductive ElementGroup where
  | mandatory | advisory
deriving DecidableEq
def permitElementGroup (element : PermitElement) : Option ElementGroup :=
  match element with
  | .siteExtent | .siteArea | .landUse | .floorAreaRatio | .buildingDensity
  | .greenSpaceRatio | .buildingHeight | .buildingSetback | .publicFacilities
  | .projectFacilities | .undergroundSpace => some .mandatory
  | .buildingMass | .style | .appearance | .color | .landscapeEnvironment => some .advisory
  | .other => none
theorem buildingHeightIsMandatory :
    permitElementGroup .buildingHeight = some .mandatory := by decide
example : permitElementGroup .color = some .advisory := by decide
example : permitElementGroup .color ≠ some .mandatory := by decide
```

</details>

### [成都市城市景观风貌保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413)

索引公布日 2019-05-30，施行日 2019-08-01。

> 第四十六条　成都历史城区实施建设用地强度分区保护，降低开发强度、降低建筑尺度、降低人口密度，保持历史文化风貌。

[第 46 条 · 历史城区强度分区保护 · 查看 Lean 形式化](成都市城市景观风貌保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史城区强度分区保护。实行用地强度分区保护并降低开发建筑尺度和人口密度以保持历史风貌 -/
def historicCityDensityManagement (historicalUrbanArea zonedDevelopmentIntensity reducedDevelopmentIntensity reducedBuildingScale reducedPopulationDensity : Bool) : Bool :=
  historicalUrbanArea && zonedDevelopmentIntensity && reducedDevelopmentIntensity && reducedBuildingScale && reducedPopulationDensity

theorem historicCityDensityManagementBoundary :
    historicCityDensityManagement true true true true true = true ∧ historicCityDensityManagement true true true true false = false := by decide

example : historicCityDensityManagement true true true true true = true := by decide
example : historicCityDensityManagement true true true true false = false := by decide
```

</details>

### [成都市城市管理综合行政执法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f)

索引公布日 2017-10-25，施行日 2017-12-01。

> 第四十七条　本条例中五日以内期限的规定是指工作日，不含法定节假日。

[第 47 条 · 短期法定期限的工作日规则 · 查看 Lean 形式化](成都市城市管理综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 短期法定期限的工作日规则。本条例规定的5日以内期限为工作日，法定节假日不计入 -/
def urbanEnforcementDeadlineUsesWorkingDays (prescribedDays : Nat) : Bool :=
  decide (prescribedDays ≤ 5)

theorem urbanEnforcementDeadlineWorkingDayBoundary :
    urbanEnforcementDeadlineUsesWorkingDays 5 = true ∧ urbanEnforcementDeadlineUsesWorkingDays 6 = false := by decide

example : urbanEnforcementDeadlineUsesWorkingDays 1 = true := by decide
example : urbanEnforcementDeadlineUsesWorkingDays 7 = false := by decide
```

</details>

### [成都市城市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c)

索引公布日 2023-12-05，施行日 2024-02-01。

> 第十三条　城市轨道交通配套的公安警务、消防、安防、反恐、人民防空、防汛排水、便民服务等设施项目应当与城市轨道交通同步规划建设、同步投入使用。

[第 13 条 · 城市轨道交通配建同步要求 · 查看 Lean 形式化](成都市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市轨道交通配建同步要求。轨道交通列明配套设施与项目同步规划建设及投用 -/
def railAncillaryFacilitiesCoordination (listedRailFacility synchronizedPlanningAndConstruction synchronizedActivation : Bool) : Bool :=
  listedRailFacility && synchronizedPlanningAndConstruction && synchronizedActivation

theorem railAncillaryFacilitiesCoordinationBoundary :
    railAncillaryFacilitiesCoordination true true true = true ∧ railAncillaryFacilitiesCoordination true true false = false := by decide

example : railAncillaryFacilitiesCoordination true true true = true := by decide
example : railAncillaryFacilitiesCoordination true true false = false := by decide
```

</details>

> 第四十三条　禁止乘客携带以下物品和动物乘车：
> （一）爆炸性、易燃性、毒害性、腐蚀性、放射性等物品以及传染病病原体；
> （二）非法持有的枪械弹药和管制器具；
> （三）易污损、有严重异味、无包装易碎和尖锐的物品；
> （四）运货推车、自行车、以电池为动力的代步工具（不包括残疾人等特殊人群助力车）；
> （五）导盲犬、军警犬之外的其他动物；
> （六）其他影响安全运营的物品。

[第 43 条 · 携带动物乘车的禁限与例外 · 查看 Lean 形式化](成都市城市轨道交通管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带动物乘车的禁限与例外。乘客不得携带导盲犬军警犬以外的动物乘车 -/
def prohibitedAnimalRailTransit (railPassenger carriesAnimal guideDog militaryOrPoliceDog : Bool) : Bool :=
  railPassenger && carriesAnimal && !guideDog && !militaryOrPoliceDog

theorem prohibitedAnimalRailTransitBoundary :
    prohibitedAnimalRailTransit true true false false = true ∧ prohibitedAnimalRailTransit true true true false = false := by decide

example : prohibitedAnimalRailTransit true true false false = true := by decide
example : prohibitedAnimalRailTransit true true true false = false := by decide
```

</details>

### [成都市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8)

国家库快照版本 4028abcc6127779301612821d39d63a8。

> 第一条　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》等法律、法规的规定，结合成都市实际，制定本条列。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以妇女合法权益保障及男女平等为本条所列两项目的 -/
def womenRightsPurposes (protectLawfulRights promoteGenderEquality : Bool) : Bool :=
  protectLawfulRights && promoteGenderEquality

theorem womenRightsPurposesOfAllConditions (protectLawfulRights promoteGenderEquality : Bool) :
    womenRightsPurposes protectLawfulRights promoteGenderEquality = true ↔ protectLawfulRights = true ∧ promoteGenderEquality = true := by
  cases protectLawfulRights <;> cases promoteGenderEquality <;> decide

example : womenRightsPurposes true true = true := rfl
example : womenRightsPurposes true false = false := rfl
```

</details>

> 第二十四条　国家机关、社会团体、企业事业单位、基层群众自治组织及其工作人员在处理、报道妇女的事务时，涉及个人隐私的，应当予以保密。

[第 24 条 · 隐私保密 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隐私保密。所列主体处理或报道妇女事务时涉及个人隐私的须保密 -/
def confidentialityRequired (coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy : Bool) : Bool :=
  coveredActor && handlesOrReportsWomensMatter && involvesPersonalPrivacy

theorem confidentialityRequiredOfAllConditions (coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy : Bool) :
    confidentialityRequired coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy = true ↔ coveredActor = true ∧ handlesOrReportsWomensMatter = true ∧ involvesPersonalPrivacy = true := by
  cases coveredActor <;> cases handlesOrReportsWomensMatter <;> cases involvesPersonalPrivacy <;> decide

example : confidentialityRequired true true true = true := rfl
example : confidentialityRequired true true false = false := rfl
```

</details>

> 第三十条　本条例所称的家庭暴力是指行为人以殴打、捆绑、残害、强行限制人身自由或者以精神折磨、胁迫等其它手段，给其家庭成员的身体、精神等造成一定伤害后果的行为。

[第 30 条 · 定义的共同条件 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义的共同条件。仅刻画所列手段作用于家庭成员并造成一定伤害的共同条件 -/
def domesticViolenceDefinitionApplies (usesCoveredMeans affectedFamilyMember causedSpecifiedHarm : Bool) : Bool :=
  usesCoveredMeans && affectedFamilyMember && causedSpecifiedHarm

theorem domesticViolenceDefinitionAppliesOfAllConditions (usesCoveredMeans affectedFamilyMember causedSpecifiedHarm : Bool) :
    domesticViolenceDefinitionApplies usesCoveredMeans affectedFamilyMember causedSpecifiedHarm = true ↔ usesCoveredMeans = true ∧ affectedFamilyMember = true ∧ causedSpecifiedHarm = true := by
  cases usesCoveredMeans <;> cases affectedFamilyMember <;> cases causedSpecifiedHarm <;> decide

example : domesticViolenceDefinitionApplies true true true = true := rfl
example : domesticViolenceDefinitionApplies true true false = false := rfl
```

</details>

> 第三十五条　市和区（市）县人民政府可以根据实际情况设立或者指定家庭暴力庇护场所，为遭受家庭暴力要求庇护的妇女提供临时住处。
> 6.  法律责任

[第 35 条 · 庇护住处的对象 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 庇护住处的对象。临时住处面向遭受家庭暴力且要求庇护的妇女 -/
def withinShelterBeneficiaries (woman experiencedDomesticViolence requestedShelter : Bool) : Bool :=
  woman && experiencedDomesticViolence && requestedShelter

theorem withinShelterBeneficiariesOfAllConditions (woman experiencedDomesticViolence requestedShelter : Bool) :
    withinShelterBeneficiaries woman experiencedDomesticViolence requestedShelter = true ↔ woman = true ∧ experiencedDomesticViolence = true ∧ requestedShelter = true := by
  cases woman <;> cases experiencedDomesticViolence <;> cases requestedShelter <;> decide

example : withinShelterBeneficiaries true true true = true := rfl
example : withinShelterBeneficiaries true true false = false := rfl
```

</details>

> 第三十六条　违反本条例第十六条、第二十四条规定，侵害妇女合法权益造成民事损害的，依法承担民事赔偿责任;违反相关行政管理规定的，依法给予行政处罚;构成犯罪的，依法追究刑事责任。

[第 36 条 · 民事赔偿 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事赔偿。违反第十六条或第二十四条并侵害妇女合法权益、造成民事损害的，依法承担赔偿责任 -/
def civilCompensationRequired (violatesArticle16Or24 infringesLawfulRights causesCivilDamage : Bool) : Bool :=
  violatesArticle16Or24 && infringesLawfulRights && causesCivilDamage

theorem civilCompensationRequiredOfAllConditions (violatesArticle16Or24 infringesLawfulRights causesCivilDamage : Bool) :
    civilCompensationRequired violatesArticle16Or24 infringesLawfulRights causesCivilDamage = true ↔ violatesArticle16Or24 = true ∧ infringesLawfulRights = true ∧ causesCivilDamage = true := by
  cases violatesArticle16Or24 <;> cases infringesLawfulRights <;> cases causesCivilDamage <;> decide

example : civilCompensationRequired true true true = true := rfl
example : civilCompensationRequired true true false = false := rfl
```

</details>

> 第三十九条　违反本条例第二十三条第一款规定的，由行为人所在工作单位根据情节轻重进行教育或者处分;行为人没有工作单位的，由公安机关进行教育、训诫;造成民事损害的，依法承担民事赔偿责任;违反相关行政管理规定的，依法给予行政处罚;构成犯罪的，依法追究刑事责任。

[第 39 条 · 单位教育或处分 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位教育或处分。违反第二十三条第一款且有工作单位的，由该单位视情节教育或处分 -/
def employerHandlesViolation (violatesArticle23Paragraph1 hasEmployer : Bool) : Bool :=
  violatesArticle23Paragraph1 && hasEmployer

theorem employerHandlesViolationOfAllConditions (violatesArticle23Paragraph1 hasEmployer : Bool) :
    employerHandlesViolation violatesArticle23Paragraph1 hasEmployer = true ↔ violatesArticle23Paragraph1 = true ∧ hasEmployer = true := by
  cases violatesArticle23Paragraph1 <;> cases hasEmployer <;> decide

example : employerHandlesViolation true true = true := rfl
example : employerHandlesViolation true false = false := rfl
```

</details>

> 第四十一条　违反本条例第三十二条第二款规定的，应当实施行政问责，由其所在单位或者上级机关责令改正;情节严重的，由其行政管理部门或者监察部门对直接负责的主管人员和其他直接责任人员给予行政处分;构成犯罪的，依法追究刑事责任。

[第 41 条 · 严重情形行政处分 · 查看 Lean 形式化](成都市妇女权益保障条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重情形行政处分。违反第三十二条第二款且情节严重的，主管部门或监察部门处分直接负责人员 -/
def administrativeDisciplineRequired (violatesArticle32Paragraph2 seriousCircumstances directlyResponsible : Bool) : Bool :=
  violatesArticle32Paragraph2 && seriousCircumstances && directlyResponsible

theorem administrativeDisciplineRequiredOfAllConditions (violatesArticle32Paragraph2 seriousCircumstances directlyResponsible : Bool) :
    administrativeDisciplineRequired violatesArticle32Paragraph2 seriousCircumstances directlyResponsible = true ↔ violatesArticle32Paragraph2 = true ∧ seriousCircumstances = true ∧ directlyResponsible = true := by
  cases violatesArticle32Paragraph2 <;> cases seriousCircumstances <;> cases directlyResponsible <;> decide

example : administrativeDisciplineRequired true true true = true := rfl
example : administrativeDisciplineRequired true true false = false := rfl
```

</details>

### [成都市宗教活动场所管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149)

国家库快照版本 4028abcc612777930161287350e83149。

> 第二十条　宗教活动场所应当建立健全消防、治安、食品安全、卫生防疫等管理制度，并接受人民政府相关部门的监督检查和指导，防止事故和灾害的发生。

[第 20 条 · 宗教活动场所的管理和监管义务 · 查看 Lean 形式化](成都市宗教活动场所管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教活动场所的管理和监管义务。场所建立健全条列管理制度并接受政府部门监督检查指导 -/
def religiousVenueAdministrativeOversight (religiousVenue safetyAndHygieneManagementSystems acceptsInspectionAndGuidance : Bool) : Bool :=
  religiousVenue && safetyAndHygieneManagementSystems && acceptsInspectionAndGuidance

theorem religiousVenueAdministrativeOversightBoundary :
    religiousVenueAdministrativeOversight true true true = true ∧ religiousVenueAdministrativeOversight true true false = false := by decide

example : religiousVenueAdministrativeOversight true true true = true := by decide
example : religiousVenueAdministrativeOversight true true false = false := by decide
```

</details>

### [成都市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd)

国家库快照版本 4028abcc61277793016128838f063bfd。

> 第一条　为了保障公民依法行使集会、游行、示威的权利，维护我市社会稳定和公共秩序，根据《中华人民共和国集会游行示威法》和《四川省\<中华人民共和国集会游行示威法\>实施办法》，结合成都市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保障依法行使集会、游行、示威权利，并维护社会稳定和公共秩序 -/
def assemblyMeasurePurposes (protectLawfulExercise maintainSocialStability maintainPublicOrder : Bool) : Bool :=
  protectLawfulExercise && maintainSocialStability && maintainPublicOrder

theorem assemblyMeasurePurposesOfAllConditions (protectLawfulExercise maintainSocialStability maintainPublicOrder : Bool) :
    assemblyMeasurePurposes protectLawfulExercise maintainSocialStability maintainPublicOrder = true ↔ protectLawfulExercise = true ∧ maintainSocialStability = true ∧ maintainPublicOrder = true := by
  cases protectLawfulExercise <;> cases maintainSocialStability <;> cases maintainPublicOrder <;> decide

example : assemblyMeasurePurposes true true true = true := rfl
example : assemblyMeasurePurposes true true false = false := rfl
```

</details>

> 第三条　集会、游行、示威的主管机关，是集会、游行、示威举行地的区（市）县公安机关;游行、示威路线经过两个以上区（市）县的，主管机关为市公安局。

[第 3 条 · 跨辖区主管机关 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨辖区主管机关。游行、示威路线经过两个以上区市县时由市公安局主管 -/
def municipalBureauHasJurisdiction (isProcessionOrDemonstration crossesAtLeastTwoDistricts : Bool) : Bool :=
  isProcessionOrDemonstration && crossesAtLeastTwoDistricts

theorem municipalBureauHasJurisdictionOfAllConditions (isProcessionOrDemonstration crossesAtLeastTwoDistricts : Bool) :
    municipalBureauHasJurisdiction isProcessionOrDemonstration crossesAtLeastTwoDistricts = true ↔ isProcessionOrDemonstration = true ∧ crossesAtLeastTwoDistricts = true := by
  cases isProcessionOrDemonstration <;> cases crossesAtLeastTwoDistricts <;> decide

example : municipalBureauHasJurisdiction true true = true := rfl
example : municipalBureauHasJurisdiction true false = false := rfl
```

</details>

> 第十条　集会、游行、示威在国家机关、军事机关、广播电台、电视台、外国驻本市领事馆等单位所在地举行或者经过的，主管机关为了维护秩序，可以在上述单位所在地周边设置临时警戒线，或者在地面上划定警戒标志线，必要时还可以设置障碍物。未经现场执勤警察许可，任何人不得逾越。

[第 10 条 · 首句的一般授权主体与目的 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的一般授权主体与目的。仅核对首句一般授权的前提。活动和地点须符合该句列明的情形，主体须是主管机关，目的须为维护秩序。满足这些条件仅表明有裁量空间。具体措施、另有必要性要求的事项和后续行为义务另核。 -/
def initialDiscretionScope (qualifyingEventAndPlace competentAuthority orderPurpose : Bool) : Bool :=
  qualifyingEventAndPlace && competentAuthority && orderPurpose

theorem mandateAndPurpose (a p : Bool) :
    initialDiscretionScope true a p = true ↔ a = true ∧ p = true := by
  cases a <;> cases p <;> decide

example : initialDiscretionScope true true true = true := rfl
example : initialDiscretionScope true false true = false := rfl
example : initialDiscretionScope true true false = false := rfl
```

</details>

> 第十一条　禁止举行集会、游行、示威区域的具体范围，由市人民政府依据《中华人民共和国集会游行示威法》和《四川省\<中华人民共和国集会游行示威法\>实施办法》的相关规定确定。

[第 11 条 · 范围确定机关及依据 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围确定机关及依据。具体范围由市人民政府依据法律及省实施办法相关规定确定 -/
def determinationMatchesArticle11 (byMunicipalGovernment followsNationalLaw followsProvincialMeasures : Bool) : Bool :=
  byMunicipalGovernment && followsNationalLaw && followsProvincialMeasures

theorem determinationMatchesArticle11OfAllConditions (byMunicipalGovernment followsNationalLaw followsProvincialMeasures : Bool) :
    determinationMatchesArticle11 byMunicipalGovernment followsNationalLaw followsProvincialMeasures = true ↔ byMunicipalGovernment = true ∧ followsNationalLaw = true ∧ followsProvincialMeasures = true := by
  cases byMunicipalGovernment <;> cases followsNationalLaw <;> cases followsProvincialMeasures <;> decide

example : determinationMatchesArticle11 true true true = true := rfl
example : determinationMatchesArticle11 true true false = false := rfl
```

</details>

> 第十二条　经许可举行集会、游行、示威的，应当按照许可的目的、方式、时间、地点、路线和其他事项进行，禁止从事下列行为:
> （一）使用任何暴力或者煽动使用暴力;
> （二）携带武器、管制刀具和易燃易爆等危险物品;
> （三）沿途涂写、刻画、张贴标语或者散发与许可目的不相符合的宣传品;
> （四）使用与集会、游行、示威目的不相符合的横幅和标语牌;
> （五）发表、呼喊与集会、游行、示威目的不相符合的演说、口号;
> （六）造谣惑众或者诽谤、侮辱他人;
> （七）扰乱社会秩序、生产秩序、工作秩序、教学科研秩序和人民群众的生活秩序;
> （八）拦截、损坏车辆，阻碍交通;
> （九）使用音量超过国家标准的音响设备;
> （十）侵占、损毁公共设施、园林绿地;
> （十一）影响市容环境卫生;
> （十二）阻碍、抗拒人民警察依法执行公务;
> （十三）进行其他违法犯罪活动或者煽动他人违法犯罪。

[第 12 条 · 许可事项 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可事项。经许可举行的活动应遵照许可载明的目的、方式、时间、地点、路线及其他事项 -/
def conformsToPermit (purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch : Bool) : Bool :=
  purposeMatches && mannerMatches && timeMatches && placeMatches && routeMatches && otherTermsMatch

theorem conformsToPermitOfAllConditions (purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch : Bool) :
    conformsToPermit purposeMatches mannerMatches timeMatches placeMatches routeMatches otherTermsMatch = true ↔ purposeMatches = true ∧ mannerMatches = true ∧ timeMatches = true ∧ placeMatches = true ∧ routeMatches = true ∧ otherTermsMatch = true := by
  cases purposeMatches <;> cases mannerMatches <;> cases timeMatches <;> cases placeMatches <;> cases routeMatches <;> cases otherTermsMatch <;> decide

example : conformsToPermit true true true true true true = true := rfl
example : conformsToPermit true true true true true false = false := rfl
```

</details>

> 第十四条　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止:
> （一）未依照本办法规定申请或者申请未获许可的;
> （二）未按照主管机关许可的目的、方式、起止时间、地点、路线进行的;
> （三）未按照主管机关的许可使用标语、呼喊口号的;
> （四）在进行中出现危害公共安全或者严重破坏社会秩序的;
> （五）未经现场执勤警察许可，逾越警戒线的。
> 有前款所列各项情形之一，且不听制止的，人民警察现场负责人有权命令解散;拒不解散的，由公安机关依法处理。

[第 14 条 · 申请及许可条件 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请及许可条件。仅以第一项判断是否存在因欠缺合规申请或许可而应予制止的情形 -/
def firstGroundForIntervention (coveredEvent lacksRequiredApplicationOrPermission : Bool) : Bool :=
  coveredEvent && lacksRequiredApplicationOrPermission

theorem firstGroundForInterventionOfAllConditions (coveredEvent lacksRequiredApplicationOrPermission : Bool) :
    firstGroundForIntervention coveredEvent lacksRequiredApplicationOrPermission = true ↔ coveredEvent = true ∧ lacksRequiredApplicationOrPermission = true := by
  cases coveredEvent <;> cases lacksRequiredApplicationOrPermission <;> decide

example : firstGroundForIntervention true true = true := rfl
example : firstGroundForIntervention true false = false := rfl
```

</details>

> 第十五条　违反本办法第十二条规定的，由公安机关依法处理;造成他人人身损害、财产损失的，依法承担赔偿责任。

[第 15 条 · 赔偿责任 · 查看 Lean 形式化](成都市实施《中华人民共和国集会游行示威法》办法.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿责任。违反第十二条且造成他人人身损害或财产损失的，依法承担赔偿责任 -/
def compensationForArticle12Violation (violatesArticle12 causesAnothersPersonalOrPropertyDamage : Bool) : Bool :=
  violatesArticle12 && causesAnothersPersonalOrPropertyDamage

theorem compensationForArticle12ViolationOfAllConditions (violatesArticle12 causesAnothersPersonalOrPropertyDamage : Bool) :
    compensationForArticle12Violation violatesArticle12 causesAnothersPersonalOrPropertyDamage = true ↔ violatesArticle12 = true ∧ causesAnothersPersonalOrPropertyDamage = true := by
  cases violatesArticle12 <;> cases causesAnothersPersonalOrPropertyDamage <;> decide

example : compensationForArticle12Violation true true = true := rfl
example : compensationForArticle12Violation true false = false := rfl
```

</details>

### [成都市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe)

索引公布日 2018-10-11，施行日 2018-10-11。

> 第五条　本市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 5 条 · 市容和环境卫生管理原则 · 查看 Lean 形式化](成都市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生管理原则。以五个独立分量表示条文并列的五项原则。 -/
def hasCityAppearancePrinciples (unifiedLeadership tieredResponsibility territorialAdministration publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialAdministration && publicParticipation && socialOversight

theorem hasCityAppearancePrinciples_iff (u t l p s : Bool) :
    hasCityAppearancePrinciples u t l p s = true ↔
      (((u = true ∧ t = true) ∧ l = true) ∧ p = true) ∧ s = true := by
  simp [hasCityAppearancePrinciples, Bool.and_eq_true]

example : hasCityAppearancePrinciples true true true true true = true := rfl
example : hasCityAppearancePrinciples true true true false true = false := rfl
```

</details>

### [成都市建设施工现场管理条例](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794)

索引公布日 2020-08-03，施行日 2020-08-03。

> 第五条　建设施工现场实行施工组织管理、工程质量管理、施工安全管理、绿色施工管理和文明施工管理业绩综合考评，综合考评结果纳入建筑市场主体信用评价体系定期公布，并依法作为企业资质吊销、等级升降级的条件和依据之一。

[第 5 条 · 综合考评维度和结果用途 · 查看 Lean 形式化](成都市建设施工现场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合考评维度和结果用途。将条文所列管理业绩类别作为抽象枚举。考评结果纳入信用评价体系、定期公布，并依法作为三类资质决定可考虑的依据之一。 -/
inductive AssessmentArea where
  | constructionOrganization | engineeringQuality | constructionSafety | greenConstruction | civilizedConstruction
  deriving DecidableEq

inductive QualificationDecision where
  | revocation | upgrade | downgrade
  deriving DecidableEq

def isRequiredAssessmentArea : AssessmentArea → Bool
  | .constructionOrganization | .engineeringQuality | .constructionSafety
  | .greenConstruction | .civilizedConstruction => true

def assessmentPublication (includedInMarketCredit periodicallyPublished : Bool) : Bool :=
  includedInMarketCredit && periodicallyPublished

def mayServeAsOneBasis (lawfulUse : Bool) : QualificationDecision → Bool
  | .revocation | .upgrade | .downgrade => lawfulUse

theorem assessmentPublication_iff (included published : Bool) :
    assessmentPublication included published = true ↔ included = true ∧ published = true := by
  simp [assessmentPublication, Bool.and_eq_true]

example : isRequiredAssessmentArea .greenConstruction = true := rfl
example : assessmentPublication true false = false := rfl
example : mayServeAsOneBasis true .upgrade = true := rfl
example : mayServeAsOneBasis false .revocation = false := rfl
```

</details>

### [成都市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490)

施行日 2005-06-06。

> 第十七条　志愿服务的范围包括扶贫济困、帮残助老、扶幼助弱、抢险救灾、环境保护、社区服务、大型社会活动等社会公益活动。

[第 17 条 · 志愿服务公益事项 · 查看 Lean 形式化](成都市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务公益事项。扶贫关老扶幼、救灾环保、社区和大型公益活动等属志愿服务范围 -/
def voluntaryServiceScope (volunteerActivity helpingDisadvantaged disasterRelief environmentalProtection communityService publicEvent : Bool) : Bool :=
  volunteerActivity && (helpingDisadvantaged || disasterRelief || environmentalProtection || communityService || publicEvent)

theorem voluntaryServiceScopeBoundary :
    voluntaryServiceScope true true true true true true = true ∧ voluntaryServiceScope false true true true true true = false := by decide

example : voluntaryServiceScope true true true true true true = true := by decide
example : voluntaryServiceScope false true true true true true = false := by decide
```

</details>

> 第十八条　志愿服务的主要对象是有特殊困难需要帮助的社会成员和大型社会公益活动。

[第 18 条 · 志愿服务主要对象 · 查看 Lean 形式化](成都市志愿服务条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务主要对象。具有特殊困难需要帮助的人及大型社会公益活动为主要对象 -/
def volunteerPrimaryRecipients (socialMember specialDifficulty needsHelp largePublicWelfareActivity : Bool) : Bool :=
  (socialMember && specialDifficulty && needsHelp) || largePublicWelfareActivity

theorem volunteerPrimaryRecipientsBoundary :
    volunteerPrimaryRecipients true true true true = true ∧ volunteerPrimaryRecipients true true false false = false := by decide

example : volunteerPrimaryRecipients true true true true = true := by decide
example : volunteerPrimaryRecipients true true false false = false := by decide
```

</details>

> 第二十条　志愿者组织和志愿者与服务对象之间是自愿、平等和互相尊重的服务与被服务关系。

[第 20 条 · 志愿者与服务对象关系 · 查看 Lean 形式化](成都市志愿服务条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿者与服务对象关系。志愿组织及志愿者与服务对象之间须自愿平等互相尊重 -/
def volunteerServiceRelationshipPrinciples (volunteerOrganization volunteer recipientRelationship voluntary equal mutualRespect : Bool) : Bool :=
  (volunteerOrganization || volunteer) && recipientRelationship && voluntary && equal && mutualRespect

theorem volunteerServiceRelationshipPrinciplesBoundary :
    volunteerServiceRelationshipPrinciples true true true true true true = true ∧ volunteerServiceRelationshipPrinciples true true true true true false = false := by decide

example : volunteerServiceRelationshipPrinciples true true true true true true = true := by decide
example : volunteerServiceRelationshipPrinciples true true true true true false = false := by decide
```

</details>

> 第三十条　对非法利用志愿者组织名义、标志的行为，依法追究行为人法律责任。

[第 30 条 · 志愿组织名称标志非法使用的责任 · 查看 Lean 形式化](成都市志愿服务条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿组织名称标志非法使用的责任。非法利用志愿组织名义或标志应追究法律责任 -/
def volunteerOrganizationIdentityMisuse (unlawful usesVolunteerOrganizationName usesVolunteerOrganizationLogo : Bool) : Bool :=
  unlawful && (usesVolunteerOrganizationName || usesVolunteerOrganizationLogo)

theorem volunteerOrganizationIdentityMisuseBoundary :
    volunteerOrganizationIdentityMisuse true true true = true ∧ volunteerOrganizationIdentityMisuse false true true = false := by decide

example : volunteerOrganizationIdentityMisuse true true true = true := by decide
example : volunteerOrganizationIdentityMisuse false true true = false := by decide
```

</details>

### [成都市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第十一条　业主和国有、集体所有房屋的所有权行使人，可以与房屋实际使用人约定房屋使用安全责任，但不得以此为由拒不承担房屋使用安全责任。

[第 11 条 · 所有权义务与使用人约定 · 查看 Lean 形式化](成都市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权义务与使用人约定。业主和国有集体房屋所有权行使人可与实际使用人约定，但不得据此拒绝自身义务 -/
def housingSafetyResponsibilityPersists (ownerOrPublicCollectiveRightsHolder statutoryHousingSafetyResponsibility : Bool) : Bool :=
  ownerOrPublicCollectiveRightsHolder && statutoryHousingSafetyResponsibility

theorem housingSafetyResponsibilityPersistsBoundary :
    housingSafetyResponsibilityPersists true true = true ∧ housingSafetyResponsibilityPersists true false = false := by decide

example : housingSafetyResponsibilityPersists true true = true := by decide
example : housingSafetyResponsibilityPersists true false = false := by decide
```

</details>

> 第十七条　自建房屋的使用安全监督管理，不适用本章规定。

[第 17 条 · 自建房安全监管排除本章 · 查看 Lean 形式化](成都市房屋使用安全管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建房安全监管排除本章。自建房使用安全监督管理不适用本章 -/
def selfBuiltHousingChapterExclusion (selfBuiltHouse useSafetyOversight : Bool) : Bool :=
  selfBuiltHouse && useSafetyOversight

theorem selfBuiltHousingChapterExclusionBoundary :
    selfBuiltHousingChapterExclusion true true = true ∧ selfBuiltHousingChapterExclusion true false = false := by decide

example : selfBuiltHousingChapterExclusion true true = true := by decide
example : selfBuiltHousingChapterExclusion true false = false := by decide
```

</details>

### [成都市摩托车管理规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002)

索引公布日 2018-10-11，施行日 2018-10-11。

> 第三条　本规定所称摩托车包括燃油、电力或者以其他动力装置驱动的两轮摩托车、三轮摩托车以及两轮轻便摩托车、三轮轻便摩托车。

[第 3 条 · 摩托车定义 · 查看 Lean 形式化](成都市摩托车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 摩托车定义。两轮、三轮摩托车及轻便摩托车均属于定义，适用燃油、电力及其他动力装置。 -/
inductive VehicleDrive where
  | fuel | electric | otherPowerDevice | unpowered
inductive VehicleKind where
  | motorcycle | moped | other
def regulatedMotorcycle (drive : VehicleDrive) (kind : VehicleKind) (wheels : Nat) : Bool :=
  match drive, kind with
  | .unpowered, _ | _, .other => false
  | _, _ => decide (wheels = 2 ∨ wheels = 3)
theorem electricThreeWheelMopedCovered :
    regulatedMotorcycle .electric .moped 3 = true := by decide
example : regulatedMotorcycle .otherPowerDevice .motorcycle 2 = true := by decide
example : regulatedMotorcycle .fuel .motorcycle 4 = false := by decide
```

</details>

### [成都市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb)

索引公布日 2022-10-25，施行日 2022-12-01。

> 第六条　发展改革、经信、教育、科技、公安、民政、司法行政、财政、人力资源和社会保障、规划和自然资源、农业农村、公园城市、生态环境、住建、城市管理、交通运输、水务、文广旅、卫生健康、应急管理、体育、市场监管、商务、医保等部门按照本条例规定和各自职责，负责做好文明行为促进相关工作。

[第 6 条 · 相关部门依规依职责开展文明行为促进工作 · 查看 Lean 形式化](成都市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门依规依职责开展文明行为促进工作。枚举本条明列的部门。以开放的其他部门类型保留“等部门”，并分别检查条例依据和部门职责。 -/
inductive ListedDepartment where
  | developmentAndReform | economyAndInformation | education | scienceAndTechnology
  | publicSecurity | civilAffairs | judicialAdministration | finance | humanResourcesAndSocialSecurity
  | planningAndNaturalResources | agricultureAndRuralAffairs | parkCity | ecologyAndEnvironment
  | housingAndUrbanRuralDevelopment | urbanManagement | transportation | waterServices
  | cultureRadioTelevisionAndTourism | health | emergencyManagement | sports | marketRegulation
  | commerce | medicalInsurance

inductive PromotionDepartment where
  | listed (department : ListedDepartment)
  | other (coveredByArticle : Bool)

def promotionDuty (department : PromotionDepartment) (underRegulation withinResponsibilities : Bool) : Bool :=
  let covered := match department with
    | .listed _ => true
    | .other applicable => applicable
  covered && underRegulation && withinResponsibilities

theorem listedDepartmentDuty_iff (department : ListedDepartment) (regulation responsibilities : Bool) :
    promotionDuty (.listed department) regulation responsibilities = true ↔
      regulation = true ∧ responsibilities = true := by
  simp [promotionDuty, Bool.and_eq_true]

example : promotionDuty (.listed .education) true true = true := rfl
example : promotionDuty (.listed .finance) true false = false := rfl
example : promotionDuty (.other false) true true = false := rfl
```

</details>

### [成都市未成年人安全保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9)

施行日 2007-12-01。

> 第二条　本条例所称的"安全"，是指未成年人的生命、身体的人身安全。

[第 2 条 · 安全定义 · 查看 Lean 形式化](成都市未成年人安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全定义。安全限于未成年人的生命和身体人身安全。 -/
inductive ProtectedInterest where
  | life | body | property
def coveredSafety (minor : Bool) (interest : ProtectedInterest) : Bool :=
  minor && (match interest with
    | .life | .body => true
    | .property => false)
theorem propertyOutsidePersonalSafety (minor : Bool) :
    coveredSafety minor .property = false := by
  cases minor <;> decide
example : coveredSafety true .body = true := by decide
example : coveredSafety false .life = false := by decide
```

</details>

> 第三条　未成年人的安全保护贯彻预防为主，教育和保护相结合的原则。

[第 3 条 · 安全保护原则 · 查看 Lean 形式化](成都市未成年人安全保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全保护原则。以预防为主并将教育与保护结合。 -/
def protectionPrinciples (prevention education protection : Bool) : Bool :=
  prevention && (education && protection)
theorem preventionRequired (education protection : Bool) :
    protectionPrinciples false education protection = false := by
  rfl
example : protectionPrinciples true true true = true := by decide
example : protectionPrinciples true false true = false := by decide
```

</details>

> 第二十四条　学校应当教育学生远离具有易燃、易爆、剧毒、弧光、放射性物质等可能危及人身安全的场所，不得组织和同意学生参加可能接触易燃、易爆、剧毒、弧光、放射性物质等对人身健康有害的活动。

[第 24 条 · 学校教育和组织限制 · 查看 Lean 形式化](成都市未成年人安全保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校教育和组织限制。学校应教育远离危险场所，不得组织或同意参加可能接触有害物质等活动。 -/
def schoolHazardPrevention (schoolResponsibleForStudents educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity : Bool) : Bool :=
  !(schoolResponsibleForStudents) || (educatesAwayFromHazardousPlaces && doesNotOrganizeHazardousActivity && doesNotApproveHazardousActivity)
theorem schoolHazardPreventionRequired (educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity : Bool) :
    schoolHazardPrevention true educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity = true ↔ educatesAwayFromHazardousPlaces = true ∧ doesNotOrganizeHazardousActivity = true ∧ doesNotApproveHazardousActivity = true := by
  simp [schoolHazardPrevention, Bool.and_eq_true, and_assoc]
example : schoolHazardPrevention true true true true = true := by decide
example : schoolHazardPrevention true false true true = false := by decide
```

</details>

> 第五十五条　学校周边200米以内不得设置有毒、有害、易燃、易爆等具有高度危险性的设施设备。
> 5.  法律责任

[第 55 条 · 高度危险设施的学校周边限制 · 查看 Lean 形式化](成都市未成年人安全保护条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高度危险设施的学校周边限制。学校周边二百米以内不得设置高度危险性设施。米为距离单位。 -/
def dangerousFacilityBanned (distanceMetres : Nat) (highlyHazardous : Bool) : Bool :=
  highlyHazardous && decide (distanceMetres ≤ 200)
theorem schoolDangerFacilityBoundary (distanceMetres : Nat) :
    dangerousFacilityBanned distanceMetres true = true ↔ distanceMetres ≤ 200 := by simp [dangerousFacilityBanned]
example : dangerousFacilityBanned 200 true = true := by decide
example : dangerousFacilityBanned 201 true = false := by decide
```

</details>

> 第五十六条　未成年人的父母或者其他监护人，违反本条例第二章规定的，有关部门、单位依法给予批评教育。

[第 56 条 · 监护人责任 · 查看 Lean 形式化](成都市未成年人安全保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人责任。未成年人的父母或其他监护人违反第二章规定的，由有关部门、单位依法给予批评教育。 -/
inductive CareRole where
  | parent | otherGuardian | thirdParty
def criticismAndEducationApplies (role : CareRole) (minor chapterTwoBreach : Bool) : Bool :=
  minor && chapterTwoBreach && (match role with
    | .parent | .otherGuardian => true
    | .thirdParty => false)
theorem chapterTwoBreachByGuardian :
    criticismAndEducationApplies .otherGuardian true true = true := by decide
example : criticismAndEducationApplies .parent true true = true := by decide
example : criticismAndEducationApplies .parent true false = false := by decide
```

</details>

### [成都市消防条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d)

索引公布日 2026-09-29，施行日 2026-11-09。

> 第三条　消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，按照政府统一领导、部门依法监管、单位全面负责、个人积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。

[第 3 条 · 第三条消防工作的组织原则 · 查看 Lean 形式化](成都市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条消防工作的组织原则。政府统一领导，部门依法监管，单位全面负责，个人积极参与 -/
def fireOrganization (unifiedLeadership lawfulOversight unitResponsibility personalParticipation : Bool) : Bool :=
  unifiedLeadership && lawfulOversight && unitResponsibility && personalParticipation

theorem fireOrganization_requiresLawfulOversight (leadership units persons : Bool) :
    fireOrganization leadership false units persons = false := by
  cases leadership <;> rfl

example : fireOrganization true true true true = true := by decide
example : fireOrganization true false true true = false := by decide
```

</details>

### [成都市烟花爆竹燃放管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4)

索引公布日 2018-10-11，施行日 2018-10-11。

> 第一条　为了加强烟花爆竹燃放管理，减少空气污染，改善环境质量，维护公共安全，保障城乡居民的人身财产安全，移风易俗，营造良好的生产生活环境，根据国务院《烟花爆竹安全管理条例》和相关法律、法规，结合成都市实际，制定本规定。

[第 1 条 · 环境目标 · 查看 Lean 形式化](成都市烟花爆竹燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境目标。空气污染减少和环境质量改善均属条文所列立法目的 -/
def fireworksEnvironmentalPurposes (reduceAirPollution improveEnvironmentalQuality : Bool) : Bool :=
  reduceAirPollution && improveEnvironmentalQuality

theorem fireworksEnvironmentalPurposesOfAllConditions (reduceAirPollution improveEnvironmentalQuality : Bool) :
    fireworksEnvironmentalPurposes reduceAirPollution improveEnvironmentalQuality = true ↔ reduceAirPollution = true ∧ improveEnvironmentalQuality = true := by
  cases reduceAirPollution <;> cases improveEnvironmentalQuality <;> decide

example : fireworksEnvironmentalPurposes true true = true := rfl
example : fireworksEnvironmentalPurposes true false = false := rfl
```

</details>

> 第二条　本市行政区域内烟花爆竹燃放管理工作适用本规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](成都市烟花爆竹燃放管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。规定适用于本市行政区域内的烟花爆竹燃放管理工作 -/
def fireworksRegulationApplies (withinMunicipality regulatesFireworksDischarge : Bool) : Bool :=
  withinMunicipality && regulatesFireworksDischarge

theorem fireworksRegulationAppliesOfAllConditions (withinMunicipality regulatesFireworksDischarge : Bool) :
    fireworksRegulationApplies withinMunicipality regulatesFireworksDischarge = true ↔ withinMunicipality = true ∧ regulatesFireworksDischarge = true := by
  cases withinMunicipality <;> cases regulatesFireworksDischarge <;> decide

example : fireworksRegulationApplies true true = true := rfl
example : fireworksRegulationApplies true false = false := rfl
```

</details>

> 第三条　本市锦江区、青羊区、金牛区、武侯区、成华区行政区域内，以及其他区伸入G4201绕城高速路段外侧五百米生态保护带以内的地区禁止燃放烟花爆竹。其他区域禁止燃放烟花爆竹的范围，由市或者区（市）县人民政府划定。
> 重污染天气应急预警期间，全市行政区域内禁止燃放烟花爆竹。
> 因举行重大庆典，需要在本条第一款规定的禁止燃放区域内举办焰火晚会或者其他大型焰火燃放活动的，应当报经市人民政府批准，由市人民政府决定并予以公告。

[第 3 条 · 重大庆典审批 · 查看 Lean 形式化](成都市烟花爆竹燃放管理规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大庆典审批。重大庆典需在首款禁放区域内举行大型燃放活动时，应报市人民政府批准 -/
def municipalApprovalRequired (forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded : Bool) : Bool :=
  forMajorCelebration && withinFirstParagraphProhibitionArea && largeDisplayNeeded

theorem municipalApprovalRequiredOfAllConditions (forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded : Bool) :
    municipalApprovalRequired forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded = true ↔ forMajorCelebration = true ∧ withinFirstParagraphProhibitionArea = true ∧ largeDisplayNeeded = true := by
  cases forMajorCelebration <;> cases withinFirstParagraphProhibitionArea <;> cases largeDisplayNeeded <;> decide

example : municipalApprovalRequired true true true = true := rfl
example : municipalApprovalRequired true true false = false := rfl
```

</details>

> 第四条　本规定第三条第一款规定以外地区的下列场所，禁止任何单位或者个人燃放烟花爆竹：
> （一）国家机关、人民团体和教学科研等单位；
> （二）车站、码头、机场、轨道交通、过街天桥、立交桥、隧道、铁路线路安全保护区等场所；
> （三）文物保护单位、历史建筑、历史文化街区、饮用水水源一级保护区、山林等重点防火区、军事设施保护区、企业生产经营场所、物资储存仓库、机动车停车场；
> （四）加（配）油（气）站等生产、储存易燃易爆物品的场所和输油（气）管线、输变电设施安全保护区以及周边二百米范围内；
> （五）医疗机构、养老机构、教育机构、儿童福利院、商场、市场、文化娱乐体育场馆等；
> （六）法律、法规规定禁止燃放烟花爆竹的其他场所。

[第 4 条 · 教学科研单位场所 · 查看 Lean 形式化](成都市烟花爆竹燃放管理规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教学科研单位场所。第三条第一款所列地区以外的教学科研单位场所仍禁止燃放 -/
def researchAndTeachingVenueProhibition (outsideArticle3Paragraph1Areas teachingOrResearchVenue : Bool) : Bool :=
  outsideArticle3Paragraph1Areas && teachingOrResearchVenue

theorem researchAndTeachingVenueProhibitionOfAllConditions (outsideArticle3Paragraph1Areas teachingOrResearchVenue : Bool) :
    researchAndTeachingVenueProhibition outsideArticle3Paragraph1Areas teachingOrResearchVenue = true ↔ outsideArticle3Paragraph1Areas = true ∧ teachingOrResearchVenue = true := by
  cases outsideArticle3Paragraph1Areas <;> cases teachingOrResearchVenue <;> decide

example : researchAndTeachingVenueProhibition true true = true := rfl
example : researchAndTeachingVenueProhibition true false = false := rfl
```

</details>

> 第六条　禁止任何单位或者个人非法生产、销售、储存、运输烟花爆竹。在禁止燃放烟花爆竹的区域内，任何单位或者个人不得生产、销售、储存烟花爆竹。
> 禁止携带烟花爆竹搭乘公共交通工具。禁止在托运行李、包裹、邮件中夹带烟花爆竹。
> 允许销售的个人燃放类烟花爆竹的品种和规格应当符合相关国家标准。禁止向个人销售专业燃放类的烟花爆竹产品。

[第 6 条 · 个人燃放类产品标准 · 查看 Lean 形式化](成都市烟花爆竹燃放管理规定.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人燃放类产品标准。允许销售的个人燃放类产品的品种及规格均应符合有关国家标准 -/
def personalProductMeetsStandards (typeMeetsNationalStandards specificationMeetsNationalStandards : Bool) : Bool :=
  typeMeetsNationalStandards && specificationMeetsNationalStandards

theorem personalProductMeetsStandardsOfAllConditions (typeMeetsNationalStandards specificationMeetsNationalStandards : Bool) :
    personalProductMeetsStandards typeMeetsNationalStandards specificationMeetsNationalStandards = true ↔ typeMeetsNationalStandards = true ∧ specificationMeetsNationalStandards = true := by
  cases typeMeetsNationalStandards <;> cases specificationMeetsNationalStandards <;> decide

example : personalProductMeetsStandards true true = true := rfl
example : personalProductMeetsStandards true false = false := rfl
```

</details>

### [成都市爱国卫生管理规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed)

施行日 2015-12-01。

> 第一条　为了加强爱国卫生工作，预防和减少疾病，保障公民身体健康，创造和保持整洁、优美、文明的城乡人居环境，促进经济社会可持续发展，根据国务院《公共场所卫生管理条例》等法律、法规，结合成都市实际，制定本规定。

[第 1 条 · 人居环境目的 · 查看 Lean 形式化](成都市爱国卫生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人居环境目的。创造和保持整洁、优美、文明的人居环境属于立法目标 -/
def livingEnvironmentPurpose (clean pleasant civilized : Bool) : Bool :=
  clean && pleasant && civilized

theorem livingEnvironmentPurposeOfAllConditions (clean pleasant civilized : Bool) :
    livingEnvironmentPurpose clean pleasant civilized = true ↔ clean = true ∧ pleasant = true ∧ civilized = true := by
  cases clean <;> cases pleasant <;> cases civilized <;> decide

example : livingEnvironmentPurpose true true true = true := rfl
example : livingEnvironmentPurpose true true false = false := rfl
```

</details>

> 第四条　爱国卫生工作实行政府组织、部门协作、全民参与、属地管理、科学治理、社会监督的原则。

[第 4 条 · 工作原则 · 查看 Lean 形式化](成都市爱国卫生管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。爱国卫生工作的六项原则包括政府组织、部门协作、全民参与、属地管理、科学治理及社会监督 -/
def followsSanitationPrinciples (governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight : Bool) : Bool :=
  governmentOrganization && departmentalCooperation && universalParticipation && territorialManagement && scientificGovernance && publicOversight

theorem followsSanitationPrinciplesOfAllConditions (governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight : Bool) :
    followsSanitationPrinciples governmentOrganization departmentalCooperation universalParticipation territorialManagement scientificGovernance publicOversight = true ↔ governmentOrganization = true ∧ departmentalCooperation = true ∧ universalParticipation = true ∧ territorialManagement = true ∧ scientificGovernance = true ∧ publicOversight = true := by
  cases governmentOrganization <;> cases departmentalCooperation <;> cases universalParticipation <;> cases territorialManagement <;> cases scientificGovernance <;> cases publicOversight <;> decide

example : followsSanitationPrinciples true true true true true true = true := rfl
example : followsSanitationPrinciples true true true true true false = false := rfl
```

</details>

> 第十四条　病媒生物消杀药物的生产、经营、储存、使用，应当符合农药管理、危险化学品安全管理等有关规定。

[第 14 条 · 两类管理规定的符合性 · 查看 Lean 形式化](成都市爱国卫生管理规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类管理规定的符合性。只核对条内列举的两个管理领域。以该事项适用本条为前提，农药管理和危险化学品安全管理方面各自适用的规定均须满足。其他有关规定及实体合规判断另核。 -/
def listedRegimesSatisfied (pesticideLaw chemicalSafetyLaw : Bool) : Bool :=
  pesticideLaw && chemicalSafetyLaw

theorem listedRegimesBoth (p c : Bool) :
    listedRegimesSatisfied p c = true ↔ p = true ∧ c = true := by
  cases p <;> cases c <;> decide

example : listedRegimesSatisfied true true = true := rfl
example : listedRegimesSatisfied true false = false := rfl
example : listedRegimesSatisfied false true = false := rfl
```

</details>

### [成都市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d)

索引公布日 2024-04-17，施行日 2024-10-01。

> 第一百条　本条例所称的管理规约包含临时管理规约，所称的物业服务合同包含前期物业服务合同。

[第 100 条 · 物业管理术语的纳入范围 · 查看 Lean 形式化](成都市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理术语的纳入范围。管理规约包含临时管理规约，物业服务合同包含前期物业服务合同 -/
def propertyTermsIncludePreliminaryDocuments (managementCovenant temporaryCovenant propertyServiceContract preliminaryContract : Bool) : Bool :=
  (managementCovenant && temporaryCovenant) || (propertyServiceContract && preliminaryContract)

theorem propertyTermsIncludePreliminaryDocumentsBoundary :
    propertyTermsIncludePreliminaryDocuments true true true true = true ∧ propertyTermsIncludePreliminaryDocuments true false true false = false := by decide

example : propertyTermsIncludePreliminaryDocuments true true true true = true := by decide
example : propertyTermsIncludePreliminaryDocuments true false true false = false := by decide
```

</details>

### [成都市环城生态区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三十六条　除加油、加气站外，禁止在环城生态区内新建、改建、扩建危险化学品生产、经营、储存项目。现有的危险化学品生产、经营、储存企业应当限期迁出。

[第 36 条 · 环城生态区危险品项目限制 · 查看 Lean 形式化](成都市环城生态区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环城生态区危险品项目限制。除加油加气站外禁止在生态区新改扩建危险化学品产营储项目，已有企业限期迁出 -/
def ecologicalZoneHazardousProjectBan (insideEcologicalZone hazardousChemicalBusinessProject newConstruction alteration expansion fuelOrGasStation : Bool) : Bool :=
  insideEcologicalZone && hazardousChemicalBusinessProject && (newConstruction || alteration || expansion) && !fuelOrGasStation

theorem ecologicalZoneHazardousProjectBanBoundary :
    ecologicalZoneHazardousProjectBan true true true true true false = true ∧ ecologicalZoneHazardousProjectBan true true true true true true = false := by decide

example : ecologicalZoneHazardousProjectBan true true true true true false = true := by decide
example : ecologicalZoneHazardousProjectBan true true true true true true = false := by decide
```

</details>

### [成都市社会急救医疗管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a)

索引公布日 2021-07-30，施行日 2021-10-01。

> 第八条　鼓励医学科研机构、高等院校和医疗机构开展社会急救医疗技术及装备的研究工作，鼓励社会急救医疗机构开展社会急救医疗技术创新，提高社会急救医疗和急诊医学科学技术水平。

[第 8 条 · 社会急救科研创新的鼓励主体 · 查看 Lean 形式化](成都市社会急救医疗管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会急救科研创新的鼓励主体。鼓励医学科研院校医疗机构开展有关研究及社会急救机构开展创新 -/
def emergencyMedicalResearchSupport (emergencyMedicalField researchInstitutionUniversityOrHospital researchActivity socialEmergencyInstitution innovationActivity : Bool) : Bool :=
  emergencyMedicalField && ((researchInstitutionUniversityOrHospital && researchActivity) || (socialEmergencyInstitution && innovationActivity))

theorem emergencyMedicalResearchSupportBoundary :
    emergencyMedicalResearchSupport true true true true true = true ∧ emergencyMedicalResearchSupport false true true true true = false := by decide

example : emergencyMedicalResearchSupport true true true true true = true := by decide
example : emergencyMedicalResearchSupport false true true true true = false := by decide
```

</details>

> 第十九条　社会急救医疗实行统一受理、统一协调、统一调度、统一指挥，按照就急、就近、满足专业需要以及兼顾患方意愿的原则开展救护。

[第 19 条 · 社会急救的统一管理和救护原则 · 查看 Lean 形式化](成都市社会急救医疗管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会急救的统一管理和救护原则。实行统一受理协调调度指挥，按就急就近及专业需要并兼顾患方意愿 -/
def emergencyDispatchGovernance (centralizedIntake coordinatedDispatch unifiedCommand urgencyAndProximityConsidered professionalNeedsAndPatientWishesConsidered : Bool) : Bool :=
  centralizedIntake && coordinatedDispatch && unifiedCommand && urgencyAndProximityConsidered && professionalNeedsAndPatientWishesConsidered

theorem emergencyDispatchGovernanceBoundary :
    emergencyDispatchGovernance true true true true true = true ∧ emergencyDispatchGovernance true true true true false = false := by decide

example : emergencyDispatchGovernance true true true true true = true := by decide
example : emergencyDispatchGovernance true true true true false = false := by decide
```

</details>

### [成都市科学技术进步条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33)

索引公布日 2017-08-04，施行日 2017-10-01。

> 第四十六条　鼓励军工单位和有条件的企事业单位开展多种形式的合作，承接国防科技和武器装备科研生产任务，转化军民两用科技成果，拓展军民融合的深度和范围，推动军民技术融合、产品融合、资本融合和人才融合。

[第 46 条 · 科研合作鼓励的主体范围 · 查看 Lean 形式化](成都市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研合作鼓励的主体范围。鼓励所列单位开展合作及科技成果转化 -/
def scienceCooperationEncouraged (coveredInstitution eligibleEnterprise cooperation : Bool) : Bool :=
  cooperation && (coveredInstitution || eligibleEnterprise)

theorem scienceCooperationEligibility :
    scienceCooperationEncouraged false true true = true := by decide

example : scienceCooperationEncouraged true false true = true := by decide
example : scienceCooperationEncouraged false false true = false := by decide
```

</details>

> 第五十五条　科学技术人员在科学技术计划论证、项目申报、奖励评审等工作中弄虚作假、徇私舞弊，其论证、申报、评审结果无效，由有关主管部门记入诚信档案，自该行为被记入诚信档案之日起五年内取消直接责任人员申报科学技术项目或者奖励奖项的资格。

[第 55 条 · 科研失信结果无效与资格取消 · 查看 Lean 形式化](成都市科学技术进步条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研失信结果无效与资格取消。有列举科研失信行为结果无效，记入档案后五年内直接责任人不得申报项目或奖励 -/
def researchOutcomeInvalid (coveredReview fraudOrFavoritism : Bool) : Bool :=
  coveredReview && fraudOrFavoritism

def scienceApplicationBar (loggedMisconduct directlyResponsible : Bool) (wholeYearsElapsed : Nat) : Bool :=
  loggedMisconduct && directlyResponsible && decide (wholeYearsElapsed < 5)

theorem scienceMisconductTimeBoundary :
    scienceApplicationBar true true 4 = true ∧ scienceApplicationBar true true 5 = false := by decide

example : researchOutcomeInvalid true true = true := by decide
example : scienceApplicationBar true false 2 = false := by decide
```

</details>

### [成都市科技创新中心建设条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a)

索引公布日 2021-07-30，施行日 2021-10-01。

> 第三条　本市按照国家、四川省的战略部署，立足新发展阶段、贯彻新发展理念、构建新发展格局、推动高质量发展，将成都建设成创新载体多元、创新主体活跃、创新能力突出、创新人才集聚、创新环境优越的具有全国影响力的科技创新中心，引领带动西部地区高质量发展，为我国建设世界科技强国、实现高水平科技自立自强提供重要支撑。

[第 3 条 · 第三条科技创新中心的目标特征 · 查看 Lean 形式化](成都市科技创新中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条科技创新中心的目标特征。目标包括载体多元、主体活跃、能力突出、人才集聚、环境优越及具有全国影响力 -/
def innovationTarget (diverse active capable clustered favorable national : Bool) : Bool :=
  national && diverse && active && capable && clustered && favorable

theorem innovationTarget_requiresNationalInfluence (diverse active capable clustered favorable : Bool) :
    innovationTarget diverse active capable clustered favorable false = false := by
  rfl

example : innovationTarget true true true true true true = true := by decide
example : innovationTarget true true true true true false = false := by decide
```

</details>

> 第十条　本市突出主体集中、区域集中、资源集中，着力构建国家科技创新中心、西部（成都）科学城、综合性国家科学中心、天府实验室创新平台体系，提升城市科技创新策源能力。

[第 10 条 · 第十条创新平台体系 · 查看 Lean 形式化](成都市科技创新中心建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条创新平台体系。列明四类创新平台 -/
inductive InnovationPlatform where
  | nationalInnovationCenter
  | westernScienceCity
  | nationalScienceCenter
  | tianfuLaboratory
  deriving DecidableEq

def innovationPlatforms : List InnovationPlatform :=
  [.nationalInnovationCenter, .westernScienceCity, .nationalScienceCenter, .tianfuLaboratory]

theorem tianfuIsListedPlatform : InnovationPlatform.tianfuLaboratory ∈ innovationPlatforms := by
  decide

example : innovationPlatforms.length = 4 := by decide
example : innovationPlatforms.length ≠ 3 := by decide
```

</details>

> 第十三条　本市围绕电子信息、生命科学、生态环境等优势领域，按照国家实验室标准组建天府实验室，建设国家实验室成都基地，打造战略科技力量。
> 天府实验室应当坚持问题导向，加快突破关键核心技术，着力解决影响制约国家发展全局和长远利益的重大科技问题。

[第 13 条 · 第十三条第一款平台建设职责 · 查看 Lean 形式化](成都市科技创新中心建设条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第一款平台建设职责。本市按照国家实验室标准组建天府实验室并建设国家实验室成都基地 -/
def laboratoryEstablishment (setUpToNationalStandards buildChengduBase : Bool) : Bool :=
  setUpToNationalStandards && buildChengduBase

theorem laboratoryEstablishment_requiresChengduBase (setUp : Bool) :
    laboratoryEstablishment setUp false = false := by
  cases setUp <;> rfl

example : laboratoryEstablishment true true = true := by decide
example : laboratoryEstablishment true false = false := by decide
```

</details>

> 第四十八条　本市有关单位和个人在推进科技创新过程中，作出的决策未能实现预期目标，但符合法律法规以及国家、四川省和本市有关规定，且勤勉尽责、未牟取非法利益的，不作负面评价，依法免除相关责任。
> 本市有关单位和个人承担探索性强、不确定性高的科技计划项目，未能形成预期科技成果，但已严格履行科研项目合同，未违反诚信要求的，不作负面评价，依法免除相关责任。

[第 48 条 · 第四十八条两款容错条件 · 查看 Lean 形式化](成都市科技创新中心建设条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十八条两款容错条件。分别记录推进科技创新的决策与探索性强且不确定性高的科技计划项目的容错条件 -/
def innovationRelief
    (decisionGoalMissed compliant diligent illegalGain exploratory uncertain
      resultMissed contractFulfilled integrityBreached : Bool) : Bool :=
  (decisionGoalMissed && compliant && diligent && !illegalGain) ||
  (exploratory && uncertain && resultMissed && contractFulfilled && !integrityBreached)

theorem innovationRelief_ofProjectConditions (missed compliant diligent gain : Bool) :
    innovationRelief missed compliant diligent gain true true true true false = true := by
  simp [innovationRelief]

example : innovationRelief true true true false false false false false false = true := by decide
example : innovationRelief true true true true true true true true true = false := by decide
```

</details>

### [成都市美丽宜居公园城市建设条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第八条　本市依托以大熊猫国家公园为主体的自然保护地、生态廊道、天府绿道、天府蓝网以及全域公园体系等构建山水林田湖城为一体的生态基础。

[第 8 条 · 生态基础的规划构成 · 查看 Lean 形式化](成都市美丽宜居公园城市建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态基础的规划构成。以自然保护地及生态廊道、绿道、蓝网和全域公园体系构建一体生态基础 -/
def parkCityEcologicalNetwork (protectedNaturalAreas ecologicalCorridors greenways waterNetwork citywideParks : Bool) : Bool :=
  protectedNaturalAreas && ecologicalCorridors && greenways && waterNetwork && citywideParks

theorem parkCityEcologicalNetworkBoundary :
    parkCityEcologicalNetwork true true true true true = true ∧ parkCityEcologicalNetwork true true true true false = false := by decide

example : parkCityEcologicalNetwork true true true true true = true := by decide
example : parkCityEcologicalNetwork true true true true false = false := by decide
```

</details>

### [成都市行政执法责任制条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f)

国家库快照版本 4028abcc612777930161288457213c7f。

> 第六条　行政执法机关的主要负责人为行政执法责任制的责任人。

[第 6 条 · 行政执法责任制责任人 · 查看 Lean 形式化](成都市行政执法责任制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法责任制责任人。行政执法机关的主要负责人担任行政执法责任制责任人 -/
def administrativeEnforcementResponsibility (administrativeEnforcementAgency principalHead : Bool) : Bool :=
  administrativeEnforcementAgency && principalHead

theorem administrativeEnforcementResponsibilityBoundary :
    administrativeEnforcementResponsibility true true = true ∧ administrativeEnforcementResponsibility true false = false := by decide

example : administrativeEnforcementResponsibility true true = true := by decide
example : administrativeEnforcementResponsibility true false = false := by decide
```

</details>

### [成都市食用农产品质量安全条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146)

施行日 2007-01-01。

> 第三条　本条例所称食用农产品，是指经种植、养殖、采摘、捕捞等农业生产活动形成的，供人类食用的动植物、微生物及其产品。

[第 3 条 · 第三条食用农产品定义 · 查看 Lean 形式化](成都市食用农产品质量安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条食用农产品定义。农业生产形成且供人类食用的动植物、微生物及其产品属于本条例定义 -/
def edibleFarmProduct (agriculturalOrigin qualifyingProduct humanConsumption : Bool) : Bool :=
  humanConsumption && agriculturalOrigin && qualifyingProduct

theorem edibleFarmProduct_requiresHumanConsumption (origin category : Bool) :
    edibleFarmProduct origin category false = false := by rfl

example : edibleFarmProduct true true true = true := by decide
example : edibleFarmProduct true true false = false := by decide
```

</details>

> 第八条　禁止向食用农产品生产场所排放重金属、硝酸盐、油类、酸液、碱液、剧毒废液、放射性废水或未经处理的含病原体的污水、废气，或者倾倒、填埋含有有毒有害物质超过国家标准规定的固体废弃物。

[第 8 条 · 第八条向生产场所排放及倾倒、填埋的禁止范围 · 查看 Lean 形式化](成都市食用农产品质量安全条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条向生产场所排放及倾倒、填埋的禁止范围。禁止向食用农产品生产场所排放条文列明的污染物，或倾倒、填埋有毒有害物质含量超出国家标准的固体废弃物 -/
def productionSiteProhibition
    (foodProductionSite listedDischarge dumpingOrLandfill exceedsNationalStandard : Bool) : Bool :=
  foodProductionSite && (listedDischarge || (dumpingOrLandfill && exceedsNationalStandard))

theorem productionSiteProhibition_ofListedDischarge (disposal overLimit : Bool) :
    productionSiteProhibition true true disposal overLimit = true := by rfl

example : productionSiteProhibition true false true true = true := by decide
example : productionSiteProhibition true false true false = false := by decide
```

</details>

### [成都市促进律师业发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91)

索引公布日 2026-09-29。

> 第二十三条　本条例自2026年12月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [成都市《中华人民共和国河道管理条例》实施办法](原文/成都市《中华人民共和国河道管理条例》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f) | 29 | [1](成都市《中华人民共和国河道管理条例》实施办法.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L214) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 组织实施主体](条文补录2201.lean#L12) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [8](成都市《中华人民共和国河道管理条例》实施办法.lean#L24) · [9](成都市《中华人民共和国河道管理条例》实施办法.lean#L37) · [10](成都市《中华人民共和国河道管理条例》实施办法.lean#L64) · [第 11 条 · 规划方案核对](条文补录1401.lean#L13) · [第 12 条 · 分项义务](条文补录301.lean#L36) · [第 13 条 · 条件禁止](条文补录401.lean#L15) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [15](成都市《中华人民共和国河道管理条例》实施办法.lean#L85) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 21 条 · 会同办理](条文补录1201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L218) · [第 23 条 · 规定要求核对](条文补录1401.lean#L26) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [25](成都市《中华人民共和国河道管理条例》实施办法.lean#L97) · [第 26 条 · 义务](行为规范001.lean#L222) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L14) |
| [成都市《中华人民共和国渔业法》实施办法](原文/成都市《中华人民共和国渔业法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 7 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 8 条 · 义务](行为规范001.lean#L229) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L233) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 通知告知要求](条文补录2401.lean#L11) · [17](成都市《中华人民共和国渔业法》实施办法.lean#L11) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 21 条 · 义务](行为规范001.lean#L237) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 义务](行为规范001.lean#L241) · [第 26 条 · 禁止](行为规范001.lean#L245) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 29 条 · 罚款区间](数值规则.lean#L32) · [第 30 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 33 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 35 条 · 经准许或通过后的事项时序](条文补录14404.lean#L12) |
| [成都市《中华人民共和国献血法》实施办法](原文/成都市《中华人民共和国献血法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e) | 24 | [1](成都市《中华人民共和国献血法》实施办法.lean#L11) · [2](成都市《中华人民共和国献血法》实施办法.lean#L24) · [第 3 条 · 鼓励事项](条文补录1501.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [5](成都市《中华人民共和国献血法》实施办法.lean#L36) · [第 6 条 · 制定文件](条文补录1601.lean#L38) · [第 7 条 · 开展活动](条文补录1701.lean#L12) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [9](成都市《中华人民共和国献血法》实施办法.lean#L51) · [10](成都市《中华人民共和国献血法》实施办法.lean#L171) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [12](成都市《中华人民共和国献血法》实施办法.lean#L65) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L39) · [14](成都市《中华人民共和国献血法》实施办法.lean#L77) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [16](成都市《中华人民共和国献血法》实施办法.lean#L89) · [17](成都市《中华人民共和国献血法》实施办法.lean#L101) · [第 18 条 · 罚款区间](数值规则.lean#L47) · [第 19 条 · 罚款区间](条文补录001.lean#L14) · [20](成都市《中华人民共和国献血法》实施办法.lean#L113) · [21](成都市《中华人民共和国献血法》实施办法.lean#L125) · [第 22 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [23](成都市《中华人民共和国献血法》实施办法.lean#L137) · [24](成都市《中华人民共和国献血法》实施办法.lean#L149) |
| [成都市人民代表大会常务委员会任免国家机关工作人员条例](原文/成都市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L104) · [6](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [7](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L30) · [第 8 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 9 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 10 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 11 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 12 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 13 条 · 条件禁令分支核对](条文补录3701.lean#L40) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 制定编制主体](条文补录2201.lean#L38) · [第 16 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 20 条 · 过半数](条文补录101.lean#L27) · [21](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L60) · [第 22 条 · 公示公开要求](条文补录2401.lean#L24) · [第 23 条 · 过半数](条文补录101.lean#L46) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 报告报送要求](条文补录2401.lean#L37) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [28](成都市人民代表大会常务委员会任免国家机关工作人员条例.lean#L78) · [第 29 条 · 过半数](条文补录101.lean#L63) · [第 30 条 · 通知告知要求](条文补录2401.lean#L50) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 33 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 35 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录14201.lean#L42) |
| [成都市人民代表大会常务委员会执法检查条例](原文/成都市人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2) | 27 | [1](成都市人民代表大会常务委员会执法检查条例.lean#L11) · [2](成都市人民代表大会常务委员会执法检查条例.lean#L24) · [第 3 条 · 条件许可行为](条文补录901.lean#L64) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [5](成都市人民代表大会常务委员会执法检查条例.lean#L36) · [第 6 条 · 分句条件义务](条文补录601.lean#L53) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 可选行为记录](条文补录9901.lean#L12) · [9](成都市人民代表大会常务委员会执法检查条例.lean#L51) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 12 条 · 组织实施主体](条文补录2201.lean#L51) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 期限余量](数值规则.lean#L102) · [16](成都市人民代表大会常务委员会执法检查条例.lean#L65) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 19 条 · 日数余量](条文补录001.lean#L267) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L39) · [24](成都市人民代表大会常务委员会执法检查条例.lean#L79) · [25](成都市人民代表大会常务委员会执法检查条例.lean#L99) · [26](成都市人民代表大会常务委员会执法检查条例.lean#L116) · [第 27 条 · 何时开始施行](条文补录001.lean#L282) |
| [成都市优化营商环境条例](原文/成都市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 11 条 · 禁止](行为规范001.lean#L24) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L28) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [第 17 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 分项禁止](条文补录301.lean#L113) · [第 20 条 · 并列时效核对](条文补录2301.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 26 条 · 义务](行为规范001.lean#L36) · [第 27 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 30 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L40) · [第 32 条 · 层级履行核对](条文补录4701.lean#L13) · [第 33 条 · 并列两项任务](条文补录1101.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L44) · [第 35 条 · 义务](行为规范001.lean#L48) · [第 36 条 · 同句分段核对禁止与义务](条文补录13001.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L52) · [第 38 条 · 义务](行为规范001.lean#L56) · [第 39 条 · 义务](行为规范001.lean#L60) · [第 40 条 · 层级履行核对](条文补录4701.lean#L28) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 42 条 · 义务](行为规范001.lean#L64) · [第 43 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 44 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 45 条 · 义务](行为规范001.lean#L68) · [第 46 条 · 义务](行为规范001.lean#L72) · [第 47 条 · 义务](行为规范001.lean#L76) · [第 48 条 · 义务](行为规范001.lean#L80) · [第 49 条 · 义务](行为规范001.lean#L84) · [第 50 条 · 义务](行为规范001.lean#L88) · [第 51 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 53 条 · 条件权利行使](条文补录901.lean#L77) · [第 54 条 · 义务](行为规范001.lean#L92) · [第 55 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 56 条 · 义务](行为规范001.lean#L96) · [第 57 条 · 条件禁止](条文补录401.lean#L145) · [第 58 条 · 明列依据与办理记录核对](条文补录14802.lean#L11) · [第 59 条 · 义务](行为规范001.lean#L100) · [第 60 条 · 组织实施主体](条文补录2201.lean#L64) · [61](成都市优化营商环境条例.lean#L11) · [第 62 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 64 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 65 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 66 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 67 条 · 义务](行为规范001.lean#L104) · [第 68 条 · 办理程度核对](条文补录2501.lean#L26) · [第 69 条 · 加强工作](条文补录1701.lean#L25) · [第 70 条 · 支持事项](条文补录1501.lean#L26) · [第 71 条 · 法律法规转致](条文补录1001.lean#L39) · [第 72 条 · 何时开始施行](条文补录14201.lean#L59) |
| [成都市供水管理条例](原文/成都市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L282) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L363) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 8 条 · 并列三项任务](条文补录1101.lean#L130) · [第 9 条 · 组织职责核对](条文补录2801.lean#L78) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 规定要求核对](条文补录1401.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 主体许可行为](条文补录901.lean#L116) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 条件禁止](条文补录401.lean#L197) · [第 16 条 · 明确事项核对](条文补录3001.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L367) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 21 条 · 办理管理主体](条文补录2201.lean#L103) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 24 条 · 禁止行为](条文补录001.lean#L412) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 26 条 · 可选行为记录](条文补录14816.lean#L12) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 28 条 · 制定文件](条文补录1601.lean#L142) · [第 29 条 · 工作日数余量](条文补录001.lean#L433) · [第 30 条 · 条件许可行为](条文补录901.lean#L129) · [第 31 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L68) · [33](成都市供水管理条例.lean#L15) · [第 34 条 · 分句条件义务](条文补录601.lean#L157) · [第 35 条 · 主体权利行使](条文补录901.lean#L142) · [第 36 条 · 罚款区间](条文补录001.lean#L447) · [第 37 条 · 罚款区间](条文补录001.lean#L460) · [第 38 条 · 法律法规转致](条文补录1001.lean#L65) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 40 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 41 条 · 何时开始施行](条文补录14201.lean#L87) |
| [成都市公共厕所管理条例](原文/成都市公共厕所管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L350) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L389) · [第 6 条 · 义务](行为规范001.lean#L393) · [第 7 条 · 规定要求核对](条文补录1401.lean#L117) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 10 条 · 禁止](行为规范001.lean#L397) · [第 11 条 · 义务](行为规范001.lean#L401) · [第 12 条 · 任一情形](条文补录001.lean#L474) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 14 条 · 协调关系核对](条文补录2701.lean#L25) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 16 条 · 免费办理](条文补录1201.lean#L182) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 19 条 · 法律法规转致](条文补录1001.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L405) · [第 21 条 · 义务](行为规范001.lean#L409) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 25 条 · 条件义务](条文补录401.lean#L223) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 普遍禁止](条文补录701.lean#L40) · [第 28 条 · 分项禁止](条文补录301.lean#L366) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [30](成都市公共厕所管理条例.lean#L11) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 32 条 · 任一情形](条文补录001.lean#L491) · [第 33 条 · 罚款区间](数值规则.lean#L143) · [第 34 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 35 条 · 鼓励事项](条文补录1501.lean#L152) · [第 36 条 · 何时开始施行](条文补录14201.lean#L115) |
| [成都市公共场所控制吸烟条例](原文/成都市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31) | 25 | [1](成都市公共场所控制吸烟条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 层级职责核对](条文补录4701.lean#L58) · [5](成都市公共场所控制吸烟条例.lean#L24) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [10](成都市公共场所控制吸烟条例.lean#L37) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 13 条 · 分句条件禁止](条文补录601.lean#L183) · [第 14 条 · 鼓励事项](条文补录1501.lean#L166) · [第 15 条 · 并列三项任务](条文补录1101.lean#L299) · [第 16 条 · 义务](行为规范001.lean#L416) · [17](成都市公共场所控制吸烟条例.lean#L50) · [18](成都市公共场所控制吸烟条例.lean#L77) · [第 19 条 · 罚款区间](条文补录001.lean#L506) · [第 20 条 · 罚款区间](条文补录001.lean#L520) · [第 21 条 · 罚款区间](数值规则.lean#L156) · [22](成都市公共场所控制吸烟条例.lean#L89) · [第 23 条 · 法律法规转致](条文补录1001.lean#L104) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L129) |
| [成都市公共场所治安管理规定](原文/成都市公共场所治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [5](成都市公共场所治安管理规定.lean#L11) · [第 6 条 · 阶段义务](条文补录501.lean#L54) · [7](成都市公共场所治安管理规定.lean#L27) · [第 8 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 9 条 · 日数余量](条文补录001.lean#L534) · [第 10 条 · 日数余量](条文补录001.lean#L548) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 14 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 15 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 16 条 · 任一情形](条文补录001.lean#L562) · [第 17 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 18 条 · 罚款上限](条文补录101.lean#L95) · [第 19 条 · 罚款区间](数值规则.lean#L170) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 22 条 · 何时开始施行](条文补录14402.lean#L31) |
| [成都市公园条例](原文/成都市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 制度运行与推行核对](条文补录14812.lean#L11) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 鼓励事项](条文补录1501.lean#L180) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 17 条 · 禁止行为与对象同案核对](条文补录14819.lean#L12) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 21 条 · 条件禁止](条文补录401.lean#L236) · [第 22 条 · 适用语境与履行义务](条文补录14821.lean#L28) · [第 23 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L97) · [第 24 条 · 提前量](条文补录101.lean#L107) · [第 25 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 27 条 · 义务](行为规范001.lean#L423) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [30](成都市公园条例.lean#L11) · [31](成都市公园条例.lean#L25) · [第 32 条 · 赔偿和致损归属核对](条文补录13701.lean#L65) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 35 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L102) · [第 36 条 · 罚款区间](条文补录001.lean#L577) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 38 条 · 罚款区间](条文补录001.lean#L592) · [第 39 条 · 罚款区间](条文补录001.lean#L609) · [第 40 条 · 罚款区间](数值规则.lean#L183) · [第 41 条 · 罚款区间](条文补录001.lean#L628) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 44 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 45 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 46 条 · 履职行为行政处分核对](条文补录14801.lean#L12) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 48 条 · 何时开始施行](条文补录001.lean#L651) |
| [成都市养犬管理条例](原文/成都市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [3](成都市养犬管理条例.lean#L11) · [4](成都市养犬管理条例.lean#L31) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [6](成都市养犬管理条例.lean#L44) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L245) · [第 8 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 9 条 · 协助职责核对](条文补录2801.lean#L104) · [第 10 条 · 并列义务](条文补录401.lean#L301) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 13 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 日数余量](条文补录001.lean#L692) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 17 条 · 期限余量](数值规则.lean#L214) · [第 18 条 · 清单义务适用](条文补录2001.lean#L41) · [第 19 条 · 工作日数余量](条文补录001.lean#L707) · [第 20 条 · 日数余量](条文补录001.lean#L721) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 22 条 · 规定要求核对](条文补录1401.lean#L143) · [第 23 条 · 阶段义务](条文补录501.lean#L80) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L441) · [第 26 条 · 阶段义务](条文补录501.lean#L93) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 28 条 · 分项义务](条文补录301.lean#L429) · [第 29 条 · 数量上限](条文补录101.lean#L148) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 条件许可行为](条文补录901.lean#L155) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L139) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 34 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 35 条 · 条件许可行为](条文补录901.lean#L168) · [第 36 条 · 条件义务](条文补录401.lean#L327) · [第 37 条 · 条件义务](条文补录401.lean#L340) · [第 38 条 · 条件许可行为](条文补录901.lean#L181) · [第 39 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 前件合读与禁止行为](条文补录15301.lean#L299) · [第 41 条 · 可选办理方式](条文补录3101.lean#L68) · [第 42 条 · 罚款区间](条文补录001.lean#L738) · [第 43 条 · 罚款区间](条文补录001.lean#L760) · [44](成都市养犬管理条例.lean#L64) · [第 45 条 · 法律法规转致](条文补录1001.lean#L156) · [第 46 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 47 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 48 条 · 何时开始施行](条文补录001.lean#L778) |
| [成都市养老服务促进条例](原文/成都市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 6 条 · 义务](行为规范001.lean#L448) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 村居委员会职责](条文补录701.lean#L92) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L452) · [第 11 条 · 分句条件义务](条文补录601.lean#L196) · [第 12 条 · 分句条件义务](条文补录601.lean#L209) · [第 13 条 · 义务](行为规范001.lean#L456) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 15 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L76) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 19 条 · 义务](行为规范001.lean#L460) · [第 20 条 · 分项义务](条文补录301.lean#L451) · [第 21 条 · 协助职责核对](条文补录2801.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L464) · [第 23 条 · 义务](行为规范001.lean#L468) · [第 24 条 · 义务](行为规范001.lean#L472) · [第 25 条 · 义务](行为规范001.lean#L476) · [第 26 条 · 义务](行为规范001.lean#L480) · [第 27 条 · 分句条件义务](条文补录601.lean#L222) · [第 28 条 · 并列义务](条文补录401.lean#L366) · [第 29 条 · 并列义务](条文补录401.lean#L379) · [第 30 条 · 义务](行为规范001.lean#L484) · [第 31 条 · 义务](行为规范001.lean#L488) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 33 条 · 义务](行为规范001.lean#L492) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L195) · [37](成都市养老服务促进条例.lean#L11) · [第 38 条 · 适应关系核对](条文补录2701.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L496) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 41 条 · 义务](行为规范001.lean#L500) · [第 42 条 · 义务](行为规范001.lean#L504) · [第 43 条 · 义务](行为规范001.lean#L508) · [第 44 条 · 义务](行为规范001.lean#L512) · [第 45 条 · 义务](行为规范001.lean#L516) · [第 46 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 49 条 · 义务](行为规范001.lean#L520) · [第 50 条 · 义务](行为规范001.lean#L524) · [第 51 条 · 支持事项](条文补录1501.lean#L222) · [第 52 条 · 义务](行为规范001.lean#L528) · [第 53 条 · 义务](行为规范001.lean#L532) · [第 54 条 · 义务](行为规范001.lean#L536) · [第 55 条 · 义务](行为规范001.lean#L540) · [第 56 条 · 义务](行为规范001.lean#L544) · [第 57 条 · 义务](行为规范001.lean#L548) · [第 58 条 · 义务](行为规范001.lean#L552) · [第 59 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 60 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 61 条 · 法律法规转致](条文补录1001.lean#L169) · [第 62 条 · 罚款区间](数值规则.lean#L228) · [第 63 条 · 倍数罚款](条文补录101.lean#L165) · [第 64 条 · 何时开始施行](条文补录14201.lean#L157) |
| [成都市古树名木保护管理规定](原文/成都市古树名木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L605) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L609) · [第 8 条 · 义务](行为规范001.lean#L613) · [第 9 条 · 主体许可行为](条文补录901.lean#L220) · [第 10 条 · 并列三项任务](条文补录1101.lean#L312) · [11](成都市古树名木保护管理规定.lean#L11) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 13 条 · 决定审批主体](条文补录2201.lean#L168) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 15 条 · 周期办理](条文补录1201.lean#L234) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 18 条 · 分句条件义务](条文补录601.lean#L248) · [第 19 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 工作日数余量](条文补录001.lean#L880) · [第 21 条 · 期限余量](数值规则.lean#L269) · [第 22 条 · 并列义务](条文补录401.lean#L470) · [第 23 条 · 禁止行为](条文补录001.lean#L893) · [第 24 条 · 分句条件义务](条文补录601.lean#L261) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 26 条 · 任一情形](条文补录001.lean#L911) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 28 条 · 阶段义务](条文补录501.lean#L106) · [第 29 条 · 列举情形之一](条文补录301.lean#L558) · [第 30 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 任一情形](条文补录001.lean#L928) · [第 32 条 · 罚款区间](条文补录001.lean#L943) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 34 条 · 办理管理主体](条文补录2201.lean#L181) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L173) · [第 36 条 · 何时开始施行](条文补录001.lean#L956) |
| [成都市地下空间开发利用管理条例](原文/成都市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L145) · [第 6 条 · 组织活动](条文补录1701.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L149) · [第 8 条 · 义务](行为规范001.lean#L153) · [第 9 条 · 鼓励事项](条文补录1501.lean#L250) · [第 10 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 12 条 · 义务](行为规范001.lean#L157) · [第 13 条 · 义务](行为规范001.lean#L161) · [第 14 条 · 义务](行为规范001.lean#L165) · [15](成都市地下空间开发利用管理条例.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 17 条 · 并列行为核对](条文补录2301.lean#L96) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 19 条 · 条件禁止](条文补录401.lean#L509) · [第 20 条 · 并列义务](条文补录401.lean#L522) · [第 21 条 · 鼓励事项](条文补录1501.lean#L264) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 23 条 · 标准规范核对](条文补录1401.lean#L208) · [第 24 条 · 分句条件禁止](条文补录601.lean#L287) · [第 25 条 · 及时办理](条文补录1201.lean#L273) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 28 条 · 条件义务](条文补录401.lean#L535) · [第 29 条 · 及时办理](条文补录1201.lean#L286) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 32 条 · 义务中的两项关联记录](条文补录11901.lean#L29) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 36 条 · 限期指令核对](条文补录2601.lean#L68) · [第 37 条 · 倍数罚款](条文补录101.lean#L225) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 40 条 · 何时开始施行](条文补录14201.lean#L171) |
| [成都市地方立法条例](原文/成都市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 条件义务](条文补录401.lean#L574) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 义务](行为规范001.lean#L654) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 14 条 · 办理程度核对](条文补录2501.lean#L156) · [第 15 条 · 分项义务](条文补录301.lean#L594) · [第 16 条 · 义务](行为规范001.lean#L658) · [第 17 条 · 明确事项核对](条文补录3001.lean#L64) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L587) · [第 21 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 22 条 · 数量下限](条文补录101.lean#L239) · [第 23 条 · 任一情形](条文补录001.lean#L1167) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 25 条 · 报告报送要求](条文补录2401.lean#L63) · [第 26 条 · 日数余量](条文补录001.lean#L1183) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 28 条 · 条件义务](条文补录401.lean#L600) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 30 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 34 条 · 并列行为核对](条文补录2301.lean#L110) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 36 条 · 过半数](条文补录101.lean#L251) · [第 37 条 · 条件义务](条文补录401.lean#L613) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 43 条 · 条件义务](条文补录401.lean#L626) · [第 44 条 · 阶段义务](条文补录501.lean#L145) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 46 条 · 任一情形](条文补录001.lean#L1208) · [第 47 条 · 数量下限](条文补录101.lean#L264) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 49 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 50 条 · 过半数](条文补录101.lean#L277) · [第 51 条 · 可选决策程序](条文补录3101.lean#L166) · [第 52 条 · 办理管理主体](条文补录2201.lean#L194) · [第 53 条 · 任一情形](条文补录001.lean#L1223) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 55 条 · 可选行为记录](条文补录9901.lean#L50) · [第 56 条 · 清单义务适用](条文补录2001.lean#L55) · [第 57 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 58 条 · 过半数](条文补录101.lean#L292) · [第 59 条 · 期限余量](数值规则.lean#L309) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 61 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 63 条 · 条件许可行为](条文补录901.lean#L233) · [第 64 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 66 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 67 条 · 办理管理主体](条文补录2201.lean#L207) · [第 68 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 69 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 70 条 · 主体许可行为](条文补录901.lean#L246) · [71](成都市地方立法条例.lean#L11) · [72](成都市地方立法条例.lean#L25) · [第 73 条 · 条件义务](条文补录401.lean#L639) · [第 74 条 · 条件义务](条文补录401.lean#L652) · [第 75 条 · 遵照依据核对](条文补录2701.lean#L116) · [76](成都市地方立法条例.lean#L43) · [第 77 条 · 何时开始施行](条文补录14201.lean#L199) |
| [成都市城乡规划条例](原文/成都市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [3](成都市城乡规划条例.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L614) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范001.lean#L665) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 8 条 · 义务](行为规范001.lean#L669) · [第 9 条 · 加强工作](条文补录1701.lean#L129) · [第 10 条 · 结合关系核对](条文补录2701.lean#L129) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 12 条 · 办理程度核对](条文补录2501.lean#L169) · [第 13 条 · 公示公开要求](条文补录2401.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L673) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 组织实施主体](条文补录2201.lean#L220) · [第 18 条 · 直接负责事项](条文补录801.lean#L311) · [第 19 条 · 阶段义务](条文补录501.lean#L171) · [第 20 条 · 组织实施主体](条文补录2201.lean#L233) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 25 条 · 报告报送要求](条文补录2401.lean#L89) · [第 26 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 28 条 · 会同分工核对](条文补录4401.lean#L28) · [第 29 条 · 条件义务](条文补录401.lean#L665) · [第 30 条 · 日数余量](条文补录001.lean#L1238) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 33 条 · 普遍禁止](条文补录701.lean#L144) · [第 34 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 36 条 · 阶段义务](条文补录501.lean#L184) · [第 37 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L195) · [42](成都市城乡规划条例.lean#L29) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 46 条 · 数量上限](条文补录101.lean#L306) · [第 47 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 48 条 · 条件义务](条文补录401.lean#L678) · [第 49 条 · 列举情形之一](条文补录301.lean#L634) · [第 50 条 · 条件义务](条文补录401.lean#L691) · [第 51 条 · 如实提供](条文补录1201.lean#L312) · [第 52 条 · 数量下限](条文补录101.lean#L317) · [第 53 条 · 条件义务](条文补录401.lean#L704) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 55 条 · 期限余量](数值规则.lean#L327) · [第 56 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 57 条 · 登记备案要求](条文补录2401.lean#L102) · [第 58 条 · 主语或事项与履行记录](条文补录10701.lean#L140) · [第 59 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 60 条 · 义务](行为规范001.lean#L677) · [第 61 条 · 义务](行为规范001.lean#L681) · [第 62 条 · 条件权利行使](条文补录901.lean#L259) · [第 63 条 · 义务](行为规范001.lean#L685) · [第 64 条 · 主体权利行使](条文补录901.lean#L272) · [第 65 条 · 直接负责事项](条文补录801.lean#L326) · [第 66 条 · 任一情形](条文补录001.lean#L1253) · [第 67 条 · 任一情形](条文补录001.lean#L1269) · [第 68 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L131) · [第 69 条 · 倍数罚款](条文补录101.lean#L331) · [第 70 条 · 倍数罚款](条文补录101.lean#L345) · [第 71 条 · 罚款区间](条文补录001.lean#L1293) · [第 72 条 · 责令停止事项核对](条文补录14808.lean#L11) · [第 73 条 · 罚款区间](条文补录001.lean#L1306) · [第 74 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 75 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 76 条 · 任一情形](条文补录001.lean#L1320) · [第 77 条 · 条件许可行为](条文补录901.lean#L285) · [第 78 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 79 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 80 条 · 义务](行为规范001.lean#L689) · [第 81 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 82 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 83 条 · 何时开始施行](条文补录14201.lean#L216) |
| [成都市城市景观风貌保护条例](原文/成都市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413) | 60 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L743) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L787) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 制定编制主体](条文补录2201.lean#L246) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 义务](行为规范001.lean#L791) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L795) · [第 12 条 · 会同办理](条文补录1201.lean#L338) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 14 条 · 义务](行为规范001.lean#L799) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 16 条 · 分句条件禁止](条文补录601.lean#L378) · [第 17 条 · 义务](行为规范001.lean#L803) · [第 18 条 · 义务](行为规范001.lean#L807) · [第 19 条 · 义务](行为规范001.lean#L811) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 21 条 · 规定要求核对](条文补录1401.lean#L247) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 23 条 · 分项禁止](条文补录301.lean#L759) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L815) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 27 条 · 普遍禁止](条文补录701.lean#L157) · [第 28 条 · 并列义务](条文补录401.lean#L743) · [第 29 条 · 两项禁止](条文补录601.lean#L391) · [第 30 条 · 清单义务适用](条文补录2001.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L819) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 33 条 · 阶段义务](条文补录501.lean#L197) · [第 34 条 · 义务](行为规范001.lean#L823) · [第 35 条 · 义务](行为规范001.lean#L827) · [第 36 条 · 加强工作](条文补录1701.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L831) · [第 38 条 · 义务](行为规范001.lean#L835) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 42 条 · 条件禁止](条文补录401.lean#L756) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 45 条 · 义务](行为规范001.lean#L839) · [46](成都市城市景观风貌保护条例.lean#L11) · [第 47 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 48 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 49 条 · 分项义务](条文补录301.lean#L778) · [第 50 条 · 规划方案核对](条文补录1401.lean#L260) · [第 51 条 · 条件义务](条文补录401.lean#L769) · [第 52 条 · 义务](行为规范001.lean#L843) · [第 53 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 55 条 · 责令事项核对](条文补录2601.lean#L82) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 57 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 58 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 59 条 · 可选行为记录](条文补录9901.lean#L69) · [第 60 条 · 何时开始施行](条文补录001.lean#L1434) |
| [成都市城市管理综合行政执法条例](原文/成都市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f) | 48 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L869) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L896) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 7 条 · 并列义务](条文补录401.lean#L821) · [第 8 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 9 条 · 条件许可行为](条文补录901.lean#L337) · [第 10 条 · 条件义务](条文补录401.lean#L834) · [第 11 条 · 义务](行为规范001.lean#L900) · [第 12 条 · 两项明确义务](条文补录601.lean#L482) · [第 13 条 · 登记备案要求](条文补录2401.lean#L115) · [第 14 条 · 及时办理](条文补录1201.lean#L377) · [第 15 条 · 义务](行为规范001.lean#L904) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 17 条 · 数量下限](条文补录101.lean#L373) · [第 18 条 · 条件义务](条文补录401.lean#L847) · [第 19 条 · 条件许可行为](条文补录901.lean#L350) · [第 20 条 · 日数余量](条文补录001.lean#L1492) · [第 21 条 · 分句条件义务](条文补录601.lean#L495) · [第 22 条 · 义务](行为规范001.lean#L908) · [第 23 条 · 义务](行为规范001.lean#L912) · [第 24 条 · 日数余量](条文补录001.lean#L1511) · [第 25 条 · 分项义务](条文补录301.lean#L885) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 27 条 · 日数余量](条文补录001.lean#L1525) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 29 条 · 及时办理](条文补录1201.lean#L390) · [第 30 条 · 条件许可行为](条文补录901.lean#L363) · [第 31 条 · 并列两项任务](条文补录1101.lean#L338) · [第 32 条 · 义务](行为规范001.lean#L916) · [第 33 条 · 义务](行为规范001.lean#L920) · [第 34 条 · 义务](行为规范001.lean#L924) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 36 条 · 义务](行为规范001.lean#L928) · [第 37 条 · 日数余量](条文补录001.lean#L1540) · [第 38 条 · 期限余量](数值规则.lean#L370) · [第 39 条 · 义务](行为规范001.lean#L932) · [第 40 条 · 义务](行为规范001.lean#L936) · [第 41 条 · 加强工作](条文补录1701.lean#L194) · [第 42 条 · 义务](行为规范001.lean#L940) · [第 43 条 · 义务](行为规范001.lean#L944) · [第 44 条 · 并列义务](条文补录401.lean#L860) · [第 45 条 · 任一情形](条文补录001.lean#L1556) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L137) · [47](成都市城市管理综合行政执法条例.lean#L11) · [第 48 条 · 何时开始施行](条文补录14201.lean#L244) |
| [成都市城市轨道交通管理条例](原文/成都市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c) | 74 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 义务](行为规范001.lean#L951) · [第 6 条 · 直接负责事项](条文补录801.lean#L371) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 并列三项任务](条文补录1101.lean#L351) · [第 9 条 · 义务](行为规范001.lean#L955) · [第 10 条 · 条件义务](条文补录401.lean#L873) · [第 11 条 · 阶段义务](条文补录501.lean#L223) · [第 12 条 · 阶段义务](条文补录501.lean#L236) · [13](成都市城市轨道交通管理条例.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 16 条 · 规定要求核对](条文补录1401.lean#L299) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 18 条 · 办理管理主体](条文补录2201.lean#L259) · [第 19 条 · 条件义务](条文补录401.lean#L899) · [第 20 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 22 条 · 数量下限](条文补录101.lean#L386) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 24 条 · 鼓励事项](条文补录1501.lean#L334) · [第 25 条 · 可选办理方式](条文补录3101.lean#L194) · [第 26 条 · 首项核对明列职责](条文补录17501.lean#L75) · [第 27 条 · 分项义务](条文补录301.lean#L905) · [第 28 条 · 分项义务](条文补录301.lean#L925) · [第 29 条 · 义务](行为规范001.lean#L959) · [第 30 条 · 义务](行为规范001.lean#L963) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 34 条 · 在字限定与同案行为核对](条文补录8101.lean#L86) · [第 35 条 · 周期办理](条文补录1201.lean#L403) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 37 条 · 并列行为核对](条文补录2301.lean#L138) · [第 38 条 · 条件义务](条文补录401.lean#L912) · [第 39 条 · 清单义务适用](条文补录2001.lean#L83) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 41 条 · 分项禁止](条文补录301.lean#L944) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [43](成都市城市轨道交通管理条例.lean#L25) · [第 44 条 · 制定编制主体](条文补录2201.lean#L272) · [第 45 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L165) · [第 46 条 · 期限余量](数值规则.lean#L384) · [第 47 条 · 直接负责事项](条文补录801.lean#L386) · [第 48 条 · 条件义务](条文补录401.lean#L925) · [第 49 条 · 条件义务](条文补录401.lean#L938) · [第 50 条 · 分句条件义务](条文补录601.lean#L534) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 52 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 53 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 54 条 · 普遍禁止](条文补录701.lean#L170) · [第 55 条 · 前件合读与禁止行为](条文补录15301.lean#L479) · [第 56 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 58 条 · 义务](行为规范001.lean#L967) · [第 59 条 · 首项核对明列职责](条文补录17501.lean#L96) · [第 60 条 · 分项义务](条文补录301.lean#L966) · [第 61 条 · 分项禁止](条文补录301.lean#L987) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 63 条 · 阶段禁止](条文补录501.lean#L249) · [第 64 条 · 义务](行为规范001.lean#L971) · [第 65 条 · 罚款区间](条文补录001.lean#L1576) · [第 66 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L199) · [第 67 条 · 任一情形](条文补录001.lean#L1602) · [第 68 条 · 罚款区间](条文补录001.lean#L1618) · [第 69 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L45) · [第 70 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 71 条 · 追责前提及认定核对](条文补录13701.lean#L209) · [第 72 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 73 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 74 条 · 何时开始施行](条文补录14201.lean#L258) |
| [成都市妇女权益保障条例](原文/成都市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8) | 43 | [1](成都市妇女权益保障条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1072) · [第 3 条 · 直接负责事项](条文补录801.lean#L461) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 听取职责核对](条文补录2801.lean#L312) · [第 7 条 · 义务](行为规范001.lean#L1075) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 9 条 · 加强工作](条文补录1701.lean#L220) · [第 10 条 · 主体许可行为](条文补录901.lean#L376) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 适应关系核对](条文补录2701.lean#L220) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 14 条 · 义务](行为规范001.lean#L1079) · [第 15 条 · 义务](行为规范001.lean#L1083) · [第 16 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 20 条 · 可选办理方式](条文补录3101.lean#L208) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 22 条 · 分句条件义务](条文补录601.lean#L625) · [第 23 条 · 明示途径核对](条文补录2701.lean#L233) · [24](成都市妇女权益保障条例.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L1087) · [第 26 条 · 阶段义务](条文补录501.lean#L275) · [第 27 条 · 义务](行为规范001.lean#L1091) · [第 28 条 · 义务](行为规范001.lean#L1095) · [第 29 条 · 义务](行为规范001.lean#L1099) · [30](成都市妇女权益保障条例.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L1103) · [第 32 条 · 条件义务](条文补录401.lean#L1042) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 34 条 · 义务](行为规范001.lean#L1107) · [35](成都市妇女权益保障条例.lean#L56) · [36](成都市妇女权益保障条例.lean#L72) · [第 37 条 · 罚款区间](数值规则.lean#L437) · [第 38 条 · 同版引条前件](条文补录10201.lean#L66) · [39](成都市妇女权益保障条例.lean#L87) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L245) · [41](成都市妇女权益保障条例.lean#L102) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 43 条 · 何时开始施行](条文补录14201.lean#L314) |
| [成都市宗教活动场所管理规定](原文/成都市宗教活动场所管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 4 条 · 普遍禁止](条文补录701.lean#L222) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 7 条 · 分项义务](条文补录301.lean#L14) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 10 条 · 条件义务](条文补录401.lean#L1055) · [第 11 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 15 条 · 普遍禁止](条文补录701.lean#L235) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [20](成都市宗教活动场所管理规定.lean#L11) · [第 21 条 · 规定要求核对](条文补录1401.lean#L351) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 24 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 25 条 · 条件许可行为](条文补录901.lean#L389) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 28 条 · 何时开始施行](条文补录14201.lean#L328) |
| [成都市实施《中华人民共和国集会游行示威法》办法](原文/成都市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd) | 16 | [1](成都市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 2 条 · 条件义务](条文补录401.lean#L1068) · [3](成都市实施《中华人民共和国集会游行示威法》办法.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 6 条 · 分句条件义务](条文补录601.lean#L638) · [第 7 条 · 立即办理](条文补录1201.lean#L416) · [第 8 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 9 条 · 期限余量](数值规则.lean#L450) · [10](成都市实施《中华人民共和国集会游行示威法》办法.lean#L41) · [11](成都市实施《中华人民共和国集会游行示威法》办法.lean#L57) · [12](成都市实施《中华人民共和国集会游行示威法》办法.lean#L72) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [14](成都市实施《中华人民共和国集会游行示威法》办法.lean#L100) · [15](成都市实施《中华人民共和国集会游行示威法》办法.lean#L121) · [第 16 条 · 何时开始施行](条文补录14201.lean#L342) |
| [成都市市容和环境卫生管理条例](原文/成都市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [5](成都市市容和环境卫生管理条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 义务](行为规范002.lean#L39) · [第 8 条 · 义务](行为规范002.lean#L43) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L164) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L338) · [第 11 条 · 鼓励事项](条文补录1501.lean#L460) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 13 条 · 鼓励事项](条文补录1501.lean#L474) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 16 条 · 分项义务](条文补录301.lean#L1273) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 19 条 · 规划方案核对](条文补录1401.lean#L390) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 23 条 · 禁止行为与对象同案核对](条文补录14819.lean#L28) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 26 条 · 必经手续要求](条文补录3501.lean#L41) · [第 27 条 · 条件义务](条文补录401.lean#L1107) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 30 条 · 禁止](行为规范002.lean#L47) · [第 31 条 · 义务](行为规范002.lean#L51) · [第 32 条 · 分项义务](条文补录301.lean#L1293) · [第 33 条 · 条件义务](条文补录401.lean#L1120) · [第 34 条 · 禁止行为](条文补录001.lean#L2166) · [第 35 条 · 条件义务](条文补录401.lean#L1133) · [第 36 条 · 义务与禁止](条文补录601.lean#L677) · [第 37 条 · 条件义务](条文补录401.lean#L1146) · [第 38 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 39 条 · 义务](行为规范002.lean#L55) · [第 40 条 · 分句条件义务](条文补录601.lean#L690) · [第 41 条 · 义务](行为规范002.lean#L59) · [第 42 条 · 普遍禁止](条文补录701.lean#L261) · [第 43 条 · 制定编制主体](条文补录2201.lean#L363) · [第 44 条 · 义务](行为规范002.lean#L63) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 46 条 · 办理程度核对](条文补录2501.lean#L299) · [第 47 条 · 普遍禁止](条文补录701.lean#L274) · [第 48 条 · 标准规范核对](条文补录1401.lean#L403) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 50 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 51 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 52 条 · 义务](行为规范002.lean#L67) · [第 53 条 · 义务](行为规范002.lean#L71) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 55 条 · 可选行为及其限定核对](条文补录7601.lean#L364) · [第 56 条 · 当时授权分支核对](条文补录3701.lean#L236) · [第 57 条 · 罚款区间](条文补录001.lean#L2184) · [第 58 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 59 条 · 罚款区间](条文补录001.lean#L2197) · [第 60 条 · 罚款区间](条文补录001.lean#L2210) · [第 61 条 · 罚款区间](条文补录001.lean#L2223) · [第 62 条 · 罚款区间](条文补录001.lean#L2236) · [第 63 条 · 罚款区间](条文补录001.lean#L2249) · [第 64 条 · 罚款区间](条文补录001.lean#L2262) · [第 65 条 · 罚款区间](条文补录001.lean#L2276) · [第 66 条 · 罚款区间](条文补录001.lean#L2290) · [第 67 条 · 罚款区间](条文补录001.lean#L2303) · [第 68 条 · 罚款区间](条文补录001.lean#L2316) · [第 69 条 · 罚款区间](数值规则.lean#L493) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 71 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 72 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 73 条 · 法律法规转致](条文补录1001.lean#L286) · [第 74 条 · 触发事实下的义务记录](条文补录14202.lean#L13) |
| [成都市建设施工现场管理条例](原文/成都市建设施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [5](成都市建设施工现场管理条例.lean#L11) · [第 6 条 · 办理管理主体](条文补录2201.lean#L402) · [第 7 条 · 清单义务适用](条文补录2001.lean#L111) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 9 条 · 义务](行为规范002.lean#L132) · [第 10 条 · 义务](行为规范002.lean#L136) · [第 11 条 · 义务](行为规范002.lean#L140) · [第 12 条 · 义务](行为规范002.lean#L144) · [第 13 条 · 标准规范核对](条文补录1401.lean#L455) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 15 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 16 条 · 并列行为核对](条文补录2301.lean#L236) · [第 17 条 · 阶段义务](条文补录501.lean#L301) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 20 条 · 数量下限](条文补录101.lean#L485) · [第 21 条 · 义务](行为规范002.lean#L148) · [第 22 条 · 并列义务](条文补录401.lean#L1211) · [第 23 条 · 条件义务](条文补录401.lean#L1224) · [第 24 条 · 条件义务](条文补录401.lean#L1237) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 26 条 · 义务](行为规范002.lean#L152) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 28 条 · 分句条件义务](条文补录601.lean#L729) · [第 29 条 · 条件义务](条文补录401.lean#L1250) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 31 条 · 工作日数余量](条文补录002.lean#L70) · [第 32 条 · 义务](行为规范002.lean#L156) · [第 33 条 · 清单义务适用](条文补录2001.lean#L125) · [第 34 条 · 禁止行为](条文补录002.lean#L89) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 37 条 · 义务](行为规范002.lean#L160) · [第 38 条 · 及时办理](条文补录1201.lean#L481) · [第 39 条 · 义务](行为规范002.lean#L164) · [第 40 条 · 义务](行为规范002.lean#L168) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 42 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 43 条 · 罚款区间](数值规则.lean#L533) · [第 44 条 · 罚款区间](条文补录002.lean#L109) · [第 45 条 · 罚款区间](条文补录002.lean#L123) · [第 46 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 47 条 · 条件义务](条文补录401.lean#L1263) · [第 48 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [第 49 条 · 制定编制主体](条文补录2201.lean#L415) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 51 条 · 何时开始施行](条文补录14201.lean#L401) |
| [成都市志愿服务条例](原文/成都市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 5 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L364) · [第 8 条 · 义务](行为规范002.lean#L175) · [第 9 条 · 义务](行为规范002.lean#L179) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 12 条 · 义务](行为规范002.lean#L183) · [第 13 条 · 年满周岁](条文补录101.lean#L500) · [第 14 条 · 未满周岁](条文补录101.lean#L515) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [17](成都市志愿服务条例.lean#L11) · [18](成都市志愿服务条例.lean#L25) · [第 19 条 · 可选办理方式](条文补录3101.lean#L222) · [20](成都市志愿服务条例.lean#L39) · [第 21 条 · 签署事项核对](条文补录3001.lean#L90) · [第 22 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 23 条 · 阶段义务](条文补录501.lean#L314) · [第 24 条 · 各级职责](条文补录701.lean#L300) · [第 25 条 · 条件义务](条文补录401.lean#L1276) · [第 26 条 · 义务](行为规范002.lean#L187) · [第 27 条 · 鼓励事项](条文补录1501.lean#L558) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 29 条 · 条件许可行为](条文补录901.lean#L441) · [30](成都市志愿服务条例.lean#L53) · [第 31 条 · 何时开始施行](条文补录002.lean#L138) |
| [成都市房屋使用安全管理条例](原文/成都市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L96) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 义务](行为规范002.lean#L205) · [第 7 条 · 义务](行为规范002.lean#L209) · [第 8 条 · 分句条件义务](条文补录601.lean#L794) · [第 9 条 · 任一情形](条文补录002.lean#L258) · [第 10 条 · 任一情形](条文补录002.lean#L274) · [11](成都市房屋使用安全管理条例.lean#L11) · [第 12 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L284) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [17](成都市房屋使用安全管理条例.lean#L25) · [第 18 条 · 职责分工事项](条文补录801.lean#L581) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 20 条 · 条件义务](条文补录401.lean#L1315) · [第 21 条 · 加强工作](条文补录1701.lean#L259) · [第 22 条 · 义务](行为规范002.lean#L213) · [第 23 条 · 阶段义务](条文补录501.lean#L353) · [第 24 条 · 义务](行为规范002.lean#L217) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 27 条 · 任一情形](条文补录002.lean#L290) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L70) · [第 29 条 · 期限余量](数值规则.lean#L560) · [第 30 条 · 日数余量](条文补录002.lean#L306) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 32 条 · 日数余量](条文补录002.lean#L320) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 35 条 · 列举情形之一](条文补录301.lean#L1467) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 38 条 · 列举情形之一](条文补录301.lean#L1489) · [第 39 条 · 并列义务](条文补录401.lean#L1328) · [第 40 条 · 阶段禁止](条文补录501.lean#L366) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 42 条 · 义务](行为规范002.lean#L221) · [第 43 条 · 并列义务](条文补录401.lean#L1341) · [第 44 条 · 条件义务](条文补录401.lean#L1354) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 46 条 · 条件义务](条文补录401.lean#L1367) · [第 47 条 · 条件许可行为](条文补录901.lean#L454) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 49 条 · 处罚转致核对](条文补录3301.lean#L236) · [第 50 条 · 罚款区间](条文补录002.lean#L334) · [第 51 条 · 罚款区间](条文补录002.lean#L347) · [第 52 条 · 罚款区间](条文补录002.lean#L360) · [第 53 条 · 罚款区间](条文补录002.lean#L374) · [第 54 条 · 同版引条前件](条文补录10201.lean#L84) · [第 55 条 · 罚款区间](条文补录002.lean#L387) · [第 56 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 59 条 · 可选行为逐份记录核对](条文补录9101.lean#L228) · [第 60 条 · 何时开始施行](条文补录14201.lean#L415) |
| [成都市摩托车管理规定](原文/成都市摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [3](成都市摩托车管理规定.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L172) · [第 5 条 · 职责分工事项](条文补录801.lean#L596) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 10 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 11 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 13 条 · 何时开始施行](条文补录14201.lean#L429) |
| [成都市文明行为促进条例](原文/成都市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L1523) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 义务](行为规范002.lean#L303) · [6](成都市文明行为促进条例.lean#L11) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 8 条 · 分项义务](条文补录301.lean#L1539) · [第 9 条 · 分项义务](条文补录301.lean#L1562) · [第 10 条 · 分项义务](条文补录301.lean#L1587) · [第 11 条 · 分项义务](条文补录301.lean#L1610) · [第 12 条 · 分项义务](条文补录301.lean#L1628) · [第 13 条 · 分项义务](条文补录301.lean#L1650) · [第 14 条 · 分项义务](条文补录301.lean#L1670) · [第 15 条 · 分项义务](条文补录301.lean#L1691) · [第 16 条 · 分项义务](条文补录301.lean#L1711) · [第 17 条 · 分项义务](条文补录301.lean#L1733) · [第 18 条 · 普遍义务](条文补录701.lean#L313) · [第 19 条 · 义务](行为规范002.lean#L307) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L301) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 24 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L45) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 28 条 · 首项核对政策支持](条文补录17501.lean#L159) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L250) · [第 30 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 32 条 · 层级权限核对](条文补录4701.lean#L133) · [第 33 条 · 分句条件义务](条文补录601.lean#L807) · [第 34 条 · 义务](行为规范002.lean#L311) · [第 35 条 · 义务](行为规范002.lean#L315) · [第 36 条 · 按引导语核对前两项义务](条文补录16301.lean#L317) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 38 条 · 任一情形](条文补录002.lean#L432) · [第 39 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L48) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L264) · [第 41 条 · 可选会同办理环节](条文补录7501.lean#L11) · [第 42 条 · 法律法规转致](条文补录1001.lean#L338) · [第 43 条 · 何时开始施行](条文补录002.lean#L449) |
| [成都市未成年人安全保护条例](原文/成都市未成年人安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [2](成都市未成年人安全保护条例.lean#L11) · [3](成都市未成年人安全保护条例.lean#L28) · [第 4 条 · 适用语境与行使权利](条文补录13801.lean#L181) · [第 5 条 · 指定主体实际经办的核对](条文补录14814.lean#L10) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 8 条 · 引导职责核对](条文补录2801.lean#L403) · [第 9 条 · 禁止行为](条文补录002.lean#L569) · [第 10 条 · 未满周岁](条文补录101.lean#L538) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 15 条 · 义务](行为规范002.lean#L376) · [第 16 条 · 义务](行为规范002.lean#L380) · [第 17 条 · 阶段禁止](条文补录501.lean#L392) · [第 18 条 · 义务](行为规范002.lean#L384) · [第 19 条 · 义务](行为规范002.lean#L388) · [第 20 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 22 条 · 义务](行为规范002.lean#L392) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [24](成都市未成年人安全保护条例.lean#L67) · [第 25 条 · 标准规范核对](条文补录1401.lean#L481) · [第 26 条 · 义务](行为规范002.lean#L396) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 28 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 29 条 · 前件合读与禁止行为](条文补录15301.lean#L695) · [第 30 条 · 义务](行为规范002.lean#L400) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 33 条 · 文书及材料核对](条文补录3001.lean#L103) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 35 条 · 并列行为核对](条文补录2301.lean#L278) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 39 条 · 义务](行为规范002.lean#L404) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 41 条 · 义务](行为规范002.lean#L408) · [第 42 条 · 加强工作](条文补录1701.lean#L311) · [第 43 条 · 义务](行为规范002.lean#L412) · [第 44 条 · 义务](行为规范002.lean#L416) · [第 45 条 · 及时办理](条文补录1201.lean#L520) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 47 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 48 条 · 义务](行为规范002.lean#L420) · [第 49 条 · 加强工作](条文补录1701.lean#L324) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 52 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 53 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 54 条 · 同案两步履行核对](条文补录6001.lean#L235) · [55](成都市未成年人安全保护条例.lean#L80) · [56](成都市未成年人安全保护条例.lean#L41) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 59 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 60 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 61 条 · 何时开始施行](条文补录002.lean#L585) |
| [成都市消防条例](原文/成都市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L306) · [3](成都市消防条例.lean#L11) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 5 条 · 层级职责核对](条文补录4701.lean#L163) · [第 6 条 · 村居委员会职责](条文补录701.lean#L339) · [第 7 条 · 义务](行为规范002.lean#L682) · [第 8 条 · 义务](行为规范002.lean#L686) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 11 条 · 分句条件义务](条文补录601.lean#L846) · [第 12 条 · 加强工作](条文补录1701.lean#L337) · [第 13 条 · 规定要求核对](条文补录1401.lean#L520) · [第 14 条 · 义务](行为规范002.lean#L690) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 17 条 · 及时办理](条文补录1201.lean#L585) · [第 18 条 · 标准规范核对](条文补录1401.lean#L533) · [第 19 条 · 清单义务适用](条文补录2001.lean#L181) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 21 条 · 普遍禁止](条文补录701.lean#L352) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 23 条 · 禁止](行为规范002.lean#L694) · [第 24 条 · 规定要求核对](条文补录1401.lean#L546) · [第 25 条 · 分项义务](条文补录302.lean#L14) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 27 条 · 并列五项任务](条文补录1101.lean#L572) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 29 条 · 加强工作](条文补录1701.lean#L350) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 33 条 · 层级履行核对](条文补录4701.lean#L178) · [第 34 条 · 并列两项任务](条文补录1101.lean#L585) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 36 条 · 规定要求核对](条文补录1401.lean#L559) · [第 37 条 · 罚款区间](条文补录002.lean#L889) · [第 38 条 · 罚款区间](数值规则.lean#L654) · [第 39 条 · 罚款区间](条文补录002.lean#L902) · [第 40 条 · 责令事项核对](条文补录2601.lean#L138) · [第 41 条 · 法律法规转致](条文补录1001.lean#L429) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L335) · [第 43 条 · 何时开始施行](条文补录002.lean#L915) |
| [成都市烟花爆竹燃放管理规定](原文/成都市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4) | 15 | [1](成都市烟花爆竹燃放管理规定.lean#L11) · [2](成都市烟花爆竹燃放管理规定.lean#L26) · [3](成都市烟花爆竹燃放管理规定.lean#L41) · [4](成都市烟花爆竹燃放管理规定.lean#L58) · [第 5 条 · 禁止行为](条文补录002.lean#L998) · [6](成都市烟花爆竹燃放管理规定.lean#L79) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 9 条 · 并列两项任务](条文补录1101.lean#L598) · [第 10 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 11 条 · 罚款区间](数值规则.lean#L680) · [第 12 条 · 条件义务](条文补录401.lean#L1536) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 15 条 · 何时开始施行](条文补录14402.lean#L45) |
| [成都市爱国卫生管理规定](原文/成都市爱国卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed) | 16 | [1](成都市爱国卫生管理规定.lean#L11) · [第 2 条 · 义务](行为规范002.lean#L779) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [4](成都市爱国卫生管理规定.lean#L26) · [第 5 条 · 义务](行为规范002.lean#L783) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 7 条 · 并列义务](条文补录401.lean#L1575) · [第 8 条 · 办理场合与履行记录](条文补录10701.lean#L194) · [第 9 条 · 义务](行为规范002.lean#L787) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 12 条 · 义务](行为规范002.lean#L791) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [14](成都市爱国卫生管理规定.lean#L41) · [第 15 条 · 罚款区间](数值规则.lean#L722) · [第 16 条 · 何时开始施行](条文补录14201.lean#L471) |
| [成都市物业管理条例](原文/成都市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d) | 101 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录302.lean#L78) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 原则适用核对](条文补录3801.lean#L138) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 6 条 · 义务](行为规范002.lean#L798) · [第 7 条 · 机构身份与职责记录](条文补录14815.lean#L28) · [第 8 条 · 分项义务](条文补录302.lean#L94) · [第 9 条 · 义务](行为规范002.lean#L802) · [第 10 条 · 鼓励事项](条文补录1501.lean#L642) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L348) · [第 12 条 · 工作日数余量](条文补录002.lean#L1233) · [第 13 条 · 义务](行为规范002.lean#L806) · [第 14 条 · 阶段义务](条文补录501.lean#L444) · [第 15 条 · 依规办理核对](条文补录3801.lean#L152) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 18 条 · 同句分段核对禁止与禁止](条文补录14817.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L1588) · [第 20 条 · 阶段义务](条文补录501.lean#L457) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 23 条 · 数量下限](条文补录101.lean#L644) · [第 24 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 26 条 · 条件义务](条文补录401.lean#L1601) · [第 27 条 · 日数余量](条文补录002.lean#L1247) · [第 28 条 · 日数余量](条文补录002.lean#L1263) · [第 29 条 · 条件许可行为](条文补录901.lean#L506) · [第 30 条 · 组织实施主体](条文补录2201.lean#L467) · [第 31 条 · 及时办理](条文补录1201.lean#L637) · [第 32 条 · 日数余量](条文补录002.lean#L1280) · [第 33 条 · 数量下限](条文补录101.lean#L670) · [第 34 条 · 数量下限](条文补录101.lean#L682) · [第 35 条 · 阶段义务](条文补录501.lean#L470) · [第 36 条 · 可选行为及其限定核对](条文补录7601.lean#L428) · [第 37 条 · 分项义务](条文补录302.lean#L115) · [第 38 条 · 义务](行为规范002.lean#L810) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 40 条 · 日数余量](条文补录002.lean#L1296) · [第 41 条 · 列举情形之一](条文补录302.lean#L139) · [第 42 条 · 分项义务](条文补录302.lean#L160) · [第 43 条 · 数量下限](条文补录101.lean#L695) · [第 44 条 · 日数余量](条文补录002.lean#L1310) · [第 45 条 · 明示主体的整句选择办理](条文补录14901.lean#L62) · [第 46 条 · 阶段义务](条文补录501.lean#L483) · [第 47 条 · 日数余量](条文补录002.lean#L1324) · [第 48 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L86) · [第 49 条 · 列举情形之一](条文补录302.lean#L180) · [第 50 条 · 条件义务](条文补录401.lean#L1614) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L650) · [第 52 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 53 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 54 条 · 可选行为记录](条文补录9901.lean#L107) · [第 55 条 · 列举情形之一](条文补录302.lean#L205) · [第 56 条 · 直接负责事项](条文补录801.lean#L746) · [第 57 条 · 清单义务适用](条文补录2001.lean#L209) · [第 58 条 · 日数余量](条文补录002.lean#L1342) · [第 59 条 · 条件义务](条文补录401.lean#L1627) · [第 60 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 61 条 · 条件义务](条文补录401.lean#L1640) · [第 62 条 · 日数余量](条文补录002.lean#L1356) · [第 63 条 · 对应履行行为与禁止行为](条文补录14813.lean#L12) · [第 64 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 65 条 · 数量上限](条文补录101.lean#L708) · [第 66 条 · 条件义务](条文补录401.lean#L1653) · [第 67 条 · 主语或事项与履行记录](条文补录10701.lean#L212) · [第 68 条 · 条件义务](条文补录401.lean#L1666) · [第 69 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 70 条 · 禁止行为](条文补录002.lean#L1374) · [第 71 条 · 及时办理](条文补录1201.lean#L663) · [第 72 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 73 条 · 条件义务](条文补录401.lean#L1679) · [第 74 条 · 条件义务](条文补录401.lean#L1692) · [第 75 条 · 数量上限](条文补录101.lean#L720) · [第 76 条 · 条件下的义务与禁止](条文补录601.lean#L950) · [第 77 条 · 义务](行为规范002.lean#L814) · [第 78 条 · 条件禁止](条文补录401.lean#L1705) · [第 79 条 · 期限余量](数值规则.lean#L735) · [第 80 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 81 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 82 条 · 义务](行为规范002.lean#L818) · [第 83 条 · 阶段义务](条文补录501.lean#L496) · [第 84 条 · 可选事项正反记录核对](条文补录9701.lean#L612) · [第 85 条 · 并列两项任务](条文补录1101.lean#L611) · [第 86 条 · 开展活动](条文补录1701.lean#L363) · [第 87 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 88 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 89 条 · 任一情形](条文补录002.lean#L1395) · [第 90 条 · 罚款区间](条文补录002.lean#L1413) · [第 91 条 · 任一情形](条文补录002.lean#L1426) · [第 92 条 · 罚款区间](条文补录002.lean#L1449) · [第 93 条 · 罚款区间](条文补录002.lean#L1464) · [第 94 条 · 任一情形](条文补录002.lean#L1479) · [第 95 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 96 条 · 法律法规转致](条文补录1001.lean#L494) · [第 97 条 · 加强工作](条文补录1701.lean#L376) · [第 98 条 · 可选事项正反记录核对](条文补录9701.lean#L632) · [第 99 条 · 义务](行为规范002.lean#L822) · [100](成都市物业管理条例.lean#L11) · [第 101 条 · 何时开始施行](条文补录002.lean#L1496) |
| [成都市环城生态区保护条例](原文/成都市环城生态区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列原则核对](条文补录1401.lean#L598) · [第 5 条 · 义务](行为规范001.lean#L179) · [第 6 条 · 直接负责事项](条文补录801.lean#L761) · [第 7 条 · 义务](行为规范001.lean#L183) · [第 8 条 · 层级履行核对](条文补录4701.lean#L193) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 14 条 · 明示途径核对](条文补录2701.lean#L324) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 18 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 20 条 · 比例下限](条文补录101.lean#L733) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 22 条 · 条件禁止](条文补录401.lean#L1718) · [第 23 条 · 条件义务](条文补录401.lean#L1731) · [第 24 条 · 及时办理](条文补录1201.lean#L676) · [第 25 条 · 义务](行为规范001.lean#L187) · [第 26 条 · 比例下限](条文补录101.lean#L748) · [第 27 条 · 条件义务](条文补录401.lean#L1744) · [第 28 条 · 义务](行为规范001.lean#L191) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 30 条 · 条件义务](条文补录401.lean#L1757) · [第 31 条 · 条件义务](条文补录401.lean#L1770) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 33 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 35 条 · 并列义务](条文补录401.lean#L1783) · [36](成都市环城生态区保护条例.lean#L11) · [第 37 条 · 普遍禁止](条文补录701.lean#L378) · [第 38 条 · 义务](行为规范001.lean#L195) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 40 条 · 义务](行为规范001.lean#L199) · [第 41 条 · 义务](行为规范001.lean#L203) · [第 42 条 · 义务](行为规范001.lean#L207) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 46 条 · 限期指令核对](条文补录2601.lean#L152) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 49 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 51 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 52 条 · 可选行为逐份记录核对](条文补录9101.lean#L264) · [第 53 条 · 何时开始施行](条文补录14201.lean#L485) |
| [成都市社会急救医疗管理条例](原文/成都市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录302.lean#L328) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 5 条 · 义务](行为规范002.lean#L900) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L712) · [8](成都市社会急救医疗管理条例.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L624) · [第 10 条 · 义务](行为规范002.lean#L904) · [第 11 条 · 义务](行为规范002.lean#L908) · [第 12 条 · 数量下限](条文补录101.lean#L763) · [第 13 条 · 分项义务](条文补录302.lean#L344) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 15 条 · 并列两项任务](条文补录1101.lean#L637) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L793) · [19](成都市社会急救医疗管理条例.lean#L25) · [第 20 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L120) · [第 21 条 · 义务](行为规范002.lean#L912) · [第 22 条 · 立即办理](条文补录1201.lean#L689) · [第 23 条 · 条件义务](条文补录401.lean#L1822) · [第 24 条 · 任一情形](条文补录002.lean#L1578) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [第 26 条 · 及时办理](条文补录1201.lean#L702) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L138) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L155) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 33 条 · 禁止](行为规范002.lean#L916) · [第 34 条 · 条件许可行为](条文补录901.lean#L532) · [第 35 条 · 明确要求的前件与履行记录](条文补录17201.lean#L156) · [第 36 条 · 义务](行为规范002.lean#L920) · [第 37 条 · 义务](行为规范002.lean#L924) · [第 38 条 · 义务](行为规范002.lean#L928) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 40 条 · 鼓励事项](条文补录1501.lean#L726) · [第 41 条 · 同一办理主体的机构身份与可选事项记录](条文补录17601.lean#L10) · [第 42 条 · 罚款区间](条文补录002.lean#L1596) · [第 43 条 · 罚款区间](条文补录002.lean#L1609) · [第 44 条 · 任一情形](条文补录002.lean#L1623) · [第 45 条 · 任一情形](条文补录002.lean#L1639) · [第 46 条 · 罚款区间](数值规则.lean#L761) · [第 47 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 48 条 · 任一情形](条文补录002.lean#L1656) · [第 49 条 · 何时开始施行](条文补录14402.lean#L59) |
| [成都市科学技术进步条例](原文/成都市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L806) · [第 5 条 · 职责分工事项](条文补录801.lean#L821) · [第 6 条 · 义务](行为规范002.lean#L1029) · [第 7 条 · 义务](行为规范002.lean#L1033) · [第 8 条 · 义务](行为规范002.lean#L1037) · [第 9 条 · 制定编制主体](条文补录2201.lean#L480) · [第 10 条 · 义务](行为规范002.lean#L1041) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 12 条 · 义务](行为规范002.lean#L1045) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L1037) · [第 15 条 · 义务](行为规范002.lean#L1049) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 18 条 · 可选行为记录](条文补录9901.lean#L126) · [第 19 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 20 条 · 义务](行为规范002.lean#L1053) · [第 21 条 · 义务](行为规范002.lean#L1057) · [第 22 条 · 义务](行为规范002.lean#L1061) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 25 条 · 支持事项](条文补录1501.lean#L810) · [第 26 条 · 义务](行为规范002.lean#L1065) · [第 27 条 · 义务](行为规范002.lean#L1069) · [第 28 条 · 义务](行为规范002.lean#L1073) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 31 条 · 条件义务](条文补录402.lean#L28) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 33 条 · 主体权利行使](条文补录901.lean#L584) · [第 34 条 · 义务](行为规范002.lean#L1077) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 36 条 · 义务](行为规范002.lean#L1081) · [第 37 条 · 两项措施逐项核对](条文补录10401.lean#L259) · [第 38 条 · 义务](行为规范002.lean#L1085) · [第 39 条 · 鼓励事项](条文补录1501.lean#L824) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 43 条 · 鼓励事项](条文补录1501.lean#L838) · [第 44 条 · 义务](行为规范002.lean#L1089) · [第 45 条 · 义务](行为规范002.lean#L1093) · [46](成都市科学技术进步条例.lean#L11) · [第 47 条 · 义务](行为规范002.lean#L1097) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 51 条 · 制度建立和完善分项核对](条文补录7201.lean#L161) · [第 52 条 · 义务](行为规范002.lean#L1101) · [第 53 条 · 义务](行为规范002.lean#L1105) · [第 54 条 · 任一情形](条文补录002.lean#L1698) · [55](成都市科学技术进步条例.lean#L25) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L103) · [第 57 条 · 法律法规转致](条文补录1001.lean#L520) · [第 58 条 · 何时开始施行](条文补录002.lean#L1714) |
| [成都市科技创新中心建设条例](原文/成都市科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录302.lean#L421) · [3](成都市科技创新中心建设条例.lean#L11) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 5 条 · 义务](行为规范003.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L836) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [10](成都市科技创新中心建设条例.lean#L26) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 12 条 · 并列义务](条文补录402.lean#L41) · [13](成都市科技创新中心建设条例.lean#L47) · [第 14 条 · 义务](行为规范003.lean#L16) · [第 15 条 · 义务](行为规范003.lean#L20) · [第 16 条 · 制定编制主体](条文补录2201.lean#L493) · [第 17 条 · 义务](行为规范003.lean#L24) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 20 条 · 义务](行为规范003.lean#L28) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 23 条 · 义务](行为规范003.lean#L32) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L176) · [第 27 条 · 义务](行为规范003.lean#L36) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 30 条 · 义务](行为规范003.lean#L40) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 32 条 · 义务](行为规范003.lean#L44) · [第 33 条 · 义务](行为规范003.lean#L48) · [第 34 条 · 并列四项任务](条文补录1101.lean#L728) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 37 条 · 鼓励事项](条文补录1501.lean#L852) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 41 条 · 义务](行为规范003.lean#L52) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 43 条 · 义务](行为规范003.lean#L56) · [第 44 条 · 义务](行为规范003.lean#L60) · [第 45 条 · 义务](行为规范003.lean#L64) · [第 46 条 · 并列两项任务](条文补录1101.lean#L741) · [第 47 条 · 制度建设动作核对](条文补录7201.lean#L191) · [48](成都市科技创新中心建设条例.lean#L63) · [第 49 条 · 何时开始施行](条文补录002.lean#L1727) |
| [成都市美丽宜居公园城市建设条例](原文/成都市美丽宜居公园城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录302.lean#L473) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 5 条 · 义务](行为规范003.lean#L134) · [第 6 条 · 义务](行为规范003.lean#L138) · [第 7 条 · 义务](行为规范003.lean#L142) · [8](成都市美丽宜居公园城市建设条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L146) · [第 10 条 · 义务](行为规范003.lean#L150) · [第 11 条 · 义务](行为规范003.lean#L154) · [第 12 条 · 义务](行为规范003.lean#L158) · [第 13 条 · 规划方案核对](条文补录1401.lean#L611) · [第 14 条 · 义务](行为规范003.lean#L162) · [第 15 条 · 比例下限](条文补录101.lean#L781) · [第 16 条 · 义务](行为规范003.lean#L166) · [第 17 条 · 义务](行为规范003.lean#L170) · [第 18 条 · 比例下限](条文补录101.lean#L798) · [第 19 条 · 条件许可行为](条文补录901.lean#L597) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 21 条 · 适用语境与禁止行为](条文补录13801.lean#L249) · [第 22 条 · 义务](行为规范003.lean#L174) · [第 23 条 · 义务](行为规范003.lean#L178) · [第 24 条 · 义务](行为规范003.lean#L182) · [第 25 条 · 条件义务](条文补录402.lean#L80) · [第 26 条 · 义务](行为规范003.lean#L186) · [第 27 条 · 义务](行为规范003.lean#L190) · [第 28 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 30 条 · 义务](行为规范003.lean#L194) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L249) · [第 33 条 · 义务](行为规范003.lean#L198) · [第 34 条 · 义务](行为规范003.lean#L202) · [第 35 条 · 义务](行为规范003.lean#L206) · [第 36 条 · 义务](行为规范003.lean#L210) · [第 37 条 · 义务](行为规范003.lean#L214) · [第 38 条 · 义务](行为规范003.lean#L218) · [第 39 条 · 义务](行为规范003.lean#L222) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L267) · [第 41 条 · 义务](行为规范003.lean#L226) · [第 42 条 · 义务](行为规范003.lean#L230) · [第 43 条 · 义务](行为规范003.lean#L234) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 45 条 · 义务](行为规范003.lean#L238) · [第 46 条 · 义务](行为规范003.lean#L242) · [第 47 条 · 义务](行为规范003.lean#L246) · [第 48 条 · 义务](行为规范003.lean#L250) · [第 49 条 · 义务](行为规范003.lean#L254) · [第 50 条 · 统筹职责核对](条文补录2801.lean#L455) · [第 51 条 · 义务](行为规范003.lean#L258) · [第 52 条 · 义务](行为规范003.lean#L262) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L285) · [第 54 条 · 并列三项任务](条文补录1101.lean#L767) · [第 55 条 · 义务](行为规范003.lean#L266) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 57 条 · 义务](行为规范003.lean#L270) · [第 58 条 · 义务](行为规范003.lean#L274) · [第 59 条 · 义务](行为规范003.lean#L278) · [第 60 条 · 义务](行为规范003.lean#L282) · [第 61 条 · 义务](行为规范003.lean#L286) · [第 62 条 · 义务](行为规范003.lean#L290) · [第 63 条 · 义务](行为规范003.lean#L294) · [第 64 条 · 义务](行为规范003.lean#L298) · [第 65 条 · 义务](行为规范003.lean#L302) · [第 66 条 · 义务](行为规范003.lean#L306) · [第 67 条 · 义务](行为规范003.lean#L310) · [第 68 条 · 义务](行为规范003.lean#L314) · [第 69 条 · 义务](行为规范003.lean#L318) · [第 70 条 · 层级履行核对](条文补录4701.lean#L208) · [第 71 条 · 义务](行为规范003.lean#L322) · [第 72 条 · 义务](行为规范003.lean#L326) · [第 73 条 · 任一情形](条文补录002.lean#L1822) · [第 74 条 · 处罚转致核对](条文补录3301.lean#L348) · [第 75 条 · 依法办理主体核对](条文补录5501.lean#L166) · [第 76 条 · 何时开始施行](条文补录14201.lean#L527) |
| [成都市行政执法责任制条例](原文/成都市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 3 条 · 义务](行为规范003.lean#L383) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 5 条 · 义务](行为规范003.lean#L387) · [6](成都市行政执法责任制条例.lean#L11) · [第 7 条 · 义务](行为规范003.lean#L391) · [第 8 条 · 义务](行为规范003.lean#L395) · [第 9 条 · 义务](行为规范003.lean#L399) · [第 10 条 · 法律法规转致](条文补录1001.lean#L572) · [第 11 条 · 义务](行为规范003.lean#L403) · [第 12 条 · 义务](行为规范003.lean#L407) · [第 13 条 · 义务](行为规范003.lean#L411) · [第 14 条 · 义务](行为规范003.lean#L415) · [第 15 条 · 义务](行为规范003.lean#L419) · [第 16 条 · 义务](行为规范003.lean#L423) · [第 17 条 · 分项义务](条文补录302.lean#L505) · [第 18 条 · 阶段义务](条文补录501.lean#L574) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 20 条 · 禁止行为](条文补录002.lean#L1953) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L173) · [第 22 条 · 期限余量](数值规则.lean#L800) · [第 23 条 · 并列行为核对](条文补录2301.lean#L348) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L236) · [第 27 条 · 可选行为记录](条文补录9901.lean#L145) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L418) · [第 29 条 · 任一情形](条文补录002.lean#L1978) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L389) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 34 条 · 分句条件义务](条文补录601.lean#L1041) · [第 35 条 · 何时开始施行](条文补录14201.lean#L555) |
| [成都市食用农产品质量安全条例](原文/成都市食用农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [3](成都市食用农产品质量安全条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 指定主体实际经办的核对](条文补录14814.lean#L44) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [8](成都市食用农产品质量安全条例.lean#L25) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 10 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L191) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 12 条 · 并列行为核对](条文补录2301.lean#L376) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L266) · [第 16 条 · 禁令和禁令分句分别核对](条文补录14822.lean#L28) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 18 条 · 任一情形](条文补录002.lean#L2275) · [第 19 条 · 分项义务](条文补录302.lean#L663) · [第 20 条 · 工作措施与目标分列核对](条文补录14818.lean#L50) · [第 21 条 · 职责分工事项](条文补录801.lean#L986) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 23 条 · 清单职权适用](条文补录2001.lean#L223) · [第 24 条 · 义务](行为规范003.lean#L541) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 26 条 · 工作措施与目标分列核对](条文补录14818.lean#L69) · [第 27 条 · 罚款区间](数值规则.lean#L881) · [第 28 条 · 罚款区间](条文补录002.lean#L2292) · [第 29 条 · 罚款区间](条文补录002.lean#L2305) · [第 30 条 · 罚款区间](条文补录002.lean#L2319) · [第 31 条 · 罚款区间](条文补录002.lean#L2332) · [第 32 条 · 罚款区间](条文补录002.lean#L2346) · [第 33 条 · 罚款区间](条文补录002.lean#L2359) · [第 34 条 · 罚款区间](条文补录002.lean#L2372) · [第 35 条 · 罚款区间](条文补录002.lean#L2387) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 条件许可行为](条文补录901.lean#L649) · [第 38 条 · 追责前提及认定核对](条文补录14807.lean#L29) · [第 39 条 · 何时开始施行](条文补录002.lean#L2401) |
| [成都市三岔湖水环境保护条例](原文/成都市三岔湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录14803.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L252) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 征求职责核对](条文补录2801.lean#L26) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 14 条 · 规定要求核对](条文补录1401.lean#L52) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L67) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 19 条 · 禁止行为](条文补录001.lean#L30) · [第 20 条 · 义务](行为规范001.lean#L256) · [第 21 条 · 比例上限](条文补录101.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L260) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 24 条 · 禁止行为](条文补录001.lean#L50) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 29 条 · 并列原则核对](条文补录1401.lean#L65) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L264) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L60) · [第 35 条 · 罚款区间](条文补录001.lean#L69) · [第 36 条 · 罚款区间](条文补录001.lean#L82) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [成都市专利保护和促进条例](原文/成都市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L59) · [第 3 条 · 义务](行为规范001.lean#L271) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L275) · [第 7 条 · 普遍禁止](条文补录701.lean#L27) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14805.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L279) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 日数余量](条文补录001.lean#L99) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 条件许可行为](条文补录901.lean#L25) · [第 14 条 · 全部条件](条文补录001.lean#L113) · [第 15 条 · 期限余量](数值规则.lean#L73) · [第 16 条 · 条件许可行为](条文补录901.lean#L38) · [第 17 条 · 条件许可行为](条文补录901.lean#L51) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 分项禁止](条文补录301.lean#L75) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 24 条 · 须事先办理手续](条文补录1301.lean#L78) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L283) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L287) · [第 30 条 · 责令事项核对](条文补录2601.lean#L12) · [第 31 条 · 责令事项核对](条文补录2601.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L131) · [第 33 条 · 罚款区间](条文补录001.lean#L144) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 何时开始施行](条文补录18101.lean#L14) |
| [成都市产品质量监督条例](原文/成都市产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 4 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 7 条 · 工作措施与目标分列核对](条文补录14818.lean#L12) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 11 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L294) · [第 22 条 · 日数余量](条文补录001.lean#L157) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 25 条 · 适用语境与选择办理](条文补录14821.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L170) · [第 27 条 · 责令事项及前提核对](条文补录14401.lean#L29) · [第 28 条 · 罚款区间](条文补录001.lean#L184) · [第 29 条 · 罚款区间](条文补录001.lean#L200) · [第 30 条 · 同版引条前件](条文补录10201.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L214) · [第 32 条 · 责令事项及前提核对](条文补录14401.lean#L47) · [第 33 条 · 罚款区间](数值规则.lean#L89) · [第 34 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L227) · [第 36 条 · 罚款区间](条文补录001.lean#L240) · [第 37 条 · 适用语境与履行义务](条文补录14405.lean#L11) · [第 38 条 · 日数余量](条文补录001.lean#L253) · [第 39 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 40 条 · 追责前提及认定核对](条文补录14401.lean#L65) · [第 41 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 43 条 · 何时开始施行](条文补录14402.lean#L14) |
| [成都市会展业促进条例](原文/成都市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L133) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L301) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L305) · [第 9 条 · 义务](行为规范001.lean#L309) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 13 条 · 支持事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L313) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L317) · [第 21 条 · 义务](行为规范001.lean#L321) · [第 22 条 · 义务](行为规范001.lean#L325) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 立即办理](条文补录1201.lean#L78) · [第 25 条 · 并列两项任务](条文补录1101.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L329) · [第 27 条 · 义务](行为规范001.lean#L333) · [第 28 条 · 义务](行为规范001.lean#L337) · [第 29 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 30 条 · 限期指令核对](条文补录2601.lean#L40) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 33 条 · 何时开始施行](条文补录001.lean#L295) |
| [成都市住房租赁条例](原文/成都市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L344) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L348) · [第 8 条 · 义务](行为规范001.lean#L352) · [第 9 条 · 分项义务](条文补录301.lean#L149) · [第 10 条 · 分项义务](条文补录301.lean#L170) · [第 11 条 · 分项义务](条文补录301.lean#L195) · [第 12 条 · 日数余量](条文补录001.lean#L308) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 期限余量](数值规则.lean#L122) · [第 19 条 · 组织活动](条文补录1701.lean#L38) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 21 条 · 制定编制主体](条文补录2201.lean#L77) · [第 22 条 · 工作日数余量](条文补录001.lean#L325) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 分项义务](条文补录301.lean#L219) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 27 条 · 数量下限](条文补录101.lean#L78) · [第 28 条 · 条件义务](条文补录401.lean#L171) · [第 29 条 · 列举情形之一](条文补录301.lean#L246) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 31 条 · 立即办理](条文补录1201.lean#L91) · [第 32 条 · 义务](行为规范001.lean#L356) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L90) · [第 35 条 · 罚款区间](条文补录001.lean#L344) · [第 36 条 · 罚款区间](条文补录001.lean#L357) · [第 37 条 · 罚款区间](条文补录001.lean#L371) · [第 38 条 · 同版引条前件](条文补录10201.lean#L30) · [第 39 条 · 罚款区间](条文补录001.lean#L385) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 41 条 · 法律法规转致](条文补录1001.lean#L52) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 43 条 · 何时开始施行](条文补录001.lean#L399) |
| [成都市体育发展条例](原文/成都市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L111) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 支持事项](条文补录1501.lean#L68) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 11 条 · 层级履行核对](条文补录4701.lean#L43) · [第 12 条 · 制定文件](条文补录1601.lean#L90) · [第 13 条 · 会同办理](条文补录1201.lean#L104) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 15 条 · 并列两项任务](条文补录1101.lean#L65) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 义务](行为规范001.lean#L115) · [第 18 条 · 义务](行为规范001.lean#L119) · [第 19 条 · 鼓励事项](条文补录1501.lean#L82) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 21 条 · 逐年办理](条文补录1201.lean#L117) · [第 22 条 · 会同办理](条文补录1201.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L123) · [第 24 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 会同办理](条文补录1201.lean#L143) · [第 28 条 · 义务](行为规范001.lean#L127) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 31 条 · 直接负责事项](条文补录801.lean#L131) · [第 32 条 · 制定编制主体](条文补录2201.lean#L90) · [第 33 条 · 会同办理](条文补录1201.lean#L156) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 35 条 · 制定文件](条文补录1601.lean#L116) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 鼓励事项](条文补录1501.lean#L110) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 42 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 鼓励事项](条文补录1501.lean#L124) · [第 44 条 · 并列两项任务](条文补录1101.lean#L104) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 47 条 · 分句条件义务](条文补录601.lean#L118) · [第 48 条 · 并列义务](条文补录401.lean#L184) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 50 条 · 并列两项任务](条文补录1101.lean#L117) · [第 51 条 · 职责分工事项](条文补录801.lean#L146) · [第 52 条 · 主体许可行为](条文补录901.lean#L103) · [第 53 条 · 义务](行为规范001.lean#L131) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 55 条 · 何时开始施行](条文补录14201.lean#L73) |
| [成都市促进律师业发展条例](原文/成都市促进律师业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L298) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L374) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范001.lean#L378) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 10 条 · 并列两项任务](条文补录1101.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L382) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 并列两项任务](条文补录1101.lean#L169) · [第 14 条 · 并列义务](条文补录401.lean#L210) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 16 条 · 可选办理方式](条文补录3101.lean#L54) · [第 17 条 · 并列两项任务](条文补录1101.lean#L182) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 21 条 · 分项禁止](条文补录301.lean#L314) · [第 22 条 · 法律法规转致](条文补录1001.lean#L78) · [23](施行日期.lean#L1) |
| [成都市促进旅游业融合发展条例](原文/成都市促进旅游业融合发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L334) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 一致关系核对](条文补录2701.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 并列五项任务](条文补录1101.lean#L208) · [第 12 条 · 并列两项任务](条文补录1101.lean#L221) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 14 条 · 推动职责核对](条文补录2801.lean#L91) · [第 15 条 · 鼓励事项](条文补录1501.lean#L138) · [第 16 条 · 并列两项任务](条文补录1101.lean#L234) · [第 17 条 · 并列两项任务](条文补录1101.lean#L247) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 并列两项任务](条文补录1101.lean#L260) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 22 条 · 周期办理](条文补录1201.lean#L169) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 并列四项任务](条文补录1101.lean#L273) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 27 条 · 两项禁止](条文补录601.lean#L170) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 29 条 · 加强工作](条文补录1701.lean#L77) · [第 30 条 · 并列三项任务](条文补录1101.lean#L286) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 何时开始施行](条文补录14201.lean#L101) |
| [成都市兴隆湖区域生态保护条例](原文/成都市兴隆湖区域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 6 条 · 义务](行为规范001.lean#L430) · [第 7 条 · 并列义务](条文补录401.lean#L249) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L262) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 12 条 · 明示途径核对](条文补录2701.lean#L51) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 14 条 · 比例上限](条文补录101.lean#L119) · [第 15 条 · 比例下限](条文补录101.lean#L133) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 17 条 · 条件禁止](条文补录401.lean#L275) · [第 18 条 · 普遍禁止](条文补录701.lean#L66) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 普遍义务](条文补录701.lean#L79) · [第 22 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L31) · [第 23 条 · 分项禁止](条文补录301.lean#L403) · [第 24 条 · 义务](行为规范001.lean#L434) · [第 25 条 · 并列义务](条文补录401.lean#L288) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 27 条 · 责令事项核对](条文补录2601.lean#L54) · [第 28 条 · 任一情形](条文补录001.lean#L664) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 30 条 · 罚款区间](数值规则.lean#L201) · [第 31 条 · 罚款区间](条文补录001.lean#L679) · [第 32 条 · 法律法规转致](条文补录1001.lean#L143) · [第 33 条 · 何时开始施行](条文补录14201.lean#L143) |
| [成都市历史建筑和历史文化街区保护条例](原文/成都市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制定编制主体](条文补录2201.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 制定编制主体](条文补录2201.lean#L129) · [第 7 条 · 并列原则核对](条文补录1401.lean#L156) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 周期办理](条文补录1201.lean#L208) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 14 条 · 会同分工核对](条文补录4401.lean#L12) · [第 15 条 · 普遍禁止](条文补录701.lean#L105) · [第 16 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 21 条 · 组织实施主体](条文补录2201.lean#L142) · [第 22 条 · 义务](行为规范001.lean#L559) · [第 23 条 · 条件义务](条文补录401.lean#L392) · [第 24 条 · 条件义务](条文补录401.lean#L405) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L563) · [第 29 条 · 条件义务](条文补录401.lean#L418) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 31 条 · 条件许可行为](条文补录901.lean#L194) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 35 条 · 制定编制主体](条文补录2201.lean#L155) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 38 条 · 分项义务](条文补录301.lean#L474) · [第 39 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 41 条 · 分项义务](条文补录301.lean#L497) · [第 42 条 · 分项义务](条文补录301.lean#L516) · [第 43 条 · 数量下限](条文补录101.lean#L179) · [第 44 条 · 规定要求核对](条文补录1401.lean#L169) · [第 45 条 · 罚款区间](数值规则.lean#L241) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 49 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 50 条 · 指定主体共同办理的核对](条文补录14204.lean#L10) |
| [成都市历史文化名镇名村和传统村落保护条例](原文/成都市历史文化名镇名村和传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 4 条 · 义务](行为规范001.lean#L570) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 义务](行为规范001.lean#L574) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 条件义务](条文补录401.lean#L431) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 13 条 · 列举条件择一核对](条文补录4201.lean#L81) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 15 条 · 条件义务](条文补录401.lean#L444) · [第 16 条 · 义务](行为规范001.lean#L578) · [第 17 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 18 条 · 义务](行为规范001.lean#L582) · [第 19 条 · 期限余量](数值规则.lean#L254) · [第 20 条 · 分项义务](条文补录301.lean#L534) · [第 21 条 · 义务](行为规范001.lean#L586) · [第 22 条 · 任一情形](条文补录001.lean#L791) · [第 23 条 · 主体许可行为](条文补录901.lean#L207) · [第 24 条 · 条件义务](条文补录401.lean#L457) · [第 25 条 · 规划方案核对](条文补录1401.lean#L182) · [第 26 条 · 义务](行为规范001.lean#L590) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 28 条 · 义务](行为规范001.lean#L594) · [第 29 条 · 普遍禁止](条文补录701.lean#L118) · [第 30 条 · 禁止行为](条文补录001.lean#L809) · [第 31 条 · 义务](行为规范001.lean#L598) · [第 32 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 罚款区间](条文补录001.lean#L827) · [第 34 条 · 罚款区间](条文补录001.lean#L840) · [第 35 条 · 罚款区间](条文补录001.lean#L854) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 37 条 · 法律法规转致](条文补录1001.lean#L182) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 39 条 · 何时开始施行](条文补录001.lean#L867) |
| [成都市园林绿化条例](原文/成都市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录14803.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 4 条 · 义务](行为规范001.lean#L620) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 7 条 · 可选办理方式](条文补录3101.lean#L96) · [第 8 条 · 明确事项核对](条文补录3001.lean#L51) · [第 9 条 · 会同办理](条文补录1201.lean#L247) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 比例下限](条文补录101.lean#L190) · [第 12 条 · 比例下限](条文补录101.lean#L210) · [第 13 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 14 条 · 条件义务](条文补录401.lean#L483) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 21 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 23 条 · 条件义务](条文补录401.lean#L496) · [第 24 条 · 工作日数余量](条文补录001.lean#L969) · [第 25 条 · 工作日数余量](条文补录001.lean#L989) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 27 条 · 并列行为核对](条文补录2301.lean#L82) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 29 条 · 分句条件义务](条文补录601.lean#L274) · [第 30 条 · 禁止行为](条文补录001.lean#L1006) · [第 31 条 · 条件与规范方向核对](条文补录14810.lean#L11) · [第 32 条 · 罚款区间](数值规则.lean#L283) · [第 33 条 · 罚款区间](条文补录001.lean#L1025) · [第 34 条 · 罚款区间](条文补录001.lean#L1041) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 36 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 37 条 · 何时开始施行](条文补录001.lean#L1059) |
| [成都市地名管理条例](原文/成都市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L578) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L627) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 9 条 · 征求职责核对](条文补录2801.lean#L156) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 11 条 · 任一情形](条文补录001.lean#L1072) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 14 条 · 任一情形](条文补录001.lean#L1088) · [第 15 条 · 工作日数余量](条文补录001.lean#L1103) · [第 16 条 · 普遍禁止](条文补录701.lean#L131) · [第 17 条 · 规定要求核对](条文补录1401.lean#L221) · [第 18 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 工作日数余量](条文补录001.lean#L1118) · [第 20 条 · 条件义务](条文补录401.lean#L548) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 22 条 · 任一情形](条文补录001.lean#L1133) · [第 23 条 · 义务](行为规范001.lean#L631) · [第 24 条 · 义务](行为规范001.lean#L635) · [第 25 条 · 义务](行为规范001.lean#L639) · [第 26 条 · 义务](行为规范001.lean#L643) · [第 27 条 · 加强工作](条文补录1701.lean#L116) · [第 28 条 · 条件义务](条文补录401.lean#L561) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 30 条 · 义务](行为规范001.lean#L647) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 33 条 · 同版引条前件](条文补录10201.lean#L48) · [第 34 条 · 罚款区间](条文补录001.lean#L1153) · [第 35 条 · 罚款区间](数值规则.lean#L296) · [第 36 条 · 何时开始施行](条文补录14201.lean#L185) |
| [成都市城市公共汽车客运管理条例](原文/成都市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L655) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L696) · [第 5 条 · 鼓励事项](条文补录1501.lean#L278) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 8 条 · 义务](行为规范001.lean#L700) · [第 9 条 · 明确事项核对](条文补录3001.lean#L77) · [第 10 条 · 鼓励事项](条文补录1501.lean#L292) · [第 11 条 · 义务](行为规范001.lean#L704) · [第 12 条 · 会同办理](条文补录1201.lean#L325) · [第 13 条 · 义务](行为规范001.lean#L708) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 15 条 · 义务](行为规范001.lean#L712) · [第 16 条 · 禁止](行为规范001.lean#L716) · [第 17 条 · 分项禁止](条文补录301.lean#L672) · [第 18 条 · 数量上限](条文补录101.lean#L360) · [第 19 条 · 两项禁止](条文补录601.lean#L352) · [第 20 条 · 义务](行为规范001.lean#L720) · [第 21 条 · 义务](行为规范001.lean#L724) · [第 22 条 · 义务](行为规范001.lean#L728) · [第 23 条 · 义务](行为规范001.lean#L732) · [第 24 条 · 义务与禁止](条文补录601.lean#L365) · [第 25 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 27 条 · 分项义务](条文补录301.lean#L691) · [第 28 条 · 义务](行为规范001.lean#L736) · [第 29 条 · 规定要求核对](条文补录1401.lean#L234) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L389) · [第 31 条 · 分项禁止](条文补录301.lean#L714) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 33 条 · 条件权利行使](条文补录901.lean#L298) · [第 34 条 · 任一情形](条文补录001.lean#L1336) · [第 35 条 · 义务](行为规范001.lean#L740) · [第 36 条 · 义务](行为规范001.lean#L744) · [第 37 条 · 义务](行为规范001.lean#L748) · [第 38 条 · 义务](行为规范001.lean#L752) · [第 39 条 · 义务](行为规范001.lean#L756) · [第 40 条 · 义务](行为规范001.lean#L760) · [第 41 条 · 义务](行为规范001.lean#L764) · [第 42 条 · 义务](行为规范001.lean#L768) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 44 条 · 义务](行为规范001.lean#L772) · [第 45 条 · 条件义务](条文补录401.lean#L717) · [第 46 条 · 义务](行为规范001.lean#L776) · [第 47 条 · 期限余量](数值规则.lean#L342) · [第 48 条 · 义务](行为规范001.lean#L780) · [第 49 条 · 罚款区间](条文补录001.lean#L1352) · [第 50 条 · 罚款区间](条文补录001.lean#L1365) · [第 51 条 · 罚款区间](条文补录001.lean#L1378) · [第 52 条 · 罚款区间](条文补录001.lean#L1391) · [第 53 条 · 任一情形](条文补录001.lean#L1404) · [第 54 条 · 条件义务](条文补录401.lean#L730) · [第 55 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 56 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L28) · [第 57 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 59 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 60 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 61 条 · 何时开始施行](条文补录001.lean#L1421) |
| [成都市城市更新条例](原文/成都市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L796) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L182) · [第 5 条 · 义务](行为规范001.lean#L850) · [第 6 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 9 条 · 办理程度核对](条文补录2501.lean#L221) · [第 10 条 · 支持事项](条文补录1501.lean#L306) · [第 11 条 · 义务](行为规范001.lean#L854) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 13 条 · 义务](行为规范001.lean#L858) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 16 条 · 结合情形核对](条文补录2701.lean#L155) · [第 17 条 · 分项义务](条文补录301.lean#L822) · [第 18 条 · 分句条件义务](条文补录601.lean#L417) · [第 19 条 · 会同办理](条文补录1201.lean#L351) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L268) · [第 21 条 · 条件许可行为](条文补录901.lean#L311) · [第 22 条 · 分句条件义务](条文补录601.lean#L430) · [第 23 条 · 可选办理方式](条文补录3101.lean#L180) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 25 条 · 条件许可行为](条文补录901.lean#L324) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 27 条 · 组织活动](条文补录1701.lean#L155) · [第 28 条 · 组织活动](条文补录1701.lean#L168) · [第 29 条 · 条件义务](条文补录401.lean#L782) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 31 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 34 条 · 条件义务](条文补录401.lean#L795) · [第 35 条 · 支持事项](条文补录1501.lean#L320) · [第 36 条 · 并列两项任务](条文补录1101.lean#L325) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 38 条 · 加强工作](条文补录1701.lean#L181) · [第 39 条 · 法律法规转致](条文补录1001.lean#L195) · [第 40 条 · 何时开始施行](条文补录001.lean#L1447) |
| [成都市城市照明管理条例](原文/成都市城市照明管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 4 条 · 义务](行为规范001.lean#L865) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 7 条 · 义务](行为规范001.lean#L869) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 9 条 · 义务](行为规范001.lean#L873) · [第 10 条 · 义务](行为规范001.lean#L877) · [第 11 条 · 并列行为核对](条文补录2301.lean#L124) · [第 12 条 · 义务](行为规范001.lean#L881) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 15 条 · 分项义务](条文补录301.lean#L846) · [第 16 条 · 分句条件义务](条文补录601.lean#L456) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 20 条 · 阶段义务](条文补录501.lean#L210) · [第 21 条 · 义务](行为规范001.lean#L885) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L312) · [第 23 条 · 条件义务](条文补录401.lean#L808) · [第 24 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L889) · [第 26 条 · 及时办理](条文补录1201.lean#L364) · [第 27 条 · 禁止行为](条文补录001.lean#L1460) · [第 28 条 · 罚款区间](数值规则.lean#L357) · [第 29 条 · 罚款区间](条文补录001.lean#L1479) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 31 条 · 法律法规转致](条文补录1001.lean#L208) · [第 32 条 · 规定要求核对](条文补录1401.lean#L273) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 34 条 · 何时开始施行](条文补录14201.lean#L230) |
| [成都市城镇排水与污水处理条例](原文/成都市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 义务](行为规范001.lean#L978) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 义务](行为规范001.lean#L982) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L986) · [第 11 条 · 并列义务](条文补录401.lean#L951) · [第 12 条 · 义务](行为规范001.lean#L990) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 14 条 · 并列行为核对](条文补录2301.lean#L152) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 17 条 · 阶段义务](条文补录501.lean#L262) · [第 18 条 · 条件义务](条文补录401.lean#L964) · [第 19 条 · 并列义务](条文补录401.lean#L977) · [第 20 条 · 标准规范核对](条文补录1401.lean#L312) · [第 21 条 · 义务](行为规范001.lean#L994) · [第 22 条 · 义务](行为规范001.lean#L998) · [第 23 条 · 条件义务](条文补录401.lean#L990) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 27 条 · 标准规范核对](条文补录1401.lean#L325) · [第 28 条 · 鼓励事项](条文补录1501.lean#L362) · [第 29 条 · 义务](行为规范001.lean#L1002) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 31 条 · 禁止](行为规范001.lean#L1006) · [第 32 条 · 普遍禁止](条文补录701.lean#L183) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 34 条 · 义务](行为规范001.lean#L1010) · [第 35 条 · 办理管理主体](条文补录2201.lean#L285) · [第 36 条 · 义务](行为规范001.lean#L1014) · [第 37 条 · 会同分工核对](条文补录4401.lean#L60) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 40 条 · 义务](行为规范001.lean#L1018) · [第 41 条 · 义务](行为规范001.lean#L1022) · [第 42 条 · 罚款区间](条文补录001.lean#L1632) · [第 43 条 · 罚款区间](条文补录001.lean#L1646) · [第 44 条 · 罚款区间](数值规则.lean#L398) · [第 45 条 · 法律法规转致](条文补录1001.lean#L221) · [第 46 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 47 条 · 何时开始施行](条文补录14201.lean#L272) |
| [成都市大气污染防治条例](原文/成都市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L1018) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L1029) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 7 条 · 制定编制主体](条文补录2201.lean#L298) · [第 8 条 · 普遍义务](条文补录701.lean#L196) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 10 条 · 办理程度核对](条文补录2501.lean#L260) · [第 11 条 · 义务](行为规范001.lean#L1033) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 14 条 · 直接负责事项](条文补录801.lean#L416) · [第 15 条 · 直接负责事项](条文补录801.lean#L431) · [第 16 条 · 登记备案要求](条文补录2401.lean#L128) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 18 条 · 义务](行为规范001.lean#L1037) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 24 条 · 条件义务](条文补录401.lean#L1003) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 26 条 · 加强工作](条文补录1701.lean#L207) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 30 条 · 标准规范核对](条文补录1401.lean#L338) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 33 条 · 条件义务](条文补录401.lean#L1016) · [第 34 条 · 分句条件义务](条文补录601.lean#L573) · [第 35 条 · 条件义务](条文补录401.lean#L1029) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 37 条 · 条件下的义务与禁止](条文补录601.lean#L599) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 39 条 · 明示途径核对](条文补录2701.lean#L207) · [第 40 条 · 义务](行为规范001.lean#L1041) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L612) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 44 条 · 义务](行为规范001.lean#L1045) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 48 条 · 推动职责核对](条文补录2801.lean#L260) · [第 49 条 · 推动职责核对](条文补录2801.lean#L273) · [第 50 条 · 推动职责核对](条文补录2801.lean#L286) · [第 51 条 · 推动职责核对](条文补录2801.lean#L299) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 55 条 · 责令事项核对](条文补录2601.lean#L96) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 57 条 · 倍数罚款](条文补录101.lean#L399) · [第 58 条 · 罚款区间](条文补录001.lean#L1660) · [第 59 条 · 罚款区间](数值规则.lean#L411) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 61 条 · 罚款区间](条文补录001.lean#L1673) · [第 62 条 · 罚款区间](条文补录001.lean#L1686) · [第 63 条 · 罚款区间](条文补录001.lean#L1699) · [第 64 条 · 处罚转致核对](条文补录3301.lean#L194) · [第 65 条 · 何时开始施行](条文补录14201.lean#L286) |
| [成都市大遗址保护条例](原文/成都市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L1034) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L1052) · [第 6 条 · 职责分工事项](条文补录801.lean#L446) · [第 7 条 · 分项义务](条文补录301.lean#L1050) · [第 8 条 · 并列行为核对](条文补录2301.lean#L166) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 办理管理主体](条文补录2201.lean#L311) · [第 11 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 13 条 · 普遍禁止](条文补录701.lean#L209) · [第 14 条 · 义务](行为规范001.lean#L1056) · [第 15 条 · 义务](行为规范001.lean#L1060) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 17 条 · 办理管理主体](条文补录2201.lean#L324) · [第 18 条 · 支持事项](条文补录1501.lean#L390) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 21 条 · 鼓励事项](条文补录1501.lean#L404) · [第 22 条 · 义务](行为规范001.lean#L1064) · [第 23 条 · 义务](行为规范001.lean#L1068) · [第 24 条 · 禁止行为](条文补录001.lean#L1716) · [第 25 条 · 罚款区间](数值规则.lean#L424) · [第 26 条 · 罚款区间](条文补录001.lean#L1736) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 29 条 · 法律法规转致](条文补录1001.lean#L234) · [第 30 条 · 何时开始施行](条文补录14201.lean#L300) |
| [成都市客运出租汽车管理条例](原文/成都市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b) | 76 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1088) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 4 条 · 并列原则核对](条文补录1401.lean#L364) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 6 条 · 义务](行为规范001.lean#L1114) · [第 7 条 · 义务](行为规范001.lean#L1118) · [第 8 条 · 全部条件](条文补录001.lean#L1753) · [第 9 条 · 工作日数余量](条文补录001.lean#L1774) · [第 10 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 11 条 · 工作日数余量](条文补录001.lean#L1788) · [第 12 条 · 数量上限](条文补录101.lean#L413) · [第 13 条 · 义务](行为规范001.lean#L1122) · [第 14 条 · 分项义务](条文补录301.lean#L1105) · [第 15 条 · 可选行为逐份记录核对](条文补录9101.lean#L156) · [第 16 条 · 列举情形之一](条文补录301.lean#L1129) · [第 17 条 · 制定编制主体](条文补录2201.lean#L337) · [第 18 条 · 分项义务](条文补录301.lean#L1149) · [第 19 条 · 全部条件](条文补录001.lean#L1802) · [第 20 条 · 期限余量](数值规则.lean#L466) · [第 21 条 · 前件和对应事项之事后办理](条文补录19501.lean#L134) · [第 22 条 · 工作日数余量](条文补录001.lean#L1823) · [第 23 条 · 数量上限](条文补录101.lean#L425) · [第 24 条 · 列举情形之一](条文补录301.lean#L1172) · [第 25 条 · 义务](行为规范001.lean#L1126) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 27 条 · 全部条件](条文补录001.lean#L1837) · [第 28 条 · 工作日数余量](条文补录001.lean#L1855) · [第 29 条 · 列举情形之一](条文补录301.lean#L1192) · [第 30 条 · 义务](行为规范001.lean#L1130) · [第 31 条 · 工作日数余量](条文补录001.lean#L1870) · [第 32 条 · 禁止](行为规范001.lean#L1134) · [第 33 条 · 工作日数余量](条文补录001.lean#L1893) · [第 34 条 · 提前量](条文补录101.lean#L444) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 36 条 · 条件义务](条文补录401.lean#L1081) · [第 37 条 · 分项义务](条文补录301.lean#L1211) · [第 38 条 · 分项义务](条文补录301.lean#L1234) · [第 39 条 · 分句条件义务](条文补录601.lean#L651) · [第 40 条 · 任一情形](条文补录001.lean#L1907) · [第 41 条 · 规定要求核对](条文补录1401.lean#L377) · [第 42 条 · 义务](行为规范001.lean#L1138) · [第 43 条 · 义务](行为规范001.lean#L1142) · [第 44 条 · 义务](行为规范001.lean#L1146) · [第 45 条 · 义务](行为规范001.lean#L1150) · [第 46 条 · 日数余量](条文补录001.lean#L1924) · [第 47 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 49 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 50 条 · 义务](行为规范001.lean#L1154) · [第 51 条 · 分句条件义务](条文补录601.lean#L664) · [第 52 条 · 义务](行为规范001.lean#L1158) · [第 53 条 · 明示公共机构与工作事项核对](条文补录15001.lean#L10) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 55 条 · 义务](行为规范001.lean#L1162) · [第 56 条 · 条件许可行为](条文补录901.lean#L402) · [第 57 条 · 罚款区间](条文补录001.lean#L1943) · [第 58 条 · 罚款区间](条文补录001.lean#L1959) · [第 59 条 · 任一情形](条文补录001.lean#L1973) · [第 60 条 · 罚款区间](条文补录001.lean#L1993) · [第 61 条 · 任一情形](条文补录001.lean#L2014) · [第 62 条 · 任一情形](条文补录001.lean#L2035) · [第 63 条 · 罚款区间](条文补录001.lean#L2051) · [第 64 条 · 任一情形](条文补录001.lean#L2072) · [第 65 条 · 责令改正主体](条文补录2201.lean#L350) · [第 66 条 · 罚款区间](条文补录001.lean#L2093) · [第 67 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 68 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 70 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L45) · [第 71 条 · 任一情形](条文补录001.lean#L2107) · [第 72 条 · 法律法规转致](条文补录1001.lean#L273) · [第 73 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 74 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 75 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 76 条 · 何时开始施行](条文补录14201.lean#L359) |
| [成都市就业促进条例](原文/成都市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L1257) · [第 3 条 · 实施事项](条文补录1701.lean#L233) · [第 4 条 · 并列行为核对](条文补录2301.lean#L180) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 11 条 · 并列三项任务](条文补录1101.lean#L364) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 13 条 · 并列两项任务](条文补录1101.lean#L377) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 17 条 · 义务](行为规范002.lean#L12) · [第 18 条 · 周期办理](条文补录1201.lean#L429) · [第 19 条 · 日数余量](条文补录001.lean#L2125) · [第 20 条 · 周期办理](条文补录1201.lean#L442) · [第 21 条 · 义务](行为规范002.lean#L16) · [第 22 条 · 义务](行为规范002.lean#L20) · [第 23 条 · 义务](行为规范002.lean#L24) · [第 24 条 · 并列两项任务](条文补录1101.lean#L390) · [第 25 条 · 义务](行为规范002.lean#L28) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 27 条 · 并列两项任务](条文补录1101.lean#L403) · [第 28 条 · 并列两项任务](条文补录1101.lean#L416) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 31 条 · 并列两项任务](条文补录1101.lean#L429) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 33 条 · 鼓励事项](条文补录1501.lean#L418) · [第 34 条 · 鼓励事项](条文补录1501.lean#L432) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 36 条 · 主体许可行为](条文补录901.lean#L415) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 39 条 · 开展活动](条文补录1701.lean#L246) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 42 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 43 条 · 条件义务](条文补录401.lean#L1094) · [第 44 条 · 机构身份与应办事项记录](条文补录14815.lean#L10) · [第 45 条 · 义务](行为规范002.lean#L32) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 47 条 · 并列行为核对](条文补录2301.lean#L194) · [第 48 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 49 条 · 并列两项任务](条文补录1101.lean#L442) · [第 50 条 · 并列两项任务](条文补录1101.lean#L455) · [第 51 条 · 鼓励事项](条文补录1501.lean#L446) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 53 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 54 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 55 条 · 罚款区间](条文补录001.lean#L2140) · [第 56 条 · 罚款区间](数值规则.lean#L480) · [第 57 条 · 罚款区间](条文补录001.lean#L2153) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 59 条 · 处分对象及认定核对](条文补录14807.lean#L11) · [第 60 条 · 何时开始施行](条文补录14201.lean#L373) |
| [成都市市政工程设施管理条例](原文/成都市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 义务](行为规范002.lean#L78) · [第 7 条 · 条件许可行为](条文补录901.lean#L428) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 9 条 · 义务](行为规范002.lean#L82) · [第 10 条 · 事项发生阶段核对](条文补录7001.lean#L116) · [第 11 条 · 办理程度核对](条文补录2501.lean#L312) · [第 12 条 · 直接负责事项](条文补录801.lean#L521) · [第 13 条 · 制定编制主体](条文补录2201.lean#L376) · [第 14 条 · 义务](行为规范002.lean#L86) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 16 条 · 义务](行为规范002.lean#L90) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 19 条 · 条件义务](条文补录401.lean#L1159) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 22 条 · 分项义务](条文补录301.lean#L1313) · [第 23 条 · 依法行权事项核对](条文补录5501.lean#L82) · [第 24 条 · 工作日数余量](条文补录001.lean#L2330) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 27 条 · 义务](行为规范002.lean#L94) · [第 28 条 · 并列行为核对](条文补录2301.lean#L208) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 31 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 32 条 · 禁止行为](条文补录001.lean#L2343) · [第 33 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 34 条 · 义务](行为规范002.lean#L98) · [第 35 条 · 并列两项任务](条文补录1101.lean#L468) · [第 36 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 39 条 · 禁止行为](条文补录001.lean#L2363) · [第 40 条 · 禁止行为](条文补录001.lean#L2379) · [第 41 条 · 条件义务](条文补录401.lean#L1172) · [第 42 条 · 及时办理](条文补录1201.lean#L455) · [第 43 条 · 条件义务](条文补录401.lean#L1185) · [第 44 条 · 普遍禁止](条文补录701.lean#L287) · [第 45 条 · 规定要求核对](条文补录1401.lean#L416) · [第 46 条 · 禁止行为](条文补录001.lean#L2397) · [第 47 条 · 阶段义务](条文补录501.lean#L288) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 49 条 · 禁止行为](条文补录001.lean#L2417) · [第 50 条 · 禁止](行为规范002.lean#L102) · [第 51 条 · 规定要求核对](条文补录1401.lean#L429) · [第 52 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 54 条 · 及时办理](条文补录1201.lean#L468) · [第 55 条 · 罚款上限](条文补录101.lean#L456) · [第 56 条 · 限期指令核对](条文补录2601.lean#L110) · [第 57 条 · 罚款区间](条文补录001.lean#L2435) · [第 58 条 · 罚款区间](条文补录001.lean#L2452) · [第 59 条 · 罚款区间](数值规则.lean#L506) · [第 60 条 · 罚款区间](条文补录001.lean#L2465) · [第 61 条 · 罚款区间](条文补录001.lean#L2478) · [第 62 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 63 条 · 何时开始施行](条文补录001.lean#L2492) |
| [成都市建筑垃圾处置管理条例](原文/成都市建筑垃圾处置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 3 条 · 并列原则核对](条文补录1401.lean#L442) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 5 条 · 并列行为核对](条文补录2301.lean#L222) · [第 6 条 · 直接负责事项](条文补录801.lean#L536) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 鼓励事项](条文补录1501.lean#L502) · [第 10 条 · 鼓励事项](条文补录1501.lean#L516) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 12 条 · 日数余量](条文补录001.lean#L2505) · [第 13 条 · 日数余量](条文补录001.lean#L2518) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 15 条 · 日数余量](条文补录001.lean#L2531) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L455) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 期限余量](数值规则.lean#L519) · [第 21 条 · 分项义务](条文补录301.lean#L1336) · [第 22 条 · 分项义务](条文补录301.lean#L1357) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 25 条 · 日数余量](条文补录001.lean#L2550) · [第 26 条 · 分项义务](条文补录301.lean#L1377) · [第 27 条 · 义务](行为规范002.lean#L109) · [第 28 条 · 义务](行为规范002.lean#L113) · [第 29 条 · 鼓励事项](条文补录1501.lean#L530) · [第 30 条 · 鼓励事项](条文补录1501.lean#L544) · [第 31 条 · 义务](行为规范002.lean#L117) · [第 32 条 · 义务](行为规范002.lean#L121) · [第 33 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L250) · [第 34 条 · 数量下限](条文补录101.lean#L467) · [第 35 条 · 日数余量](条文补录001.lean#L2565) · [第 36 条 · 条件义务](条文补录401.lean#L1198) · [第 37 条 · 日数余量](条文补录001.lean#L2578) · [第 38 条 · 义务和禁令分句分别核对](条文补录14822.lean#L12) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 40 条 · 义务](行为规范002.lean#L125) · [第 41 条 · 制度运行与推行核对](条文补录14812.lean#L26) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 43 条 · 日数余量](条文补录001.lean#L2594) · [第 44 条 · 处罚转致核对](条文补录3301.lean#L222) · [第 45 条 · 任一情形](条文补录001.lean#L2608) · [第 46 条 · 罚款区间](条文补录001.lean#L2623) · [第 47 条 · 罚款区间](条文补录001.lean#L2637) · [第 48 条 · 罚款区间](条文补录001.lean#L2651) · [第 49 条 · 罚款区间](条文补录002.lean#L14) · [第 50 条 · 罚款区间](条文补录002.lean#L28) · [第 51 条 · 罚款区间](条文补录002.lean#L42) · [第 52 条 · 罚款区间](条文补录002.lean#L56) · [第 53 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 54 条 · 本法规术语与完整定义的双向比对](条文补录14811.lean#L12) · [第 55 条 · 制定编制主体](条文补录2201.lean#L389) · [第 56 条 · 何时开始施行](条文补录14201.lean#L387) |
| [成都市户外广告和招牌设置管理条例](原文/成都市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 适应关系核对](条文补录2701.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 分句条件义务](条文补录601.lean#L755) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 8 条 · 并列行为核对](条文补录2301.lean#L250) · [第 9 条 · 阶段义务](条文补录501.lean#L327) · [第 10 条 · 公示公开要求](条文补录2401.lean#L141) · [第 11 条 · 日数余量](条文补录002.lean#L151) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 13 条 · 制定编制主体](条文补录2201.lean#L428) · [第 14 条 · 条件义务](条文补录401.lean#L1289) · [第 15 条 · 分句条件禁止](条文补录601.lean#L768) · [第 16 条 · 禁止事项正反记录核对](条文补录9701.lean#L432) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 18 条 · 义务](行为规范002.lean#L194) · [第 19 条 · 日数余量](条文补录002.lean#L175) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 21 条 · 数量下限](条文补录101.lean#L526) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L52) · [第 23 条 · 日数余量](条文补录002.lean#L188) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 25 条 · 禁止事项正反记录核对](条文补录9701.lean#L452) · [第 26 条 · 阶段义务](条文补录501.lean#L340) · [第 27 条 · 条件义务](条文补录401.lean#L1302) · [第 28 条 · 擅自行为限制](条文补录14820.lean#L13) · [第 29 条 · 义务](行为规范002.lean#L198) · [第 30 条 · 分项义务](条文补录301.lean#L1398) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 32 条 · 分句条件义务](条文补录601.lean#L781) · [第 33 条 · 及时办理](条文补录1201.lean#L494) · [第 34 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 35 条 · 罚款区间](条文补录002.lean#L202) · [第 36 条 · 罚款区间](条文补录002.lean#L216) · [第 37 条 · 罚款区间](数值规则.lean#L547) · [第 38 条 · 罚款区间](条文补录002.lean#L230) · [第 39 条 · 罚款区间](条文补录002.lean#L244) · [第 40 条 · 列举情形之一](条文补录301.lean#L1422) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 42 条 · 列举情形之一](条文补录301.lean#L1445) · [第 43 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 44 条 · 义务中的两项关联记录](条文补录14203.lean#L12) |
| [成都市数据条例](原文/成都市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1507) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L272) · [第 6 条 · 职责分工事项](条文补录801.lean#L611) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L377) · [第 8 条 · 义务](行为规范002.lean#L228) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 10 条 · 义务](行为规范002.lean#L232) · [第 11 条 · 义务](行为规范002.lean#L236) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 13 条 · 义务](行为规范002.lean#L240) · [第 14 条 · 期限余量](数值规则.lean#L574) · [第 15 条 · 义务](行为规范002.lean#L244) · [第 16 条 · 义务](行为规范002.lean#L248) · [第 17 条 · 工作日数余量](条文补录002.lean#L404) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L250) · [第 19 条 · 义务](行为规范002.lean#L252) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 22 条 · 义务](行为规范002.lean#L256) · [第 23 条 · 义务](行为规范002.lean#L260) · [第 24 条 · 鼓励事项](条文补录1501.lean#L572) · [第 25 条 · 义务](行为规范002.lean#L264) · [第 26 条 · 义务](行为规范002.lean#L268) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 28 条 · 并列原则核对](条文补录1401.lean#L468) · [第 29 条 · 义务](行为规范002.lean#L272) · [第 30 条 · 义务](行为规范002.lean#L276) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 32 条 · 义务](行为规范002.lean#L280) · [第 33 条 · 义务](行为规范002.lean#L284) · [第 34 条 · 并列三项任务](条文补录1101.lean#L481) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 36 条 · 义务](行为规范002.lean#L288) · [第 37 条 · 义务](行为规范002.lean#L292) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 40 条 · 义务](行为规范002.lean#L296) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 44 条 · 法律法规转致](条文补录1001.lean#L325) · [第 45 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 46 条 · 何时开始施行](条文补录002.lean#L419) |
| [成都市文物保护管理条例](原文/成都市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1753) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 义务](行为规范002.lean#L322) · [第 6 条 · 义务](行为规范002.lean#L326) · [第 7 条 · 义务](行为规范002.lean#L330) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 9 条 · 普遍禁止](条文补录701.lean#L326) · [第 10 条 · 义务](行为规范002.lean#L334) · [第 11 条 · 工作日数余量](条文补录002.lean#L462) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 13 条 · 日数余量](条文补录002.lean#L476) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 15 条 · 分句条件义务](条文补录601.lean#L820) · [第 16 条 · 义务](行为规范002.lean#L338) · [第 17 条 · 可选行为记录](条文补录9901.lean#L88) · [第 18 条 · 义务](行为规范002.lean#L342) · [第 19 条 · 义务](行为规范002.lean#L346) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L379) · [第 21 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 24 条 · 工作日数余量](条文补录002.lean#L490) · [第 25 条 · 鼓励事项](条文补录1501.lean#L586) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L158) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 30 条 · 日数余量](条文补录002.lean#L503) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 33 条 · 同版引条前件](条文补录10201.lean#L102) · [第 34 条 · 罚款区间](条文补录002.lean#L516) · [第 35 条 · 罚款区间](数值规则.lean#L588) · [第 36 条 · 罚款区间](条文补录002.lean#L530) · [第 37 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 限期指令核对](条文补录2601.lean#L124) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L264) · [第 40 条 · 何时开始施行](条文补录002.lean#L543) |
| [成都市智慧蓉城促进条例](原文/成都市智慧蓉城促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1775) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 义务](行为规范002.lean#L353) · [第 6 条 · 义务](行为规范002.lean#L357) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 8 条 · 加强工作](条文补录1701.lean#L298) · [第 9 条 · 并列三项任务](条文补录1101.lean#L494) · [第 10 条 · 义务](行为规范002.lean#L361) · [第 11 条 · 并列三项任务](条文补录1101.lean#L507) · [第 12 条 · 义务](行为规范002.lean#L365) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 14 条 · 并列行为核对](条文补录2301.lean#L264) · [第 15 条 · 并列三项任务](条文补录1101.lean#L520) · [第 16 条 · 并列四项任务](条文补录1101.lean#L533) · [第 17 条 · 统筹职责核对](条文补录2801.lean#L390) · [第 18 条 · 并列三项任务](条文补录1101.lean#L546) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 20 条 · 义务](行为规范002.lean#L369) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 23 条 · 层级履行核对](条文补录4701.lean#L148) · [第 24 条 · 法律法规转致](条文补录1001.lean#L351) · [第 25 条 · 何时开始施行](条文补录002.lean#L556) |
| [成都市机动车停车场管理条例](原文/成都市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务](行为规范002.lean#L427) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 义务](行为规范002.lean#L431) · [第 7 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 8 条 · 义务](行为规范002.lean#L435) · [第 9 条 · 义务](行为规范002.lean#L439) · [第 10 条 · 义务](行为规范002.lean#L443) · [第 11 条 · 分项义务](条文补录301.lean#L1792) · [第 12 条 · 条件义务](条文补录401.lean#L1380) · [第 13 条 · 义务](行为规范002.lean#L447) · [第 14 条 · 鼓励事项](条文补录1501.lean#L600) · [第 15 条 · 分项义务](条文补录301.lean#L1817) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L334) · [第 17 条 · 清单许可适用](条文补录2001.lean#L139) · [第 18 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 19 条 · 标准规范核对](条文补录1401.lean#L494) · [第 20 条 · 制定编制主体](条文补录2201.lean#L441) · [第 21 条 · 任一情形](条文补录002.lean#L598) · [第 22 条 · 义务](行为规范002.lean#L451) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L533) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 25 条 · 分项义务](条文补录301.lean#L1838) · [第 26 条 · 条件义务](条文补录401.lean#L1393) · [第 27 条 · 期限余量](数值规则.lean#L601) · [第 28 条 · 分项义务](条文补录301.lean#L1859) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 30 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L48) · [第 31 条 · 事后授权分支核对](条文补录3701.lean#L292) · [第 32 条 · 条件义务](条文补录401.lean#L1406) · [第 33 条 · 分项义务](条文补录301.lean#L1882) · [第 34 条 · 数量上限](条文补录101.lean#L549) · [第 35 条 · 适用语境与禁止行为](条文补录13801.lean#L215) · [第 36 条 · 立即办理](条文补录1201.lean#L546) · [第 37 条 · 禁止行为](条文补录002.lean#L617) · [第 38 条 · 条件许可行为](条文补录901.lean#L467) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L785) · [第 40 条 · 分项义务](条文补录301.lean#L1902) · [第 41 条 · 分项义务](条文补录301.lean#L1924) · [第 42 条 · 任一情形](条文补录002.lean#L634) · [第 43 条 · 逐年办理](条文补录1201.lean#L559) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L803) · [第 45 条 · 罚款区间](条文补录002.lean#L652) · [第 46 条 · 罚款区间](条文补录002.lean#L665) · [第 47 条 · 罚款区间](条文补录002.lean#L678) · [第 48 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [第 49 条 · 责令事项及前提核对](条文补录13701.lean#L299) · [第 50 条 · 法律法规转致](条文补录1001.lean#L390) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L176) · [第 52 条 · 何时开始施行](条文补录002.lean#L695) |
| [成都市水污染防治条例](原文/成都市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 4 条 · 义务](行为规范002.lean#L458) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 6 条 · 制定编制主体](条文补录2201.lean#L454) · [第 7 条 · 义务](行为规范002.lean#L462) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 10 条 · 并列义务](条文补录401.lean#L1419) · [第 11 条 · 义务](行为规范002.lean#L466) · [第 12 条 · 制定文件](条文补录1601.lean#L363) · [第 13 条 · 义务](行为规范002.lean#L470) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 15 条 · 登记备案要求](条文补录2401.lean#L154) · [第 16 条 · 并列三项任务](条文补录1101.lean#L559) · [第 17 条 · 并列行为核对](条文补录2301.lean#L292) · [第 18 条 · 义务](行为规范002.lean#L474) · [第 19 条 · 义务](行为规范002.lean#L478) · [第 20 条 · 义务](行为规范002.lean#L482) · [第 21 条 · 义务](行为规范002.lean#L486) · [第 22 条 · 并列义务](条文补录401.lean#L1432) · [第 23 条 · 义务](行为规范002.lean#L490) · [第 24 条 · 义务](行为规范002.lean#L494) · [第 25 条 · 义务](行为规范002.lean#L498) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 27 条 · 义务](行为规范002.lean#L502) · [第 28 条 · 义务](行为规范002.lean#L506) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 30 条 · 义务](行为规范002.lean#L510) · [第 31 条 · 禁止性分句的行为核对](条文补录30201.lean#L55) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 33 条 · 明示途径核对](条文补录2701.lean#L272) · [第 34 条 · 义务](行为规范002.lean#L514) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 36 条 · 并列义务](条文补录401.lean#L1445) · [第 37 条 · 义务](行为规范002.lean#L518) · [第 38 条 · 义务](行为规范002.lean#L522) · [第 39 条 · 编制文件](条文补录1601.lean#L376) · [第 40 条 · 义务](行为规范002.lean#L526) · [第 41 条 · 义务](行为规范002.lean#L530) · [第 42 条 · 义务](行为规范002.lean#L534) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 44 条 · 义务](行为规范002.lean#L538) · [第 45 条 · 义务](行为规范002.lean#L542) · [第 46 条 · 义务](行为规范002.lean#L546) · [第 47 条 · 义务](行为规范002.lean#L550) · [第 48 条 · 义务](行为规范002.lean#L554) · [第 49 条 · 义务](行为规范002.lean#L558) · [第 50 条 · 义务](行为规范002.lean#L562) · [第 51 条 · 罚款区间](数值规则.lean#L614) · [第 52 条 · 罚款区间](条文补录002.lean#L708) · [第 53 条 · 法律法规转致](条文补录1001.lean#L403) · [第 54 条 · 何时开始施行](条文补录14201.lean#L443) |
| [成都市水资源管理条例](原文/成都市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1946) · [第 3 条 · 并列原则核对](条文补录1401.lean#L507) · [第 4 条 · 义务](行为规范002.lean#L569) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 7 条 · 可选办理方式](条文补录3101.lean#L236) · [第 8 条 · 义务](行为规范002.lean#L573) · [第 9 条 · 条件义务](条文补录401.lean#L1458) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 11 条 · 义务](行为规范002.lean#L577) · [第 12 条 · 义务](行为规范002.lean#L581) · [第 13 条 · 义务](行为规范002.lean#L585) · [第 14 条 · 义务](行为规范002.lean#L589) · [第 15 条 · 义务](行为规范002.lean#L593) · [第 16 条 · 义务](行为规范002.lean#L597) · [第 17 条 · 义务](行为规范002.lean#L601) · [第 18 条 · 义务](行为规范002.lean#L605) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 21 条 · 义务](行为规范002.lean#L609) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 23 条 · 义务](行为规范002.lean#L613) · [第 24 条 · 义务](行为规范002.lean#L617) · [第 25 条 · 义务](行为规范002.lean#L621) · [第 26 条 · 分句条件义务](条文补录601.lean#L833) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 29 条 · 工作日数余量](条文补录002.lean#L721) · [第 30 条 · 条件义务](条文补录401.lean#L1471) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 34 条 · 罚款区间](数值规则.lean#L627) · [第 35 条 · 法律法规转致](条文补录1001.lean#L416) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 37 条 · 何时开始施行](条文补录14201.lean#L457) |
| [成都市法制宣传教育条例](原文/成都市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 5 条 · 义务](行为规范002.lean#L628) · [第 6 条 · 义务](行为规范002.lean#L632) · [第 7 条 · 义务](行为规范002.lean#L636) · [第 8 条 · 登记备案要求](条文补录2401.lean#L167) · [第 9 条 · 清单义务适用](条文补录2001.lean#L153) · [第 10 条 · 义务](行为规范002.lean#L640) · [第 11 条 · 义务](行为规范002.lean#L644) · [第 12 条 · 义务](行为规范002.lean#L648) · [第 13 条 · 义务](行为规范002.lean#L652) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L272) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 18 条 · 义务](行为规范002.lean#L656) · [第 19 条 · 鼓励事项](条文补录1501.lean#L614) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 23 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 25 条 · 何时开始施行](条文补录002.lean#L736) |
| [成都市法律援助条例](原文/成都市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1963) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 主体许可行为](条文补录901.lean#L480) · [第 6 条 · 主体许可行为](条文补录901.lean#L493) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 8 条 · 义务](行为规范002.lean#L663) · [第 9 条 · 适应关系核对](条文补录2701.lean#L298) · [第 10 条 · 职责分工事项](条文补录801.lean#L686) · [第 11 条 · 义务](行为规范002.lean#L667) · [第 12 条 · 鼓励事项](条文补录1501.lean#L628) · [第 13 条 · 义务](行为规范002.lean#L671) · [第 14 条 · 清单义务适用](条文补录2001.lean#L167) · [第 15 条 · 任一情形](条文补录002.lean#L749) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 19 条 · 分项义务](条文补录301.lean#L1979) · [第 20 条 · 工作日数余量](条文补录002.lean#L772) · [第 21 条 · 列举情形之一](条文补录301.lean#L1998) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 23 条 · 日数余量](条文补录002.lean#L787) · [第 24 条 · 并列行为核对](条文补录2301.lean#L306) · [第 25 条 · 工作日数余量](条文补录002.lean#L800) · [第 26 条 · 列举情形之一](条文补录301.lean#L2017) · [第 27 条 · 条件义务](条文补录401.lean#L1484) · [第 28 条 · 条件义务](条文补录401.lean#L1497) · [第 29 条 · 期限余量](数值规则.lean#L640) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 32 条 · 阶段义务](条文补录501.lean#L405) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 34 条 · 日数余量](条文补录002.lean#L815) · [第 35 条 · 日数余量](条文补录002.lean#L829) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 37 条 · 日数余量](条文补录002.lean#L844) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 39 条 · 列举情形之一](条文补录301.lean#L2035) · [第 40 条 · 并列行为核对](条文补录2301.lean#L320) · [第 41 条 · 任一情形](条文补录002.lean#L857) · [第 42 条 · 义务](行为规范002.lean#L675) · [第 43 条 · 依法履行事项核对](条文补录5501.lean#L138) · [第 44 条 · 条件义务](条文补录401.lean#L1510) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L292) · [第 48 条 · 何时开始施行](条文补录002.lean#L876) |
| [成都市清真食品管理规定](原文/成都市清真食品管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd) | 17 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L191) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 4 条 · 直接负责事项](条文补录801.lean#L701) · [第 5 条 · 分项义务](条文补录302.lean#L36) · [第 6 条 · 条件义务](条文补录401.lean#L1523) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 8 条 · 工作日数余量](条文补录002.lean#L928) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 12 条 · 日数余量](条文补录002.lean#L941) · [第 13 条 · 罚款区间](数值规则.lean#L667) · [第 14 条 · 罚款区间](条文补录002.lean#L957) · [第 15 条 · 罚款区间](条文补录002.lean#L971) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 17 条 · 何时开始施行](条文补录002.lean#L985) |
| [成都市烟草专卖管理条例](原文/成都市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 4 条 · 直接负责事项](条文补录801.lean#L716) · [第 5 条 · 会同办理](条文补录1201.lean#L598) · [第 6 条 · 义务](行为规范002.lean#L701) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L55) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 11 条 · 义务与禁止](条文补录601.lean#L885) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 13 条 · 分句条件义务](条文补录601.lean#L898) · [第 14 条 · 禁止行为](条文补录002.lean#L1015) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 16 条 · 直接禁止行为](条文补录14820.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 18 条 · 阶段义务](条文补录501.lean#L418) · [第 19 条 · 分项义务](条文补录302.lean#L58) · [第 20 条 · 日数余量](条文补录002.lean#L1032) · [第 21 条 · 义务](行为规范002.lean#L705) · [第 22 条 · 条件义务](条文补录401.lean#L1549) · [第 23 条 · 直接禁止行为](条文补录14820.lean#L39) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 25 条 · 清单许可适用](条文补录2001.lean#L195) · [第 26 条 · 数量下限](条文补录101.lean#L562) · [第 27 条 · 依法许可事项核对](条文补录5501.lean#L152) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 29 条 · 适用语境与履行义务](条文补录14821.lean#L45) · [第 30 条 · 倍数罚款](条文补录101.lean#L576) · [第 31 条 · 罚款区间](数值规则.lean#L695) · [第 32 条 · 罚款区间](条文补录002.lean#L1046) · [第 33 条 · 罚款区间](条文补录002.lean#L1061) · [第 34 条 · 罚款区间](条文补录002.lean#L1078) · [第 35 条 · 罚款区间](条文补录002.lean#L1091) · [第 36 条 · 倍数罚款](条文补录101.lean#L590) · [第 37 条 · 罚款区间](条文补录002.lean#L1107) · [第 38 条 · 罚款上限](条文补录101.lean#L607) · [第 39 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L335) · [第 40 条 · 何时开始施行](条文补录002.lean#L1120) |
| [成都市燃气管理条例](原文/成都市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L206) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 4 条 · 并列原则核对](条文补录1401.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 义务](行为规范002.lean#L712) · [第 7 条 · 义务](行为规范002.lean#L716) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 9 条 · 义务](行为规范002.lean#L720) · [第 10 条 · 义务](行为规范002.lean#L724) · [第 11 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 12 条 · 义务](行为规范002.lean#L728) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L176) · [第 14 条 · 标准规范核对](条文补录1401.lean#L585) · [第 15 条 · 日数余量](条文补录002.lean#L1133) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 18 条 · 条件义务](条文补录401.lean#L1562) · [第 19 条 · 义务](行为规范002.lean#L732) · [第 20 条 · 义务](行为规范002.lean#L736) · [第 21 条 · 禁止行为](条文补录002.lean#L1149) · [第 22 条 · 提前量](条文补录101.lean#L618) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 24 条 · 适应关系核对](条文补录2701.lean#L311) · [第 25 条 · 义务](行为规范002.lean#L740) · [第 26 条 · 义务](行为规范002.lean#L744) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 28 条 · 工作日数余量](条文补录002.lean#L1172) · [第 29 条 · 周期办理](条文补录1201.lean#L611) · [第 30 条 · 义务](行为规范002.lean#L748) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 32 条 · 阶段义务](条文补录501.lean#L431) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 34 条 · 义务](行为规范002.lean#L752) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 36 条 · 禁止行为](条文补录002.lean#L1187) · [第 37 条 · 期限余量](数值规则.lean#L708) · [第 38 条 · 义务](行为规范002.lean#L756) · [第 39 条 · 义务](行为规范002.lean#L760) · [第 40 条 · 会同办理](条文补录1201.lean#L624) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 42 条 · 义务](行为规范002.lean#L764) · [第 43 条 · 义务](行为规范002.lean#L768) · [第 44 条 · 义务](行为规范002.lean#L772) · [第 45 条 · 普遍禁止](条文补录701.lean#L365) · [第 46 条 · 分句条件义务](条文补录601.lean#L911) · [第 47 条 · 倍数罚款](条文补录101.lean#L630) · [第 48 条 · 罚款区间](条文补录002.lean#L1207) · [第 49 条 · 法律法规转致](条文补录1001.lean#L481) · [第 50 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 51 条 · 何时开始施行](条文补录002.lean#L1220) |
| [成都市生活垃圾管理条例](原文/成都市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录302.lean#L226) · [第 3 条 · 可选行为记录](条文补录14816.lean#L31) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 6 条 · 直接负责事项](条文补录801.lean#L776) · [第 7 条 · 村居委员会职责](条文补录701.lean#L391) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L416) · [第 10 条 · 条件义务](条文补录401.lean#L1796) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 12 条 · 义务](行为规范002.lean#L829) · [第 13 条 · 义务](行为规范002.lean#L833) · [第 14 条 · 阶段义务](条文补录501.lean#L509) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L476) · [第 16 条 · 义务](行为规范002.lean#L837) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L176) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 20 条 · 禁止](行为规范002.lean#L841) · [第 21 条 · 义务](行为规范002.lean#L845) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 24 条 · 义务](行为规范002.lean#L849) · [第 25 条 · 鼓励事项](条文补录1501.lean#L670) · [第 26 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 27 条 · 鼓励事项](条文补录1501.lean#L684) · [第 28 条 · 鼓励事项](条文补录1501.lean#L698) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 31 条 · 分项义务](条文补录302.lean#L244) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 33 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 35 条 · 分句条件义务](条文补录601.lean#L963) · [第 36 条 · 义务](行为规范002.lean#L853) · [第 37 条 · 分句条件义务](条文补录601.lean#L976) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 39 条 · 义务](行为规范002.lean#L857) · [第 40 条 · 分项义务](条文补录302.lean#L265) · [第 41 条 · 分项义务](条文补录302.lean#L286) · [第 42 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 45 条 · 义务](行为规范002.lean#L861) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 47 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 48 条 · 分项义务](条文补录302.lean#L306) · [第 49 条 · 义务](行为规范002.lean#L865) · [第 50 条 · 义务](行为规范002.lean#L869) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 52 条 · 两项措施逐项核对](条文补录10401.lean#L202) · [第 53 条 · 两项措施逐项核对](条文补录10401.lean#L221) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 55 条 · 义务](行为规范002.lean#L873) · [第 56 条 · 义务](行为规范002.lean#L877) · [第 57 条 · 义务](行为规范002.lean#L881) · [第 58 条 · 条件许可行为](条文补录901.lean#L519) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 60 条 · 义务](行为规范002.lean#L885) · [第 61 条 · 并列义务](条文补录401.lean#L1809) · [第 62 条 · 义务](行为规范002.lean#L889) · [第 63 条 · 义务](行为规范002.lean#L893) · [第 64 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 65 条 · 罚款区间](条文补录002.lean#L1509) · [第 66 条 · 罚款区间](条文补录002.lean#L1523) · [第 67 条 · 罚款区间](数值规则.lean#L748) · [第 68 条 · 罚款区间](条文补录002.lean#L1536) · [第 69 条 · 罚款区间](条文补录002.lean#L1551) · [第 70 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 71 条 · 罚款区间](条文补录002.lean#L1564) · [第 72 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 73 条 · 处分对象及认定核对](条文补录13701.lean#L353) · [第 74 条 · 已有规定转致核对](条文补录3301.lean#L320) · [第 75 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 76 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 77 条 · 何时开始施行](条文补录14201.lean#L499) |
| [成都市社区发展治理促进条例](原文/成都市社区发展治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录302.lean#L366) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 4 条 · 义务](行为规范002.lean#L935) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 7 条 · 义务](行为规范002.lean#L939) · [第 8 条 · 并列两项任务](条文补录1101.lean#L650) · [第 9 条 · 义务](行为规范002.lean#L943) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 11 条 · 义务](行为规范002.lean#L947) · [第 12 条 · 并列义务](条文补录402.lean#L15) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 14 条 · 村居委员会职责](条文补录701.lean#L404) · [第 15 条 · 加强工作](条文补录1701.lean#L389) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 17 条 · 鼓励职责核对](条文补录2801.lean#L429) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 20 条 · 村居委员会职责](条文补录701.lean#L417) · [第 21 条 · 并列四项任务](条文补录1101.lean#L663) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 23 条 · 主体许可行为](条文补录901.lean#L545) · [第 24 条 · 并列三项任务](条文补录1101.lean#L676) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 26 条 · 义务](行为规范002.lean#L951) · [第 27 条 · 义务](行为规范002.lean#L955) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 30 条 · 义务](行为规范002.lean#L959) · [第 31 条 · 并列两项任务](条文补录1101.lean#L689) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 34 条 · 义务](行为规范002.lean#L963) · [第 35 条 · 并列两项任务](条文补录1101.lean#L702) · [第 36 条 · 主体许可行为](条文补录901.lean#L558) · [第 37 条 · 义务](行为规范002.lean#L967) · [第 38 条 · 义务](行为规范002.lean#L971) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 40 条 · 义务](行为规范002.lean#L975) · [第 41 条 · 义务](行为规范002.lean#L979) · [第 42 条 · 办理程度核对](条文补录2501.lean#L429) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 44 条 · 义务](行为规范002.lean#L983) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 46 条 · 同版引条前件](条文补录10201.lean#L120) · [第 47 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 49 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L46) · [第 50 条 · 已有规定转致核对](条文补录3301.lean#L334) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L221) · [第 52 条 · 何时开始施行](条文补录002.lean#L1672) |
| [成都市社区教育促进条例](原文/成都市社区教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和事项](条文补录302.lean#L383) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 4 条 · 原则适用核对](条文补录3801.lean#L166) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 6 条 · 义务](行为规范002.lean#L990) · [第 7 条 · 分项义务](条文补录302.lean#L399) · [第 8 条 · 直接负责事项](条文补录801.lean#L791) · [第 9 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 10 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 11 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 12 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 13 条 · 鼓励事项](条文补录1501.lean#L740) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 15 条 · 义务](行为规范002.lean#L994) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 17 条 · 义务](行为规范002.lean#L998) · [第 18 条 · 鼓励事项](条文补录1501.lean#L754) · [第 19 条 · 义务](行为规范002.lean#L1002) · [第 20 条 · 义务](行为规范002.lean#L1006) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 23 条 · 鼓励事项](条文补录1501.lean#L768) · [第 24 条 · 鼓励事项](条文补录1501.lean#L782) · [第 25 条 · 鼓励事项](条文补录1501.lean#L796) · [第 26 条 · 义务](行为规范002.lean#L1010) · [第 27 条 · 义务](行为规范002.lean#L1014) · [第 28 条 · 义务](行为规范002.lean#L1018) · [第 29 条 · 并列两项任务](条文补录1101.lean#L715) · [第 30 条 · 义务](行为规范002.lean#L1022) · [第 31 条 · 主体许可行为](条文补录901.lean#L571) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 34 条 · 阶段义务](条文补录501.lean#L522) · [第 35 条 · 责令事项核对](条文补录2601.lean#L166) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 37 条 · 法律法规转致](条文补录1001.lean#L507) · [第 38 条 · 何时开始施行](条文补录002.lean#L1685) |
| [成都市绿色建筑促进条例](原文/成都市绿色建筑促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录302.lean#L437) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L236) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 直接负责事项](条文补录801.lean#L851) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L168) · [第 9 条 · 义务](行为规范003.lean#L75) · [第 10 条 · 义务](行为规范003.lean#L79) · [第 11 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 13 条 · 义务](行为规范003.lean#L83) · [第 14 条 · 义务](行为规范003.lean#L87) · [第 15 条 · 义务](行为规范003.lean#L91) · [第 16 条 · 义务](行为规范003.lean#L95) · [第 17 条 · 法律法规转致](条文补录1001.lean#L533) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 19 条 · 义务](行为规范003.lean#L99) · [第 20 条 · 义务](行为规范003.lean#L103) · [第 21 条 · 义务](行为规范003.lean#L107) · [第 22 条 · 义务](行为规范003.lean#L111) · [第 23 条 · 义务](行为规范003.lean#L115) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 26 条 · 阶段义务](条文补录501.lean#L535) · [第 27 条 · 阶段禁止](条文补录501.lean#L548) · [第 28 条 · 分项义务](条文补录302.lean#L453) · [第 29 条 · 并列两项任务](条文补录1101.lean#L754) · [第 30 条 · 条件义务](条文补录402.lean#L54) · [第 31 条 · 条件义务](条文补录402.lean#L67) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 36 条 · 依规办理核对](条文补录3801.lean#L194) · [第 37 条 · 义务](行为规范003.lean#L119) · [第 38 条 · 鼓励事项](条文补录1501.lean#L866) · [第 39 条 · 义务](行为规范003.lean#L123) · [第 40 条 · 义务](行为规范003.lean#L127) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 42 条 · 可选办理方式](条文补录3101.lean#L264) · [第 43 条 · 制定编制主体](条文补录2201.lean#L506) · [第 44 条 · 可选办理方式](条文补录3101.lean#L278) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L880) · [第 47 条 · 罚款区间](条文补录002.lean#L1740) · [第 48 条 · 罚款区间](条文补录002.lean#L1756) · [第 49 条 · 同版引款前件](条文补录10201.lean#L138) · [第 50 条 · 限期指令核对](条文补录2601.lean#L180) · [第 51 条 · 罚款区间](条文补录002.lean#L1769) · [第 52 条 · 罚款区间](数值规则.lean#L774) · [第 53 条 · 罚款区间](条文补录002.lean#L1782) · [第 54 条 · 罚款区间](条文补录002.lean#L1796) · [第 55 条 · 罚款区间](条文补录002.lean#L1809) · [第 56 条 · 责令事项及前提核对](条文补录13701.lean#L371) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 58 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 59 条 · 法律法规转致](条文补录1001.lean#L546) · [第 60 条 · 鼓励事项](条文补录1501.lean#L894) · [第 61 条 · 分项释义同一对象核对](条文补录9201.lean#L251) · [第 62 条 · 何时开始施行](条文补录14201.lean#L513) |
| [成都市职业教育促进条例](原文/成都市职业教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录302.lean#L489) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 衔接关系核对](条文补录2701.lean#L389) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L392) · [第 6 条 · 并列四项任务](条文补录1101.lean#L780) · [第 7 条 · 两项措施逐项核对](条文补录14818.lean#L31) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 11 条 · 普遍禁止](条文补录701.lean#L430) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 14 条 · 直接负责事项](条文补录801.lean#L866) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 16 条 · 并列义务](条文补录402.lean#L93) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L206) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 23 条 · 并列行为核对](条文补录2301.lean#L334) · [第 24 条 · 鼓励事项](条文补录1501.lean#L908) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 26 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 27 条 · 数量下限](条文补录101.lean#L815) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 31 条 · 制定编制主体](条文补录2201.lean#L519) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 33 条 · 义务](行为规范003.lean#L333) · [第 34 条 · 数量上限](条文补录101.lean#L826) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 36 条 · 配合职责核对](条文补录2801.lean#L468) · [第 37 条 · 指定主体实际经办的核对](条文补录14814.lean#L27) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 39 条 · 义务](行为规范003.lean#L337) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 41 条 · 适用语境与履行义务](条文补录14821.lean#L62) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 43 条 · 鼓励事项](条文补录1501.lean#L922) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L936) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 47 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 48 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L64) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 50 条 · 何时开始施行](条文补录002.lean#L1839) |
| [成都市节约用水管理条例](原文/成都市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 义务](行为规范003.lean#L344) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范003.lean#L348) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 8 条 · 义务](行为规范003.lean#L352) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 11 条 · 义务](行为规范003.lean#L356) · [第 12 条 · 适用语境与履行义务](条文补录14821.lean#L79) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 15 条 · 条件禁止](条文补录402.lean#L106) · [第 16 条 · 条件义务](条文补录402.lean#L119) · [第 17 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L524) · [第 18 条 · 义务](行为规范003.lean#L360) · [第 19 条 · 首项明确行为的禁止行为](条文补录18401.lean#L198) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 22 条 · 周期办理](条文补录1201.lean#L715) · [第 23 条 · 义务](行为规范003.lean#L364) · [第 24 条 · 义务](行为规范003.lean#L368) · [第 25 条 · 义务](行为规范003.lean#L372) · [第 26 条 · 义务](行为规范003.lean#L376) · [第 27 条 · 办理程度核对](条文补录2501.lean#L442) · [第 28 条 · 禁止行为](条文补录002.lean#L1852) · [第 29 条 · 罚款区间](条文补录002.lean#L1867) · [第 30 条 · 倍数罚款](条文补录101.lean#L843) · [第 31 条 · 罚款区间](条文补录002.lean#L1880) · [第 32 条 · 罚款区间](数值规则.lean#L787) · [第 33 条 · 罚款区间](条文补录002.lean#L1893) · [第 34 条 · 任一情形](条文补录002.lean#L1907) · [第 35 条 · 同版引条前件](条文补录10201.lean#L156) · [第 36 条 · 罚款区间](条文补录002.lean#L1927) · [第 37 条 · 罚款区间](条文补录002.lean#L1940) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 40 条 · 何时开始施行](条文补录14201.lean#L541) |
| [成都市计量管理监督条例](原文/成都市计量管理监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 法律法规转致](条文补录1001.lean#L598) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 4 条 · 直接负责事项](条文补录801.lean#L896) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L362) · [第 14 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 15 条 · 制定编制主体](条文补录2201.lean#L532) · [第 16 条 · 制定编制主体](条文补录2201.lean#L545) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 19 条 · 条件许可行为](条文补录901.lean#L610) · [第 20 条 · 直接负责事项](条文补录801.lean#L911) · [第 21 条 · 义务](行为规范003.lean#L430) · [第 22 条 · 两项禁止](条文补录601.lean#L1054) · [第 23 条 · 办理场合与履行记录](条文补录10701.lean#L303) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 25 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 26 条 · 罚款区间](条文补录002.lean#L1995) · [第 27 条 · 罚款区间](条文补录002.lean#L2009) · [第 28 条 · 罚款区间](条文补录002.lean#L2022) · [第 29 条 · 罚款区间](数值规则.lean#L814) · [第 30 条 · 义务](行为规范003.lean#L434) · [第 31 条 · 何时开始施行](条文补录14201.lean#L569) |
| [成都市违法建设治理条例](原文/成都市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录302.lean#L524) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 4 条 · 并列原则核对](条文补录1401.lean#L624) · [第 5 条 · 层级职责核对](条文补录4701.lean#L223) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L266) · [第 10 条 · 义务](行为规范003.lean#L441) · [第 11 条 · 规划方案核对](条文补录1401.lean#L637) · [第 12 条 · 义务](行为规范003.lean#L445) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 14 条 · 立即办理](条文补录1201.lean#L728) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 16 条 · 任一情形](条文补录002.lean#L2035) · [第 17 条 · 任一情形](条文补录002.lean#L2052) · [第 18 条 · 列举情形之一](条文补录302.lean#L540) · [第 19 条 · 期限余量](数值规则.lean#L827) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 21 条 · 阶段义务](条文补录501.lean#L587) · [第 22 条 · 阶段义务](条文补录501.lean#L600) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 24 条 · 条件义务](条文补录402.lean#L132) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 26 条 · 分项义务](条文补录302.lean#L561) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 28 条 · 义务](行为规范003.lean#L449) · [第 29 条 · 及时办理](条文补录1201.lean#L741) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 33 条 · 罚款区间](条文补录002.lean#L2073) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 35 条 · 条件义务](条文补录402.lean#L145) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L376) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L390) · [第 39 条 · 何时开始施行](条文补录002.lean#L2086) |
| [成都市邮政管理条例](原文/成都市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录302.lean#L581) · [第 3 条 · 义务](行为规范003.lean#L456) · [第 4 条 · 直接负责事项](条文补录801.lean#L941) · [第 5 条 · 义务](行为规范003.lean#L460) · [第 6 条 · 义务](行为规范003.lean#L464) · [第 7 条 · 分句条件义务](条文补录601.lean#L1067) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 9 条 · 鼓励事项](条文补录1501.lean#L950) · [第 10 条 · 并列四项任务](条文补录1101.lean#L793) · [第 11 条 · 鼓励事项](条文补录1501.lean#L964) · [第 12 条 · 层级履行核对](条文补录4701.lean#L238) · [第 13 条 · 并列行为核对](条文补录2301.lean#L362) · [第 14 条 · 两项禁止](条文补录601.lean#L1080) · [第 15 条 · 期限余量](数值规则.lean#L840) · [第 16 条 · 条件义务](条文补录402.lean#L158) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 18 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 19 条 · 义务](行为规范003.lean#L468) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 22 条 · 义务](行为规范003.lean#L472) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L1145) · [第 24 条 · 日数余量](条文补录002.lean#L2099) · [第 25 条 · 义务](行为规范003.lean#L476) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 27 条 · 义务](行为规范003.lean#L480) · [第 28 条 · 义务](行为规范003.lean#L484) · [第 29 条 · 主体许可行为](条文补录901.lean#L623) · [第 30 条 · 罚款区间](条文补录002.lean#L2114) · [第 31 条 · 罚款区间](条文补录002.lean#L2127) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L390) · [第 33 条 · 何时开始施行](条文补录002.lean#L2140) |
| [成都市都江堰灌区保护条例](原文/成都市都江堰灌区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L956) · [第 4 条 · 依规办理核对](条文补录3801.lean#L222) · [第 5 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 7 条 · 工作日数余量](条文补录002.lean#L2153) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 11 条 · 阶段义务](条文补录501.lean#L613) · [第 12 条 · 义务](行为规范003.lean#L491) · [第 13 条 · 规定要求核对](条文补录1401.lean#L650) · [第 14 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L220) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 17 条 · 义务](行为规范003.lean#L495) · [第 18 条 · 规定要求核对](条文补录1401.lean#L663) · [第 19 条 · 义务](行为规范003.lean#L499) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 22 条 · 开展活动](条文补录1701.lean#L402) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 25 条 · 并列原则核对](条文补录1401.lean#L676) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 27 条 · 义务](行为规范003.lean#L503) · [第 28 条 · 规划方案核对](条文补录1401.lean#L689) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L468) · [第 30 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 32 条 · 列举情形之一](条文补录302.lean#L597) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 35 条 · 义务](行为规范003.lean#L507) · [第 36 条 · 分句条件义务](条文补录601.lean#L1106) · [第 37 条 · 义务](行为规范003.lean#L511) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 39 条 · 义务](行为规范003.lean#L515) · [第 40 条 · 组织职责核对](条文补录2801.lean#L481) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L173) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 43 条 · 罚款区间](数值规则.lean#L854) · [第 44 条 · 同版引款前件](条文补录10201.lean#L174) · [第 45 条 · 罚款区间](条文补录002.lean#L2167) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L404) · [第 47 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 49 条 · 何时开始施行](条文补录14201.lean#L586) |
| [成都市非机动车管理条例](原文/成都市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域和事项](条文补录302.lean#L620) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L266) · [第 4 条 · 义务](行为规范003.lean#L522) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 7 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L66) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1119) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 12 条 · 并列义务](条文补录402.lean#L171) · [第 13 条 · 日数余量](条文补录002.lean#L2181) · [第 14 条 · 分句条件义务](条文补录601.lean#L1145) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 17 条 · 分句条件义务](条文补录601.lean#L1158) · [第 18 条 · 义务](行为规范003.lean#L526) · [第 19 条 · 主体许可行为](条文补录901.lean#L636) · [第 20 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L108) · [第 21 条 · 分项义务](条文补录302.lean#L636) · [第 22 条 · 年满周岁](条文补录101.lean#L857) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L453) · [第 24 条 · 鼓励事项](条文补录1501.lean#L978) · [第 25 条 · 义务](行为规范003.lean#L530) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L871) · [第 27 条 · 完整前件与应办分支](条文补录14806.lean#L11) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L321) · [第 29 条 · 条件义务](条文补录402.lean#L184) · [第 30 条 · 禁止行为](条文补录002.lean#L2199) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 32 条 · 义务](行为规范003.lean#L534) · [第 33 条 · 责令事项核对](条文补录2601.lean#L194) · [第 34 条 · 同版引条前件](条文补录10201.lean#L192) · [第 35 条 · 罚款区间](条文补录002.lean#L2217) · [第 36 条 · 罚款区间](数值规则.lean#L868) · [第 37 条 · 罚款区间](条文补录002.lean#L2231) · [第 38 条 · 责令事项核对](条文补录2601.lean#L208) · [第 39 条 · 罚款区间](条文补录002.lean#L2249) · [第 40 条 · 法律法规转致](条文补录1001.lean#L611) · [第 41 条 · 何时开始施行](条文补录002.lean#L2262) |
| [成都市饮用水水源保护条例](原文/成都市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录302.lean#L682) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L281) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 6 条 · 直接负责事项](条文补录801.lean#L1001) · [第 7 条 · 义务](行为规范003.lean#L548) · [第 8 条 · 义务](行为规范003.lean#L552) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 10 条 · 义务](行为规范003.lean#L556) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 12 条 · 规定要求核对](条文补录1401.lean#L702) · [第 13 条 · 制定编制主体](条文补录2201.lean#L558) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L428) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 18 条 · 直接禁止行为](条文补录14820.lean#L52) · [第 19 条 · 明示承办与办理环节](条文补录14804.lean#L10) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 21 条 · 直接禁止行为](条文补录14820.lean#L65) · [第 22 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 25 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 26 条 · 义务](行为规范003.lean#L560) · [第 27 条 · 义务](行为规范003.lean#L564) · [第 28 条 · 分项义务](条文补录302.lean#L698) · [第 29 条 · 分项义务](条文补录302.lean#L718) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 31 条 · 加强工作](条文补录1701.lean#L415) · [第 32 条 · 组织活动](条文补录1701.lean#L428) · [第 33 条 · 村居委员会职责](条文补录701.lean#L443) · [第 34 条 · 分项义务](条文补录302.lean#L737) · [第 35 条 · 义务与禁止](条文补录601.lean#L1184) · [第 36 条 · 条件许可行为](条文补录901.lean#L662) · [第 37 条 · 罚款区间](数值规则.lean#L894) · [第 38 条 · 罚款区间](条文补录002.lean#L2414) · [第 39 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 41 条 · 罚款区间](条文补录002.lean#L2430) · [第 42 条 · 任一情形](条文补录002.lean#L2444) · [第 43 条 · 另有规定转致核对](条文补录3301.lean#L418) · [第 44 条 · 何时开始施行](条文补录14201.lean#L600) |
| [成都市龙泉山城市森林公园保护条例](原文/成都市龙泉山城市森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 并列原则核对](条文补录1401.lean#L715) · [第 4 条 · 职责分工事项](条文补录801.lean#L1016) · [第 5 条 · 鼓励事项](条文补录1501.lean#L992) · [第 6 条 · 及时办理](条文补录1201.lean#L767) · [第 7 条 · 期限余量](数值规则.lean#L907) · [第 8 条 · 制定编制主体](条文补录2201.lean#L571) · [第 9 条 · 条件义务](条文补录402.lean#L197) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L415) · [第 11 条 · 会同职责核对](条文补录2801.lean#L494) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 13 条 · 数量上限](条文补录101.lean#L872) · [第 14 条 · 数量上限](条文补录101.lean#L884) · [第 15 条 · 公告发布主体](条文补录2201.lean#L584) · [第 16 条 · 比例上限](条文补录101.lean#L896) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 18 条 · 条件义务](条文补录402.lean#L210) · [第 19 条 · 义务](行为规范003.lean#L571) · [第 20 条 · 义务](行为规范003.lean#L575) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 22 条 · 义务](行为规范003.lean#L579) · [第 23 条 · 义务](行为规范003.lean#L583) · [第 24 条 · 义务](行为规范003.lean#L587) · [第 25 条 · 义务](行为规范003.lean#L591) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 28 条 · 义务](行为规范003.lean#L595) · [第 29 条 · 条件义务](条文补录402.lean#L223) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 31 条 · 义务](行为规范003.lean#L599) · [第 32 条 · 禁止行为](条文补录002.lean#L2464) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 35 条 · 限期指令核对](条文补录2601.lean#L222) · [第 36 条 · 倍数罚款](条文补录101.lean#L911) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L432) · [第 38 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 39 条 · 何时开始施行](条文补录14201.lean#L614) |
| [成都市股份合作制企业条例](原文/成都市股份合作制企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128233d7c654a) | 待核 | [原文第 30 行](原文/成都市股份合作制企业条例.md?plain=1#L30) · [节选 · 适用范围](条文节选.lean#L8) |
