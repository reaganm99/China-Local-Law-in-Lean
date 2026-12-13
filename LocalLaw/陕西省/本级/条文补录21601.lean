import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_30bb1f1dd100_4 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_30bb1f1dd100_4 (e : Evidence) :
    documented check_30bb1f1dd100_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_30bb1f1dd100_4.matter = .yes ∧
      e.identified check_30bb1f1dd100_4.basis = .yes ∧ e.fits check_30bb1f1dd100_4.matter check_30bb1f1dd100_4.basis = .yes ∧
      condition check_30bb1f1dd100_4.mode e = true ∧ e.performed check_30bb1f1dd100_4.basis check_30bb1f1dd100_4.action = .yes :=
  documented_iff check_30bb1f1dd100_4 e
example : tests check_30bb1f1dd100_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十一条（节选）　未成年人犯罪的记录，接受专门教育、专门矫治教育的记录，以及被行政处罚、采取刑事强制措施和不起诉的记录，按照国家规定依法封存。
明确转引的办理依据及事项
-/
def check_77f92a76a749_31 : Rule :=
  ⟨"未成年人犯罪的记录，接受专门教育、专门矫治教育的记录，以及被行政处罚、采取刑事强制措施和不起诉的记录，", "国家规定", "依法封存", .direct⟩
theorem rule_77f92a76a749_31 (e : Evidence) :
    documented check_77f92a76a749_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_77f92a76a749_31.matter = .yes ∧
      e.identified check_77f92a76a749_31.basis = .yes ∧ e.fits check_77f92a76a749_31.matter check_77f92a76a749_31.basis = .yes ∧
      condition check_77f92a76a749_31.mode e = true ∧ e.performed check_77f92a76a749_31.basis check_77f92a76a749_31.action = .yes :=
  documented_iff check_77f92a76a749_31 e
example : tests check_77f92a76a749_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第九条（节选）　集体、个人和其他组织投资、合资兴建的水工程，其管理职责，参照上款规定执行。
参照办理的可比性及事项
-/
def check_7b5cea3799a4_9 : Rule :=
  ⟨"集体、个人和其他组织投资、合资兴建的水工程，其管理职责，", "上款规定", "执行", .reference⟩
theorem rule_7b5cea3799a4_9 (e : Evidence) :
    documented check_7b5cea3799a4_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_7b5cea3799a4_9.matter = .yes ∧
      e.identified check_7b5cea3799a4_9.basis = .yes ∧ e.fits check_7b5cea3799a4_9.matter check_7b5cea3799a4_9.basis = .yes ∧
      condition check_7b5cea3799a4_9.mode e = true ∧ e.performed check_7b5cea3799a4_9.basis check_7b5cea3799a4_9.action = .yes :=
  documented_iff check_7b5cea3799a4_9 e
example : tests check_7b5cea3799a4_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
