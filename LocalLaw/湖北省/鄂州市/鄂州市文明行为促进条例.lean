import Std

/- 《鄂州市文明行为促进条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2017-10-17，施行日 2017-12-20
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市文明行为促进条例»

/- 原文
第二十九条　实施不文明行为，拒不执行处罚决定的，除依法强制执行外，作出处罚决定的执法部门应当将处罚决定告知行为人所在单位或者村（居）民委员会，并可以依法录入社会信用信息平台。
-/

/- 拒不执行不文明行为处罚决定。行为人实施不文明行为并拒不执行处罚决定时，原处罚部门须告知行为人所在单位或村（居）民委员会。 -/
def noticeRequired (uncivil refusal : Bool) : Bool := uncivil && refusal

def decisionNoticeComplies (uncivil refusal toldUnit toldCommittee : Bool) : Prop :=
  noticeRequired uncivil refusal = true → toldUnit = true ∨ toldCommittee = true

theorem noticeToEitherRecipient (uncivil refusal : Bool) :
    decisionNoticeComplies uncivil refusal false true := by
  intro _
  exact Or.inr rfl

example : decisionNoticeComplies true true true false := by
  unfold decisionNoticeComplies noticeRequired
  decide
example : ¬ decisionNoticeComplies true true false false := by
  unfold decisionNoticeComplies noticeRequired
  decide

/- 原文
第三十五条　应当受到罚款处罚的，违法行为人可以向相关行政主管部门自愿申请参加社会服务。违法行为人完成相应的社会服务，经相关行政主管部门认定，可以依法从轻、减轻或者不予罚款处罚。
-/

/- 完成社会服务后的罚款裁量。原应受罚款者可自愿申请参加社会服务。完成相应服务并获有关主管部门认定后，依法可以从轻、减轻或不予罚款。 -/
def serviceFineReliefAvailable (fineDue completed recognized : Bool) : Bool :=
  fineDue && completed && recognized

theorem serviceRelief_requiresRecognition (fineDue completed recognized : Bool)
    (h : serviceFineReliefAvailable fineDue completed recognized = true) :
    recognized = true := by
  simpa [serviceFineReliefAvailable] using (Bool.and_eq_true_iff.mp h).2

example : serviceFineReliefAvailable true true true = true := by decide
example : serviceFineReliefAvailable true true false = false := by decide
example : serviceFineReliefAvailable true false true = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市文明行为促进条例»


/- 《鄂州市文明行为促进条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2017-10-17，施行日 2017-12-20
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市文明行为促进条例».Extra13

/- 原文
第十三条　鼓励和支持无偿献血、捐献造血干细胞、遗体和人体器官（组织）。
无偿献血、捐献造血干细胞、遗体和人体器官（组织）的，可以在人体组织及器官移植、临床用血等方面，依法获得优先、优惠待遇。
-/

/- 公益捐献的倡导范围。第一款对列出的无偿献血、造血干细胞捐献、遗体捐献及人体器官或组织捐献予以鼓励和支持。只核对倡导对象，第二款的优先、优惠待遇另核。 -/
inductive CivicDonation where
  | blood (voluntaryUnpaid : Bool)
  | hematopoieticStemCells
  | body
  | organOrTissue
  | other

def expresslyEncouragedAndSupported : CivicDonation → Bool
  | .blood unpaid => unpaid
  | .hematopoieticStemCells | .body | .organOrTissue => true
  | .other => false

theorem paidOutsideEncouragement :
    expresslyEncouragedAndSupported (.blood false) = false := rfl
example : expresslyEncouragedAndSupported (.blood true) = true := rfl
example : expresslyEncouragedAndSupported .organOrTissue = true := rfl
example : expresslyEncouragedAndSupported .other = false := rfl

end LocalLaw.«湖北省».«鄂州市».«鄂州市文明行为促进条例».Extra13
