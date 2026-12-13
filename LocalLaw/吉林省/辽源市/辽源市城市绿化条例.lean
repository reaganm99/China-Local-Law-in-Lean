import Std

/- 《辽源市城市绿化条例》
辽源市人民代表大会常务委员会 · 索引公布日 2023-06-12，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市城市绿化条例»

/- 原文
第七条　鼓励和加强城市绿化的科学研究和科技成果转化应用，推广城市绿化先进技术；提倡社会捐助、绿地认养等多元化绿化方式。
-/

/- 社会参与方式。列示社会捐助、绿地认养两种提倡的方式。 -/
def namedParticipation (donation adoption : Bool) : Bool := donation || adoption

theorem namedParticipationRule (d : Bool) : namedParticipation d true = true := by simp [namedParticipation]

example : namedParticipation false true = true := by decide
example : namedParticipation false false = false := by decide

/- 原文
第三十一条　在进行城市绿化植物病虫害防治时，不得使用国家禁止使用的农药，防止环境污染，保证人畜安全，减少杀伤有益生物。
-/

/- 国家禁用农药的禁止适用条件。在城市绿化植物病虫害防治中，国家禁用农药触发禁止规定。 -/
def pesticideBan (urbanPlantControl nationallyBanned : Bool) : Bool := urbanPlantControl && nationallyBanned

theorem pesticideBanRule (u : Bool) : pesticideBan u false = false := by simp [pesticideBan]

example : pesticideBan true true = true := by decide
example : pesticideBan true false = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市城市绿化条例»
