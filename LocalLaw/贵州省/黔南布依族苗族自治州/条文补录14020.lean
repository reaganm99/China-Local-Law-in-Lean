import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第六条（节选）　县级以上人民政府林业行政主管部门负责本行政区域内天然林的保护管理、监督工作。
直接负责事项
-/
def check_10e42e71b973_6 : Rule := ⟨.direct, "县级以上人民政府林业行政主管部门", "本行政区域内天然林的保护管理、监督工作"⟩
theorem rule_10e42e71b973_6 (x : Record) :
    assess check_10e42e71b973_6 x = .missing ↔
      x.inScope check_10e42e71b973_6.office check_10e42e71b973_6.matter = .yes ∧
      allocation check_10e42e71b973_6 x = .yes ∧ x.performed check_10e42e71b973_6.office check_10e42e71b973_6.matter = .no :=
  missing_iff _ _
example : tests check_10e42e71b973_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
