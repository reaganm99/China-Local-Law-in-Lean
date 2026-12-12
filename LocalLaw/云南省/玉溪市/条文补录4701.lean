import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第八条（节选）　县人民政府应当在核心保护区的主要出入口设置标志牌。
层级履行核对
-/
def check_6b0a80e7f27c_8 : Rule :=
  ⟨"县人民政府", [.county], none, false, .duty, "在核心保护区的主要出入口设置标志牌"⟩
theorem rule_6b0a80e7f27c_8 (e : Evidence) :
    review check_6b0a80e7f27c_8 e = .differentLevel ↔
    (e check_6b0a80e7f27c_8).area = .yes ∧ ∃ k, (e check_6b0a80e7f27c_8).category = some k ∧
      k ∉ check_6b0a80e7f27c_8.named := other_level_iff check_6b0a80e7f27c_8 e
example : tests check_6b0a80e7f27c_8 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，对集中式饮用水水源地进行统筹规划和建设。
层级履行核对
-/
def check_db6e3f0fe175_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，对集中式饮用水水源地进行统筹规划和建设"⟩
theorem rule_db6e3f0fe175_9 (e : Evidence) :
    review check_db6e3f0fe175_9 e = .differentLevel ↔
    (e check_db6e3f0fe175_9).area = .yes ∧ ∃ k, (e check_db6e3f0fe175_9).category = some k ∧
      k ∉ check_db6e3f0fe175_9.named := other_level_iff check_db6e3f0fe175_9 e
example : tests check_db6e3f0fe175_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内革命遗址的保护工作，将革命遗址的保护纳入国民经济和社会发展规划，所需经费列入本级财政预算。
层级职责核对
-/
def check_5db6512e4cd0_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内革命遗址的保护工作，将革命遗址的保护纳入国民经济和社会发展规划，所需经费列入本级财政预算"⟩
theorem rule_5db6512e4cd0_5 (e : Evidence) :
    review check_5db6512e4cd0_5 e = .differentLevel ↔
    (e check_5db6512e4cd0_5).area = .yes ∧ ∃ k, (e check_5db6512e4cd0_5).category = some k ∧
      k ∉ check_5db6512e4cd0_5.named := other_level_iff check_5db6512e4cd0_5 e
example : tests check_5db6512e4cd0_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十七条（节选）　市、县（市、区）人民政府应当对市级、县级革命遗址设立保护标志。
层级履行核对
-/
def check_5db6512e4cd0_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对市级、县级革命遗址设立保护标志"⟩
theorem rule_5db6512e4cd0_17 (e : Evidence) :
    review check_5db6512e4cd0_17 e = .differentLevel ↔
    (e check_5db6512e4cd0_17).area = .yes ∧ ∃ k, (e check_5db6512e4cd0_17).category = some k ∧
      k ∉ check_5db6512e4cd0_17.named := other_level_iff check_5db6512e4cd0_17 e
example : tests check_5db6512e4cd0_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据革命遗址的类别、内容、规模以及周围环境的历史和现实状况等，合理划定革命遗址保护范围。
层级履行核对
-/
def check_5db6512e4cd0_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据革命遗址的类别、内容、规模以及周围环境的历史和现实状况等，合理划定革命遗址保护范围"⟩
theorem rule_5db6512e4cd0_20 (e : Evidence) :
    review check_5db6512e4cd0_20 e = .differentLevel ↔
    (e check_5db6512e4cd0_20).area = .yes ∧ ∃ k, (e check_5db6512e4cd0_20).category = some k ∧
      k ∉ check_5db6512e4cd0_20.named := other_level_iff check_5db6512e4cd0_20 e
example : tests check_5db6512e4cd0_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当整合有条件的革命遗址资源，结合旅游发展规划，加强基础设施和生态建设，发展红色旅游。
层级履行核对
-/
def check_5db6512e4cd0_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合有条件的革命遗址资源，结合旅游发展规划，加强基础设施和生态建设，发展红色旅游"⟩
theorem rule_5db6512e4cd0_33 (e : Evidence) :
    review check_5db6512e4cd0_33 e = .differentLevel ↔
    (e check_5db6512e4cd0_33).area = .yes ∧ ∃ k, (e check_5db6512e4cd0_33).category = some k ∧
      k ∉ check_5db6512e4cd0_33.named := other_level_iff check_5db6512e4cd0_33 e
example : tests check_5db6512e4cd0_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
