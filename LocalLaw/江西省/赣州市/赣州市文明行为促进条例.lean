import Std

/- 《赣州市文明行为促进条例》
赣州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市文明行为促进条例»

/- 原文
第十条　鼓励下列文明行为：
（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
（二）无偿献血，无偿捐献人体细胞、人体组织、人体器官、遗体；
（三）参加教育、医疗、文化、生态环保、社会治理、赛会服务、救援等志愿服务活动；
（四）参加扶贫、济困、赈灾、救孤、助老、助残、助学、医疗救助等慈善公益活动；
（五）关爱外来务工人员；
（六）为环卫、园林等路面作业人员提供必要帮助；
（七）为需要急救的人员拨打急救电话，并提供必要帮助，或者运用急救技能实施紧急现场救护；
（八）拾金不昧；
（九）其他体现社会主义核心价值观、弘扬社会正气的文明行为。
-/

/- 文明行为鼓励事项。将见义勇为、非医疗志愿服务、非医疗慈善公益、关爱务工人员、协助路面作业人员、拾金不昧等纳入鼓励范围。 -/
inductive Article10Conduct where
  | courageousAid | volunteering | charity | migrantWorkerCare | streetWorkerAid
  | returningLostProperty | otherValueUpholding | unlisted

def article10Encouraged : Article10Conduct → Bool
  | .unlisted => false
  | _ => true

theorem article10_lost_property_encouraged :
    article10Encouraged .returningLostProperty = true := rfl

example : article10Encouraged .streetWorkerAid = true := rfl
example : article10Encouraged .unlisted = false := rfl

/- 原文
第十五条　文明上网，遵守下列规范：
（一）遵纪守法，保护他人隐私和其他合法权益；
（二）传播先进文化，拒绝有害身心健康的网络作品和产品；
（三）尊重自主创新，保护知识产权；
（四）不传播虚假信息或者其他未经证实的信息；
（五）不浏览包含低俗、迷信、淫秽、暴力等内容的信息；
（六）抵制邪教和恐怖主义、极端主义、民族仇恨、民族歧视、封建迷信思想；
（七）其他文明上网的行为规范。
-/

/- 文明上网行为规范。守法、保护隐私和权益、传播先进文化、拒绝有害作品、尊重创新和知识产权、遵守传播及浏览限制、抵制列举的思想并遵守其他规范。 -/
def article15SharingProhibited (falseInformation verified : Bool) : Bool :=
  falseInformation || !verified

theorem article15_unverified_sharing_prohibited (falseInformation : Bool) :
    article15SharingProhibited falseInformation false = true := by
  cases falseInformation <;> rfl

example : article15SharingProhibited true false = true := rfl
example : article15SharingProhibited false true = false := rfl

def article15Compliance (lawful protectsPrivacyAndRights spreadsAdvancedCulture rejectsHarmfulProducts
    respectsInnovationAndIP sharedProhibitedContent browsedProhibitedContent resistsListedIdeologies
    followsOtherRules : Bool) : Bool :=
  lawful && protectsPrivacyAndRights && spreadsAdvancedCulture && rejectsHarmfulProducts &&
  respectsInnovationAndIP && !sharedProhibitedContent && !browsedProhibitedContent &&
  resistsListedIdeologies && followsOtherRules

/- 原文
第二十一条　弘扬苏区精神、长征精神，传承红色基因，牢记革命历史，倡导下列行为：
（一）参加红色教育、红色研学和红色旅游，讲好红色故事，传唱红色歌曲；
（二）尊崇、铭记英雄烈士，宣传、弘扬其事迹和精神；
（三）爱护红色文物，抵制、劝导、举报污损破坏红色文物的行为；
（四）向相关部门提供、捐献红色文史资料或者红色文物；
（五）其他传承、传播红色文化的行为。
-/

/- 红色文化传承行为。参加红色教育、尊崇英烈、保护红色文物、向相关部门提供或捐献资料文物，以及其他传承传播行为受倡导。 -/
inductive Article21Conduct where
  | educationStudyTourismOrStorytelling | honoringHeroes | relicProtection
  | providingMaterialsToDepartment | donatingMaterialsToDepartment | otherCulturalTransmission
  | unlisted

def article21Advocated : Article21Conduct → Bool
  | .unlisted => false
  | _ => true

theorem article21_provision_advocated :
    article21Advocated .providingMaterialsToDepartment = true := rfl

example : article21Advocated .relicProtection = true := rfl
example : article21Advocated .unlisted = false := rfl

/- 原文
第二十五条　禁止违法猎捕野生动物和违法出售、购买、利用野生动物及其制品，禁止破坏野生动物栖息地。
全面禁止食用国家重点保护的野生动物，有重要生态、科学、社会价值的陆生野生动物，省重点保护的陆生野生动物以及其他陆生野生动物，包括人工繁育、人工饲养的陆生野生动物。
-/

/- 野生动物保护。违法猎捕交易利用、破坏栖息地及食用国家重点保护野生动物或陆生野生动物均禁止。 -/
def article25EatingProhibited (nationallyProtected terrestrial captive : Bool) : Bool :=
  nationallyProtected || terrestrial || (terrestrial && captive)

def article25OtherConductProhibited (unlawfulHunt unlawfulTradeOrUse habitatDamage : Bool) : Bool :=
  unlawfulHunt || unlawfulTradeOrUse || habitatDamage

theorem article25_captive_terrestrial_prohibited (nationallyProtected captive : Bool) :
    article25EatingProhibited nationallyProtected true captive = true := by
  cases nationallyProtected <;> rfl

example : article25EatingProhibited false true true = true := rfl
example : article25EatingProhibited false false true = false := rfl
example : article25OtherConductProhibited false false true = true := rfl
example : article25OtherConductProhibited false false false = false := rfl

/- 原文
第三十九条　违反本条例第二十三条第七项规定，在有火灾、爆炸危险的场所吸烟的，依照《中华人民共和国消防法》《江西省消防条例》的相关规定处罚。
-/

/- 危险场所吸烟处罚的法规转介。有火灾或爆炸危险场所吸烟转介消防法及江西省消防条例。 -/
def article39FireLawReferral (smoking fireHazard explosionHazard : Bool) : Bool :=
  smoking && (fireHazard || explosionHazard)

theorem article39_smoking_in_explosion_hazard (fireHazard : Bool) :
    article39FireLawReferral true fireHazard true = true := by
  cases fireHazard <;> rfl

example : article39FireLawReferral true true false = true := rfl
example : article39FireLawReferral false true true = false := rfl

/- 原文
第四十一条　违反本条例第二十四条规定的，依照《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》《赣州市城市管理条例》等法律、法规的相关规定处罚。
-/

/- 第二十四条违法的处罚转介。相关处罚须同时具有本条例第二十四条违法事实和转介法规依据。 -/
def article41PenaltyReferral (violatedArticle24 applicablePenaltyProvision : Bool) : Bool :=
  violatedArticle24 && applicablePenaltyProvision

theorem article41_requires_applicable_law (violation : Bool) :
    article41PenaltyReferral violation false = false := by
  cases violation <;> rfl

example : article41PenaltyReferral true true = true := rfl
example : article41PenaltyReferral false true = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市文明行为促进条例»
