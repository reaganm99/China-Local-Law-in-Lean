import Std

/- 《连云港市滨海湿地保护条例》
连云港市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市滨海湿地保护条例»

/- 原文
第十六条　列入名录的滨海湿地应当划定保护范围。省级以上重要滨海湿地保护范围的划定和调整，按照国家和省有关规定执行。市级重要滨海湿地和一般滨海湿地保护范围的划定和调整，分别由市人民政府林业主管部门或者县（区）人民政府林业主管部门会同同级海洋与渔业、水利、规划、交通运输、城乡建设等部门提出建议，报同级人民政府批准后公布。
-/

/- 市级重要及一般滨海湿地保护范围。市级重要和一般滨海湿地分别由市级或县（区）林业主管部门会同同级有关部门提出建议，报同级政府批准后公布。 -/
def wetlandBoundaryMayPublish (cityImportant cityJointProposal countyJointProposal cityApproval countyApproval : Bool) : Bool :=
  if cityImportant then cityJointProposal && cityApproval else countyJointProposal && countyApproval

theorem ordinaryWetlandNeedsCountyProcess (countyJointProposal countyApproval : Bool) :
    wetlandBoundaryMayPublish false true countyJointProposal true countyApproval =
      (countyJointProposal && countyApproval) := by
  rfl

example : wetlandBoundaryMayPublish false false true false true = true := by decide
example : wetlandBoundaryMayPublish false true true true false = false := by decide
example : wetlandBoundaryMayPublish true false true true true = false := by decide

/- 原文
第二十一条　在国际候鸟越冬地或者迁徙停歇地等滨海湿地区域应当划定核心区、缓冲区和外围区，维护其生态系统完整性。在核心区设置禁入警示标志和监控设施，实时记录进入人员及其活动信息。除开展保护、监测等必需的保护管理活动外，任何单位和个人不得擅自进入核心区。
每年10月1日至翌年5月31日为国际候鸟迁徙季节和越冬期，任何人不得进入缓冲区从事破坏候鸟栖息和觅食环境的活动。
-/

/- 缓冲区候鸟栖息和觅食环境。按有效日历月份建模，每年十月至翌年五月期间禁止进入缓冲区从事破坏候鸟栖息和觅食环境的活动。 -/
def bufferActivityProhibited (month : Nat) (inBuffer damagesHabitatOrForaging : Bool) : Bool :=
  inBuffer && damagesHabitatOrForaging &&
    (decide (1 ≤ month ∧ month ≤ 5) || decide (10 ≤ month ∧ month ≤ 12))

theorem bufferRestrictionSeasonBoundary :
    bufferActivityProhibited 5 true true = true ∧ bufferActivityProhibited 6 true true = false := by
  decide

example : bufferActivityProhibited 10 true true = true := by decide
example : bufferActivityProhibited 10 true false = false := by decide
example : bufferActivityProhibited 10 false true = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市滨海湿地保护条例»
