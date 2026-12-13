import Std

/- 《邯郸市烈士纪念设施保护条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2020-10-16，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市烈士纪念设施保护条例»

/- 原文
第七条　烈士纪念设施实行分级保护和属地管理。
烈士纪念设施分为国家级烈士纪念设施、省级烈士纪念设施、设区的市级烈士纪念设施、县级烈士纪念设施，并由所在地烈士纪念设施保护单位负责日常保护管理工作。
未列入等级的零散烈士纪念设施，由所在地县级退役军人事务主管部门负责保护管理工作，或者与有关单位、个人签订委托协议，明确保护管理职责。同等条件下，可以优先由烈士的近亲属负责保护。
-/

/- 零散烈士纪念设施委托管理。未列级的零散设施可通过协议委托，在同等条件下可优先由烈士近亲属负责 -/
def eligibleForRelativePreference
    (scattered unranked equalConditions closeRelative : Bool) : Bool :=
  scattered && unranked && equalConditions && closeRelative

theorem rankedFacilityOutsideRelativePreference (scattered equalConditions relative : Bool) :
    eligibleForRelativePreference scattered false equalConditions relative = false := by
  cases scattered <;> rfl

example : eligibleForRelativePreference true true true true = true := by decide
example : eligibleForRelativePreference true true false true = false := by decide

/- 原文
第八条　申报国家级和省级烈士纪念设施，依照国家、省有关规定执行。
本市范围内集中安葬烈士较多，或者为纪念有重要影响的烈士和重大历史事件而修建的烈士纪念设施，可以申报为设区的市级烈士纪念设施，由市退役军人事务主管部门报市人民政府批准后公布，并报省退役军人事务主管部门备案。
本县（市、区）范围内集中安葬烈士较多，或者为纪念有重要影响的烈士和重大历史事件而修建的烈士纪念设施，可以申报为县级烈士纪念设施，由县级退役军人事务主管部门报县级人民政府批准后公布，并报市退役军人事务主管部门备案。
申报、审批设区的市级烈士纪念设施和县级烈士纪念设施，国家和省另有程序规定的，从其规定。
-/

/- 市级和县级设施申报的地方程序。位于相应辖区且符合集中安葬条件或纪念条件的设施可依本条申报，国家或省另有程序规定的从其规定 -/
def mayApplyUnderLocalProcedure
    (inJurisdiction manyBurials importantMartyrs majorEvents commemorativePurpose
     higherProcedure : Bool) : Bool :=
  inJurisdiction &&
    (manyBurials || (commemorativePurpose && importantMartyrs && majorEvents)) &&
    !higherProcedure

theorem specialProcedureDisplacesLocalProcedure (area burials martyrs events purpose : Bool) :
    mayApplyUnderLocalProcedure area burials martyrs events purpose true = false := by
  unfold mayApplyUnderLocalProcedure
  simp

example : mayApplyUnderLocalProcedure true true false false false false = true := by decide
example : mayApplyUnderLocalProcedure true true true true true true = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市烈士纪念设施保护条例»
