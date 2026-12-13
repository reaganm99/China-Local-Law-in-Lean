import Std

/- 《海东市全民义务植树条例》
海东市人民代表大会常务委员会 · 索引公布日 2019-12-11，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
-/

namespace LocalLaw.«青海省».«海东市».«海东市全民义务植树条例»

/- 原文
第三条　本条例所称全民义务植树，是指机关、团体、企事业单位、驻地单位及部队、其他组织（以下简称单位）和适龄公民按照有关规划、标准、技术等要求，无报酬地从事一定劳动量的栽植、整地、抚育、管护及其他履行植树义务的活动。
-/

/- 适龄公民的栽植活动。适龄公民按规划、标准、技术要求无报酬从事规定劳动量的栽植，属于全民义务植树活动。 -/
def qualifiesAsCitizenPlanting (meetsAgeAndPlantingRequirements unpaid : Bool) : Bool :=
  meetsAgeAndPlantingRequirements && unpaid

theorem citizenPlantingRequiresUnpaidWork (meetsAgeAndPlantingRequirements : Bool) : qualifiesAsCitizenPlanting meetsAgeAndPlantingRequirements false = false := by
  cases meetsAgeAndPlantingRequirements <;> rfl

example : qualifiesAsCitizenPlanting true true = true := rfl
example : qualifiesAsCitizenPlanting true false = false := rfl

/- 原文
第八条　市、县（区）林草行政主管部门应当按照科学、经济、适宜、绿化效益好的原则，进行义务植树苗木的检疫，确定苗木的来源和种类。
-/

/- 苗木来源与种类的行政确定。林草行政主管部门应确定义务植树苗木的来源和种类。 -/
def seedlingDeterminationsComplete (sourceDetermined typeDetermined : Bool) : Bool :=
  sourceDetermined && typeDetermined

theorem determinationRequiresSeedlingType (sourceDetermined : Bool) : seedlingDeterminationsComplete sourceDetermined false = false := by
  cases sourceDetermined <;> rfl

example : seedlingDeterminationsComplete true true = true := rfl
example : seedlingDeterminationsComplete true false = false := rfl

/- 原文
第十三条　市、县（区）人民政府鼓励有条件的单位和个人在权属明确、城市规划区范围以外的宜林地块或地段，建立面积不少于三十亩的义务植树基地。
-/

/- 符合其他条件的义务植树基地面积。鼓励建立的基地面积不少于三十亩。 -/
def meetsBaseAreaMinimum (areaMu : Nat) : Bool :=
  decide (30 ≤ areaMu)

theorem thirtyMuMeetsMinimum : meetsBaseAreaMinimum 30 = true := by decide

example : meetsBaseAreaMinimum 31 = true := by decide
example : meetsBaseAreaMinimum 29 = false := by decide

/- 原文
第十五条　履行植树义务可以采取下列方式：
（一）直接参加乔、灌木种植或者培育、整地、挖穴等与植树相关的活动；
（二）对乔、灌植被进行除草、除杂、浇水、松土施肥、整枝修剪等抚育管护活动；
（三）参加保护生物多样性、野生动物栖息地活动，修复退化、受损土地自然生态功能的劳动；
（四）以投工投劳或者捐资代劳的形式，在指定地点种植乔、灌木，或者对指定乔、灌木进行冠名或者非冠名养护；
（五）修建营林道路、防火带、灌溉渠道等；
（六）参加义务植树公益宣传活动，或者提供相关的科普宣教志愿服务；
（七）自愿捐赠资金、物资用于全民义务植树活动；
（八）其他与义务植树相关的尽责方式。
-/

/- 资金自愿捐赠方式。自愿捐赠资金用于全民义务植树活动，属于履责方式。 -/
def countsAsVoluntaryDonation (voluntaryDonation usedForObligatoryTreePlanting : Bool) : Bool :=
  voluntaryDonation && usedForObligatoryTreePlanting

theorem donationRequiresTreePlantingPurpose (voluntaryDonation : Bool) : countsAsVoluntaryDonation voluntaryDonation false = false := by
  cases voluntaryDonation <;> rfl

example : countsAsVoluntaryDonation true true = true := rfl
example : countsAsVoluntaryDonation true false = false := rfl

/- 原文
第二十一条　义务植树营造的林木，其所有者或者管护者不履行管护义务造成损失的，由市、县（区）林草行政主管部门责令限期整改;逾期未整改的，由林草行政主管部门责令赔偿所造成的损失，可以并处所造成损失二倍以下的罚款。
-/

/- 逾期未整改时可并处罚款的金额上限。在已符合并罚前提时，罚款金额不得超过所造成损失的二倍。 -/
def withinFineLimit (loss fine : Nat) : Bool :=
  decide (fine ≤ 2 * loss)

theorem doubleLossIsWithinFineLimit (loss : Nat) :
    withinFineLimit loss (2 * loss) = true := by
  simp [withinFineLimit]

example : withinFineLimit 100 199 = true := by decide
example : withinFineLimit 100 201 = false := by decide

end LocalLaw.«青海省».«海东市».«海东市全民义务植树条例»
