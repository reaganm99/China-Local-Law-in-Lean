import Std

/- 《齐齐哈尔市城乡规划条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城乡规划条例»

/- 原文
第三十八条　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设的，建设单位或者个人应当向乡、镇人民政府提出申请，由乡、镇人民政府报市、县（市）城乡规划行政主管部门核发乡村建设规划许可证。
-/

/- 乡、村庄规划区内列举建设项目的乡村建设规划许可申请。乡镇企业、乡村公共设施、公益事业及农村村民住宅的建设单位或者个人向乡、镇人民政府申请，由乡、镇人民政府报市、县（市）城乡规划行政主管部门核发。 -/
inductive Construction where
  | townshipEnterprise | publicFacility | publicWelfare | villagerResidence | other

inductive Office where
  | townshipGovernment | cityOrCountyPlanningAuthority

def permitRoute (inTownshipOrVillagePlanningArea : Bool) (project : Construction) :
    Option (Office × Office) :=
  match inTownshipOrVillagePlanningArea, project with
  | true, .townshipEnterprise | true, .publicFacility
  | true, .publicWelfare | true, .villagerResidence =>
      some (.townshipGovernment, .cityOrCountyPlanningAuthority)
  | _, _ => none
theorem villageResidenceRoute :
    permitRoute true .villagerResidence =
      some (.townshipGovernment, .cityOrCountyPlanningAuthority) := rfl
example : permitRoute true .publicFacility =
    some (.townshipGovernment, .cityOrCountyPlanningAuthority) := rfl
example : permitRoute false .publicFacility = none := rfl
example : permitRoute true .other = none := rfl

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城乡规划条例»
