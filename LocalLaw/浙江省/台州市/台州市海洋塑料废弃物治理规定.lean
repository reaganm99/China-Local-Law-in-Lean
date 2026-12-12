import Std

/- 《台州市海洋塑料废弃物治理规定》
台州市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
-/

namespace LocalLaw.«浙江省».«台州市».«台州市海洋塑料废弃物治理规定»

/- 原文
第二条　本市行政区域以及管理海域内海洋塑料废弃物治理及其监督管理活动，适用本规定。
本规定所称海洋塑料废弃物，是指在海域和岸滩、入海河口、海塘内侧、水闸内侧、港口码头等沿海陆域被废弃的塑料制品及塑料材料。
-/

/- 地域适用与废弃物定义。将本市行政区域及管理海域的地域联系与废弃地点、塑料属性和废弃事实相结合 -/
def coveredMarinePlastic (inCity managedWaters qualifyingDisposalSite discarded plasticProduct plasticMaterial : Bool) : Bool :=
  (inCity || managedWaters) && qualifyingDisposalSite && discarded && (plasticProduct || plasticMaterial)

theorem eitherTerritorialLinkCanQualify :
    coveredMarinePlastic true false true true false true = true ∧
    coveredMarinePlastic false true true true false true = true := by decide

example : coveredMarinePlastic false false true true true false = false := rfl
example : coveredMarinePlastic true false true false true false = false := rfl

/- 原文
第二十六条　金属、玻璃、橡胶等可以再生利用的海洋废弃物治理，参照本规定有关规定执行。
-/

/- 海洋废弃物治理参照适用。同时考察海洋废弃物属性和可再生利用性，材料类别仅为示例 -/
inductive WasteMaterial where
  | metal | glass | rubber | other

def governsByReference (_material : WasteMaterial) (marineWaste recyclable : Bool) : Bool :=
  marineWaste && recyclable

theorem listedMaterialStillNeedsRecyclability :
    governsByReference .metal true false = false ∧
    governsByReference .glass true false = false ∧
    governsByReference .rubber true false = false := by decide

example : governsByReference .other true true = true := rfl
example : governsByReference .metal false true = false := rfl

end LocalLaw.«浙江省».«台州市».«台州市海洋塑料废弃物治理规定»
