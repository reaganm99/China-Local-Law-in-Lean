import Std

/- 《无锡市禁止燃放烟花爆竹条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例»

/- 原文
第五条　各级人民政府、各单位、各新闻宣传机构，应当开展禁止燃放烟花爆竹的宣传教育。
学校和家长有义务对青少年进行禁止燃放烟花爆竹的教育。
-/

/- 宣传教育主体与对象。各级人民政府、各单位、各新闻宣传机构负有宣传教育义务，学校和家长负有面向青少年的教育义务。 -/
def publicityEducationDue (government unit newsOrganization school parent youth : Bool) : Bool :=
  government || unit || newsOrganization || ((school || parent) && youth)

theorem youthEducationAppliesWithoutPublicityRole (school parent : Bool) :
    publicityEducationDue false false false school parent true = (school || parent) ∧
    publicityEducationDue false false false school parent false = false := by
  cases school <;> cases parent <;> decide

example : publicityEducationDue false false true false false false = true := by decide
example : publicityEducationDue false false false false true false = false := by decide
example : publicityEducationDue false false false false true true = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例»


/- 《无锡市禁止燃放烟花爆竹条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例».Extra2

/- 原文
第二条　本条例所称烟花爆竹，是指能产生烟、光、声响的各种烟花、鞭炮、礼花弹等。
-/

/- 烟花爆竹定义。只形式化例示物品的行政分类。对未列举的物品保留是否符合原文定义这一待认定条件。 -/
inductive Product where
  | firework | firecracker | displayShell | other

def coveredProduct (product : Product) (otherMeetsDefinition : Bool) : Bool :=
  match product with
  | .other => otherMeetsDefinition
  | _ => true

theorem listedFirecrackerIncluded (otherMeetsDefinition : Bool) :
    coveredProduct .firecracker otherMeetsDefinition = true := rfl

example : coveredProduct .displayShell false = true := rfl
example : coveredProduct .other false = false := rfl

/- 原文
第七条　禁止携带烟花爆竹进入商场、饭店、旅馆、娱乐等公共场所和乘坐公共交通工具。
禁止在托运、寄存和邮寄的行李、包裹、邮件中夹带烟花爆竹。
-/

/- 携带和夹带禁令。禁止携带烟花爆竹进入公共场所或者乘坐公共交通工具，禁止在托运、寄存或邮寄的行李、包裹、邮件中夹带。 -/
def carryingProhibited (fireworks publicPlace publicTransport : Bool) : Bool :=
  fireworks && (publicPlace || publicTransport)

def concealmentProhibited
    (fireworks concealed checked deposited mailed : Bool) : Bool :=
  fireworks && concealed && (checked || deposited || mailed)

theorem transportCarryingProhibited (publicPlace : Bool) :
    carryingProhibited true publicPlace true = true := by
  cases publicPlace <;> rfl

theorem mailedConcealmentProhibited (checked deposited : Bool) :
    concealmentProhibited true true checked deposited true = true := by
  cases checked <;> cases deposited <;> rfl

example : carryingProhibited true true false = true := rfl
example : carryingProhibited true false false = false := rfl
example : concealmentProhibited true true false true false = true := rfl
example : concealmentProhibited true false true false false = false := rfl

/- 原文
第九条　从事婚丧喜庆服务的单位和个人，在禁止燃放烟花爆竹区域内不得提供代为购买、燃放烟花爆竹的相关服务。
-/

/- 婚丧喜庆服务禁令。在禁放区内，婚丧喜庆服务经营者不得提供代购或代放服务。 -/
def eventServiceProhibited
    (eventService inRestrictedZone buyingOnBehalf dischargeOnBehalf : Bool) : Bool :=
  eventService && inRestrictedZone && (buyingOnBehalf || dischargeOnBehalf)

theorem outsideZoneArticleDoesNotApply (eventService buying discharge : Bool) :
    eventServiceProhibited eventService false buying discharge = false := by
  cases eventService <;> rfl

example : eventServiceProhibited true true true false = true := rfl
example : eventServiceProhibited true true false true = true := rfl
example : eventServiceProhibited false true true true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例».Extra2
