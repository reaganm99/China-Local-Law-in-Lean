import Std

/- 《本溪市城市规划管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128732b963124
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市规划管理条例»

/- 原文
第三十条　建设单位或个人取得《建设用地规划许可证》后，方可向县级以上人民政府土地管理部门申请办理征用、划拨和占用土地手续。六个月内未取得用地批准文件的，《建设用地规划许可证》自行失效。确需延长使用期限的，须经原发证机关同意，并换发《建设用地规划许可证》后，重新办理用地审批手续。
建设单位或个人不准擅自改变《建设用地规划许可证》规定的位置、界限和使用性质，如确需改变的，须重新办理《建设用地规划许可证》。
-/

/- 第一款的延长程序。建模确需延长、原发证机关同意、换发许可三项条件，以判断是否具备延长后重新办理审批的条件 -/
def canReapplyAfterExtension (extensionNecessary originalIssuerAgreed permitReissued : Bool) :
    Bool :=
  extensionNecessary && originalIssuerAgreed && permitReissued

theorem extensionApprovalAloneDoesNotSuffice (necessary : Bool) :
    canReapplyAfterExtension necessary true false = false := by
  cases necessary <;> rfl

example : canReapplyAfterExtension true true true = true := by decide
example : canReapplyAfterExtension true false true = false := by decide

/- 原文
第四十一条　建设工程开工时，须经城市规划行政主管部门认可的勘察测绘单位放线，并经城市规划行政主管部门验线合格后，方准破土动工。
-/

/- 工程破土前的放线验线条件。认可的勘察测绘单位放线后，须经城市规划行政主管部门验线合格 -/
def meetsGroundbreakingChecks (setOutByRecognizedSurveyor subsequentAcceptance : Bool) : Bool :=
  setOutByRecognizedSurveyor && subsequentAcceptance

theorem settingOutRequiresSubsequentAcceptance (accepted : Bool) :
    meetsGroundbreakingChecks true accepted = accepted := rfl

example : meetsGroundbreakingChecks true true = true := by decide
example : meetsGroundbreakingChecks false true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市规划管理条例»
