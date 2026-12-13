import Std

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
芜湖市人民代表大会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市人民代表大会及其常务委员会立法程序规定»

/- 原文
第三十条　法规部分条文的修改和废止程序，适用本规定。
法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止的决定。
-/

/- 第二款。部分条文修改须公布修改决定和新文本，废止原则上须公布废止决定，但由其他法规规定废止的除外。 -/
def mustPublishAmendmentDecision (partialAmendment : Bool) : Bool :=
  partialAmendment

def mustPublishNewText (partialAmendment : Bool) : Bool :=
  partialAmendment

def mustPublishRepealDecision (repealed repealedByAnotherRegulation : Bool) : Bool :=
  repealed && !repealedByAnotherRegulation

theorem amendmentPublicationUnaffectedByRepealException (amended : Bool)
    (h : amended = true) :
    mustPublishAmendmentDecision amended = true ∧
    mustPublishNewText amended = true ∧ mustPublishRepealDecision true true = false := by
  exact ⟨h, h, rfl⟩

example : mustPublishRepealDecision true false = true := rfl
example : mustPublishRepealDecision true true = false := rfl
example : mustPublishNewText false = false := rfl

end LocalLaw.«安徽省».«芜湖市».«芜湖市人民代表大会及其常务委员会立法程序规定»
