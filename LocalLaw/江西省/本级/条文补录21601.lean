import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第六条（节选）　对在中医药事业中做出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_6d8b49744c72_6 : Rule :=
  ⟨"对在中医药事业中做出突出贡献的组织和个人，", "国家和本省有关规定", "给予表彰、奖励", .direct⟩
theorem rule_6d8b49744c72_6 (e : Evidence) :
    documented check_6d8b49744c72_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_6d8b49744c72_6.matter = .yes ∧
      e.identified check_6d8b49744c72_6.basis = .yes ∧ e.fits check_6d8b49744c72_6.matter check_6d8b49744c72_6.basis = .yes ∧
      condition check_6d8b49744c72_6.mode e = true ∧ e.performed check_6d8b49744c72_6.basis check_6d8b49744c72_6.action = .yes :=
  documented_iff check_6d8b49744c72_6 e
example : tests check_6d8b49744c72_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十六条（节选）　对举报有功人员，受理举报机关应按有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_a748fcf009d4_16 : Rule :=
  ⟨"对举报有功人员，受理举报机关应", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_a748fcf009d4_16 (e : Evidence) :
    documented check_a748fcf009d4_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_a748fcf009d4_16.matter = .yes ∧
      e.identified check_a748fcf009d4_16.basis = .yes ∧ e.fits check_a748fcf009d4_16.matter check_a748fcf009d4_16.basis = .yes ∧
      condition check_a748fcf009d4_16.mode e = true ∧ e.performed check_a748fcf009d4_16.basis check_a748fcf009d4_16.action = .yes :=
  documented_iff check_a748fcf009d4_16 e
example : tests check_a748fcf009d4_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十条（节选）　地方各级总工会及其所属事业单位的离休、退休人员的待遇，与国家机关或者同类事业单位的离休、退休人员同等对待，所需经费按国家有关规定解决。
明确转引的办理依据及事项
-/
def check_3d0fd4af6e80_40 : Rule :=
  ⟨"地方各级总工会及其所属事业单位的离休、退休人员的待遇，与国家机关或者同类事业单位的离休、退休人员同等对待，所需经费", "国家有关规定", "解决", .direct⟩
theorem rule_3d0fd4af6e80_40 (e : Evidence) :
    documented check_3d0fd4af6e80_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_3d0fd4af6e80_40.matter = .yes ∧
      e.identified check_3d0fd4af6e80_40.basis = .yes ∧ e.fits check_3d0fd4af6e80_40.matter check_3d0fd4af6e80_40.basis = .yes ∧
      condition check_3d0fd4af6e80_40.mode e = true ∧ e.performed check_3d0fd4af6e80_40.basis check_3d0fd4af6e80_40.action = .yes :=
  documented_iff check_3d0fd4af6e80_40 e
example : tests check_3d0fd4af6e80_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第三条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_a76189e16ff2_3 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_a76189e16ff2_3 (e : Evidence) :
    documented check_a76189e16ff2_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_a76189e16ff2_3.matter = .yes ∧
      e.identified check_a76189e16ff2_3.basis = .yes ∧ e.fits check_a76189e16ff2_3.matter check_a76189e16ff2_3.basis = .yes ∧
      condition check_a76189e16ff2_3.mode e = true ∧ e.performed check_a76189e16ff2_3.basis check_a76189e16ff2_3.action = .yes :=
  documented_iff check_a76189e16ff2_3 e
example : tests check_a76189e16ff2_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五十五条（节选）　家畜定点屠宰证书、家畜定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，参照国务院农业农村主管部门的规定执行。
参照办理的可比性及事项
-/
def check_8049c53ef6ec_55 : Rule :=
  ⟨"家畜定点屠宰证书、家畜定点屠宰标志牌以及肉品品质检验合格验讫印章和肉品品质检验合格证的式样，", "国务院农业农村主管部门的规定", "执行", .reference⟩
theorem rule_8049c53ef6ec_55 (e : Evidence) :
    documented check_8049c53ef6ec_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_8049c53ef6ec_55.matter = .yes ∧
      e.identified check_8049c53ef6ec_55.basis = .yes ∧ e.fits check_8049c53ef6ec_55.matter check_8049c53ef6ec_55.basis = .yes ∧
      condition check_8049c53ef6ec_55.mode e = true ∧ e.performed check_8049c53ef6ec_55.basis check_8049c53ef6ec_55.action = .yes :=
  documented_iff check_8049c53ef6ec_55 e
example : tests check_8049c53ef6ec_55 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
