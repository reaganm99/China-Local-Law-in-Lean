import Std

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农民专业合作社法》办法»

/- 原文
第十八条　省、市、县人民政府和农业农村部门以及其他有关部门应当加强与金融机构的沟通协调，共同组织做好农民专业合作社的金融服务工作，鼓励和支持农民专业合作社依法开展下列融资活动：
（一）发展具有担保功能的农民专业合作社，运用联保、担保基金和风险保证金等联合增信方式，为成员贷款提供担保；
（二）借助担保公司、农业产业化龙头企业等相关农村市场主体，扩大成员融资的担保范围和融资渠道；
（三）以自有资产或者以成员财产（含农副产品订单、保单、仓单等权利以及农用生产设备、机械、林权、水域滩涂使用权等）抵（质）押，或者以成员联保形式申请贷款；
（四）有条件的农民专业合作社组建农村资金互助社；
（五）开展国家金融政策允许的其他融资活动。
-/

/- 第四项行政支持。有条件且依法组建农村资金互助社的活动属于鼓励支持范围 -/
def mutualAidSupport (eligible lawful : Bool) : Bool := eligible && lawful

theorem lackOfConditionsExcludesSupport (lawful : Bool) :
    mutualAidSupport false lawful = false := rfl

example : mutualAidSupport true true = true := rfl
example : mutualAidSupport true false = false := rfl

/- 原文
第三十三条　交通部门对农民专业合作社整车运输的农产品，符合国家和省有关规定的，依照规定免收或者减收通行费。
-/

/- 农产品运输通行费。交通部门依据整车运输及国家、省规定判断是否进入免收或者减收范围 -/
def tollReliefApplies (cooperative farmProducts fullLoad nationalRules provincialRules : Bool) :
    Bool := cooperative && farmProducts && fullLoad && nationalRules && provincialRules

theorem provincialRulesRequired (cooperative farmProducts fullLoad nationalRules : Bool) :
    tollReliefApplies cooperative farmProducts fullLoad nationalRules false = false := by
  simp [tollReliefApplies]

example : tollReliefApplies true true true true true = true := rfl
example : tollReliefApplies true true false true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农民专业合作社法》办法»
