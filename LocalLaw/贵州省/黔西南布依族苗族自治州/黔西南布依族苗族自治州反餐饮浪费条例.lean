import Std

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州反餐饮浪费条例»

/- 原文
第十七条　违反本条例第八条第一款第三项规定，餐饮服务经营者未主动对消费者进行防止食品浪费提示提醒的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告。
违反本条例第八条第二款规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
-/

/- 第二款。经营者诱导或误导消费者超量点餐并造成明显浪费时责令改正、给予警告；拒不改正时另处罚款。 -/
def article17Fine (induced misled excessive obviousWaste refused : Bool) (yuan : Nat) : Prop :=
  (induced || misled) = true ∧ excessive = true ∧ obviousWaste = true ∧
    refused = true ∧ 1000 ≤ yuan ∧ yuan ≤ 10000

theorem article17FineEndpoints (induced misled : Bool) (h : (induced || misled) = true) :
    article17Fine induced misled true true true 1000 ∧
    article17Fine induced misled true true true 10000 := by
  exact ⟨⟨h, rfl, rfl, rfl, by decide, by decide⟩,
    ⟨h, rfl, rfl, rfl, by decide, by decide⟩⟩

example : article17Fine false true true true true 5000 := by
  unfold article17Fine
  decide

example : ¬ article17Fine true false true true false 5000 := by
  unfold article17Fine
  decide

/- 原文
第十八条　违反本条例第十条规定，设有食堂的单位未制定或者未实施防止食品浪费措施的，由县级以上人民政府指定的部门责令改正，给予警告。
-/

/- 全文。设有食堂的单位未制定或未实施防浪费措施，由指定部门责令改正并给予警告。 -/
def article18CorrectionAndWarning (hasCanteen formulated implemented : Bool) : Bool :=
  hasCanteen && (!formulated || !implemented)

theorem article18FailureToImplement (formulated : Bool) :
    article18CorrectionAndWarning true formulated false = true := by
  cases formulated <;> rfl

example : article18CorrectionAndWarning true false true = true := rfl
example : article18CorrectionAndWarning true true true = false := rfl

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州反餐饮浪费条例»
