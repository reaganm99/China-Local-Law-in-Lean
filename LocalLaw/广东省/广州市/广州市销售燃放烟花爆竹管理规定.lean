import Std

/- 《广州市销售燃放烟花爆竹管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2015-12-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
-/

namespace LocalLaw.«广东省».«广州市».«广州市销售燃放烟花爆竹管理规定»

/- 原文
第二条　本市越秀区、海珠区、荔湾区、天河区、白云区范围内，禁止任何单位和个人燃放烟花、爆竹。
本市花都区、番禺区、黄埔区、从化区、增城区以下区域内，禁止任何单位和个人燃放烟花、爆竹：
（一）花都区雅瑶镇以及三东路以南，106国道以西，107国道以东，新街河以北的范围内；
（二）番禺区市桥河以北、东环路至西环路（市桥二桥至市桥三桥）的范围内；
（三）黄埔区除永和街和九龙镇镇龙社区、镇龙村、迳头村、九楼村、大坦村、麦村、金坑村、均和村、福洞村、福山村、大涵村、汤村、旺村、新田村、洋田村之外的范围内；
（四）从化区街口城区的范围内；
（五）增城区中心城区各居民委员会管理的范围内，城丰村、夏街村、西山村斋路自然村、罗岗石角新村，广汕公路雁塔大桥西至三联路口、荔城大道的范围内。
本市禁止燃放烟花、爆竹范围的设定或变更，由市人民政府提请市人大常委会批准。、
-/

/- 第三款禁放范围的设定或变更程序。由市人民政府提请市人大常委会批准。 -/
def meetsZoneChangeProcedure (standingCommitteeApproval municipalGovernmentSubmission : Bool) : Bool :=
  standingCommitteeApproval && municipalGovernmentSubmission

theorem meetsZoneChangeProcedureBoundary (submission : Bool) : meetsZoneChangeProcedure false submission = false := by
  rfl

example : meetsZoneChangeProcedure true true = true := by decide
example : meetsZoneChangeProcedure false true = false := by decide

/- 原文
第三条　本规定所指的烟花是用火药制成的，燃放时能形成色彩、图案，产生音响等，以视觉效果为主的产品；爆竹是用火药制成的，以点燃、摩擦、撞击、投掷等方式引爆，产生爆音、闪光等，以听觉效果为主的产品。
-/

/- 产品定义中的主要效果。烟花以视觉效果为主，爆竹以听觉效果为主。本模型仅表达主要效果。 -/
inductive ProductClass where
  | fireworks | firecrackers
inductive PrincipalEffect where
  | visual | auditory
  deriving DecidableEq

def principalEffect : ProductClass → PrincipalEffect
  | .fireworks => .visual
  | .firecrackers => .auditory

theorem principalEffectsDiffer :
    principalEffect .fireworks ≠ principalEffect .firecrackers := by decide

example : principalEffect .fireworks = .visual := by decide
example : principalEffect .firecrackers ≠ .visual := by decide

/- 原文
第七条　在本市禁放烟花、爆竹的范围内，不准销售烟花、爆竹。
本市向外地批发烟花、爆竹的主营单位，须向本市安全生产监督管理部门申请专营许可证，并向所在地的工商行政管理部门申请领取营业执照，方准经营。
-/

/- 第二款外地批发主营单位的证照前置条件。向外地批发的主营单位应具备专营许可证和营业执照。 -/
def meetsWholesaleLicensing (businessLicense specialLicense : Bool) : Bool :=
  businessLicense && specialLicense

theorem meetsWholesaleLicensingBoundary (special : Bool) : meetsWholesaleLicensing false special = false := by
  rfl

example : meetsWholesaleLicensing true true = true := by decide
example : meetsWholesaleLicensing false true = false := by decide

/- 原文
第八条　运入本市的烟花、爆竹，必须持有当地区以上公安机关签发的爆炸物品运输许可证，并经本市公安局许可。
-/

/- 运入本市的行政许可。须有当地符合层级要求的公安机关签发的运输许可证并经本市公安局许可。 -/
def meetsInboundPermission (cityPoliceApproval qualifyingLocalPermit : Bool) : Bool :=
  cityPoliceApproval && qualifyingLocalPermit

theorem meetsInboundPermissionBoundary (permit : Bool) : meetsInboundPermission false permit = false := by
  rfl

example : meetsInboundPermission true true = true := by decide
example : meetsInboundPermission true false = false := by decide

/- 原文
第九条　禁止携带烟花、爆竹乘坐车、船、飞机等公共交通工具。不得在托运的行李和邮寄的包裹中夹带烟花、爆竹。
-/

/- 公共交通、托运行李和邮寄包裹禁令。禁止携带烟花爆竹乘坐公共交通，并禁止在托运行李或邮寄包裹中夹带。 -/
inductive TransportChannel where
  | publicTransit | checkedBaggage | mailedParcel | other

def prohibitedCarry (channel : TransportChannel) (containsCoveredGoods : Bool) : Bool :=
  match channel with
  | .publicTransit | .checkedBaggage | .mailedParcel => containsCoveredGoods
  | .other => false

theorem listedChannelsProhibited :
    prohibitedCarry .publicTransit true = true ∧
    prohibitedCarry .checkedBaggage true = true ∧
    prohibitedCarry .mailedParcel true = true := by decide

example : prohibitedCarry .mailedParcel true = true := by decide
example : prohibitedCarry .publicTransit false = false := by decide

/- 原文
第十七条　本市过去有关销售、燃放烟花、爆竹的规定，与本规定不一致的，按本规定执行。
-/

/- 市内旧规冲突时的适用规则。本市过去有关销售、燃放的规定与本规定不一致时按本规定执行。 -/
def triggersConflictingRulePriority (inconsistent coveredPriorLocalRule : Bool) : Bool :=
  inconsistent && coveredPriorLocalRule

theorem triggersConflictingRulePriorityBoundary (oldRule : Bool) : triggersConflictingRulePriority false oldRule = false := by
  rfl

example : triggersConflictingRulePriority true true = true := by decide
example : triggersConflictingRulePriority true false = false := by decide

/- 原文
第十九条　本规定自1992年6月1日起施行
-/

/- 施行日。自1992年6月1日起施行。以 YYYYMMDD 编码的有效公历日期为输入。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def atOrAfterFireworksCommencement (dateCode : Nat) : Bool :=
  decide (19920601 ≤ dateCode)

theorem fireworksCommencementBoundary :
    atOrAfterFireworksCommencement 19920601 = true ∧
    atOrAfterFireworksCommencement 19920531 = false := by decide

example : atOrAfterFireworksCommencement 19920601 = true := by decide
example : atOrAfterFireworksCommencement 19920531 = false := by decide

end LocalLaw.«广东省».«广州市».«广州市销售燃放烟花爆竹管理规定»
