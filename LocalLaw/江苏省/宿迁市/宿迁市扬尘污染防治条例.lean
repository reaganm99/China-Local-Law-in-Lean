import Std

/- 《宿迁市扬尘污染防治条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市扬尘污染防治条例»

/- 原文
第七条　工程建设单位在建设过程中应当遵守下列扬尘污染防治规定：
（一）依法进行生态环境影响评价；
（二）将防治扬尘污染的费用按照规定的标准列入工程造价，足额拨付施工单位；
（三）在施工合同中明确施工单位的扬尘污染防治责任；
（四）暂时不能开工的建设用地，对裸露地面进行覆盖；超过三个月的，进行绿化、铺装或者遮盖。
-/

/- 第四项，暂时不能开工的建设用地。对裸露地面进行覆盖。暂时不能开工超过三个月的，进行绿化、铺装或者遮盖。 -/
def siteSurfaceCompliant
    (months : Nat) (covered greened paved shielded : Bool) : Bool :=
  if months > 3 then greened || paved || shielded else covered

theorem threeMonthsRequiresCover (greened paved shielded : Bool) :
    siteSurfaceCompliant 3 false greened paved shielded = false := rfl

example : siteSurfaceCompliant 4 false false true false = true := by decide
example : siteSurfaceCompliant 4 false false false false = false := by decide
example : siteSurfaceCompliant 3 true false false false = true := by decide

/- 原文
第十四条　气象预报风力达到五级以上时，应当停止下列施工或者作业：
（一）房屋或者其他建（构）筑物爆破、拆除；
（二）道路施工中的灰土混合搅拌；
（三）建设工程施工中的粉状土方回填。
-/

/- 指定施工或作业的停工触发条件。气象预报风力达到五级以上时，停止爆破或拆除、道路灰土混合搅拌和建设工程粉状土方回填。 -/
inductive DustWork where
  | blastingOrDemolition
  | roadLimeSoilMixing
  | powderedSoilBackfill
  | other

def dustWorkMustStop (grade : Nat) : DustWork → Bool
  | .blastingOrDemolition | .roadLimeSoilMixing | .powderedSoilBackfill =>
    decide (5 ≤ grade)
  | .other => false

theorem listedWorkStopsAtGradeFive :
    dustWorkMustStop 5 .blastingOrDemolition = true ∧
    dustWorkMustStop 5 .roadLimeSoilMixing = true ∧
    dustWorkMustStop 5 .powderedSoilBackfill = true := by decide

example : dustWorkMustStop 6 .roadLimeSoilMixing = true := by decide
example : dustWorkMustStop 4 .blastingOrDemolition = false := by decide
example : dustWorkMustStop 6 .other = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市扬尘污染防治条例»


/- 《宿迁市扬尘污染防治条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市扬尘污染防治条例».Extra13

/- 原文
第十三条　建（构）筑物拆除工程施工除符合本条例第七条第四项、第十条的规定外，还应当全程采取喷水、洒水等湿法作业，并硬化渣土清运道路、出入口道路、物料堆放和车辆清洗等场地。
-/

/- 拆除工程的附加防尘义务。拆除工程除符合其他所引条款外，须全程湿法作业并满足条列场地硬化要求 -/
def demolitionDustCompliance (demolitionWork referencedRulesMet continuousWetWork listedAreasHardened : Bool) : Bool :=
  demolitionWork && referencedRulesMet && continuousWetWork && listedAreasHardened

theorem demolitionDustComplianceBoundary :
    demolitionDustCompliance true true true true = true ∧ demolitionDustCompliance true true true false = false := by decide

example : demolitionDustCompliance true true true true = true := by decide
example : demolitionDustCompliance true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市扬尘污染防治条例».Extra13
