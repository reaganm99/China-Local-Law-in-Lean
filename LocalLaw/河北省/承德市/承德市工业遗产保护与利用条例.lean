import Std

/- 《承德市工业遗产保护与利用条例》
承德市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
-/

namespace LocalLaw.«河北省».«承德市».«承德市工业遗产保护与利用条例»

/- 原文
第十二条　工业遗存所有权人、管理人或者使用人可以向文物主管部门申报工业遗产项目，其他单位或个人可以推荐工业遗产项目。
-/

/- 申报与推荐主体。按与工业遗存的关系区分向文物主管部门申报和推荐两个渠道 -/
def mayApplyForHeritage (owner manager user : Bool) : Bool :=
  owner || manager || user

def mayRecommendHeritage (owner manager user : Bool) : Bool :=
  !(mayApplyForHeritage owner manager user)

theorem otherPartyMayRecommend :
    mayRecommendHeritage false false false = true ∧
    mayApplyForHeritage false false false = false := by decide

example : mayApplyForHeritage false true false = true := by decide
example : mayRecommendHeritage false false true = false := by decide

/- 原文
第十五条　依法认定的工业遗产不得擅自调整或者撤销。确因不可抗力或者其他重大变化，需要调整或者撤销的，参照原认定程序办理。
-/

/- 依法认定的工业遗产调整或撤销。确有调整或撤销需要且原因是不可抗力或其他重大变化时参照原认定程序 -/
def requiresOriginalProcedure
    (recognized adjustmentOrRevocationNeeded forceMajeure majorChange : Bool) : Bool :=
  recognized && adjustmentOrRevocationNeeded && (forceMajeure || majorChange)

theorem majorChangeWithNeedRequiresOriginalProcedure :
    requiresOriginalProcedure true true false true = true := by decide

example : requiresOriginalProcedure true true true false = true := by decide
example : requiresOriginalProcedure true false true false = false := by decide

end LocalLaw.«河北省».«承德市».«承德市工业遗产保护与利用条例»
