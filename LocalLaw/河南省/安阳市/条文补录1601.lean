import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第七条（节选）　市、县（市、区）人民政府应当将中小学校、幼儿园规划建设实施情况纳入政府履行教育职责评价体系，
纳入或列入事项
-/
def check_1854fdbb75aa_7 : Rule := ⟨.includeIn "政府履行教育职责评价体系", "市、县（市、区）人民政府", "中小学校、幼儿园规划建设实施情况"⟩
theorem rule_1854fdbb75aa_7 (e : Evidence) :
    review check_1854fdbb75aa_7 e = .missing ↔ gap check_1854fdbb75aa_7 e :=
  gap_iff check_1854fdbb75aa_7 e
example : tests check_1854fdbb75aa_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第四条（节选）　市人民政府和林州市、龙安区人民政府应当将南海泉域水资源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fb2c2dd231f7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府和林州市、龙安区人民政府", "南海泉域水资源保护工作"⟩
theorem rule_fb2c2dd231f7_4 (e : Evidence) :
    review check_fb2c2dd231f7_4 e = .missing ↔ gap check_fb2c2dd231f7_4 e :=
  gap_iff check_fb2c2dd231f7_4 e
example : tests check_fb2c2dd231f7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第十八条（节选）　林州市、龙安区人民政府应当建立南海泉域水资源保护监督检查机制。
建立或设立事项
-/
def check_fb2c2dd231f7_18 : Rule := ⟨.establish, "林州市、龙安区人民政府", "南海泉域水资源保护监督检查机制"⟩
theorem rule_fb2c2dd231f7_18 (e : Evidence) :
    review check_fb2c2dd231f7_18 e = .missing ↔ gap check_fb2c2dd231f7_18 e :=
  gap_iff check_fb2c2dd231f7_18 e
example : tests check_fb2c2dd231f7_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第七条（节选）　市、县（市）、区人民政府应当建立健全城市更新公众参与机制，
建立与健全事项
-/
def check_5c2b80da91fe_7 : Rule := ⟨.both, "市、县（市）、区人民政府", "城市更新公众参与机制"⟩
theorem rule_5c2b80da91fe_7 (e : Evidence) :
    review check_5c2b80da91fe_7 e = .missing ↔ gap check_5c2b80da91fe_7 e :=
  gap_iff check_5c2b80da91fe_7 e
example : tests check_5c2b80da91fe_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立城市管理综合执法安全保障机制，
建立或设立事项
-/
def check_075d1a84ec31_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "城市管理综合执法安全保障机制"⟩
theorem rule_075d1a84ec31_8 (e : Evidence) :
    review check_075d1a84ec31_8 e = .missing ↔ gap check_075d1a84ec31_8 e :=
  gap_iff check_075d1a84ec31_8 e
example : tests check_075d1a84ec31_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立和完善环保信用评价制度，
建立与健全事项
-/
def check_69e1f0ff1adc_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "环保信用评价制度"⟩
theorem rule_69e1f0ff1adc_7 (e : Evidence) :
    review check_69e1f0ff1adc_7 e = .missing ↔ gap check_69e1f0ff1adc_7 e :=
  gap_iff check_69e1f0ff1adc_7 e
example : tests check_69e1f0ff1adc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第二十三条（节选）　小型生产经营场所应当制定灭火和应急疏散预案，
制定文件
-/
def check_ed58b16a7439_23 : Rule := ⟨.formulate, "小型生产经营场所", "灭火和应急疏散预案"⟩
theorem rule_ed58b16a7439_23 (e : Evidence) :
    review check_ed58b16a7439_23 e = .missing ↔ gap check_ed58b16a7439_23 e :=
  gap_iff check_ed58b16a7439_23 e
example : tests check_ed58b16a7439_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十七条（节选）　医疗保障部门应当将自愿申请且符合条件的医养结合机构内设医疗机构纳入医保定点范围。
纳入或列入事项
-/
def check_0f3e22b9d0dd_17 : Rule := ⟨.includeIn "医保定点范围", "医疗保障部门", "自愿申请且符合条件的医养结合机构内设医疗机构"⟩
theorem rule_0f3e22b9d0dd_17 (e : Evidence) :
    review check_0f3e22b9d0dd_17 e = .missing ↔ gap check_0f3e22b9d0dd_17 e :=
  gap_iff check_0f3e22b9d0dd_17 e
example : tests check_0f3e22b9d0dd_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十九条（节选）　市人民政府应当建立完善康复辅助器具服务保障体系，
建立与健全事项
-/
def check_0f3e22b9d0dd_19 : Rule := ⟨.both, "市人民政府", "康复辅助器具服务保障体系"⟩
theorem rule_0f3e22b9d0dd_19 (e : Evidence) :
    review check_0f3e22b9d0dd_19 e = .missing ↔ gap check_0f3e22b9d0dd_19 e :=
  gap_iff check_0f3e22b9d0dd_19 e
example : tests check_0f3e22b9d0dd_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十九条（节选）　市、县（市）、区人民政府民政部门应当建立居家社区养老服务从业人员诚信档案，
建立或设立事项
-/
def check_0f3e22b9d0dd_29 : Rule := ⟨.establish, "市、县（市）、区人民政府民政部门", "居家社区养老服务从业人员诚信档案"⟩
theorem rule_0f3e22b9d0dd_29 (e : Evidence) :
    review check_0f3e22b9d0dd_29 e = .missing ↔ gap check_0f3e22b9d0dd_29 e :=
  gap_iff check_0f3e22b9d0dd_29 e
example : tests check_0f3e22b9d0dd_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第五十三条（节选）　政务服务管理部门应当建立政务服务社会监督员制度，
建立或设立事项
-/
def check_d835a1b409e5_53 : Rule := ⟨.establish, "政务服务管理部门", "政务服务社会监督员制度"⟩
theorem rule_d835a1b409e5_53 (e : Evidence) :
    review check_d835a1b409e5_53 e = .missing ↔ gap check_d835a1b409e5_53 e :=
  gap_iff check_d835a1b409e5_53 e
example : tests check_d835a1b409e5_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第七条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_72fe52c6eb0c_7 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_72fe52c6eb0c_7 (e : Evidence) :
    review check_72fe52c6eb0c_7 e = .missing ↔ gap check_72fe52c6eb0c_7 e :=
  gap_iff check_72fe52c6eb0c_7 e
example : tests check_72fe52c6eb0c_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十三条（节选）　市、县（市）、区人民政府应当将物业服务纳入社会治理体系，
纳入或列入事项
-/
def check_04113739a785_13 : Rule := ⟨.includeIn "社会治理体系", "市、县（市）、区人民政府", "物业服务"⟩
theorem rule_04113739a785_13 (e : Evidence) :
    review check_04113739a785_13 e = .missing ↔ gap check_04113739a785_13 e :=
  gap_iff check_04113739a785_13 e
example : tests check_04113739a785_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十八条（节选）　市、县（市）、区人民政府及其有关部门应当建立健全重大决策社会稳定风险评估机制，
建立与健全事项
-/
def check_04113739a785_18 : Rule := ⟨.both, "市、县（市）、区人民政府及其有关部门", "重大决策社会稳定风险评估机制"⟩
theorem rule_04113739a785_18 (e : Evidence) :
    review check_04113739a785_18 e = .missing ↔ gap check_04113739a785_18 e :=
  gap_iff check_04113739a785_18 e
example : tests check_04113739a785_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
