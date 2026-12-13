import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十六条（节选）　人大常委会开展规范性文件备案审查、质询、组织特定问题调查、审议和决定撤职案的程序和要求，依照《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规执行。
转引依据与办理记录
-/
def check_f88e84215aea_46 : Rule :=
  ⟨"人大常委会开展规范性文件备案审查、质询、组织特定问题调查、审议和决定撤职案的程序和要求，", "《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规", "执行", .direct⟩
theorem rule_f88e84215aea_46 (e : Evidence) :
    documented check_f88e84215aea_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_f88e84215aea_46.matter = .yes ∧
      e.identified check_f88e84215aea_46.basis = .yes ∧ e.fits check_f88e84215aea_46.matter check_f88e84215aea_46.basis = .yes ∧
      condition check_f88e84215aea_46.mode e = true ∧ e.performed check_f88e84215aea_46.basis check_f88e84215aea_46.action = .yes :=
  documented_iff check_f88e84215aea_46 e
example : tests check_f88e84215aea_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第四条（节选）　村民委员会在党的基层组织的领导下行使职权，依照宪法、法律和法规，开展自治活动、直接行使民主权利。
转引依据与办理记录
-/
def check_d25459ebc595_4 : Rule :=
  ⟨"村民委员会在党的基层组织的领导下行使职权，", "宪法、法律和法规", "开展自治活动、直接行使民主权利", .direct⟩
theorem rule_d25459ebc595_4 (e : Evidence) :
    documented check_d25459ebc595_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_d25459ebc595_4.matter = .yes ∧
      e.identified check_d25459ebc595_4.basis = .yes ∧ e.fits check_d25459ebc595_4.matter check_d25459ebc595_4.basis = .yes ∧
      condition check_d25459ebc595_4.mode e = true ∧ e.performed check_d25459ebc595_4.basis check_d25459ebc595_4.action = .yes :=
  documented_iff check_d25459ebc595_4 e
example : tests check_d25459ebc595_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十七条（节选）　矿山企业依照《矿山安全法》维护职工的合法权益，组织职工对本企业安全工作进行监督。
转引依据与办理记录
-/
def check_6dd67b2d6b66_27 : Rule :=
  ⟨"矿山企业", "《矿山安全法》", "维护职工的合法权益，组织职工对本企业安全工作进行监督", .direct⟩
theorem rule_6dd67b2d6b66_27 (e : Evidence) :
    documented check_6dd67b2d6b66_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_6dd67b2d6b66_27.matter = .yes ∧
      e.identified check_6dd67b2d6b66_27.basis = .yes ∧ e.fits check_6dd67b2d6b66_27.matter check_6dd67b2d6b66_27.basis = .yes ∧
      condition check_6dd67b2d6b66_27.mode e = true ∧ e.performed check_6dd67b2d6b66_27.basis check_6dd67b2d6b66_27.action = .yes :=
  documented_iff check_6dd67b2d6b66_27 e
example : tests check_6dd67b2d6b66_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十五条（节选）　对见义勇为死亡人员，凡符合烈士评定条件的，依法评定为烈士，其家属按照《烈士褒扬条例》享受相关待遇。
转引依据与办理记录
-/
def check_9964549933cd_35 : Rule :=
  ⟨"对见义勇为死亡人员，凡符合烈士评定条件的，依法评定为烈士，其家属", "《烈士褒扬条例》", "享受相关待遇", .direct⟩
theorem rule_9964549933cd_35 (e : Evidence) :
    documented check_9964549933cd_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_9964549933cd_35.matter = .yes ∧
      e.identified check_9964549933cd_35.basis = .yes ∧ e.fits check_9964549933cd_35.matter check_9964549933cd_35.basis = .yes ∧
      condition check_9964549933cd_35.mode e = true ∧ e.performed check_9964549933cd_35.basis check_9964549933cd_35.action = .yes :=
  documented_iff check_9964549933cd_35 e
example : tests check_9964549933cd_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
