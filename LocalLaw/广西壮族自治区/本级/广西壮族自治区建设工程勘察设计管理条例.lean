import Std

/- 《广西壮族自治区建设工程勘察设计管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建设工程勘察设计管理条例»

/- 原文
第八条　工程勘察设计单位变更名称、法定代表人或者停业、撤销、合并、分立的，应当在变更或者停业、撤销、合并、分立后30日内，到原资格证书审批部门办理有关手续。
-/

/- 规定事项发生后办理资格证书有关手续。自事项发生之日起30日内向原资格证书审批部门办理。 -/
def certificateFormalities (daysAfter : Nat) (originalApprover : Bool) : Prop :=
  daysAfter ≤ 30 ∧ originalApprover = true

theorem certificateFormalities_dayThirty : certificateFormalities 30 true := by
  unfold certificateFormalities
  decide

example : ¬ certificateFormalities 31 true := by unfold certificateFormalities; decide
example : ¬ certificateFormalities 20 false := by unfold certificateFormalities; decide

/- 原文
第十六条　工程勘察设计业务可由两个以上工程勘察设计单位联合共同承包。参加联合共同承包的工程勘察设计单位都应当具有承包该工程勘察设计业务相应的等级的资格证书，并共同履行承包合同的义务，承担相应的合同责任。
-/

/- 两个以上勘察设计单位联合共同承包。联合承包须有至少两个单位，且各方均具备相应等级资格；另应共同履约并承担合同责任。 -/
def jointContractingQualifications (qualified : List Bool) : Prop :=
  2 ≤ qualified.length ∧ qualified.all id = true

theorem jointContracting_rejectsUnqualifiedMember (first : Bool) (others : List Bool) :
    ¬ jointContractingQualifications (first :: false :: others) := by
  intro h
  have allQualified := h.2
  cases first <;> simp [List.all] at allQualified

example : jointContractingQualifications [true, true] := by
  unfold jointContractingQualifications
  decide
example : ¬ jointContractingQualifications [true] := by
  unfold jointContractingQualifications
  decide

/- 原文
第二十五条　工程建设中需要修改工程设计文件的，应当由原设计单位负责修改。经原设计单位同意，也可以委托给其他具有相应等级资格证书的设计单位进行修改。其他任何单位和个人不得擅自修改。
修改设计文件的工程设计单位对工程设计文件修改部分的质量负责。
-/

/- 工程建设中委托其他设计单位修改设计文件。委托其他设计单位修改，须经原设计单位同意且受托单位具有相应等级资格。 -/
def delegatedDesignRevision (originalConsent appropriateGrade : Bool) : Prop :=
  originalConsent = true ∧ appropriateGrade = true

theorem designRevision_requiresOriginalConsent (appropriateGrade : Bool) :
    ¬ delegatedDesignRevision false appropriateGrade := by
  simp [delegatedDesignRevision]

example : delegatedDesignRevision true true := by unfold delegatedDesignRevision; decide
example : ¬ delegatedDesignRevision true false := by unfold delegatedDesignRevision; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建设工程勘察设计管理条例»
