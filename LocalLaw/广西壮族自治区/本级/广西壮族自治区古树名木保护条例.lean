import Std

/- 《广西壮族自治区古树名木保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区古树名木保护条例»

/- 原文
第三条　本条例所称古树，是指树龄在一百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木。
本条例所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
-/

/- 古树与名木定义。古树须至少一百年，并排除人工培育且以生产木材为主要目的的商品林树木；名木按重要价值或纪念意义认定 -/
def isAncientTree (age : Nat) (artificiallyCultivated timberCommercialForest : Bool) : Bool :=
  decide (100 ≤ age) && !(artificiallyCultivated && timberCommercialForest)

def isNotableTree (historic cultural scientific scenic commemorative : Bool) : Bool :=
  historic || cultural || scientific || scenic || commemorative

theorem timberPlantationExcludedAtAnyAge (age : Nat) :
    isAncientTree age true true = false := by
  simp [isAncientTree]

example : isAncientTree 100 false true = true := by decide
example : isAncientTree 99 false false = false := by decide
example : isNotableTree false false false false true = true := by decide
example : isNotableTree false false false false false = false := by decide

/- 原文
第二十三条　县级以上人民政府古树名木主管部门应当按照下列规定对古树名木养护情况进行定期检查：
（一）一级保护的古树和名木，至少每半年检查一次，其中，特级保护的古树，至少每三个月检查一次；
（二）二级、三级保护的古树，至少每年检查一次。
在检查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的，古树名木主管部门应当及时采取保护和救治措施，并将检查情况和采取措施处理过程记入古树名木图文档案。
-/

/- 定期检查。特级古树至少每三个月一次，一级古树和名木至少每半年一次，二级和三级古树至少每年一次 -/
inductive InspectionClass where
  | specialAncient | firstAncientOrNotable | secondOrThirdAncient

def inspectionIntervalLimit : InspectionClass → Nat
  | .specialAncient => 3
  | .firstAncientOrNotable => 6
  | .secondOrThirdAncient => 12

def intervalWithinLimit (category : InspectionClass) (months : Nat) : Bool :=
  decide (months ≤ inspectionIntervalLimit category)

theorem sixMonthsFailsSpecialGrade :
    intervalWithinLimit .firstAncientOrNotable 6 = true ∧
      intervalWithinLimit .specialAncient 6 = false := by decide

example : intervalWithinLimit .specialAncient 3 = true := by decide
example : intervalWithinLimit .firstAncientOrNotable 7 = false := by decide
example : intervalWithinLimit .secondOrThirdAncient 12 = true := by decide
example : intervalWithinLimit .secondOrThirdAncient 13 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区古树名木保护条例»
