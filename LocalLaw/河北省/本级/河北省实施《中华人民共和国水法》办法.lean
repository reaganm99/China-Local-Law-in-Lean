import Std

/- 《河北省实施《中华人民共和国水法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国水法》办法»

/- 原文
第三十六条　除法律、行政法规规定外，直接从河道、湖泊或者地下取用水资源的单位和个人，应当按照国家取水许可制度的规定，向县级以上人民政府水行政主管部门申请领取取水许可证。
取得取水许可证的单位和个人，应当按照批准的年度取水计划取水并缴纳水资源税。
-/

/- 直接取水许可。单位或个人直接从河道、湖泊或地下取水，无法律或行政法规例外时须申请取水许可证 -/
inductive WaterSource where
  | river | lake | groundwater | other

def mustApplyForWithdrawalPermit
    (source : WaterSource) (direct statutoryException : Bool) : Bool :=
  direct && !statutoryException && (match source with
    | .river | .lake | .groundwater => true
    | .other => false)

theorem exception_blocks_application (source : WaterSource) (direct : Bool) :
    mustApplyForWithdrawalPermit source direct true = false := by
  simp [mustApplyForWithdrawalPermit]

example : mustApplyForWithdrawalPermit .lake true false = true := by decide
example : mustApplyForWithdrawalPermit .groundwater true true = false := by decide
example : mustApplyForWithdrawalPermit .river false false = false := by decide

/- 原文
第三十七条　依法取得取水权的单位和个人，通过调整产品和产业结构、改革工艺、节水等措施节约水资源的，在取水许可的有效期和取水限额内，经原审批机关批准，可以依法有偿转让其节约的水资源。
-/

/- 节约水资源有偿转让。依法取得取水权并采取措施节水者，在许可有效期及取水限额内，经原审批机关批准，可以依法有偿转让节约的水资源 -/
def satisfiesPaidTransferConditions
    (lawfulRight conserved inValidity withinLimit priorAuthorityApproval : Bool) : Bool :=
  lawfulRight && conserved && inValidity && withinLimit && priorAuthorityApproval

theorem transfer_requires_current_approved_permit_balance
    (lawfulRight conserved inValidity withinLimit priorAuthorityApproval : Bool)
    (eligible : satisfiesPaidTransferConditions lawfulRight conserved inValidity
      withinLimit priorAuthorityApproval = true) :
    inValidity = true ∧ withinLimit = true ∧ priorAuthorityApproval = true := by
  simp [satisfiesPaidTransferConditions, Bool.and_eq_true] at eligible
  exact ⟨eligible.1.1.2, eligible.1.2, eligible.2⟩

example : satisfiesPaidTransferConditions true true true true true = true := by decide
example : satisfiesPaidTransferConditions true true false true true = false := by decide
example : satisfiesPaidTransferConditions true true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国水法》办法»
