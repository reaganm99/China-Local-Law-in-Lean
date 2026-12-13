import Std

/- 《泉州市中山路骑楼建筑保护条例》
泉州市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市中山路骑楼建筑保护条例»

/- 原文
第十五条　骑楼建筑经鉴定为D级危险房屋且无法采取加固等抢救保护措施或者倒塌、烧毁，确需进行翻建的，所有权人应当按照保护图则的要求编制翻建设计方案，报市城乡规划等主管部门，依法办理相关手续，取得建设工程规划许可证等。
经鉴定为D级危险房屋且无法采取加固等抢救保护措施，危及公共安全，但所有权人不明确或者下落不明的，实际管理人可以向骑楼建筑所在街道办事处提出翻建申请；所有权人、实际管理人均不明确或者下落不明的，鲤城区人民政府指定的保护责任人可以向骑楼建筑所在街道办事处提出翻建申请。鲤城区人民政府指定有关部门或者街道办事处代为办理翻建手续，并做好公示和证据保全工作。翻建后骑楼建筑权属不变。
-/

/- 符合条件的骑楼翻建申请主体。危及公共安全且属不可加固抢救的D级危险房屋时，所有权人不明或失联的，由实际管理人申请，后者也不明或失联时由指定保护责任人申请 -/
inductive SubstituteApplicant where
  | actualManager | designatedProtector
def mayApplyForReconstruction (qualifyingDanger ownerUnavailable managerUnavailable : Bool)
    (applicant : SubstituteApplicant) : Bool :=
  qualifyingDanger && ownerUnavailable &&
    (match applicant with
    | .actualManager => !managerUnavailable
    | .designatedProtector => managerUnavailable)
theorem managerTakesPriority (qualifyingDanger ownerUnavailable : Bool) :
    mayApplyForReconstruction qualifyingDanger ownerUnavailable false .designatedProtector = false := by
  simp [mayApplyForReconstruction]
example : mayApplyForReconstruction true true false .actualManager = true := by decide
example : mayApplyForReconstruction true true true .designatedProtector = true := by decide
example : mayApplyForReconstruction true false false .actualManager = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市中山路骑楼建筑保护条例»
