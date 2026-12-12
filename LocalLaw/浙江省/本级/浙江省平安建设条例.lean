import Std

/- 《浙江省平安建设条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
-/

namespace LocalLaw.«浙江省».«本级».«浙江省平安建设条例»

/- 原文
第十一条　本省建立健全与周边省、直辖市或者其他在本省流动人口较多地区的平安建设合作机制，在信息共享、重大突发事件处置、生态环境保护、矛盾风险防范与化解、打击违法犯罪等方面加强协作，促进平安建设协同发展。
-/

/- 区域合作机制的列举对象。覆盖周边省、周边直辖市以及在本省流动人口较多的其他地区 -/
inductive PartnerRegion where
  | neighboringProvince
  | neighboringMunicipality
  | other (manyMigrantsInZhejiang : Bool)

def regionalCooperationScope : PartnerRegion → Bool
  | .neighboringProvince => true
  | .neighboringMunicipality => true
  | .other manyMigrantsInZhejiang => manyMigrantsInZhejiang

theorem otherRegionRequiresPopulation (many : Bool) :
    regionalCooperationScope (.other many) = true → many = true := by
  intro h
  exact h

example : regionalCooperationScope .neighboringProvince = true := rfl
example : regionalCooperationScope (.other false) = false := rfl

/- 原文
第六十五条　有关地区、部门和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一的，可以由平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改；情节严重的，由有权机关对负有责任的领导人员和直接责任人员按照国家和省有关规定予以处理：
（一）未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的；
（二）发生重大、特别重大或者在较短时间内连续发生较大的危害国家安全事件、群体性事件、刑事犯罪案件、生产安全事故、公共安全事件、火灾事故、道路交通事故、网络安全事件、生态环境污染事件的；
（三）平安建设考核评价不合格、不达标的；
（四）对平安建设的重点区域和突出问题未采取有效措施治理的；
（五）瞒报、漏报、拒报平安建设考核数据的；
（六）国家和省规定的其他情形。
有关地区、部门和单位受到挂牌督办的，其主要负责人、分管负责人和直接责任人员在整改期限内不得评优评先；情节严重的，取消有关地区、部门和单位在整改期限内评选综合性荣誉称号的资格。
-/

/- 第三至第五项的行政督办前提。以违反条例且未履行或未正确履行职责为共同前提，考核不合格不达标、重点区域和突出问题治理无效或者考核数据瞒漏拒报均可触发督办 -/
def supervisionGround (violated improperDuty failedAssessment ineffectiveGovernance
    assessmentMisreport : Bool) : Bool :=
  violated && improperDuty && (failedAssessment || ineffectiveGovernance || assessmentMisreport)

theorem failedAssessmentSuffices (ineffectiveGovernance misreport : Bool) :
    supervisionGround true true true ineffectiveGovernance misreport = true := rfl

example : supervisionGround true true false false true = true := rfl
example : supervisionGround true false true true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省平安建设条例»
