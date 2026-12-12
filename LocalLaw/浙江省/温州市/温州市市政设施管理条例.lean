import Std

/- 《温州市市政设施管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2022-08-11，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
-/

namespace LocalLaw.«浙江省».«温州市».«温州市市政设施管理条例»

/- 原文
第十一条　建设单位应当依法及时组织市政设施建设工程竣工验收并履行备案手续。
建设单位应当在工程竣工验收备案之日起三十个工作日内，将市政设施移交接收管理单位养护、维修，依照本条例第十二条第二款规定由建设单位负责养护、维修的除外。未按时移交的，由建设单位承担移交前的养护、维修责任及其费用，并接受城市管理部门监督指导。
养护和维修
-/

/- 竣工验收备案后的设施移交。第十二条第二款所列情形除外，建设单位应在备案之日起三十个工作日内移交。 -/
def lateHandoverObligation (retainedUnderArt12 handedOverOnTime : Bool)
    (workingDaysSinceFiling : Nat) : Prop :=
  retainedUnderArt12 = false ∧ handedOverOnTime = false ∧ 30 < workingDaysSinceFiling

theorem lateHandoverObligation_iff (retainedUnderArt12 handedOverOnTime : Bool)
    (workingDaysSinceFiling : Nat) :
    lateHandoverObligation retainedUnderArt12 handedOverOnTime workingDaysSinceFiling ↔
      31 ≤ workingDaysSinceFiling ∧
        ¬ (retainedUnderArt12 = true ∨ handedOverOnTime = true) := by
  cases retainedUnderArt12 <;> cases handedOverOnTime <;>
    simp [lateHandoverObligation, Nat.lt_iff_add_one_le]

example : lateHandoverObligation false false 31 := by
  unfold lateHandoverObligation
  decide

example : ¬ lateHandoverObligation false false 30 := by
  unfold lateHandoverObligation
  decide

/- 原文
第二十四条　建筑区划内用于公众通行、与城镇道路衔接的开放式场地，产权人或者管理人应当保持地面平坦、完好，有缺损的及时补缺或者修复，并接受城市管理部门的监督指导。
经产权人与城市管理部门协商一致，可以将前款规定的开放式场地移交城市管理部门确定的养护维修单位负责养护、维修。
-/

/- 开放式场地移交养护维修。建筑区划内供公众通行、与城镇道路衔接的开放式场地，经产权人与城市管理部门协商一致可移交。 -/
def mayTransferOpenSite (openWithinDevelopment publicPassage connectedToTownRoad
    ownerAndDepartmentAgree : Bool) : Prop :=
  openWithinDevelopment = true ∧ publicPassage = true ∧ connectedToTownRoad = true ∧
    ownerAndDepartmentAgree = true

theorem noAgreementPrecludesTransfer (openWithinDevelopment publicPassage
    connectedToTownRoad : Bool) :
    ¬ mayTransferOpenSite openWithinDevelopment publicPassage connectedToTownRoad false := by
  simp [mayTransferOpenSite]

example : mayTransferOpenSite true true true true := by
  unfold mayTransferOpenSite
  decide

example : ¬ mayTransferOpenSite true true false true := by
  unfold mayTransferOpenSite
  decide

end LocalLaw.«浙江省».«温州市».«温州市市政设施管理条例»
