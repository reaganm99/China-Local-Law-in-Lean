import Std

/- 《呼和浩特市长城保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-11-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市长城保护条例»

/- 原文
第一条　为了加强长城保护，规范长城利用行为，挖掘长城价值，传承长城文化，铸牢中华民族共同体意识，根据《中华人民共和国文物保护法》、国务院《长城保护条例》《内蒙古自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 制定依据中的明确引文。分别记录该条明确列举的国家法律、国务院条例和自治区条例。 -/
inductive WallCitationLevel where
  | nationalLaw | stateCouncilRegulation | autonomousRegionRegulation
  deriving DecidableEq

inductive NamedWallCitation where
  | culturalRelicsLaw | greatWallRegulation | innerMongoliaCulturalRelicsRegulation

def wallCitationLevel : NamedWallCitation → WallCitationLevel
  | .culturalRelicsLaw => .nationalLaw
  | .greatWallRegulation => .stateCouncilRegulation
  | .innerMongoliaCulturalRelicsRegulation => .autonomousRegionRegulation

theorem wallRegulationHasStateCouncilLevel :
    wallCitationLevel .greatWallRegulation = .stateCouncilRegulation := rfl

example : wallCitationLevel .culturalRelicsLaw = .nationalLaw := rfl
example : wallCitationLevel .innerMongoliaCulturalRelicsRegulation ≠ .nationalLaw := by decide

/- 原文
第十四条　建立长城保护市、旗县区两级联动协调机制，及时通报相关信息。落实分段管理责任，明确协作要求，做好管理衔接，确保长城点段巡查、看护、管理全覆盖。
-/

/- 长城点段全覆盖。对给定的点段清单逐一检查巡查、看护和管理。 -/
structure WallSegmentChecks where
  patrol : Bool
  care : Bool
  management : Bool

def segmentCovered (segment : WallSegmentChecks) : Bool :=
  segment.patrol && segment.care && segment.management

def allSegmentsCovered (segments : List WallSegmentChecks) : Bool :=
  segments.all segmentCovered

theorem missingCarePreventsCoverage (segment : WallSegmentChecks) (segments : List WallSegmentChecks)
    (member : segment ∈ segments) (missingCare : segment.care = false) :
    allSegmentsCovered segments = false := by
  cases coverage : allSegmentsCovered segments with
  | false => rfl
  | true =>
    have covered := (List.all_eq_true.mp coverage) segment member
    simp [segmentCovered, missingCare] at covered

example : allSegmentsCovered [⟨true, true, true⟩, ⟨true, true, true⟩] = true := by decide
example : allSegmentsCovered [⟨true, true, true⟩, ⟨true, false, true⟩] = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市长城保护条例»
