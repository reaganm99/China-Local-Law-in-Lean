import Std

/- 《新疆维吾尔自治区公共图书馆条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-06-03，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区公共图书馆条例»

/- 原文
第十九条　在自治区行政区域内的出版单位，应当按照国家法律、法规，将正式出版的图书、报纸、期刊、音像制品、电子出版物等，在出版之日起六十日内，向自治区公共图书馆和本级公共图书馆免费交存不少于三册（件）。
鼓励自然人、法人或者其他组织向公共图书馆捐赠正式出版物或者编印的资料及其他文献信息。公共图书馆受赠的，应当出具捐赠凭证。
-/

/- 第一款正式出版物交存。按两馆分别适用最低数量的解释核对免费交存、六十日期限和每馆至少三册（件）。原句未写明数量如何分配，分别计数属于模型假设，适用前须另核。 -/
def article19Deposit (inRegion formalPublication : Prop)
    (days regionalCopies localCopies : Nat) (free : Prop) : Prop :=
  inRegion ∧ formalPublication →
    days ≤ 60 ∧ 3 ≤ regionalCopies ∧ 3 ≤ localCopies ∧ free

theorem article19_deposit_requirements
    (h : article19Deposit inRegion formalPublication days regionalCopies localCopies free)
    (hr : inRegion) (hp : formalPublication) :
    days ≤ 60 ∧ 3 ≤ regionalCopies ∧ 3 ≤ localCopies ∧ free :=
  h ⟨hr, hp⟩

example : article19Deposit True True 60 3 3 True := by unfold article19Deposit; decide
example : ¬ article19Deposit True True 60 3 2 True := by unfold article19Deposit; decide

/- 原文
第二十三条　公共图书馆依法向社会公众免费开放，开放时间应当遵守国家有关标准。
公共图书馆在公休日应当开放，国家法定节假日及自治区规定节假日应当安排开放时间。
鼓励公共图书馆实行错时开放、延时开放。
-/

/- 第一、二款免费开放与节假日开放。公共图书馆须免费开放、遵守开放时间标准，于公休日开放，并为法定及自治区规定节假日安排开放时间。 -/
def article23Opening (free standards restDay statutory regional : Prop) : Prop :=
  free ∧ standards ∧ restDay ∧ statutory ∧ regional

theorem article23_calendar_obligations
    (h : article23Opening free standards restDay statutory regional) :
    restDay ∧ statutory ∧ regional :=
  h.2.2

example : article23Opening True True True True True := by unfold article23Opening; decide
example : ¬ article23Opening True True True False True := by unfold article23Opening; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区公共图书馆条例»
