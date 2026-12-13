import Std

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286775d5262e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市实施《中华人民共和国集会游行示威法》若干规定»

/- 原文
第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安分局或县公安局；集会、游行、示威的地点、路线跨两个以上区、县的，主管机关为市公安局。
-/

/- 集会、游行、示威的行政管辖。按举行地点或路线涉及的区县范围确定主管机关 -/
inductive VenueJurisdiction where
  | oneDistrict | oneCounty | multipleDistrictsOrCounties

inductive CompetentAuthority where
  | districtPublicSecurityBranch | countyPublicSecurityBureau | municipalPublicSecurityBureau
  deriving DecidableEq

def assemblyCompetentAuthority : VenueJurisdiction → CompetentAuthority
  | .oneDistrict => .districtPublicSecurityBranch
  | .oneCounty => .countyPublicSecurityBureau
  | .multipleDistrictsOrCounties => .municipalPublicSecurityBureau

theorem crossDistrictMunicipalJurisdiction :
    assemblyCompetentAuthority .multipleDistrictsOrCounties = .municipalPublicSecurityBureau := rfl

example : assemblyCompetentAuthority .oneCounty = .countyPublicSecurityBureau := rfl
example : assemblyCompetentAuthority .oneDistrict ≠ .municipalPublicSecurityBureau := by decide

end LocalLaw.«江西省».«南昌市».«南昌市实施《中华人民共和国集会游行示威法》若干规定»
