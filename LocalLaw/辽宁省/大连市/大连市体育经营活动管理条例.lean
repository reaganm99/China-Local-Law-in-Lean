import Std

/- 《大连市体育经营活动管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-06-10
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市体育经营活动管理条例»

/- 原文
第三条　本条例所称的体育经营活动是指以营利为目的的下列经营活动：
以体育项目为内容的体育竞赛、表演、健身、康复、娱乐和技术培训；
体育彩票、广告、商业赞助、信息咨询和经纪；
体育场馆和其他体育专营活动场所的经营活动；
使用体育组织名义、体育专用标志等进行的经营活动；
其他体育经营活动。
前款所指体育项目分为高危险性体育项目和一般性体育项目。
高危险性体育项目是指国家公布的高危险性体育项目目录中的项目。
一般性体育项目是指除高危险性体育项目以外的其他体育项目，具体范围由市体育主管部门公布。
-/

/- 第二至第四款体育项目分类。以列入国家公布的高危险性体育项目目录为分类条件；输入已经确定为本条所指体育项目 -/
def isOrdinarySport (listedInNationalHighRiskCatalog : Bool) : Bool :=
  !listedInNationalHighRiskCatalog

theorem ordinarySportIffNotListed (listed : Bool) :
    isOrdinarySport listed = true ↔ listed = false := by
  cases listed <;> decide

example : isOrdinarySport false = true := by decide
example : isOrdinarySport true = false := by decide

/- 原文
第六条　经营高危险性体育项目，应当具备下列条件：
相关体育设施符合国家标准；
具有达到规定数量、取得国家职业资格证书的社会体育指导人员和救助人员；
具有安全生产岗位责任制、安全操作规程、突发事件应急预案、体育设施、设备、器材安全检查制度等安全保障制度和措施；
法律、法规规定的其他条件。
-/

/- 高危险性体育项目经营的条件。设施、指导人员及救助人员、安全保障、其他法定条件均须满足 -/
def satisfiesHighRiskOperatingConditions
    (facilitiesMeetNationalStandards qualifiedInstructorsInRequiredNumber
      qualifiedRescuersInRequiredNumber adequateSafetySystemsAndMeasures
      otherLegalConditionsMet : Bool) : Bool :=
  facilitiesMeetNationalStandards && qualifiedInstructorsInRequiredNumber &&
    qualifiedRescuersInRequiredNumber && adequateSafetySystemsAndMeasures &&
    otherLegalConditionsMet

theorem noEligibilityWithoutQualifiedRescuers (facilities instructors safety other : Bool) :
    satisfiesHighRiskOperatingConditions facilities instructors false safety other = false := by
  simp [satisfiesHighRiskOperatingConditions]

example : satisfiesHighRiskOperatingConditions true true true true true = true := by decide
example : satisfiesHighRiskOperatingConditions true true true false true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市体育经营活动管理条例»
