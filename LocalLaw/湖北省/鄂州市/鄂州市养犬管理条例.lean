import Std

/- 《鄂州市养犬管理条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2022-06-17，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例»

/- 原文
第四条　本市按照重点管理区和一般管理区实行分区域养犬管理。
重点管理区是指本市中心城区以及由市公安机关划定并报市人民政府批准的区域。市人民政府应当将重点管理区的具体范围向社会公布。
一般管理区是指重点管理区以外的区域。
-/

/- 养犬管理分区。中心城区直接列入重点管理区，其他区域须由市公安机关划定并报市政府批准。 -/
def keyDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  central || (municipalPoliceDesignated && cityApproved)

def generalDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  !(keyDogZone central municipalPoliceDesignated cityApproved)

theorem generalZone_iff_notKey (central designated approved : Bool) :
    generalDogZone central designated approved = true ↔
      keyDogZone central designated approved = false := by
  cases h : keyDogZone central designated approved <;> simp [generalDogZone, h]

example : keyDogZone true false false = true := by decide
example : keyDogZone false true true = true := by decide
example : keyDogZone false true false = false := by decide

/- 原文
第三十六条　违反本条例第十八条规定，携带犬只进入犬只禁入区域或者场所的，由公安机关责令改正；拒不改正的，处500元以上1千元以下罚款。
-/

/- 犬只禁入场所的罚款。对违反第十八条携犬进入禁入区域或场所并拒不改正的行为，处五百元以上一千元以下罚款。 -/
def prohibitedEntryFine (contraryToArticle18 refusesCorrection : Bool) (yuan : Nat) : Prop :=
  contraryToArticle18 = true ∧ refusesCorrection = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000

theorem entryFine_iff (entry refusal : Bool) (yuan : Nat) :
    prohibitedEntryFine entry refusal yuan ↔
      entry = true ∧ refusal = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000 := by
  rfl
example : prohibitedEntryFine true true 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true false 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true true 1001 := by unfold prohibitedEntryFine; decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例»
