import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十六条（节选）　省人民代表大会财政经济委员会根据代表团的审查意见，对全省国民经济和社会发展计划草案及计划执行情况报告，省本级总预算草案和上年度省本级总预算执行情况报告进行审查，向主席团提出审查结果的报告。
转引依据与办理记录
-/
def check_c00bf9c04d49_36 : Rule :=
  ⟨"省人民代表大会财政经济委员会", "代表团的审查意见", "对全省国民经济和社会发展计划草案及计划执行情况报告，省本级总预算草案和上年度省本级总预算执行情况报告进行审查，向主席团提出审查结果的报告", .direct⟩
theorem rule_c00bf9c04d49_36 (e : Evidence) :
    documented check_c00bf9c04d49_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_c00bf9c04d49_36.matter = .yes ∧
      e.identified check_c00bf9c04d49_36.basis = .yes ∧ e.fits check_c00bf9c04d49_36.matter check_c00bf9c04d49_36.basis = .yes ∧
      condition check_c00bf9c04d49_36.mode e = true ∧ e.performed check_c00bf9c04d49_36.basis check_c00bf9c04d49_36.action = .yes :=
  documented_iff check_c00bf9c04d49_36 e
example : tests check_c00bf9c04d49_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十六条（节选）　企业女职工委员会依照法律、法规以及其他有关女职工特殊保护的规定，维护女职工经期、孕期、产期、哺乳期和更年期的特殊权益。
转引依据与办理记录
-/
def check_12f2dd1ceadb_36 : Rule :=
  ⟨"企业女职工委员会", "法律、法规以及其他有关女职工特殊保护的规定", "维护女职工经期、孕期、产期、哺乳期和更年期的特殊权益", .direct⟩
theorem rule_12f2dd1ceadb_36 (e : Evidence) :
    documented check_12f2dd1ceadb_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_12f2dd1ceadb_36.matter = .yes ∧
      e.identified check_12f2dd1ceadb_36.basis = .yes ∧ e.fits check_12f2dd1ceadb_36.matter check_12f2dd1ceadb_36.basis = .yes ∧
      condition check_12f2dd1ceadb_36.mode e = true ∧ e.performed check_12f2dd1ceadb_36.basis check_12f2dd1ceadb_36.action = .yes :=
  documented_iff check_12f2dd1ceadb_36 e
example : tests check_12f2dd1ceadb_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第九条（节选）　农用地土壤环境质量发生变化，需要对农用地分类进行调整的，应当按照前款规定的程序办理。
转引依据与办理记录
-/
def check_9daca2d18a89_9 : Rule :=
  ⟨"农用地土壤环境质量发生变化，需要对农用地分类进行调整的，应当", "前款规定的程序", "办理", .direct⟩
theorem rule_9daca2d18a89_9 (e : Evidence) :
    documented check_9daca2d18a89_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_9daca2d18a89_9.matter = .yes ∧
      e.identified check_9daca2d18a89_9.basis = .yes ∧ e.fits check_9daca2d18a89_9.matter check_9daca2d18a89_9.basis = .yes ∧
      condition check_9daca2d18a89_9.mode e = true ∧ e.performed check_9daca2d18a89_9.basis check_9daca2d18a89_9.action = .yes :=
  documented_iff check_9daca2d18a89_9 e
example : tests check_9daca2d18a89_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第四十一条（节选）　乡（镇）人民代表大会代表建议、批评和意见的办理工作，参照本规定执行。
参照依据与可比性记录
-/
def check_69e05ddb7c53_41 : Rule :=
  ⟨"乡（镇）人民代表大会代表建议、批评和意见的办理工作，", "本规定", "执行", .reference⟩
theorem rule_69e05ddb7c53_41 (e : Evidence) :
    documented check_69e05ddb7c53_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_69e05ddb7c53_41.matter = .yes ∧
      e.identified check_69e05ddb7c53_41.basis = .yes ∧ e.fits check_69e05ddb7c53_41.matter check_69e05ddb7c53_41.basis = .yes ∧
      condition check_69e05ddb7c53_41.mode e = true ∧ e.performed check_69e05ddb7c53_41.basis check_69e05ddb7c53_41.action = .yes :=
  documented_iff check_69e05ddb7c53_41 e
example : tests check_69e05ddb7c53_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十一条（节选）　民办学校行业自律组织依照其章程，开展民办学校之间的业务交流与合作，加强民办学校行业自律制度建设，促进民办学校依法规范办学。
转引依据与办理记录
-/
def check_f367c1328ca0_31 : Rule :=
  ⟨"民办学校行业自律组织", "其章程", "开展民办学校之间的业务交流与合作，加强民办学校行业自律制度建设，促进民办学校依法规范办学", .direct⟩
theorem rule_f367c1328ca0_31 (e : Evidence) :
    documented check_f367c1328ca0_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_f367c1328ca0_31.matter = .yes ∧
      e.identified check_f367c1328ca0_31.basis = .yes ∧ e.fits check_f367c1328ca0_31.matter check_f367c1328ca0_31.basis = .yes ∧
      condition check_f367c1328ca0_31.mode e = true ∧ e.performed check_f367c1328ca0_31.basis check_f367c1328ca0_31.action = .yes :=
  documented_iff check_f367c1328ca0_31 e
example : tests check_f367c1328ca0_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
