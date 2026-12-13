import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十三条（节选）　公民的民族成份按照国家有关规定确定。
转引依据与办理记录
-/
def check_35fdb7b54d77_33 : Rule :=
  ⟨"公民的民族成份", "国家有关规定", "确定", .direct⟩
theorem rule_35fdb7b54d77_33 (e : Evidence) :
    documented check_35fdb7b54d77_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_35fdb7b54d77_33.matter = .yes ∧
      e.identified check_35fdb7b54d77_33.basis = .yes ∧ e.fits check_35fdb7b54d77_33.matter check_35fdb7b54d77_33.basis = .yes ∧
      condition check_35fdb7b54d77_33.mode e = true ∧ e.performed check_35fdb7b54d77_33.basis check_35fdb7b54d77_33.action = .yes :=
  documented_iff check_35fdb7b54d77_33 e
example : tests check_35fdb7b54d77_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十三条（节选）　致孤儿童纳入孤儿保障体系，按照有关规定发放孤儿基本生活费。
转引依据与办理记录
-/
def check_0eed7c43ff5b_43 : Rule :=
  ⟨"致孤儿童纳入孤儿保障体系，", "有关规定", "发放孤儿基本生活费", .direct⟩
theorem rule_0eed7c43ff5b_43 (e : Evidence) :
    documented check_0eed7c43ff5b_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_0eed7c43ff5b_43.matter = .yes ∧
      e.identified check_0eed7c43ff5b_43.basis = .yes ∧ e.fits check_0eed7c43ff5b_43.matter check_0eed7c43ff5b_43.basis = .yes ∧
      condition check_0eed7c43ff5b_43.mode e = true ∧ e.performed check_0eed7c43ff5b_43.basis check_0eed7c43ff5b_43.action = .yes :=
  documented_iff check_0eed7c43ff5b_43 e
example : tests check_0eed7c43ff5b_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六条（节选）　县级以上人民政府有关部门依照法律等规定，履行生态环境保护相关职责。
转引依据与办理记录
-/
def check_99ecb89ee271_6 : Rule :=
  ⟨"县级以上人民政府有关部门", "法律等规定", "履行生态环境保护相关职责", .direct⟩
theorem rule_99ecb89ee271_6 (e : Evidence) :
    documented check_99ecb89ee271_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_99ecb89ee271_6.matter = .yes ∧
      e.identified check_99ecb89ee271_6.basis = .yes ∧ e.fits check_99ecb89ee271_6.matter check_99ecb89ee271_6.basis = .yes ∧
      condition check_99ecb89ee271_6.mode e = true ∧ e.performed check_99ecb89ee271_6.basis check_99ecb89ee271_6.action = .yes :=
  documented_iff check_99ecb89ee271_6 e
example : tests check_99ecb89ee271_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
