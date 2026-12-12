import Std

/- 《杭州西溪国家湿地公园保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2023-10-12
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州西溪国家湿地公园保护管理条例»

/- 原文
第十九条　湿地公园应当按照国家有关规定实行分区保护。
保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
恢复重建区应当开展培育和恢复湿地的相关活动。
合理利用区应当开展以生态展示、科普教育为主的宣传教育活动，可以开展不损害湿地生态系统功能的生态体验和管理服务等活动。
-/

/- 合理利用区的生态体验或管理服务。合理利用区可开展不损害湿地生态系统功能的生态体验和管理服务等活动 -/
inductive EcologicalUseZone
  | conservation | restoration | rationalUse

def ecologicalUsePermitted (zone : EcologicalUseZone) (damagesFunction : Bool) : Bool :=
  match zone with
  | .rationalUse => !damagesFunction
  | _ => false

theorem ecologicalUseWithDamageExcluded (zone : EcologicalUseZone) :
    ecologicalUsePermitted zone true = false := by
  cases zone <;> decide

example : ecologicalUsePermitted .rationalUse false = true := by decide
example : ecologicalUsePermitted .conservation false = false := by decide

/- 原文
第二十八条　除按照规定维护湿地公园设施和依法开展建设活动外，禁止在湿地公园内从事砌石、填土、挖掘、硬化土地等改变地形地貌的活动。
-/

/- 湿地公园内改变地形地貌。禁止在湿地公园内改变地形地貌，按规定维护湿地公园设施或依法开展建设活动的除外 -/
def terrainChangeProhibited (insidePark changesTerrain compliantMaintenance lawfulConstruction : Bool) :
    Bool :=
  insidePark && changesTerrain && !(compliantMaintenance || lawfulConstruction)

theorem terrainChangeWithoutExceptionProhibited :
    terrainChangeProhibited true true false false = true := by decide

example : terrainChangeProhibited true true false false = true := by decide
example : terrainChangeProhibited true true true false = false := by decide
example : terrainChangeProhibited true true false true = false := by decide
example : terrainChangeProhibited false true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州西溪国家湿地公园保护管理条例»
