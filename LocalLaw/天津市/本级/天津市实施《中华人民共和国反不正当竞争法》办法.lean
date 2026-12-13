import Std

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2012-05-09，施行日 2012-05-09
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国反不正当竞争法》办法»

/- 原文
第二条　在本市行政区域内从事商品经营或者营利性服务（以下所称商品包括服务）的法人、其他经济组织和个人（以下统称经营者），必须遵守本办法。
-/

/- 经营者适用范围。在天津从事商品经营或营利性服务的法人、其他经济组织和个人均适用 -/
def mustFollowCompetitionMeasures (inCity : Bool) (goodsBusiness : Bool) (forProfitService : Bool) (legalPerson : Bool) (otherEconomicOrganization : Bool) (individual : Bool) : Bool :=
  inCity && (goodsBusiness || forProfitService) && (legalPerson || otherEconomicOrganization || individual)

theorem mustFollowCompetitionMeasuresRule (inCity : Bool) (goodsBusiness : Bool) (forProfitService : Bool) (legalPerson : Bool) (otherEconomicOrganization : Bool) (individual : Bool) :
    mustFollowCompetitionMeasures inCity goodsBusiness forProfitService legalPerson otherEconomicOrganization individual = (inCity && (goodsBusiness || forProfitService) && (legalPerson || otherEconomicOrganization || individual)) := rfl

example : mustFollowCompetitionMeasures true false true false false true = true := by decide
example : mustFollowCompetitionMeasures true false false true false false = false := by decide
example : mustFollowCompetitionMeasures false true false true false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国反不正当竞争法》办法»
