import Std

/- 《宁波市无居民海岛管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2004-12-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市无居民海岛管理条例»

/- 原文
第十三条　申请利用无居民海岛应当具备下列条件：
1.  利用项目符合无居民海岛保护与利用规划；
2.  利用项目已通过环境影响评价；
3.  有无居民海岛保护与利用方案；
4.  有与利用规模相适应的资金；
5.  法律、法规规定的其他条件。
-/

/- 无居民海岛利用申请条件。申请须满足规划、环评、保护利用方案、与规模相适应的资金及其他法定条件。 -/
def islandUseConditionsMet (fitsPlan passedAssessment hasProtectionPlan
    sufficientFunds otherLegalConditions : Bool) : Bool :=
  fitsPlan && passedAssessment && hasProtectionPlan && sufficientFunds && otherLegalConditions

theorem fundsMustMatchProjectScale (sufficientFunds : Bool) :
    islandUseConditionsMet true true true sufficientFunds true = sufficientFunds := by
  cases sufficientFunds <;> rfl

example : islandUseConditionsMet true true true true true = true := by decide
example : islandUseConditionsMet true false true true true = false := by decide

/- 原文
第十四条　申请人应当提交下列材料：
1.  申请书；
2.  申请人的资格证明或身份证明、资信证明材料；
3.  经批准的环境影响评价文件；
4.  利用项目的可行性研究报告；
5.  无居民海岛的保护与利用方案；
6.  法律、法规规定的其他材料。
-/

/- 无居民海岛利用申请材料。材料须包括申请书、资格证明或身份证明、资信证明、经批准的环评文件、可行性报告、保护利用方案及其他法定材料。 -/
def islandUseMaterialsComplete (application qualificationProof identityProof creditProof
    approvedAssessment feasibilityReport protectionPlan otherLegalMaterials : Bool) : Bool :=
  application && (qualificationProof || identityProof) && creditProof &&
    approvedAssessment && feasibilityReport && protectionPlan && otherLegalMaterials

theorem qualificationOrIdentityProofSuffices (qualificationProof identityProof : Bool) :
    islandUseMaterialsComplete true qualificationProof identityProof true true true true true =
      (qualificationProof || identityProof) := by
  cases qualificationProof <;> cases identityProof <;> rfl

example : islandUseMaterialsComplete true false true true true true true true = true := by decide
example : islandUseMaterialsComplete true true false false true true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市无居民海岛管理条例»
