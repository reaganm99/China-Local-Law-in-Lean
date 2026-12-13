import Std

/- 《雅安市蒙顶山茶文化保护条例》
雅安市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市蒙顶山茶文化保护条例»

/- 原文
第十四条　市、县（区）人民政府应当加强对国家级非物质文化遗产“蒙山茶传统制作技艺”的传承和发展，积极传播和创新蒙顶甘露、蒙顶黄芽、蒙顶石花、蒙山毛峰和边茶等蒙顶山茶特色品种的手工制作技艺，支持制茶大师、非物质文化遗产代表性传承人建立工作室、非遗传习（培训）中心等，开展授徒、教学、交流等人才培养和传承、传播活动。
-/

/- 对制茶技艺传承设施的支持。市、县（区）人民政府应支持制茶大师与非遗代表性传承人建立工作室、非遗传习（培训）中心等。 -/
inductive Facility where
  | studio
  | heritageTrainingCenter

def facilitySupportCovered (teaMaster representativeInheritor : Bool) : Option Facility → Bool
  | some _ => teaMaster || representativeInheritor
  | none => false

theorem listed_practitioners_receive_facility_support (facility : Facility) :
    facilitySupportCovered true false (some facility) = true ∧
    facilitySupportCovered false true (some facility) = true := ⟨rfl, rfl⟩

example : facilitySupportCovered false true (some .heritageTrainingCenter) = true := rfl
example : facilitySupportCovered false false (some .studio) = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市蒙顶山茶文化保护条例»
