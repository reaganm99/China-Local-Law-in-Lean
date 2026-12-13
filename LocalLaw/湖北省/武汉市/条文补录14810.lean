import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十八条（节选）　单位或者职工对住房公积金缴存额发生争议的，由单位提供职工工资数据，经职工本人确认后，由公积金管理中心按照国家和省、市有关规定核定。
转引依据与办理记录
-/
def check_e181b4e11718_38 : Rule :=
  ⟨"单位或者职工对住房公积金缴存额发生争议的，由单位提供职工工资数据，经职工本人确认后，由公积金管理中心", "国家和省、市有关规定", "核定", .direct⟩
theorem rule_e181b4e11718_38 (e : Evidence) :
    documented check_e181b4e11718_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_e181b4e11718_38.matter = .yes ∧
      e.identified check_e181b4e11718_38.basis = .yes ∧ e.fits check_e181b4e11718_38.matter check_e181b4e11718_38.basis = .yes ∧
      condition check_e181b4e11718_38.mode e = true ∧ e.performed check_e181b4e11718_38.basis check_e181b4e11718_38.action = .yes :=
  documented_iff check_e181b4e11718_38 e
example : tests check_e181b4e11718_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十八条（节选）　在湖泊水域范围内从事污染水体的餐饮等经营活动的，违法填占湖泊、倾倒垃圾、渣土的，由水务部门按照《湖北省湖泊保护条例》等有关规定予以查处。
转引依据与办理记录
-/
def check_3af3303b7a9b_68 : Rule :=
  ⟨"在湖泊水域范围内从事污染水体的餐饮等经营活动的，违法填占湖泊、倾倒垃圾、渣土的，由水务部门", "《湖北省湖泊保护条例》等有关规定", "予以查处", .direct⟩
theorem rule_3af3303b7a9b_68 (e : Evidence) :
    documented check_3af3303b7a9b_68 e = true ↔ e.sameVersion = true ∧ e.inScope check_3af3303b7a9b_68.matter = .yes ∧
      e.identified check_3af3303b7a9b_68.basis = .yes ∧ e.fits check_3af3303b7a9b_68.matter check_3af3303b7a9b_68.basis = .yes ∧
      condition check_3af3303b7a9b_68.mode e = true ∧ e.performed check_3af3303b7a9b_68.basis check_3af3303b7a9b_68.action = .yes :=
  documented_iff check_3af3303b7a9b_68 e
example : tests check_3af3303b7a9b_68 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
