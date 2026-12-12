import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第四条（节选）　市、旗县区人民政府农牧主管部门负责小米产业发展的统筹协调、指导服务和监督检查工作。
直接负责事项
-/
def check_d2e50ce4c58f_4 : Rule := ⟨.direct, "市、旗县区人民政府农牧主管部门", "小米产业发展的统筹协调、指导服务和监督检查工作"⟩
theorem rule_d2e50ce4c58f_4 (x : Record) :
    assess check_d2e50ce4c58f_4 x = .missing ↔
      x.inScope check_d2e50ce4c58f_4.office check_d2e50ce4c58f_4.matter = .yes ∧
      allocation check_d2e50ce4c58f_4 x = .yes ∧ x.performed check_d2e50ce4c58f_4.office check_d2e50ce4c58f_4.matter = .no :=
  missing_iff _ _
example : tests check_d2e50ce4c58f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第六条（节选）　市、旗县区人民政府公安机关交通管理部门负责电动车登记、道路通行、车辆道路停放管理；
直接负责事项
-/
def check_0519e3739ad1_6 : Rule := ⟨.direct, "市、旗县区人民政府公安机关交通管理部门", "电动车登记、道路通行、车辆道路停放管理"⟩
theorem rule_0519e3739ad1_6 (x : Record) :
    assess check_0519e3739ad1_6 x = .missing ↔
      x.inScope check_0519e3739ad1_6.office check_0519e3739ad1_6.matter = .yes ∧
      allocation check_0519e3739ad1_6 x = .yes ∧ x.performed check_0519e3739ad1_6.office check_0519e3739ad1_6.matter = .no :=
  missing_iff _ _
example : tests check_0519e3739ad1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第六条（节选）　市人民政府负责统筹解决红山文化遗址群保护、管理和利用中的重大事项。
直接负责事项
-/
def check_5bf3dd6a2f04_6 : Rule := ⟨.direct, "市人民政府", "统筹解决红山文化遗址群保护、管理和利用中的重大事项"⟩
theorem rule_5bf3dd6a2f04_6 (x : Record) :
    assess check_5bf3dd6a2f04_6 x = .missing ↔
      x.inScope check_5bf3dd6a2f04_6.office check_5bf3dd6a2f04_6.matter = .yes ∧
      allocation check_5bf3dd6a2f04_6 x = .yes ∧ x.performed check_5bf3dd6a2f04_6.office check_5bf3dd6a2f04_6.matter = .no :=
  missing_iff _ _
example : tests check_5bf3dd6a2f04_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第五条（节选）　林业草原主管部门负责野外防火的监督管理和依法查处违规野外用火行为；
直接负责事项
-/
def check_467676a4929c_5 : Rule := ⟨.direct, "林业草原主管部门", "野外防火的监督管理和依法查处违规野外用火行为"⟩
theorem rule_467676a4929c_5 (x : Record) :
    assess check_467676a4929c_5 x = .missing ↔
      x.inScope check_467676a4929c_5.office check_467676a4929c_5.matter = .yes ∧
      allocation check_467676a4929c_5 x = .yes ∧ x.performed check_467676a4929c_5.office check_467676a4929c_5.matter = .no :=
  missing_iff _ _
example : tests check_467676a4929c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第五条（节选）　市人民政府文物主管部门负责本市行政区域内长城保护工作的指导和监督管理。
直接负责事项
-/
def check_f87695877851_5 : Rule := ⟨.direct, "市人民政府文物主管部门", "本市行政区域内长城保护工作的指导和监督管理"⟩
theorem rule_f87695877851_5 (x : Record) :
    assess check_f87695877851_5 x = .missing ↔
      x.inScope check_f87695877851_5.office check_f87695877851_5.matter = .yes ∧
      allocation check_f87695877851_5 x = .yes ∧ x.performed check_f87695877851_5.office check_f87695877851_5.matter = .no :=
  missing_iff _ _
example : tests check_f87695877851_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
