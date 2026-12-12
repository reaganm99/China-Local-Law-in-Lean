import Std

/- 《金华市农村生活垃圾分类管理条例》
金华市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
-/

namespace LocalLaw.«浙江省».«金华市».«金华市农村生活垃圾分类管理条例»

/- 原文
第十二条　农村生活垃圾初步分类投放责任人应当按照要求摆放、清洁、维护生活垃圾分类收集容器，并依照本条例第十条第一项的规定将生活垃圾分类投放到相应的垃圾收集容器内，保持责任区内环境卫生整洁、有序。
-/

/- 容器管理和初步分类投放。对初步分类投放责任人逐项检查容器摆放、清洁、维护、分类投放和责任区环境 -/
def art12Compliant (placed cleaned maintained sorted tidy : Bool) : Bool :=
  placed && cleaned && maintained && sorted && tidy

theorem art12_maintenance_required (placed cleaned sorted tidy : Bool) :
    art12Compliant placed cleaned false sorted tidy = false := by
  cases placed <;> cases cleaned <;> rfl

example : art12Compliant true true true true true = true := rfl
example : art12Compliant true true false true true = false := rfl

/- 原文
第二十条　农村（社区）的生活垃圾分类收集、运输、处理费用通过政府补助、村（居）民委员会筹措等方式筹集。
农村（社区）的生活垃圾分类收集、运输、处理费用，应当专款专用，定期公开收支情况，接受村（居）民和社会监督。
-/

/- 分类费用使用及监督。对分类收集、运输和处理费用要求专款专用、定期公开收支并接受村（居）民和社会监督 -/
def art20FundsCompliant (earmarked periodicDisclosure residentOversight publicOversight : Bool) : Bool :=
  earmarked && periodicDisclosure && residentOversight && publicOversight

theorem art20_public_oversight_required (earmarked periodicDisclosure : Bool) :
    art20FundsCompliant earmarked periodicDisclosure true false = false := by
  cases earmarked <;> cases periodicDisclosure <;> rfl

example : art20FundsCompliant true true true true = true := rfl
example : art20FundsCompliant true true true false = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市农村生活垃圾分类管理条例»
