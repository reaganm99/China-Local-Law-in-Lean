import Std

/- 《松原市城市绿化条例》
松原市人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市绿化条例»

/- 原文
第二十六条　严禁从国家公布的植物重大有害生物疫区调入园林绿化植物，禁止带有危险性病虫害的植物用于城市绿化。
对调入城市规划区内用于城市绿化的植物，应当提供有效期内的《植物检疫证书》，并保留一年备查；无法提供《植物检疫证书》的，由所在地植物检疫机构实施行政处罚和补检，发现携带危险性有害生物的，由调入单位或个人实施除害处理，合格后方可使用；无法实施除害处理的，应在指定地点予以销毁。
在引进新的用于城市绿化的植物品种之前，所在地人民政府城市绿化主管部门应当进行科学论证，防止危害生态平衡的植物传播蔓延。
-/

/- 第二款检疫证书的提供和留存。调入城市规划区用于城市绿化的植物，应提供有效期内的植物检疫证书并保留一年备查。 -/
def Art26CertificateRequirementsMet (validCertificateProvided retainedOneYear : Bool) : Bool :=
  validCertificateProvided && retainedOneYear

theorem Art26RetentionRequired (validCertificateProvided : Bool) :
    Art26CertificateRequirementsMet validCertificateProvided false = false := by
  simp [Art26CertificateRequirementsMet]

example : Art26CertificateRequirementsMet true true = true := by decide
example : Art26CertificateRequirementsMet true false = false := by decide

/- 原文
第二十七条　在进行园林绿化植物病虫害防治时，严禁使用国家明令禁止使用的农药，施药必须遵守有关规定，防止环境污染，保证人畜安全，减少杀伤有益生物。
-/

/- 国家明令禁用农药的禁止性规定。园林绿化植物病虫害防治时，所用农药如为国家明令禁用，即触发本条禁止。 -/
def Art27UseProhibited (inLandscapingPestControl nationallyBanned : Bool) : Bool :=
  inLandscapingPestControl && nationallyBanned

theorem Art27ExpressNationalBanApplies (inLandscapingPestControl nationallyBanned : Bool)
    (hc : inLandscapingPestControl = true) (hb : nationallyBanned = true) :
    Art27UseProhibited inLandscapingPestControl nationallyBanned = true := by
  simp [Art27UseProhibited, hc, hb]

example : Art27UseProhibited true true = true := by decide
example : Art27UseProhibited true false = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城市绿化条例»
