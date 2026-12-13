import Std

/- 《石家庄市正定古城保护条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市正定古城保护条例»

/- 原文
第二十条　史料有记载且影响较大、已经消失的历史景观，在不影响古城历史风貌并依法履行审批程序的前提下，可以按照历史记载进行景观恢复。
-/

/- 历史景观恢复。史料记载、影响较大且已经消失的历史景观，在不影响古城历史风貌并依法履行审批程序时，可以依历史记载恢复。 -/
def recordedRestorationPermitted
    (documented significant disappeared harmsHistoricCharacter approved : Bool) : Bool :=
  documented && significant && disappeared && !harmsHistoricCharacter && approved

theorem approvalRequiredForRecordedRestoration
    (documented significant disappeared harmsHistoricCharacter : Bool) :
    recordedRestorationPermitted documented significant disappeared harmsHistoricCharacter false =
      false := by
  simp [recordedRestorationPermitted]

example : recordedRestorationPermitted true true true false true = true := by decide
example : recordedRestorationPermitted true true true true true = false := by decide

/- 原文
第四十三条　违反本条例第十六条规定，破坏历史街区风貌的新建、扩建活动，由正定县人民政府负责行使城乡规划处罚权的部门责令停止施工，限期恢复原状，处建设工程造价百分之五以上百分之十以下的罚款;无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
-/

/- 破坏历史街区风貌的新建或扩建项目的恢复原状处罚。对违反第十六条且破坏历史街区风貌的新建或扩建工程，按限期恢复原状分支处罚时，罚款为工程造价的百分之五至百分之十。 -/
def restorationFineWithinArticle
    (violatesArticle16 damagesDistrict newOrExpanded : Bool) (percent : Nat) : Bool :=
  violatesArticle16 && damagesDistrict && newOrExpanded && decide (5 ≤ percent ∧ percent ≤ 10)

theorem restorationFineIncludesBothEndpoints :
    restorationFineWithinArticle true true true 5 = true ∧
      restorationFineWithinArticle true true true 10 = true := by
  decide

example : restorationFineWithinArticle true true true 8 = true := by decide
example : restorationFineWithinArticle true true true 11 = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市正定古城保护条例»


/- 《石家庄市正定古城保护条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市正定古城保护条例».Extra49

/- 原文
第四十九条　在正定县行政辖区范围内与正定历史文化相关遗址、遗存的保护，参照本条例。
-/

/- 正定县内历史遗址遗存保护。正定县内与本地历史文化相关遗址遗存的保护参照条例 -/
def zhengdingHeritageProtectionReference (withinZhengdingCounty historicallyRelatedSiteOrRelic protectionActivity : Bool) : Bool :=
  withinZhengdingCounty && historicallyRelatedSiteOrRelic && protectionActivity

theorem zhengdingHeritageProtectionReferenceBoundary :
    zhengdingHeritageProtectionReference true true true = true ∧ zhengdingHeritageProtectionReference true true false = false := by decide

example : zhengdingHeritageProtectionReference true true true = true := by decide
example : zhengdingHeritageProtectionReference true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市正定古城保护条例».Extra49
