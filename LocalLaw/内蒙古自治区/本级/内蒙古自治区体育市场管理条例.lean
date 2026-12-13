import Std

/- 《内蒙古自治区体育市场管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区体育市场管理条例»

/- 原文
第三条　下列经营性体育场所和活动适用本条例：
（一）以体育项目作为经营活动的场所；
（二）与体育有关的健身、竞赛、表演、康复、旅游活动；
（三）体育培训、体育信息咨询、体育中介和体育经纪活动；
（四）体育商业赞助、体育无形资产开发和利用体育比赛进行的经营活动；
（五）其他体育经营活动。
-/

/- 第三条第三项与第四项。将列举的业务类型与经营性要件一并核对 -/
inductive SportsService where
  | sportsConsulting | sportsSponsorship | other
  deriving DecidableEq

def listedCommercialService (service : SportsService) (commercial : Bool) : Bool :=
  commercial && (decide (service = .sportsConsulting) || decide (service = .sportsSponsorship))

theorem commercialConsultingOrSponsorshipInScope (service : SportsService) (commercial : Bool) :
    listedCommercialService service commercial = true ↔
      commercial = true ∧ (service = .sportsConsulting ∨ service = .sportsSponsorship) := by
  cases service <;> cases commercial <;> decide

example : listedCommercialService .sportsSponsorship true = true := rfl
example : listedCommercialService .sportsConsulting false = false := rfl

/- 原文
第十三条　对于依法应当由体育行政部门许可而未经许可的体育经营活动，体育场馆和其他场所不得为其提供场地。
-/

/- 场地提供禁令。核对体育经营活动是否依法应获体育行政部门许可且未获许可 -/
def venueProvisionBan (requiresSportsPermit hasSportsPermit : Bool) : Bool :=
  requiresSportsPermit && !hasSportsPermit

theorem venueBanRequiresUnlicensedActivity (requiresSportsPermit hasSportsPermit : Bool) :
    venueProvisionBan requiresSportsPermit hasSportsPermit = true ↔
      requiresSportsPermit = true ∧ hasSportsPermit = false := by
  cases requiresSportsPermit <;> cases hasSportsPermit <;> decide

example : venueProvisionBan true false = true := rfl
example : venueProvisionBan false false = false := rfl
example : venueProvisionBan true true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区体育市场管理条例»
