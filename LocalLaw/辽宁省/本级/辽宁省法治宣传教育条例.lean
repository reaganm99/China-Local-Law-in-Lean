import Std

/- 《辽宁省法治宣传教育条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-05-13，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省法治宣传教育条例»

/- 原文
第三条　法治宣传教育应当以习近平新时代中国特色社会主义思想为指导，坚持党的领导，贯彻新发展理念，践行社会主义核心价值观，坚持依法治国、依法执政、依法行政共同推进，坚持法治国家、法治政府、法治社会一体建设，健全完善党委领导、人大监督、政府实施、部门各负其责、全社会共同参与的法治宣传教育工作体制机制，促进法治宣传教育与道德教育、法治实践相结合，落实普法责任与加强部门协作相结合，围绕中心、服务大局，分类指导、突出重点，创新形式、注重实效。
-/

/- 仅核对法治宣传教育工作体制中明确列举的责任分工。同时核对党委领导、人大监督、政府实施、部门各负其责和全社会共同参与五项。 -/
def educationSystem (partyLeadership congressOversight governmentDelivery departmentalRoles socialParticipation : Bool) : Bool :=
  partyLeadership && congressOversight && governmentDelivery && departmentalRoles && socialParticipation

theorem oversightNecessary (a b c : Bool) : educationSystem a false true b c = false := by
  simp [educationSystem]
example : educationSystem true true true true true = true := rfl
example : educationSystem true true true false true = false := rfl
example : educationSystem true true true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省法治宣传教育条例»
