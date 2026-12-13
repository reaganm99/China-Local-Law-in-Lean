import Std

/- 《济南市矿产资源管理规定》
济南市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-07-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
-/

namespace LocalLaw.«山东省».«济南市».«济南市矿产资源管理规定»

/- 原文
第四条　依法取得矿产资源勘查许可证的单位和个人称为探矿权人。
-/

/- 探矿权人定义。在单位、个人两个主体类别中，核对其是否依法取得矿产资源勘查许可证。 -/
inductive Explorer where
  | entity | individual

structure ExplorationPermitRecord where
  issued : Bool
  lawfullyObtained : Bool

def isProspector (_subject : Explorer) (permit : ExplorationPermitRecord) : Bool :=
  permit.issued && permit.lawfullyObtained

theorem lawfulPermitEstablishesProspector (subject : Explorer) :
    isProspector subject ⟨true, true⟩ = true := by rfl

example : isProspector .entity ⟨true, true⟩ = true := by decide
example : isProspector .individual ⟨true, false⟩ = false := by decide

end LocalLaw.«山东省».«济南市».«济南市矿产资源管理规定»
