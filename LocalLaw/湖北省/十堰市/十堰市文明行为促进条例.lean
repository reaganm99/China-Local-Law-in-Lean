import Std

/- 《十堰市文明行为促进条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例»

/- 原文
第二十三条　单位、个人进行房屋室内装饰装修应当文明施工，遵守物业服务人或者居（村）民委员会限制作业时间的具体规定，并采取有效措施减轻、避免对周围居民造成环境噪声污染。
-/

/- 室内装修。遵守限制作业时间并有效降噪 -/
def renovationMeetsRequirements (observesHours mitigatesNoise : Bool) : Bool :=
  observesHours && mitigatesNoise

theorem hours_alone_insufficient :
    renovationMeetsRequirements true false = false := rfl

example : renovationMeetsRequirements true true = true := rfl
example : renovationMeetsRequirements false true = false := rfl

/- 原文
第四十三条　因违反本条例规定应当受到罚款处罚，违法行为人自愿参加相关社会服务的，作出处罚决定的行政执法部门根据违法行为人完成社会服务的情况，可以依法从轻、减轻或者免除罚款处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。多次违反本条例规定实施不文明行为或者拒不改正的，有关行政执法部门可以从重处罚。
-/

/- 轻微违法不予行政处罚。轻微且及时纠正且没有危害后果时适用本款不予处罚规则 -/
def minorViolationExemption (minor promptlyCorrected causedHarm : Bool) : Bool :=
  minor && promptlyCorrected && !causedHarm

theorem late_correction_excludes_exemption (minor causedHarm : Bool) :
    minorViolationExemption minor false causedHarm = false := by
  cases minor <;> rfl

example : minorViolationExemption true true false = true := rfl
example : minorViolationExemption true true true = false := rfl

end LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例»


/- 《十堰市文明行为促进条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例».Extra20

/- 原文
第二十条　网络运营者应当依法办网，传播健康信息、维护网络安全，加强对网络用户发布、传播信息的管理，发现违反法律法规的，应当立即停止传输，保存相关记录并向网信部门或者有关主管部门报告。
网络使用者应当文明上网，不利用网络编造、散布虚假信息，不传播低俗淫秽暴力信息，不煽动种族、民族、性别、地域歧视，不侵犯他人名誉、隐私等合法权益，不从事违背公序良俗、扰乱公共秩序的活动。
-/

/- 第一款发现违法信息后的处置及第二款网络使用行为禁止。网络运营者发现信息违反法律法规后，须立即停止传输、保存相关记录并向网信部门或有关主管部门报告。网络使用者不得实施第二款所列行为，以下类别均已按条文判断 -/
def unlawfulInformationResponse
    (foundUnlawful immediateStop preservedRecords reportedToCyberspace
      reportedToOtherCompetentAuthority : Bool) : Bool :=
  !foundUnlawful ||
    (immediateStop && preservedRecords && (reportedToCyberspace || reportedToOtherCompetentAuthority))

theorem eitherCompetentAuthoritySatisfiesReporting :
    unlawfulInformationResponse true true true true false = true ∧
    unlawfulInformationResponse true true true false true = true := by decide

example : unlawfulInformationResponse true true true false true = true := by decide
example : unlawfulInformationResponse true true true false false = false := by decide

def forbiddenOnlineUserConduct
    (fabricatesOrSpreadsFalseInformation spreadsVulgarObsceneOrViolentInformation
      incitesListedDiscrimination infringesLegitimateRights
      actsAgainstPublicOrderOrGoodMorals : Bool) : Bool :=
  fabricatesOrSpreadsFalseInformation || spreadsVulgarObsceneOrViolentInformation ||
    incitesListedDiscrimination || infringesLegitimateRights || actsAgainstPublicOrderOrGoodMorals

theorem rightsInfringementIsForbiddenOnline
    (falseInformation prohibitedContent discrimination publicOrderConduct : Bool) :
    forbiddenOnlineUserConduct falseInformation prohibitedContent discrimination true
      publicOrderConduct = true := by
  simp [forbiddenOnlineUserConduct]

example : forbiddenOnlineUserConduct false false true false false = true := by decide
example : forbiddenOnlineUserConduct false false false false false = false := by decide

/- 原文
第二十七条　鼓励无偿献血、捐献造血干细胞和人体器官（组织）、遗体，对表现突出的依法给予表彰和奖励。
献血者和捐献者及其配偶、父母、子女在临床用血、造血干细胞使用和人体器官（组织）移植等方面，同等情况下依法获得优先、优惠待遇。
-/

/- 第一款捐献的鼓励和表彰奖励。鼓励无偿献血、捐献造血干细胞和人体器官（组织）、遗体，对表现突出的依法给予表彰和奖励 -/
inductive EncouragedDonation where
  | unpaidBlood
  | hematopoieticStemCells
  | organsOrTissues
  | body

def donationRecognition
    (_donation : EncouragedDonation) (outstanding lawfulRecognition : Bool) : Bool :=
  outstanding && lawfulRecognition

theorem outstandingCoveredDonationRecognized (donation : EncouragedDonation) :
    donationRecognition donation true true = true := by rfl

example : donationRecognition .unpaidBlood true true = true := by decide
example : donationRecognition .body false true = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市文明行为促进条例».Extra20
