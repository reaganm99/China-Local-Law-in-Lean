import Std

/- 《衢州市工业固体废物管理若干规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市工业固体废物管理若干规定»

/- 原文
第四条　产生、收集、贮存、运输、利用、处置工业固体废物的单位应当建立健全污染防治责任制度，明确责任人、责任岗位和管理措施，防止或者减少工业固体废物对环境的污染，对所造成的环境污染依法承担责任。
-/

/- 责任制度明确事项。责任人、责任岗位和管理措施均须明确 -/
def art4Details (person position measures : Bool) : Bool :=
  person && (position && measures)

theorem art4_missing_item (person position measures : Bool)
    (missing : person = false ∨ position = false ∨ measures = false) :
    art4Details person position measures = false := by
  rcases missing with h | h | h <;> simp [art4Details, h]

example : art4Details true true true = true := by decide
example : art4Details true false true = false := by decide

/- 原文
第十二条　禁止任何单位和个人在农用地和法律法规禁止的其他地点倾倒、堆放、丢弃、抛撒、遗撒或者焚烧工业固体废物。
-/

/- 工业固体废物的地点禁令。农用地和法律法规禁止的其他地点均适用所列行为禁令 -/
def art12Prohibited (industrialSolidWaste listedAct farmland otherProhibitedSite : Bool) : Bool :=
  industrialSolidWaste && (listedAct && (farmland || otherProhibitedSite))

theorem art12_farmland (otherProhibitedSite : Bool) :
    art12Prohibited true true true otherProhibitedSite = true := by
  simp [art12Prohibited]

example : art12Prohibited true true false true = true := by decide
example : art12Prohibited true false true true = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市工业固体废物管理若干规定»
