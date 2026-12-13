import Std

/- 《河北省水污染防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
-/

namespace LocalLaw.«河北省».«本级».«河北省水污染防治条例»

/- 原文
第六条　省、市、县（市、区）、乡（镇）建立河长制、湖长制，分级分段分区组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
县级及以上河长、湖长负责组织对相应河湖下一级河长、湖长实施考核。
-/

/- 第二款的河湖长考核层级及对应关系。县级及以上河长、湖长组织考核相应河湖的下一级河长、湖长 -/
inductive ChiefLevel where
  | province | city | county | township
  deriving DecidableEq

def nextChiefLevel : ChiefLevel → Option ChiefLevel
  | .province => some .city
  | .city => some .county
  | .county => some .township
  | .township => none

def organizesAssessment (organizer assessed : ChiefLevel) (correspondingWaterbody : Bool) :
    Bool :=
  correspondingWaterbody && decide (nextChiefLevel organizer = some assessed)

theorem unmatchedWaterbodyOutsideAssessment (organizer assessed : ChiefLevel) :
    organizesAssessment organizer assessed false = false := rfl

example : organizesAssessment .county .township true = true := by decide
example : organizesAssessment .province .county true = false := by decide
example : organizesAssessment .township .township true = false := by decide

/- 原文
第二十一条　单一水源供水城市的人民政府应当建设应急水源或者备用水源，有条件的地区可以开展区域联网供水。
-/

/- 单一水源供水城市的水源建设选择。单一水源供水城市人民政府应建设应急水源或者备用水源 -/
def meetsSourceConstructionRule (singleSource emergencySource reserveSource : Bool) : Bool :=
  !singleSource || emergencySource || reserveSource

theorem singleSourceNeedsAtLeastOneConstructionOption (emergencySource reserveSource : Bool) :
    meetsSourceConstructionRule true emergencySource reserveSource = true ↔
      emergencySource = true ∨ reserveSource = true := by
  cases emergencySource <;> cases reserveSource <;> decide

example : meetsSourceConstructionRule true true false = true := rfl
example : meetsSourceConstructionRule true false true = true := rfl
example : meetsSourceConstructionRule true false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省水污染防治条例»
