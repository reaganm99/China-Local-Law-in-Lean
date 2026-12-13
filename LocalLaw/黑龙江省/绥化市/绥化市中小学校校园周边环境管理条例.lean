import Std

/- 《绥化市中小学校校园周边环境管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2023-01-06，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例»

/- 原文
第二十三条　未经中小学校允许，未成年学生不得将手机等智能终端产品带入课堂。学生确有将手机等智能终端产品带入校园需求的，须经学生家长同意、书面提出申请，进校后应将手机等智能终端产品交由学校统一保管。
禁止将手机等智能终端产品计时出租给未成年学生，变相从事互联网上网服务经营活动。
-/

/- 学生携带智能终端进校。确有携带需求的学生须取得家长同意并书面申请，进校后将终端交学校统一保管。 -/
def campusDeviceCompliance
    (genuineNeed parentalConsent writtenApplication handedToSchool : Bool) : Bool :=
  genuineNeed && parentalConsent && writtenApplication && handedToSchool

theorem missing_written_application_excludes_compliance
    (genuineNeed parentalConsent handedToSchool : Bool) :
    campusDeviceCompliance genuineNeed parentalConsent false handedToSchool = false := by
  cases genuineNeed <;> cases parentalConsent <;> rfl

example : campusDeviceCompliance true true true true = true := rfl
example : campusDeviceCompliance true true false true = false := rfl

end LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例»
