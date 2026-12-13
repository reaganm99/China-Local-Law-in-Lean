import Std

/- 《咸宁市城市管理条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2022-04-26，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市城市管理条例»

/- 原文
第十条　市、县（市、区）人民政府应当根据国土空间规划，组织编制公共交通、环境卫生、户外广告、景观亮化、地下管廊、城市停车等专项规划，经依法批准后公布实施，法律、法规规定不得公开的除外。
经批准的专项规划不得擅自变更，确需变更的，应当按照原审批程序进行。
-/

/- 已批准专项规划的公布实施和变更。经依法批准后公布实施，法定不公开情形例外。确需变更时须按原审批程序进行。 -/
def publicationRequired (approved confidentialityRequired : Bool) : Bool :=
  approved && !confidentialityRequired

def revisionAllowed (approved revisionNecessary originalProcedureFollowed : Bool) : Bool :=
  approved && revisionNecessary && originalProcedureFollowed

theorem approved_plan_revision_requires_original_procedure (necessary : Bool) :
    revisionAllowed true necessary false = false := by
  cases necessary <;> rfl

example : publicationRequired true false = true := rfl
example : publicationRequired true true = false := rfl
example : revisionAllowed true true true = true := rfl
example : revisionAllowed true true false = false := rfl

end LocalLaw.«湖北省».«咸宁市».«咸宁市城市管理条例»
