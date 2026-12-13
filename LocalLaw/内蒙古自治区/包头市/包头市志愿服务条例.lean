import Std

/- 《包头市志愿服务条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612814467454e6
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市志愿服务条例»

/- 原文
第十三条　志愿服务组织应当对志愿者、志愿服务对象的个人信息保密；除法律、法规规定应当提供的以外，未经本人同意，不得公开或者向第三方提供。
-/

/- 志愿服务组织公开或向第三方提供个人信息。有关法律法规规定应当提供时适用例外，否则须本人同意 -/
def disclosureProhibited (publicOrThirdParty consent requiredByLaw : Bool) : Bool :=
  publicOrThirdParty && !consent && !requiredByLaw

theorem disclosureBar (publicOrThirdParty : Bool) :
    disclosureProhibited publicOrThirdParty false false = publicOrThirdParty := by
  cases publicOrThirdParty <;> rfl

example : disclosureProhibited true false false = true := rfl
example : disclosureProhibited true false true = false := rfl

/- 原文
第三十条　志愿服务资金主要用于：
（一）开展志愿服务活动、推广志愿服务项目；
（二）宣传志愿服务精神和理念；
（三）救助因从事志愿服务活动受到损害造成生活困难的志愿者；
（四）培训志愿者；
（五）奖励做出突出贡献的志愿服务组织和志愿者；
（六）为志愿者参加志愿服务活动办理必要的人身意外伤害保险；
（七）社会捐赠的资金有约定的，按照约定使用；
（八）其他与志愿服务有关的事项。
-/

/- 志愿服务资金用于救助志愿者。救助用途涉及因从事志愿服务受到损害且该损害造成生活困难 -/
def listedVolunteerRescue (harmFromVolunteering hardshipFromHarm : Bool) : Bool :=
  harmFromVolunteering && hardshipFromHarm

theorem rescueRequiresHardship (harmFromVolunteering : Bool) :
    listedVolunteerRescue harmFromVolunteering false = false := by
  cases harmFromVolunteering <;> rfl

example : listedVolunteerRescue true true = true := rfl
example : listedVolunteerRescue true false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市志愿服务条例»
