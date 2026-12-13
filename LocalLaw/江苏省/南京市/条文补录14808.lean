import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十五条（节选）　见义勇为致残人员符合享受工伤保险待遇条件的，按照工伤保险相关规定执行。
转引依据与办理记录
-/
def check_7f7dfbdd987e_25 : Rule :=
  ⟨"见义勇为致残人员符合享受工伤保险待遇条件的，", "工伤保险相关规定", "执行", .direct⟩
theorem rule_7f7dfbdd987e_25 (e : Evidence) :
    documented check_7f7dfbdd987e_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f7dfbdd987e_25.matter = .yes ∧
      e.identified check_7f7dfbdd987e_25.basis = .yes ∧ e.fits check_7f7dfbdd987e_25.matter check_7f7dfbdd987e_25.basis = .yes ∧
      condition check_7f7dfbdd987e_25.mode e = true ∧ e.performed check_7f7dfbdd987e_25.basis check_7f7dfbdd987e_25.action = .yes :=
  documented_iff check_7f7dfbdd987e_25 e
example : tests check_7f7dfbdd987e_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十六条（节选）　快递专用电动三轮车的管理和使用按照国家有关规定执行。
转引依据与办理记录
-/
def check_e3b6f3942ad4_26 : Rule :=
  ⟨"快递专用电动三轮车的管理和使用", "国家有关规定", "执行", .direct⟩
theorem rule_e3b6f3942ad4_26 (e : Evidence) :
    documented check_e3b6f3942ad4_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_e3b6f3942ad4_26.matter = .yes ∧
      e.identified check_e3b6f3942ad4_26.basis = .yes ∧ e.fits check_e3b6f3942ad4_26.matter check_e3b6f3942ad4_26.basis = .yes ∧
      condition check_e3b6f3942ad4_26.mode e = true ∧ e.performed check_e3b6f3942ad4_26.basis check_e3b6f3942ad4_26.action = .yes :=
  documented_iff check_e3b6f3942ad4_26 e
example : tests check_e3b6f3942ad4_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第四条（节选）　江北新区、各园区范围内防洪堤保护和管理工作，按照国家、省、市相关规定执行。
转引依据与办理记录
-/
def check_4a06e3ccb353_4 : Rule :=
  ⟨"江北新区、各园区范围内防洪堤保护和管理工作，", "国家、省、市相关规定", "执行", .direct⟩
theorem rule_4a06e3ccb353_4 (e : Evidence) :
    documented check_4a06e3ccb353_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a06e3ccb353_4.matter = .yes ∧
      e.identified check_4a06e3ccb353_4.basis = .yes ∧ e.fits check_4a06e3ccb353_4.matter check_4a06e3ccb353_4.basis = .yes ∧
      condition check_4a06e3ccb353_4.mode e = true ∧ e.performed check_4a06e3ccb353_4.basis check_4a06e3ccb353_4.action = .yes :=
  documented_iff check_4a06e3ccb353_4 e
example : tests check_4a06e3ccb353_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
