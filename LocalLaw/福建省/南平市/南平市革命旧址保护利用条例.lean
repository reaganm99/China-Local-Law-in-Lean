import Std

/- 《南平市革命旧址保护利用条例》
南平市人民代表大会常务委员会 · 索引公布日 2019-12-03，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
-/

namespace LocalLaw.«福建省».«南平市».«南平市革命旧址保护利用条例»

/- 原文
第十九条　革命旧址实施原址保护，任何单位和个人不得随意迁移、拆除。
建设工程选址应当避开革命旧址，因特殊情况不能避开的，建设单位应当事先确定保护措施，实施原址保护,并根据革命旧址的保护级别报相应的文物行政主管部门批准；确实无法实施原址保护，需要迁移异地保护或者拆除的，按照相关法律、法规的规定执行。原址保护、迁移、拆除所需费用，由建设单位列入建设工程预算。
重要事件和重大战斗遗址、遗迹，具有重要影响的烈士事迹发生地等，不得迁移。作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的革命旧址，不得迁移、拆除。
-/

/- 建设单位的保护费用预算。原址保护、迁移、拆除所需费用由建设单位列入建设工程预算 -/
def coversArt19Costs (onsiteCost relocationCost demolitionCost onsiteBudget
    relocationBudget demolitionBudget : Bool) : Bool :=
  (!onsiteCost || onsiteBudget) &&
    (!relocationCost || relocationBudget) && (!demolitionCost || demolitionBudget)

theorem relocationAndDemolitionBothBudgeted (relocationBudget demolitionBudget : Bool) :
    coversArt19Costs false true true false relocationBudget demolitionBudget =
      (relocationBudget && demolitionBudget) := by
  rfl

example : coversArt19Costs true false false true false false = true := by decide
example : coversArt19Costs false true true false true false = false := by decide

end LocalLaw.«福建省».«南平市».«南平市革命旧址保护利用条例»
