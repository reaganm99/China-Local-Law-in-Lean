import Std

/- 《晋中市生活垃圾分类管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市生活垃圾分类管理条例»

/- 原文
第十七条　生活垃圾应当按照下列规定进行分类处理与资源化利用：
（一）可回收物由再生资源回收利用单位进行资源化利用；
（二）厨余垃圾采用生化处理等方式进行资源化利用、无害化处理；
（三）有害垃圾按照国家和山西省有关规定进行无害化处理，属于危险废物的，按照危险废物处理；
（四）其他垃圾采用焚烧发电等方式进行无害化处理。
-/

/- 有害垃圾处理分流。有害垃圾须按国家和山西省规定进行无害化处理；其中属于危险废物的，还须按危险废物处理。 -/
def harmfulWasteHandled (isHazardous harmlessTreatment hazardousTreatment : Bool) : Bool :=
  harmlessTreatment && (!isHazardous || hazardousTreatment)

theorem hazardousWasteNeedsBoth (harmlessTreatment hazardousTreatment : Bool) :
    harmfulWasteHandled true harmlessTreatment hazardousTreatment = true ↔
      harmlessTreatment = true ∧ hazardousTreatment = true := by
  cases harmlessTreatment <;> cases hazardousTreatment <;> decide

example : harmfulWasteHandled false true false = true := by decide
example : harmfulWasteHandled true true false = false := by decide
example : harmfulWasteHandled true true true = true := by decide

end LocalLaw.«山西省».«晋中市».«晋中市生活垃圾分类管理条例»


/- 《晋中市生活垃圾分类管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市生活垃圾分类管理条例».Extra8

/- 原文
第八条　城市生活垃圾按照可回收物、厨余垃圾、有害垃圾和其他垃圾进行分类。
农村生活垃圾按照可回收物、有害垃圾、渣土和其他垃圾进行分类。
-/

/- 城乡生活垃圾分类。城乡均设可回收物、有害垃圾及其他垃圾，城市设厨余垃圾，农村设渣土。 -/
inductive WasteClass where
  | recyclable | kitchen | hazardous | rubble | other

def listedWasteClass (urban : Bool) (kind : WasteClass) : Bool :=
  match kind with
  | .recyclable | .hazardous | .other => true
  | .kitchen => urban
  | .rubble => !urban

theorem kitchenAndRubbleDiffer :
    listedWasteClass true .kitchen = true ∧ listedWasteClass false .rubble = true := by decide
example : listedWasteClass false .kitchen = false := by decide
example : listedWasteClass true .hazardous = true := by decide
example : listedWasteClass true .rubble = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市生活垃圾分类管理条例».Extra8
