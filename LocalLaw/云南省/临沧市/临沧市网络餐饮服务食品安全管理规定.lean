import Std

/- 《临沧市网络餐饮服务食品安全管理规定》
临沧市人民代表大会常务委员会 · 索引公布日 2025-09-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市网络餐饮服务食品安全管理规定»

/- 原文
第六条　第三方平台提供者和入网餐饮服务提供者，应当在经营活动主页面显著位置持续公示餐饮服务提供者的营业执照、食品经营许可证等信息，信息发生变更的，应当及时更新。
-/

/- 平台和入网餐饮服务提供者的信息公示。第三方平台提供者与入网餐饮服务提供者须在经营活动主页面显著位置持续公示营业执照和食品经营许可证等信息，变更时及时更新。 -/
def meetsLicenseDisclosureRequirements (onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown changed timelyUpdate : Bool) : Bool :=
  onMainBusinessPage && prominent && continuous && businessLicenseShown && foodPermitShown && (!changed || timelyUpdate)

theorem changed_licenses_require_timely_update (onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown : Bool) :
    meetsLicenseDisclosureRequirements onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown true false = false := by
  simp [meetsLicenseDisclosureRequirements]

example : meetsLicenseDisclosureRequirements true true true true true true true = true := rfl
example : meetsLicenseDisclosureRequirements true false true true true false false = false := rfl

end LocalLaw.«云南省».«临沧市».«临沧市网络餐饮服务食品安全管理规定»
