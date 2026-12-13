import Std

/- 《唐山市工业遗产保护与利用条例》
唐山市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市工业遗产保护与利用条例»

/- 原文
第十一条　工业文化遗存的所有权人、管理人或者使用人可以向工业和信息化主管部门申报工业遗产。
-/

/- 工业遗产申报主体。工业文化遗存的所有权人、管理人或者使用人可以向工业和信息化主管部门申报工业遗产 -/
def mayApplyForHeritage (owner manager user : Bool) : Bool :=
  owner || manager || user

theorem userMayApplyWithoutOwnershipOrManagement {user : Bool}
    (eligible : mayApplyForHeritage false false user = true) :
    user = true := by
  simpa [mayApplyForHeritage] using eligible

example : mayApplyForHeritage false false true = true := by decide
example : mayApplyForHeritage false false false = false := by decide

/- 原文
第十四条　工业遗产集中成片、具有一定规模、工业风貌保存完整、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以由市人民政府列为工业遗产保护区，进行整体保护与利用。
-/

/- 工业遗产保护区的区域条件。工业遗产集中成片、具有一定规模、工业风貌保存完整、能反映典型工业风貌特色且有较高历史价值时，市人民政府可以将区域列为保护区 -/
def meetsHeritageAreaCriteria
    (clustered sufficientScale intact representative historicalValue : Bool) : Bool :=
  clustered && sufficientScale && intact && representative && historicalValue

theorem historicalValueCompletesAreaCriteria (historicalValue : Bool) :
    meetsHeritageAreaCriteria true true true true historicalValue = historicalValue := by
  rfl

example : meetsHeritageAreaCriteria true true true true true = true := by decide
example : meetsHeritageAreaCriteria true true false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市工业遗产保护与利用条例»
