import Std

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国防洪法》办法»

/- 原文
第十三条　在洪泛区、蓄滞洪区内建设非防洪工程项目的，应当编制洪水影响评价报告，提出防御措施。洪水影响评价报告由有关人民政府水行政主管部门审查批准;未经审查批准的，建设单位不得开工建设。
-/

/- 洪泛区和蓄滞洪区内的非防洪工程项目。非防洪工程项目在所列区域内应编制洪水影响评价报告并提出防御措施，开始建设前须经有关人民政府水行政主管部门审查批准。 -/
def floodZoneProjectCompliant
    (floodplain detentionZone floodControlProject report measures approved started : Bool) : Bool :=
  !((floodplain || detentionZone) && !floodControlProject) ||
    (report && measures && (!started || approved))

theorem article13_unapproved_floodplain_start_fails (detentionZone report measures : Bool) :
    floodZoneProjectCompliant true detentionZone false report measures false true = false := by
  cases detentionZone <;> cases report <;> cases measures <;> decide

example : floodZoneProjectCompliant false true false true true true true = true := by decide
example : floodZoneProjectCompliant false true false true false true true = false := by decide

/- 原文
第二十九条　违反本办法第十四条规定，未按照经批准的设计，建设相应的防洪治涝设施的，责令改正；拒不改正的，责令限期拆除，可以处一万元以上十万元以下的罚款。
-/

/- 未依照批准的设计建设相应防洪治涝设施的处置。对该行为责令改正。拒不改正时责令限期拆除，可以处一万元至十万元罚款。 -/
def floodFacilityDisposition
    (correctionOrdered refusedCorrection removalOrdered : Bool) (fineYuan : Option Nat) : Bool :=
  correctionOrdered && (!refusedCorrection || removalOrdered) &&
    (match fineYuan with
    | none => true
    | some amount => refusedCorrection && decide (10000 ≤ amount ∧ amount ≤ 100000))

theorem article29_refusal_requires_removal (fineYuan : Option Nat) :
    floodFacilityDisposition true true false fineYuan = false := rfl

example : floodFacilityDisposition true true true (some 100000) = true := by decide
example : floodFacilityDisposition true true true (some 9999) = false := by decide
example : floodFacilityDisposition true false false none = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国防洪法》办法»
