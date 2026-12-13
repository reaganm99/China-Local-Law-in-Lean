import Std

/- 《盐城市扬尘污染防治条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市扬尘污染防治条例»

/- 原文
第十三条　城市建成区内的裸露地面，应当组织实施绿化或者覆盖。责任主体按照下列方式确定：
（一）单位用地范围内的，由所在单位负责；
（二）居住区内的，由业主共同负责或者委托物业服务企业负责；
（三）市政道路、公共绿地、河道范围内的，由管理维护单位负责；
（四）其他裸露地面的，由土地使用权人负责。
-/

/- 城市建成区裸露地面的处置和责任主体。按地面位置识别责任主体，住宅区可由业主共同负责或委托物业服务企业负责；处置须采用绿化或覆盖 -/
inductive BareGroundLocation where
  | organizationLand | residential | maintainedPublicLand | other

inductive BareGroundResponsibleParty where
  | occupyingOrganization | ownersCollectively | propertyManager | maintenanceBody | landUseRightHolder

def bareGroundDutyUnderArt13 (location : BareGroundLocation)
    (party : BareGroundResponsibleParty) (delegatedByOwners greened covered : Bool) : Bool :=
  let responsible :=
    match location, party with
    | .organizationLand, .occupyingOrganization
    | .residential, .ownersCollectively
    | .maintainedPublicLand, .maintenanceBody
    | .other, .landUseRightHolder => true
    | .residential, .propertyManager => delegatedByOwners
    | _, _ => false
  responsible && (greened || covered)

theorem residentialPropertyManagerRequiresDelegation (greened covered : Bool) :
    bareGroundDutyUnderArt13 .residential .propertyManager false greened covered = false := rfl

example : bareGroundDutyUnderArt13 .residential .propertyManager true false true = true := by decide
example : bareGroundDutyUnderArt13 .residential .ownersCollectively false false false = false := by decide

/- 原文
第十七条　装饰装修施工应当符合下列扬尘污染防治要求：
（一）装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放。
（二）机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施。
（三）高层或者多层建筑清理装饰装修垃圾应当密封清运，不得高空抛撒。
（四）居民区应当设置方便居民投放装饰装修垃圾的投放点；作业中产生的装饰装修垃圾应当及时清运，投放到指定地点，不能及时清运的应当妥善堆放，采取有效防尘措施。
-/

/- 装修施工材料防尘措施。装修材料应当覆盖，粉末状材料还须密封存放 -/
def decorationMaterialUnderArt17 (covered powdered sealed : Bool) : Bool :=
  covered && (!powdered || sealed)

theorem powderedDecorationMaterialRequiresSealing (covered : Bool) :
    decorationMaterialUnderArt17 covered true false = false := by
  cases covered <;> rfl

example : decorationMaterialUnderArt17 true true true = true := by decide
example : decorationMaterialUnderArt17 false false false = false := by decide
example : decorationMaterialUnderArt17 true false false = true := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市扬尘污染防治条例»


/- 《盐城市扬尘污染防治条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市扬尘污染防治条例».Extra24

/- 原文
第二十四条　气象部门发布五级以上大风天气时，不得进行建（构）筑物拆除、爆破作业。
-/

/- 天气公告和建构筑物拆除。气象部门发布五级以上大风天气时，禁止拆除建构筑物。 -/
def demolitionProhibited24 (weatherAuthorityAnnouncement demolition : Bool) (windLevel : Nat) : Bool :=
  weatherAuthorityAnnouncement && demolition && decide (5 ≤ windLevel)
theorem fiveLevelDemolitionBan24 : demolitionProhibited24 true true 5 = true := by decide
example : demolitionProhibited24 true true 6 = true := by decide
example : demolitionProhibited24 true true 4 = false := by decide
example : demolitionProhibited24 false true 6 = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市扬尘污染防治条例».Extra24
