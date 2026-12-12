import Std

/- 《广西壮族自治区赃物估价管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 1994-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区赃物估价管理条例»

/- 原文
第七条　物价主管部门接受估价委托后，对属于刑事案件的赃物估价，应当在七日内作出估价结论；对其他案件和需要变卖赃物的估价，应当在十五日内作出估价结论；对鲜活赃物应当及时作出估价结论。
-/

/- 物价主管部门接受赃物估价委托后的结论时限。刑事案件赃物估价须在七日内作出结论，其他案件及需要变卖的赃物估价须在十五日内作出结论。鲜活赃物另有及时作出结论的要求，模型只判断固定日数。 -/
inductive ValuationGround where
  | criminalCase
  | otherCase
  | disposal

def fixedValuationDeadline : ValuationGround → Nat
  | .criminalCase => 7
  | .otherCase | .disposal => 15

def meetsFixedDeadline (ground : ValuationGround) (daysElapsed : Nat) : Bool :=
  decide (daysElapsed ≤ fixedValuationDeadline ground)

theorem dayEightDistinguishesFixedDeadlines :
    meetsFixedDeadline .criminalCase 8 = false ∧
      meetsFixedDeadline .otherCase 8 = true ∧
      meetsFixedDeadline .disposal 8 = true :=
  ⟨rfl, rfl, rfl⟩

example : meetsFixedDeadline .criminalCase 7 = true := rfl
example : meetsFixedDeadline .disposal 16 = false := rfl

/- 原文
第九条　物价主管部门出具的《估价结论书》和《复核估价结论书》必须由参加估价的两个以上估价工作人员签名，并加盖物价主管部门印章。
物价主管部门可以聘请有关专业人员参与估价，并在估价结论上签名。
-/

/- 赃物估价结论书和复核估价结论书的签章。两种结论书都须由至少两名参加估价的估价工作人员签名并加盖主管部门印章。被聘请的专业人员可以参与估价和签名。 -/
def valuationDocumentMeetsSignatureAndSealRule
    (participatingStaffSignatures : Nat) (hasDepartmentSeal : Bool) : Bool :=
  decide (2 ≤ participatingStaffSignatures) && hasDepartmentSeal

theorem sealRequiredWithTwoStaffSignatures (hasDepartmentSeal : Bool) :
    valuationDocumentMeetsSignatureAndSealRule 2 hasDepartmentSeal =
      hasDepartmentSeal := by
  cases hasDepartmentSeal <;> rfl

example : valuationDocumentMeetsSignatureAndSealRule 2 true = true := rfl
example : valuationDocumentMeetsSignatureAndSealRule 1 true = false := rfl
example : valuationDocumentMeetsSignatureAndSealRule 3 false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区赃物估价管理条例»
