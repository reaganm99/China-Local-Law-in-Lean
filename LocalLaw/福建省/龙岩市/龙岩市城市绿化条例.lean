import Std

/- 《龙岩市城市绿化条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2019-11-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市城市绿化条例»

/- 原文
第八条　鼓励和支持城市绿化的科学研究和技术创新，加强植物物种保育和引种，促进植物品种优良化和生态资源多样化，推广植物物种病虫害防治等先进技术，推进绿化科技成果转化。
鼓励单位和个人以投资、捐资、认养、自愿服务等方式，参与城市绿化建设和养护工作。捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
-/

/- 仅第二款城市绿化捐资、认养冠名。捐资或认养可产生一定期限冠名资格。 -/
def namingEligibility (donates adopts : Bool) : Bool := donates || adopts

theorem adoption_suffices_for_naming_eligibility (donates : Bool) :
    namingEligibility donates true = true := by
  cases donates <;> decide

example : namingEligibility false true = true := by decide
example : namingEligibility false false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市城市绿化条例»
