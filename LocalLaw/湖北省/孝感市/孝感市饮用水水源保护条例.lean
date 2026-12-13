import Std

/- 《孝感市饮用水水源保护条例》
孝感市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-13
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市饮用水水源保护条例»

/- 原文
第十八条　在饮用水水源二级保护区内，除本条例第十七条禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放、贮存、填埋工业固体废物、生活垃圾和其他污染物；
（四）设立装卸垃圾、粪便、油类和其他有毒有害物品的码头；
（五）从事规模化畜禽养殖；
（六）从事采砂、取土、采石或者其他开采活动；
（七）使用农药或者丢弃农药、农药包装物；
（八）修建墓地；
（九）丢弃、掩埋动物尸体或者含病原体的其他废物；
（十）法律、法规规定的其他禁止行为。
已建成的排放污染物的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。
-/

/- 二级保护区内已建成排污项目的处置。市或县（市、区）人民政府应当责令拆除或者关闭二级保护区内已建成的排污项目。 -/
def completedPollutingProjectRule (secondaryZone completed dischargesPollutants : Bool) : Bool := secondaryZone && completed && dischargesPollutants

theorem completedPollutingProject : completedPollutingProjectRule true true true = true := by
  decide

example : completedPollutingProjectRule true true true = true := by decide
example : completedPollutingProjectRule true true false = false := by decide

/- 原文
第三十一条　违反本条例规定，在饮用水水源准保护区和保护区内有下列行为的，按照下列规定处理：
（一）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在水体清洗装贮过油类、有毒有害物品的车辆、容器的，由生态环境主管部门依照《中华人民共和国生态环境法典》的有关规定予以处罚。
（二）违法使用农药的，由农业农村主管部门依照《农药管理条例》的有关规定予以处罚。
-/

/- 两项处罚的主管部门。在准保护区或保护区内，第一项水体排放、倾倒废弃物等行为由生态环境主管部门处罚，第二项违法使用农药由农业农村主管部门处罚。 -/
inductive WaterEnforcementAgency where
  | ecologyAndEnvironment
  | agricultureAndRuralAffairs
  deriving DecidableEq

def waterEnforcementAgency (inProtectedOrBufferZone : Bool)
    (item : Nat) : Option WaterEnforcementAgency :=
  match inProtectedOrBufferZone, item with
  | true, 1 => some .ecologyAndEnvironment
  | true, 2 => some .agricultureAndRuralAffairs
  | _, _ => none

theorem agriculturalEnforcement :
    waterEnforcementAgency true 2 = some .agricultureAndRuralAffairs := by
  decide

example : waterEnforcementAgency true 1 = some .ecologyAndEnvironment := by decide
example : waterEnforcementAgency false 2 = none := by decide

/- 原文
第三十二条　违反本条例规定，在饮用水水源保护区内有下列行为的，按照下列规定处理：
（一）设立装卸垃圾、粪便、油类和其他有毒有害物品的码头的，由生态环境主管部门责令停止违法行为，限期改正，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（二）从事规模化畜禽养殖的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
-/

/- 两项违法行为的罚款区间。两项的罚款金额均为十万元以上五十万元以下。 -/
def waterProtectionFineRule (amount : Nat) : Bool := decide (100000 ≤ amount ∧ amount ≤ 500000)

theorem waterProtectionFine : waterProtectionFineRule 100000 = true ∧ waterProtectionFineRule 500000 = true := by
  decide

example : waterProtectionFineRule 300000 = true := by decide
example : waterProtectionFineRule 500001 = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市饮用水水源保护条例»
