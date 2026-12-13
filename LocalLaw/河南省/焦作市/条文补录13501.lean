import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四十四条（节选）　本市行政区域内经批准设立的其他教育培训机构、托管机构的安全管理工作，参照本条例执行。
参照依据与可比性记录
-/
def check_f3cca04da104_44 : Rule :=
  ⟨"本市行政区域内经批准设立的其他教育培训机构、托管机构的安全管理工作，", "本条例", "执行", .reference⟩
theorem rule_f3cca04da104_44 (e : Evidence) :
    documented check_f3cca04da104_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3cca04da104_44.matter = .yes ∧
      e.identified check_f3cca04da104_44.basis = .yes ∧ e.fits check_f3cca04da104_44.matter check_f3cca04da104_44.basis = .yes ∧
      condition check_f3cca04da104_44.mode e = true ∧ e.performed check_f3cca04da104_44.basis check_f3cca04da104_44.action = .yes :=
  documented_iff check_f3cca04da104_44 e
example : tests check_f3cca04da104_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第四十一条（节选）　本市城市规划区、县（市）人民政府所在地规划区外，由城市绿化行政主管部门或者有关单位负责的公园等公共绿地的绿化管理，参照本条例执行。
参照依据与可比性记录
-/
def check_49d37d16ddd2_41 : Rule :=
  ⟨"本市城市规划区、县（市）人民政府所在地规划区外，由城市绿化行政主管部门或者有关单位负责的公园等公共绿地的绿化管理，", "本条例", "执行", .reference⟩
theorem rule_49d37d16ddd2_41 (e : Evidence) :
    documented check_49d37d16ddd2_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_49d37d16ddd2_41.matter = .yes ∧
      e.identified check_49d37d16ddd2_41.basis = .yes ∧ e.fits check_49d37d16ddd2_41.matter check_49d37d16ddd2_41.basis = .yes ∧
      condition check_49d37d16ddd2_41.mode e = true ∧ e.performed check_49d37d16ddd2_41.basis check_49d37d16ddd2_41.action = .yes :=
  documented_iff check_49d37d16ddd2_41 e
example : tests check_49d37d16ddd2_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
