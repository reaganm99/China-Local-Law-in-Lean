import Std

/- 《大连市不可移动文物保护条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f8afb83951
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市不可移动文物保护条例»

/- 原文
第十三条　文物主管部门确需划定申报单位保护范围的，应当商土地、规划、城建、房产等主管部门同意后报本级人民政府批准，划定申报单位的保护范围，设立保护标志，指定保护管理责任人，并向社会公布。
在申报单位的保护范围内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊需要在申报单位保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证申报单位的安全，其保护措施应当经公布申报单位的文物主管部门会同同级土地、规划、建设、房产、城建等主管部门进行方案论证后，报同级人民政府批准。
-/

/- 第一款。确需划定时先取得相关主管部门同意，再报本级人民政府批准 -/
def DesignationReady (needed agencyConsent governmentApproval : Prop) : Prop :=
  needed ∧ agencyConsent ∧ governmentApproval

theorem designationPrerequisites (needed agencyConsent governmentApproval : Prop) :
    DesignationReady needed agencyConsent governmentApproval ↔
      (needed ∧ agencyConsent) ∧ governmentApproval := by
  constructor
  · rintro ⟨hn, hc, ha⟩
    exact ⟨⟨hn, hc⟩, ha⟩
  · rintro ⟨⟨hn, hc⟩, ha⟩
    exact ⟨hn, hc, ha⟩

example : DesignationReady True True True := ⟨trivial, trivial, trivial⟩
example : ¬ DesignationReady True False True := fun h => h.2.1

/- 原文
第十六条　申报单位有效期到期或者文物保护单位核定机关就申报单位是否核定为文物保护单位作出结论的，申报单位的资格、保护范围、建设控制地带随即取消，并由文物主管部门向社会公布。
-/

/- 申报单位资格及相关保护区取消的触发条件。有效期到期或核定机关作出是否核定的结论，均触发取消 -/
def CancellationTriggered (expired decisionIssued : Prop) : Prop :=
  expired ∨ decisionIssued

theorem cancellationOnDetermination (expired decisionIssued : Prop)
    (issued : decisionIssued) : CancellationTriggered expired decisionIssued :=
  Or.inr issued

example : CancellationTriggered True False := Or.inl trivial
example : ¬ CancellationTriggered False False := fun h => h.elim id id

end LocalLaw.«辽宁省».«大连市».«大连市不可移动文物保护条例»
