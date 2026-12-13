import Std

/- 《衢州市居家养老服务条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市居家养老服务条例»

/- 原文
第十三条　新建住宅小区的居家养老服务用房，按照每百户建筑面积不少于二十平方米、每处不少于二百平方米集中配建；在五百米服务半径内，可以将多个住宅小区的配建指标进行集中，统一设置居家养老服务用房。
已建成住宅小区和老旧住宅区的居家养老服务用房，按照每百户建筑面积不少于十五平方米、每处不少于二百平方米，以五百米服务半径为区域集中配置；老年人比较集中的社区应当适当提高配置标准。
已建成住宅小区和老旧住宅区的居家养老服务用房未达到前款规定最低标准的，县（市、区）人民政府应当通过购置、置换、租赁、新（改、扩）建等方式，在本条例施行后两年内配置到位。
-/

/- 新建及既有居住区的基础面积标准。同时检查按户数比例计算的面积和每处二百平方米下限，单位为平方米 -/
def basicRoomArea (newHousing : Bool) (homes area : Nat) : Prop :=
  200 ≤ area ∧ (if newHousing then 20 else 15) * homes ≤ 100 * area

theorem newHousingMeetsSiteMinimum (homes area : Nat)
    (h : basicRoomArea true homes area) : 200 ≤ area := h.1

example : basicRoomArea true 1000 200 := by
  unfold basicRoomArea
  decide
example : ¬ basicRoomArea true 1200 200 := by
  unfold basicRoomArea
  decide
example : basicRoomArea false 1200 200 := by
  unfold basicRoomArea
  decide
example : ¬ basicRoomArea false 100 199 := by
  unfold basicRoomArea
  decide

/- 原文
第二十八条　鼓励医疗机构、养老机构承接居家养老服务，支持物业服务企业、家政服务企业以及其他社会组织和个人参与居家养老服务，推动居家养老服务融合发展。
乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心和居家养老服务机构使用水、电、燃气等，有关单位应当按照居民生活类价格收取费用。
-/

/- 第二款前三项公用事业费用。主体为三类养老服务单位之一且使用水、电或燃气的，按居民生活类价格收费 -/
inductive ServiceUser where
  | townshipCenter | communityCenter | homeCareInstitution | other

inductive Utility where
  | water | electricity | gas | other

def coveredResidentialRate (user : ServiceUser) (utility : Utility) : Bool :=
  (match user with
   | .other => false
   | _ => true) &&
  (match utility with
   | .other => false
   | _ => true)

theorem communityCenterElectricityUsesResidentialRate :
    coveredResidentialRate .communityCenter .electricity = true := rfl

example : coveredResidentialRate .homeCareInstitution .gas = true := rfl
example : coveredResidentialRate .other .water = false := rfl
example : coveredResidentialRate .townshipCenter .other = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市居家养老服务条例»


/- 《衢州市居家养老服务条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市居家养老服务条例».Extra26

/- 原文
第二十六条　充分利用网格化服务管理手段，发挥联村（社区）服务团队、联户党员、志愿者、物业服务企业的作用，为老年人提供居家养老志愿服务。
-/

/- 网格化服务管理下的居家养老志愿服务。以网格化服务管理为手段，发挥联村社区服务团队、联户党员、志愿者和物业服务企业的作用。模型表达服务安排所包含的要素。 -/
def homeCareVolunteerArrangement
    (gridManagement villageTeam householdPartyMembers volunteers propertyProviders elderlyHomeCare : Bool) : Bool :=
  gridManagement && villageTeam && householdPartyMembers && volunteers && propertyProviders && elderlyHomeCare

theorem coordination_requires_volunteer_home_care (g t p v h : Bool) :
    homeCareVolunteerArrangement g t p v h false = false := by
  simp [homeCareVolunteerArrangement]

example : homeCareVolunteerArrangement true true true true true true = true := rfl
example : homeCareVolunteerArrangement false true true true true true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市居家养老服务条例».Extra26
