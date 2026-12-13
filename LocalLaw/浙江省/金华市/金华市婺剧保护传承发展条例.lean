import Std

/- 《金华市婺剧保护传承发展条例》
金华市人民代表大会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
-/

namespace LocalLaw.«浙江省».«金华市».«金华市婺剧保护传承发展条例»

/- 原文
第七条　婺剧促进会、戏剧家协会等社会团体应当研究、交流、推广婺剧，建立健全行业规范，加强行业自律，为婺剧院团和演职人员提供创作、表演、培训、权益保护等服务。
-/

/- 行业社会团体的服务。编码创作、表演、培训和权益保护四项所列服务。 -/
def listedIndustryServices (creation performance training rightsProtection : Bool) : Bool :=
  creation && performance && training && rightsProtection

theorem supportIncludesRightsProtection {creation performance training rightsProtection : Bool}
    (h : listedIndustryServices creation performance training rightsProtection = true) :
    rightsProtection = true := by
  simp [listedIndustryServices] at h
  exact h.2

example : listedIndustryServices true true true true = true := by decide
example : listedIndustryServices true true true false = false := by decide

/- 原文
第二十一条　文化旅游主管部门、婺剧院团可以引进、征集、购买新编婺剧剧目，促进婺剧文化的推广和传播。
国有婺剧院团应当发挥示范作用，编制剧目创作规划，整理改编传统剧目、新编历史剧目、创作现代剧目，加强对民营婺剧院团的业务指导。
国有婺剧院团应当联合专业院校、科研机构、代表性传承人等单位和个人开展婺剧理论研究，推动婺剧创新实践。
-/

/- 国有婺剧院团创作工作。编码编制规划、整理改编传统剧目、新编历史剧目和创作现代剧目的要求。 -/
def stateOwnedTroupeCreation (plan traditional historical modern : Bool) : Bool :=
  plan && traditional && historical && modern

theorem planAloneInsufficient (plan : Bool) :
    stateOwnedTroupeCreation plan false false false = false := by
  cases plan <;> rfl

example : stateOwnedTroupeCreation true true true true = true := by decide
example : stateOwnedTroupeCreation true true false true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市婺剧保护传承发展条例»


/- 《金华市婺剧保护传承发展条例》
金华市人民代表大会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
-/

namespace LocalLaw.«浙江省».«金华市».«金华市婺剧保护传承发展条例».Extra3

/- 原文
第三条　本条例所称婺剧，俗称“金华戏”，因金华古称婺州而得名，是指以金华话为主音，包含高腔、昆腔、乱弹、徽调、滩簧和时调等多种声腔，具有独特脸谱、服装、道具和表演风格的传统地方戏剧。
-/

/- 婺剧的定义。以金华话为主音，并具有多种声腔和独特的脸谱、服装、道具及表演风格的传统地方戏剧。 -/
def isWuOpera (traditionalLocalOpera jinhuaPrimary multipleVocalStyles distinctiveFeatures : Bool) : Bool :=
  traditionalLocalOpera && jinhuaPrimary && multipleVocalStyles && distinctiveFeatures

theorem wuOperaRequiresJinhuaSpeech (primary : Bool) :
    isWuOpera true primary true true = primary := by
  cases primary <;> rfl

example : isWuOpera true true true true = true := by decide
example : isWuOpera true false true true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市婺剧保护传承发展条例».Extra3
