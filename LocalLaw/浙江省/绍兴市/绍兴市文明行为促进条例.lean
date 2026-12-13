import Std

/- 《绍兴市文明行为促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2017-10-31，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市文明行为促进条例»

/- 原文
第三十五条　违反本条例第七条第二项规定，随地便溺的，可以由综合行政执法部门处五十元罚款。
-/

/- 随地便溺的可处罚幅度。行为违反第七条第二项且属于随地便溺时，综合行政执法部门可以处五十元罚款。 -/
def art35FinePermitted (violatesArt7Item2 publicRelief : Bool) (yuan : Nat) : Prop :=
  violatesArt7Item2 = true ∧ publicRelief = true ∧ yuan = 50

theorem art35_fixed_fine (yuan : Nat) :
    art35FinePermitted true true yuan ↔ yuan = 50 := by
  simp [art35FinePermitted]

example : art35FinePermitted true true 50 := by
  unfold art35FinePermitted
  decide

example : ¬ art35FinePermitted true false 50 := by
  unfold art35FinePermitted
  decide

example : ¬ art35FinePermitted true true 51 := by
  unfold art35FinePermitted
  decide

/- 原文
第四十二条　因违反本条例规定，应当受到罚款处罚的，违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。
社会服务的具体实施办法，由市人民政府另行制定。
-/

/- 完成相关社会服务后的罚款处理。本条例规定应受罚款处罚的违法行为人参加并完成相关社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款。 -/
def art42FineAdjustmentPermitted
    (liableToFine participated completed recognized : Bool) : Prop :=
  liableToFine = true ∧ participated = true ∧ completed = true ∧ recognized = true

theorem art42_recognition_required (recognized : Bool) :
    art42FineAdjustmentPermitted true true true recognized ↔ recognized = true := by
  simp [art42FineAdjustmentPermitted]

example : art42FineAdjustmentPermitted true true true true := by
  unfold art42FineAdjustmentPermitted
  decide

example : ¬ art42FineAdjustmentPermitted true true false true := by
  unfold art42FineAdjustmentPermitted
  decide

example : ¬ art42FineAdjustmentPermitted true true true false := by
  unfold art42FineAdjustmentPermitted
  decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市文明行为促进条例»


/- 《绍兴市文明行为促进条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2017-10-31，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市文明行为促进条例».Extra14

/- 原文
第十四条　公民应当遵守乡风文明行为规范：
（一）移风易俗，摒弃陋习，抵制低俗，文明过节，安全祭扫，不搞封建迷信活动，不违反规定燃放烟花爆竹；
（二）婚丧嫁娶不噪声扰民，不影响他人正常生活；
（三）绿色消费，节约使用资源，不铺张浪费；
（四）保护绍兴水乡风貌，保持河道、湖泊等水体干净整洁，不违反规定洗涤、游泳、养殖和捕捞，不在河岸堆放杂物、乱搭乱建。
-/

/- 乡风文明义务。婚丧活动不得扰民或妨碍正常生活，应绿色节约消费并维护水体和河岸环境。 -/
structure RuralConduct where
  customsImproved : Bool
  avoidsVulgarity : Bool
  civilizedFestivals : Bool
  safeMemorialVisits : Bool
  avoidsSuperstition : Bool
  compliesWithFireworkRules : Bool
  noiseDisturbs : Bool
  lifeDisrupted : Bool
  greenConsumption : Bool
  resourceSaving : Bool
  avoidsWaste : Bool
  protectsWaterTownLandscape : Bool
  waterKeptClean : Bool
  compliesWithWaterUseRules : Bool
  riverbankClear : Bool
  avoidsUnauthorizedConstruction : Bool

def ruralConduct (conduct : RuralConduct) : Bool :=
  !conduct.noiseDisturbs && !conduct.lifeDisrupted && conduct.customsImproved &&
    conduct.avoidsVulgarity && conduct.civilizedFestivals && conduct.safeMemorialVisits &&
    conduct.avoidsSuperstition && conduct.compliesWithFireworkRules && conduct.greenConsumption &&
    conduct.resourceSaving && conduct.avoidsWaste && conduct.protectsWaterTownLandscape &&
    conduct.waterKeptClean && conduct.compliesWithWaterUseRules && conduct.riverbankClear &&
    conduct.avoidsUnauthorizedConstruction

theorem noiseDisturbanceFails (conduct : RuralConduct) :
    ruralConduct { conduct with noiseDisturbs := true } = false := by
  rfl

example : ruralConduct ⟨true, true, true, true, true, true, false, false, true, true, true, true, true, true, true, true⟩ = true := by decide
example : ruralConduct ⟨true, true, true, true, true, true, false, true, true, true, true, true, true, true, true, true⟩ = false := by decide

/- 原文
第十七条　鼓励无偿献血及捐献造血干细胞、遗体、人体器官的行为。
无偿献血的个人及其配偶和直系亲属可以在血液使用方面依法获得优先、优惠待遇。
-/

/- 待遇主体资格。无偿献血者及其配偶、直系亲属可以依法获得用血优先和优惠待遇。 -/
def bloodBenefitEligible (unpaidDonor self spouse directRelative legalConditions : Bool) : Bool :=
  unpaidDonor && (self || spouse || directRelative) && legalConditions

theorem legalConditionsRequired (donor self spouse relative : Bool) : bloodBenefitEligible donor self spouse relative false = false := by
  unfold bloodBenefitEligible; cases (donor && (self || spouse || relative)) <;> rfl

example : bloodBenefitEligible true false true false true = true := by decide
example : bloodBenefitEligible true false false false true = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市文明行为促进条例».Extra14
