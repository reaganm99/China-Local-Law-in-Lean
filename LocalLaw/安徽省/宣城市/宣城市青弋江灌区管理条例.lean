import Std

/- 《宣城市青弋江灌区管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2017-08-17，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市青弋江灌区管理条例»

/- 原文
第一条　为了加强青弋江灌区的建设、管理和保护，合理配置和高效利用水资源，发挥水利工程的社会效益和经济效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等有关法律、行政法规，结合青弋江灌区实际，制定本条例。
-/

/- 立法目的。所选目的包括加强灌区建设管理保护和合理高效利用水资源。 -/
def irrigationAndWaterObjectives (strengthenDistrictStewardship rationalEfficientWaterUse : Bool) : Bool := strengthenDistrictStewardship && rationalEfficientWaterUse
theorem irrigationAndWaterObjectives_rule (strengthenDistrictStewardship rationalEfficientWaterUse : Bool) : irrigationAndWaterObjectives strengthenDistrictStewardship rationalEfficientWaterUse = true ↔ strengthenDistrictStewardship = true ∧ rationalEfficientWaterUse = true := by simp [irrigationAndWaterObjectives]
example : irrigationAndWaterObjectives true true = true := by decide
example : irrigationAndWaterObjectives true false = false := by decide

/- 原文
第十七条　禁止在灌区水利工程管理范围内从事下列活动：
（一）在河道、渠道、水库内设置影响行洪和输水的物体或者种植林木及高秆作物或者在堤身种树；
（二）倾倒、堆放、排放影响水利工程安全运行或者污染水体的废弃物；
（三）在堤身、护堤地和水库大坝、渠道、水闸、电站管理范围内建房、放牧、开渠、打井、爆破、挖窖、挖塘、葬坟、采石、取土、扒口、开采地下资源以及开展集市贸易；
（四）向水库倾倒垃圾或者渣土，在水库内筑坝拦汊或者填占水库；
（五）损毁、破坏水利工程设施及其附属设施和设备；
（六）其他影响水利工程效益发挥、有碍水利工程安全运行的活动。
在灌区水利工程保护范围内，不得从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动。
-/

/- 水库垃圾倾倒。管理范围内向水库倾倒垃圾属于禁止情形。 -/
def reservoirDumpingProhibited (inManagementScope dumpingGarbageIntoReservoir : Bool) : Bool := inManagementScope && dumpingGarbageIntoReservoir
theorem reservoirDumpingProhibited_rule (inManagementScope dumpingGarbageIntoReservoir : Bool) : reservoirDumpingProhibited inManagementScope dumpingGarbageIntoReservoir = true ↔ inManagementScope = true ∧ dumpingGarbageIntoReservoir = true := by simp [reservoirDumpingProhibited]
example : reservoirDumpingProhibited true true = true := by decide
example : reservoirDumpingProhibited true false = false := by decide

/- 原文
第三十三条　本条例自2018年1月1日起施行。
PAGE
— 10 —
-/

/- 施行日。所查日期须在原文施行日或之后。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20180101 ≤ date)
theorem effectiveFrom_rule (date : Nat) : effectiveFrom date = true ↔ 20180101 ≤ date := by simp [effectiveFrom]
example : effectiveFrom 20180101 = true := by decide
example : effectiveFrom 20171231 = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市青弋江灌区管理条例»
