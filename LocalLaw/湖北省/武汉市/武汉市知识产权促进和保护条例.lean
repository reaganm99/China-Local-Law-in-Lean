import Std

/- 《武汉市知识产权促进和保护条例》
武汉市人民代表大会常务委员会 · 索引公布日 2026-04-23，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市知识产权促进和保护条例»

/- 原文
第七条　本市加强与国内其他城市在知识产权保护、运用、培训、服务等方面的协作，主动服务和融入长江经济带发展、中部地区崛起、长江中游城市群建设、武汉都市圈同城化发展等重大发展战略。
-/

/- 与国内其他城市的知识产权协作。对条文明确列举的保护、运用、培训、服务，记录其属于本市与国内其他城市加强协作的范围。 -/
inductive IntellectualPropertyArea where
  | protection | utilization | training | services | other
def listedIntercityCooperation (otherDomesticCity : Bool) (area : IntellectualPropertyArea) : Bool :=
  otherDomesticCity && (match area with
    | .protection | .utilization | .training | .services => true
    | .other => false)
theorem training_is_listed_for_domestic_cooperation :
    listedIntercityCooperation true .training = true := rfl
example : listedIntercityCooperation true .services = true := rfl
example : listedIntercityCooperation false .training = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市知识产权促进和保护条例»
