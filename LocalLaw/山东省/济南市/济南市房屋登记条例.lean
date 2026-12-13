import Std

/- 《济南市房屋登记条例》
济南市人民代表大会常务委员会 · 索引公布日 2009-01-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
-/

namespace LocalLaw.«山东省».«济南市».«济南市房屋登记条例»

/- 原文
第三条　房屋登记簿是房屋权利归属和内容的根据。
-/

/- 权利依据。以登记簿记载确定权利归属及内容 -/
def titleMatchesBook (bookOwner bookContent statedOwner statedContent : Nat) : Bool :=
  bookOwner == statedOwner && bookContent == statedContent

theorem registrationBasis (o c s t : Nat) :
    titleMatchesBook o c s t = true ↔ o = s ∧ c = t := by
  simp [titleMatchesBook, Bool.and_eq_true]

example : titleMatchesBook 1 2 1 2 = true := by decide
example : titleMatchesBook 1 2 1 3 = false := by decide

/- 原文
第十九条　房屋所有权证、房屋他项权证和登记证明是权利人享有房屋权利的证明，记载的事项应当与房屋登记簿一致；记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。
-/

/- 记载一致及冲突处理。证明记载应当与登记簿一致，冲突时有确错证据才排除登记簿优先规则 -/
def certificateRecordConsistent (bookRecord certificateRecord : Nat) : Bool :=
  bookRecord == certificateRecord

def bookControlsConflict (consistent provenBookError : Bool) : Bool :=
  !consistent && !provenBookError

theorem bookPrevails (consistent error : Bool) :
    bookControlsConflict consistent error = true ↔ consistent = false ∧ error = false := by
  cases consistent <;> cases error <;> decide

example : bookControlsConflict (certificateRecordConsistent 1 2) false = true := by decide
example : bookControlsConflict (certificateRecordConsistent 1 2) true = false := by decide

/- 原文
第三十三条　申请集体土地上房屋所有权转移登记，受让人不属于该房屋所在地农村集体经济组织成员或者村民的，除法律、法规另有规定外，房屋登记机构不予办理。
-/

/- 集体土地房屋所有权转移登记。受让人既非当地成员又非当地村民且无法定例外时不予办理 -/
def mustRefuseCollectiveTransfer (member villager statutoryException : Bool) : Bool :=
  !(member || villager || statutoryException)

theorem refuseTransfer (m v e : Bool) :
    mustRefuseCollectiveTransfer m v e = true ↔ m = false ∧ v = false ∧ e = false := by
  cases m <;> cases v <;> cases e <;> decide

example : mustRefuseCollectiveTransfer false false false = true := by decide
example : mustRefuseCollectiveTransfer false true false = false := by decide
example : mustRefuseCollectiveTransfer false false true = false := by decide

end LocalLaw.«山东省».«济南市».«济南市房屋登记条例»
