import Std

/- 《巴中市乡村清洁条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市乡村清洁条例»

/- 原文
第四十条　乡村生活污水的排放、处理和设施建设等适用《巴中市城乡污水处理条例》的有关规定。
-/

/- 乡村生活污水事项的法规适用。排放、处理和设施建设这三类明确列举的乡村生活污水事项，适用《巴中市城乡污水处理条例》的有关规定。 -/
inductive Article40Subject where
  | ruralDomesticSewage
  | other
  deriving DecidableEq

inductive Article40Matter where
  | discharge
  | treatment
  | facilityConstruction
  | other
  deriving DecidableEq

def article40ReferencedRegulation (subject : Article40Subject)
    (matter : Article40Matter) : Option String :=
  match subject, matter with
  | .ruralDomesticSewage, .discharge
  | .ruralDomesticSewage, .treatment
  | .ruralDomesticSewage, .facilityConstruction =>
      some "巴中市城乡污水处理条例"
  | _, _ => none

theorem listedRuralDomesticSewageMattersReferToTreatmentRegulation
    (matter : Article40Matter)
    (listed : matter = .discharge ∨ matter = .treatment ∨ matter = .facilityConstruction) :
    article40ReferencedRegulation .ruralDomesticSewage matter =
      some "巴中市城乡污水处理条例" := by
  rcases listed with h | h | h <;> subst matter <;> rfl

example : article40ReferencedRegulation .ruralDomesticSewage .facilityConstruction =
    some "巴中市城乡污水处理条例" := rfl

example : article40ReferencedRegulation .other .treatment = none := rfl

end LocalLaw.«四川省».«巴中市».«巴中市乡村清洁条例»
