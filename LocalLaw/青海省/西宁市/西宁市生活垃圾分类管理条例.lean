import Std

/- 《西宁市生活垃圾分类管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2023-01-10，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市生活垃圾分类管理条例»

/- 原文
第五十七条　工业固体废物、危险废物、医疗废物、建筑垃圾、市政污泥、农业固体废物等废弃物的管理，按照法律法规和其他有关规定执行。
-/

/- 全文。所列废弃物的管理依法律法规及其他有关规定。 -/
def specialWasteManagement57 (industrialSolid hazardous medical construction municipalSludge agriculturalSolid : Bool) : Bool := industrialSolid || hazardous || medical || construction || municipalSludge || agriculturalSolid
theorem specialWasteManagement57Positive : specialWasteManagement57 false false false false true false = true := rfl
example : specialWasteManagement57 false false false false true false = true := rfl
example : specialWasteManagement57 false false false false false false = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市生活垃圾分类管理条例»
