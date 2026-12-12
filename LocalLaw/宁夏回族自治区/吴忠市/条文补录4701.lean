import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十五条（节选）　市、县级人民政府应当统一规划、合理布局城乡环境卫生设施，按照标准和规范建设覆盖城乡的垃圾收集中转和处理场所。
层级履行核对
-/
def check_0ed34c737008_35 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统一规划、合理布局城乡环境卫生设施，按照标准和规范建设覆盖城乡的垃圾收集中转和处理场所"⟩
theorem rule_0ed34c737008_35 (e : Evidence) :
    review check_0ed34c737008_35 e = .differentLevel ↔
    (e check_0ed34c737008_35).area = .yes ∧ ∃ k, (e check_0ed34c737008_35).category = some k ∧
      k ∉ check_0ed34c737008_35.named := other_level_iff check_0ed34c737008_35 e
example : tests check_0ed34c737008_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五条（节选）　市、县级人民政府应当按照实施乡村振兴战略、建设黄河流域生态保护和高质量发展先行区的要求，依据国民经济和社会发展规划、国土空间规划，统筹城乡发展，制定村庄规划实施方案，推进村庄规划工作。
层级履行核对
-/
def check_d03d68c0bed9_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照实施乡村振兴战略、建设黄河流域生态保护和高质量发展先行区的要求，依据国民经济和社会发展规划、国土空间规划，统筹城乡发展，制定村庄规划实施方案，推进村庄规划工作"⟩
theorem rule_d03d68c0bed9_5 (e : Evidence) :
    review check_d03d68c0bed9_5 e = .differentLevel ↔
    (e check_d03d68c0bed9_5).area = .yes ∧ ∃ k, (e check_d03d68c0bed9_5).category = some k ∧
      k ∉ check_d03d68c0bed9_5.named := other_level_iff check_d03d68c0bed9_5 e
example : tests check_d03d68c0bed9_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第八条（节选）　乡镇人民政府负责本行政区域内村庄规划编制和规划实施管理的具体工作，指导村民委员会开展村庄规划相关工作。
层级职责核对
-/
def check_d03d68c0bed9_8 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .assignment, "本行政区域内村庄规划编制和规划实施管理的具体工作，指导村民委员会开展村庄规划相关工作"⟩
theorem rule_d03d68c0bed9_8 (e : Evidence) :
    review check_d03d68c0bed9_8 e = .differentLevel ↔
    (e check_d03d68c0bed9_8).area = .yes ∧ ∃ k, (e check_d03d68c0bed9_8).category = some k ∧
      k ∉ check_d03d68c0bed9_8.named := other_level_iff check_d03d68c0bed9_8 e
example : tests check_d03d68c0bed9_8 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第五条（节选）　市、县级人民政府应急管理部门负责统筹应急救援力量和应急救灾物资，指导开展极端天气应急救援、灾情核查、灾害救助等工作。
层级职责核对
-/
def check_bc29fc91a236_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "应急管理部门"), false, .assignment, "统筹应急救援力量和应急救灾物资，指导开展极端天气应急救援、灾情核查、灾害救助等工作"⟩
theorem rule_bc29fc91a236_5 (e : Evidence) :
    review check_bc29fc91a236_5 e = .differentLevel ↔
    (e check_bc29fc91a236_5).area = .yes ∧ ∃ k, (e check_bc29fc91a236_5).category = some k ∧
      k ∉ check_bc29fc91a236_5.named := other_level_iff check_bc29fc91a236_5 e
example : tests check_bc29fc91a236_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十一条（节选）　市、县级人民政府住房和城乡建设部门应当依托城市运行管理平台，推动海绵城市建设信息共建共享和智慧应用。
层级履行核对
-/
def check_437c84a13893_21 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设部门"), false, .duty, "依托城市运行管理平台，推动海绵城市建设信息共建共享和智慧应用"⟩
theorem rule_437c84a13893_21 (e : Evidence) :
    review check_437c84a13893_21 e = .differentLevel ↔
    (e check_437c84a13893_21).area = .yes ∧ ∃ k, (e check_437c84a13893_21).category = some k ∧
      k ∉ check_437c84a13893_21.named := other_level_iff check_437c84a13893_21 e
example : tests check_437c84a13893_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第五条（节选）　市、县级人民政府应当将红色文化遗址保护列为公共文化设施建设的重要内容，纳入国民经济和社会发展规划，通过保护、利用红色文化遗址资源，发挥资政育人作用，促进经济社会文化发展。
层级履行核对
-/
def check_7dbe70dc532a_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将红色文化遗址保护列为公共文化设施建设的重要内容，纳入国民经济和社会发展规划，通过保护、利用红色文化遗址资源，发挥资政育人作用，促进经济社会文化发展"⟩
theorem rule_7dbe70dc532a_5 (e : Evidence) :
    review check_7dbe70dc532a_5 e = .differentLevel ↔
    (e check_7dbe70dc532a_5).area = .yes ∧ ∃ k, (e check_7dbe70dc532a_5).category = some k ∧
      k ∉ check_7dbe70dc532a_5.named := other_level_iff check_7dbe70dc532a_5 e
example : tests check_7dbe70dc532a_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
