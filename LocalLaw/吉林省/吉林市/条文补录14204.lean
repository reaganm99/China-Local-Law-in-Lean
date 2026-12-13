import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十条（节选）　市人民代表大会会议选举市人民代表大会常务委员会组成人员，选举市长、副市长，选举市监察委员会主任，选举市中级人民法院院长，选举市人民检察院检察长，选举本市出席省人民代表大会代表，通过市人民代表大会各专门委员会组成人员，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定进行。
转引依据与办理记录
-/
def check_f5f90def05f0_30 : Rule :=
  ⟨"市人民代表大会会议选举市人民代表大会常务委员会组成人员，选举市长、副市长，选举市监察委员会主任，选举市中级人民法院院长，选举市人民检察院检察长，选举本市出席省人民代表大会代表，通过市人民代表大会各专门委员会组成人员，", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "进行", .direct⟩
theorem rule_f5f90def05f0_30 (e : Evidence) :
    documented check_f5f90def05f0_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5f90def05f0_30.matter = .yes ∧
      e.identified check_f5f90def05f0_30.basis = .yes ∧ e.fits check_f5f90def05f0_30.matter check_f5f90def05f0_30.basis = .yes ∧
      condition check_f5f90def05f0_30.mode e = true ∧ e.performed check_f5f90def05f0_30.basis check_f5f90def05f0_30.action = .yes :=
  documented_iff check_f5f90def05f0_30 e
example : tests check_f5f90def05f0_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十一条（节选）　业主、业主大会按照《中华人民共和国物权法》、《物业管理条例》的规定，享有权利，承担义务。
转引依据与办理记录
-/
def check_eb7a7c354e0f_11 : Rule :=
  ⟨"业主、业主大会", "《中华人民共和国物权法》、《物业管理条例》的规定", "享有权利，承担义务", .direct⟩
theorem rule_eb7a7c354e0f_11 (e : Evidence) :
    documented check_eb7a7c354e0f_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb7a7c354e0f_11.matter = .yes ∧
      e.identified check_eb7a7c354e0f_11.basis = .yes ∧ e.fits check_eb7a7c354e0f_11.matter check_eb7a7c354e0f_11.basis = .yes ∧
      condition check_eb7a7c354e0f_11.mode e = true ∧ e.performed check_eb7a7c354e0f_11.basis check_eb7a7c354e0f_11.action = .yes :=
  documented_iff check_eb7a7c354e0f_11 e
example : tests check_eb7a7c354e0f_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
