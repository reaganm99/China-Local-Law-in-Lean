import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十五条（节选）　本条例规定给予罚款处罚的具体适用额度，按照省水行政主管部门制定的行政处罚裁量标准执行。
明确转引的办理依据及事项
-/
def check_16a55e2d1ea0_35 : Rule :=
  ⟨"本条例规定给予罚款处罚的具体适用额度，", "省水行政主管部门制定的行政处罚裁量标准", "执行", .direct⟩
theorem rule_16a55e2d1ea0_35 (e : Evidence) :
    documented check_16a55e2d1ea0_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_16a55e2d1ea0_35.matter = .yes ∧
      e.identified check_16a55e2d1ea0_35.basis = .yes ∧ e.fits check_16a55e2d1ea0_35.matter check_16a55e2d1ea0_35.basis = .yes ∧
      condition check_16a55e2d1ea0_35.mode e = true ∧ e.performed check_16a55e2d1ea0_35.basis check_16a55e2d1ea0_35.action = .yes :=
  documented_iff check_16a55e2d1ea0_35 e
example : tests check_16a55e2d1ea0_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三十四条（节选）　对负有直接责任的主管人员和其他直接责任人员，按照有关规定给予行政处分。
明确转引的办理依据及事项
-/
def check_dd716b4fb974_34 : Rule :=
  ⟨"对负有直接责任的主管人员和其他直接责任人员，", "有关规定", "给予行政处分", .direct⟩
theorem rule_dd716b4fb974_34 (e : Evidence) :
    documented check_dd716b4fb974_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_dd716b4fb974_34.matter = .yes ∧
      e.identified check_dd716b4fb974_34.basis = .yes ∧ e.fits check_dd716b4fb974_34.matter check_dd716b4fb974_34.basis = .yes ∧
      condition check_dd716b4fb974_34.mode e = true ∧ e.performed check_dd716b4fb974_34.basis check_dd716b4fb974_34.action = .yes :=
  documented_iff check_dd716b4fb974_34 e
example : tests check_dd716b4fb974_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十五条（节选）　公益性未成年人活动场所的水、电、燃气、供暖等费用，按照当地居民收费标准收缴。
明确转引的办理依据及事项
-/
def check_af323d6bc0c2_25 : Rule :=
  ⟨"公益性未成年人活动场所的水、电、燃气、供暖等费用，", "当地居民收费标准", "收缴", .direct⟩
theorem rule_af323d6bc0c2_25 (e : Evidence) :
    documented check_af323d6bc0c2_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_af323d6bc0c2_25.matter = .yes ∧
      e.identified check_af323d6bc0c2_25.basis = .yes ∧ e.fits check_af323d6bc0c2_25.matter check_af323d6bc0c2_25.basis = .yes ∧
      condition check_af323d6bc0c2_25.mode e = true ∧ e.performed check_af323d6bc0c2_25.basis check_af323d6bc0c2_25.action = .yes :=
  documented_iff check_af323d6bc0c2_25 e
example : tests check_af323d6bc0c2_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第三条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用；
明确转引的办理依据及事项
-/
def check_c28e43681fd5_3 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用", .direct⟩
theorem rule_c28e43681fd5_3 (e : Evidence) :
    documented check_c28e43681fd5_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_c28e43681fd5_3.matter = .yes ∧
      e.identified check_c28e43681fd5_3.basis = .yes ∧ e.fits check_c28e43681fd5_3.matter check_c28e43681fd5_3.basis = .yes ∧
      condition check_c28e43681fd5_3.mode e = true ∧ e.performed check_c28e43681fd5_3.basis check_c28e43681fd5_3.action = .yes :=
  documented_iff check_c28e43681fd5_3 e
example : tests check_c28e43681fd5_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第六条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用；
明确转引的办理依据及事项
-/
def check_444f7ceef8f3_6 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用", .direct⟩
theorem rule_444f7ceef8f3_6 (e : Evidence) :
    documented check_444f7ceef8f3_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_444f7ceef8f3_6.matter = .yes ∧
      e.identified check_444f7ceef8f3_6.basis = .yes ∧ e.fits check_444f7ceef8f3_6.matter check_444f7ceef8f3_6.basis = .yes ∧
      condition check_444f7ceef8f3_6.mode e = true ∧ e.performed check_444f7ceef8f3_6.basis check_444f7ceef8f3_6.action = .yes :=
  documented_iff check_444f7ceef8f3_6 e
example : tests check_444f7ceef8f3_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
