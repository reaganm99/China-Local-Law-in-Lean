import Std

/- 《临夏回族自治州黄河文化保护条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州黄河文化保护条例»

/- 原文
第二十一条　自治州、县（市）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，应当组织有关部门依法采取抢救性保护措施。
-/

/- 目录内存续受威胁且濒临消失的黄河文化资源。自治州、县（市）人民政府对符合所列条件的资源，应组织有关部门依法采取抢救性保护措施。 -/
def rescueProtectionDuty (listed threatened nearDisappearance : Bool) : Bool :=
  listed && threatened && nearDisappearance

theorem rescueDutyRequiresListing (threatened nearDisappearance : Bool) :
    rescueProtectionDuty false threatened nearDisappearance = false := by
  cases threatened <;> cases nearDisappearance <;> decide

example : rescueProtectionDuty true true true = true := by decide
example : rescueProtectionDuty true true false = false := by decide

/- 原文
第四十九条　公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。捐赠人对捐赠的黄河文化设施可以依法留名纪念。
-/

/- 黄河文化保护传承弘扬财产捐赠。通过公益性社会团体或县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。 -/
inductive DonationChannel where
  | publicInterestSocialOrganization | countyOrHigherGovernmentOrDepartment | other

def coveredDonation (channel : DonationChannel) (forCulturalProtection : Bool) : Bool :=
  match channel with
  | .publicInterestSocialOrganization
  | .countyOrHigherGovernmentOrDepartment => forCulturalProtection
  | .other => false

theorem donationChannelsHaveSamePurposeRequirement (forCulturalProtection : Bool) :
    coveredDonation .publicInterestSocialOrganization forCulturalProtection =
    coveredDonation .countyOrHigherGovernmentOrDepartment forCulturalProtection := by
  rfl

example : coveredDonation .countyOrHigherGovernmentOrDepartment true = true := by decide
example : coveredDonation .other true = false := by decide
example : coveredDonation .publicInterestSocialOrganization false = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州黄河文化保护条例»
