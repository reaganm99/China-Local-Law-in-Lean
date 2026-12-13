import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十条（节选）　申报传统村落，应当按照国家、省、州、县（市）规定的程序提出申请，并向有关机关报请批准和认定。
转引依据与办理记录
-/
def check_7bc50d582a7c_10 : Rule :=
  ⟨"申报传统村落，应当", "国家、省、州、县（市）规定的程序", "提出申请，并向有关机关报请批准和认定", .direct⟩
theorem rule_7bc50d582a7c_10 (e : Evidence) :
    documented check_7bc50d582a7c_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_7bc50d582a7c_10.matter = .yes ∧
      e.identified check_7bc50d582a7c_10.basis = .yes ∧ e.fits check_7bc50d582a7c_10.matter check_7bc50d582a7c_10.basis = .yes ∧
      condition check_7bc50d582a7c_10.mode e = true ∧ e.performed check_7bc50d582a7c_10.basis check_7bc50d582a7c_10.action = .yes :=
  documented_iff check_7bc50d582a7c_10 e
example : tests check_7bc50d582a7c_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十一条（节选）　传统村落经批准公布之日起一年内，所在地县（市）人民政府应当编制完成传统村落保护发展规划，并依照法定程序报请批准。
转引依据与办理记录
-/
def check_7bc50d582a7c_11 : Rule :=
  ⟨"传统村落经批准公布之日起一年内，所在地县（市）人民政府应当编制完成传统村落保护发展规划，并", "法定程序", "报请批准", .direct⟩
theorem rule_7bc50d582a7c_11 (e : Evidence) :
    documented check_7bc50d582a7c_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_7bc50d582a7c_11.matter = .yes ∧
      e.identified check_7bc50d582a7c_11.basis = .yes ∧ e.fits check_7bc50d582a7c_11.matter check_7bc50d582a7c_11.basis = .yes ∧
      condition check_7bc50d582a7c_11.mode e = true ∧ e.performed check_7bc50d582a7c_11.basis check_7bc50d582a7c_11.action = .yes :=
  documented_iff check_7bc50d582a7c_11 e
example : tests check_7bc50d582a7c_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十五条（节选）　确需修改的，应当按照规划制定程序办理。
转引依据与办理记录
-/
def check_7bc50d582a7c_15 : Rule :=
  ⟨"确需修改的，应当", "规划制定程序", "办理", .direct⟩
theorem rule_7bc50d582a7c_15 (e : Evidence) :
    documented check_7bc50d582a7c_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_7bc50d582a7c_15.matter = .yes ∧
      e.identified check_7bc50d582a7c_15.basis = .yes ∧ e.fits check_7bc50d582a7c_15.matter check_7bc50d582a7c_15.basis = .yes ∧
      condition check_7bc50d582a7c_15.mode e = true ∧ e.performed check_7bc50d582a7c_15.basis check_7bc50d582a7c_15.action = .yes :=
  documented_iff check_7bc50d582a7c_15 e
example : tests check_7bc50d582a7c_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第九条（节选）　历史文化名城及其所含的名镇、名村、街区等保护规划，按照有关规定的权限、程序和要求组织编制、论证、评估、报批和公布。
转引依据与办理记录
-/
def check_a2c899b65792_9 : Rule :=
  ⟨"历史文化名城及其所含的名镇、名村、街区等保护规划，", "有关规定的权限、程序和要求", "组织编制、论证、评估、报批和公布", .direct⟩
theorem rule_a2c899b65792_9 (e : Evidence) :
    documented check_a2c899b65792_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_a2c899b65792_9.matter = .yes ∧
      e.identified check_a2c899b65792_9.basis = .yes ∧ e.fits check_a2c899b65792_9.matter check_a2c899b65792_9.basis = .yes ∧
      condition check_a2c899b65792_9.mode e = true ∧ e.performed check_a2c899b65792_9.basis check_a2c899b65792_9.action = .yes :=
  documented_iff check_a2c899b65792_9 e
example : tests check_a2c899b65792_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十条（节选）　自治州、县（市）人民政府应当对在非物质文化遗产保护工作中做出显著贡献的组织和个人依照有关规定予以表彰、奖励。
转引依据与办理记录
-/
def check_dd80a416f643_10 : Rule :=
  ⟨"自治州、县（市）人民政府应当对在非物质文化遗产保护工作中做出显著贡献的组织和个人", "有关规定", "予以表彰、奖励", .direct⟩
theorem rule_dd80a416f643_10 (e : Evidence) :
    documented check_dd80a416f643_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_dd80a416f643_10.matter = .yes ∧
      e.identified check_dd80a416f643_10.basis = .yes ∧ e.fits check_dd80a416f643_10.matter check_dd80a416f643_10.basis = .yes ∧
      condition check_dd80a416f643_10.mode e = true ∧ e.performed check_dd80a416f643_10.basis check_dd80a416f643_10.action = .yes :=
  documented_iff check_dd80a416f643_10 e
example : tests check_dd80a416f643_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
