import Std

/- 《滨州市城市景观风貌保护条例》
滨州市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市城市景观风貌保护条例»

/- 原文
第二十九条　尚未被认定为历史文化街区、历史建筑但具有保护价值、科研价值、艺术价值、城市记忆的街区、建（构）筑物等人文风貌，参照历史文化街区、历史建筑进行保护。
-/

/- 限尚未获历史文化街区或历史建筑认定的人文风貌，认定状态及条文所列保护依据的认定结论作为输入。。未获上述任一认定且具备条文所列保护依据时，参照历史文化街区、历史建筑进行保护。 -/
def protectByReference (recognizedDistrict recognizedBuilding qualifiesForProtection : Bool) : Bool :=
  !recognizedDistrict && !recognizedBuilding && qualifiesForProtection

theorem recognizedBuildingOutsideReferenceRule (district qualifies : Bool) :
    protectByReference district true qualifies = false := by
  cases district <;> cases qualifies <;> rfl

example : protectByReference false false true = true := rfl
example : protectByReference false false false = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市城市景观风貌保护条例»
