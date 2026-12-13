import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十五条（节选）　对在实施“千万工程”工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励；
明确转引的办理依据及事项
-/
def check_d8a1775960fc_15 : Rule :=
  ⟨"对在实施“千万工程”工作中做出显著成绩的单位和个人，", "国家和省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_d8a1775960fc_15 (e : Evidence) :
    documented check_d8a1775960fc_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_d8a1775960fc_15.matter = .yes ∧
      e.identified check_d8a1775960fc_15.basis = .yes ∧ e.fits check_d8a1775960fc_15.matter check_d8a1775960fc_15.basis = .yes ∧
      condition check_d8a1775960fc_15.mode e = true ∧ e.performed check_d8a1775960fc_15.basis check_d8a1775960fc_15.action = .yes :=
  documented_iff check_d8a1775960fc_15 e
example : tests check_d8a1775960fc_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第八条（节选）　土地管理部门履行土地监察职责，按国家有关规定行使检查权、调查权、制止权、行政处罚（处理）权和行政处分建议权。
明确转引的办理依据及事项
-/
def check_148161758c79_8 : Rule :=
  ⟨"土地管理部门履行土地监察职责，", "国家有关规定", "行使检查权、调查权、制止权、行政处罚（处理）权和行政处分建议权", .direct⟩
theorem rule_148161758c79_8 (e : Evidence) :
    documented check_148161758c79_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_148161758c79_8.matter = .yes ∧
      e.identified check_148161758c79_8.basis = .yes ∧ e.fits check_148161758c79_8.matter check_148161758c79_8.basis = .yes ∧
      condition check_148161758c79_8.mode e = true ∧ e.performed check_148161758c79_8.basis check_148161758c79_8.action = .yes :=
  documented_iff check_148161758c79_8 e
example : tests check_148161758c79_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_d911870738d1_4 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_d911870738d1_4 (e : Evidence) :
    documented check_d911870738d1_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_d911870738d1_4.matter = .yes ∧
      e.identified check_d911870738d1_4.basis = .yes ∧ e.fits check_d911870738d1_4.matter check_d911870738d1_4.basis = .yes ∧
      condition check_d911870738d1_4.mode e = true ∧ e.performed check_d911870738d1_4.basis check_d911870738d1_4.action = .yes :=
  documented_iff check_d911870738d1_4 e
example : tests check_d911870738d1_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第五条（节选）　交通、水利、电力等部门按国家规定负责本专业建设工程的管理工作。
明确转引的办理依据及事项
-/
def check_f1f575bc8621_5 : Rule :=
  ⟨"交通、水利、电力等部门", "国家规定", "负责本专业建设工程的管理工作", .direct⟩
theorem rule_f1f575bc8621_5 (e : Evidence) :
    documented check_f1f575bc8621_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_f1f575bc8621_5.matter = .yes ∧
      e.identified check_f1f575bc8621_5.basis = .yes ∧ e.fits check_f1f575bc8621_5.matter check_f1f575bc8621_5.basis = .yes ∧
      condition check_f1f575bc8621_5.mode e = true ∧ e.performed check_f1f575bc8621_5.basis check_f1f575bc8621_5.action = .yes :=
  documented_iff check_f1f575bc8621_5 e
example : tests check_f1f575bc8621_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十六条（节选）　对符合见义勇为奖励条件的个人，按照相关规定给予见义勇为奖励。
明确转引的办理依据及事项
-/
def check_2f95ac4c9517_36 : Rule :=
  ⟨"对符合见义勇为奖励条件的个人，", "相关规定", "给予见义勇为奖励", .direct⟩
theorem rule_2f95ac4c9517_36 (e : Evidence) :
    documented check_2f95ac4c9517_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_2f95ac4c9517_36.matter = .yes ∧
      e.identified check_2f95ac4c9517_36.basis = .yes ∧ e.fits check_2f95ac4c9517_36.matter check_2f95ac4c9517_36.basis = .yes ∧
      condition check_2f95ac4c9517_36.mode e = true ∧ e.performed check_2f95ac4c9517_36.basis check_2f95ac4c9517_36.action = .yes :=
  documented_iff check_2f95ac4c9517_36 e
example : tests check_2f95ac4c9517_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十条（节选）　1997年12月31日前已退休的职工，按国家和省规定发给基本养老金。
明确转引的办理依据及事项
-/
def check_e81b1a594a42_30 : Rule :=
  ⟨"1997年12月31日前已退休的职工，", "国家和省规定", "发给基本养老金", .direct⟩
theorem rule_e81b1a594a42_30 (e : Evidence) :
    documented check_e81b1a594a42_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_e81b1a594a42_30.matter = .yes ∧
      e.identified check_e81b1a594a42_30.basis = .yes ∧ e.fits check_e81b1a594a42_30.matter check_e81b1a594a42_30.basis = .yes ∧
      condition check_e81b1a594a42_30.mode e = true ∧ e.performed check_e81b1a594a42_30.basis check_e81b1a594a42_30.action = .yes :=
  documented_iff check_e81b1a594a42_30 e
example : tests check_e81b1a594a42_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十八条（节选）　见义勇为受伤致残或者牺牲人员的待遇，国家机关、社会团体、企业事业单位职工，按照有关工（公）伤规定办理；
明确转引的办理依据及事项
-/
def check_a218555e218d_18 : Rule :=
  ⟨"见义勇为受伤致残或者牺牲人员的待遇，国家机关、社会团体、企业事业单位职工，", "有关工（公）伤规定", "办理", .direct⟩
theorem rule_a218555e218d_18 (e : Evidence) :
    documented check_a218555e218d_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_a218555e218d_18.matter = .yes ∧
      e.identified check_a218555e218d_18.basis = .yes ∧ e.fits check_a218555e218d_18.matter check_a218555e218d_18.basis = .yes ∧
      condition check_a218555e218d_18.mode e = true ∧ e.performed check_a218555e218d_18.basis check_a218555e218d_18.action = .yes :=
  documented_iff check_a218555e218d_18 e
example : tests check_a218555e218d_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
