import Std

/- 《抚顺市红色资源保护利用条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市红色资源保护利用条例»

/- 原文
第二十一条　红色资源展示利用应当综合运用传统方式和现代科技手段及时补充体现时代精神的展陈内容，打造融合政治性、思想性、艺术性、人民性、时代性的精品展陈。
红色资源展示内容和解说词应当征求相关部门的意见，经红色资源保护利用工作联席会议审核后，按照有关规定报经批准，确保展示内容和解说词准确、完整和权威。
红色资源的展示利用应当与抗联战斗经历、雷锋成长历程、新中国工业奠基、振兴发展、历史文化和旅游建设等有机融合。
-/

/- 红色资源展陈的审查程序。依次核对相关部门意见征求、联席会议审核、依规报批，并分别记录三个环节时间。 -/
def ExhibitionProcedureCompliant (consulted reviewed approved : Bool)
    (consultTime reviewTime approvalTime : Nat) : Bool :=
  consulted && reviewed && approved &&
    decide (consultTime ≤ reviewTime) && decide (reviewTime ≤ approvalTime)

theorem review_after_approval_fails (consulted reviewed approved : Bool)
    (consultTime reviewTime approvalTime : Nat) (late : approvalTime < reviewTime) :
    ExhibitionProcedureCompliant consulted reviewed approved consultTime reviewTime approvalTime = false := by
  have unordered : ¬ reviewTime ≤ approvalTime := Nat.not_le_of_gt late
  simp [ExhibitionProcedureCompliant, unordered]

example : ExhibitionProcedureCompliant true true true 1 2 3 = true := by decide
example : ExhibitionProcedureCompliant true false true 1 2 3 = false := by decide

/- 原文
第二十四条　市人民政府应当统筹推进全市红色资源数字化建设，运用现代化信息技术，为公众提供红色资源信息共享服务（依法不予公开的除外）。
-/

/- 红色资源公众共享。市人民政府应统筹推进数字化。公开共享环节对依法不公开的信息适用例外。 -/
def DigitalResourceDutiesMet (cityGovernment coordinated legallyWithheld shared : Bool) : Bool :=
  !cityGovernment || (coordinated && (legallyWithheld || shared))

theorem disclosure_exception_preserves_digitization (coordinated shared : Bool) :
    DigitalResourceDutiesMet true coordinated true shared = coordinated := by
  cases coordinated <;> cases shared <;> decide

example : DigitalResourceDutiesMet true true true false = true := by decide
example : DigitalResourceDutiesMet true true false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市红色资源保护利用条例»
