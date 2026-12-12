import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二十二条（节选）　县（市、区）人民政府应当持续推进农村生活垃圾源头分类减量和资源化利用，因地制宜推进农村生活垃圾分类处理，建立健全户分类、村收集、乡（镇）转运、县（市、区）处理为主的农村生活垃圾收运处置体系。
层级履行核对
-/
def check_6b618fdf92f3_22 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "持续推进农村生活垃圾源头分类减量和资源化利用，因地制宜推进农村生活垃圾分类处理，建立健全户分类、村收集、乡（镇）转运、县（市、区）处理为主的农村生活垃圾收运处置体系"⟩
theorem rule_6b618fdf92f3_22 (e : Evidence) :
    review check_6b618fdf92f3_22 e = .differentLevel ↔
    (e check_6b618fdf92f3_22).area = .yes ∧ ∃ k, (e check_6b618fdf92f3_22).category = some k ∧
      k ∉ check_6b618fdf92f3_22.named := other_level_iff check_6b618fdf92f3_22 e
example : tests check_6b618fdf92f3_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二十七条（节选）　县（市、区）人民政府应当以污水减量化、分类就地处理、循环利用为导向，健全农村生活污水治理机制，明确重点区域，因地制宜实施治理管控，强化建设运维管理，统筹农村生活污水治理和农村水生态环境改善。
层级履行核对
-/
def check_6b618fdf92f3_27 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "以污水减量化、分类就地处理、循环利用为导向，健全农村生活污水治理机制，明确重点区域，因地制宜实施治理管控，强化建设运维管理，统筹农村生活污水治理和农村水生态环境改善"⟩
theorem rule_6b618fdf92f3_27 (e : Evidence) :
    review check_6b618fdf92f3_27 e = .differentLevel ↔
    (e check_6b618fdf92f3_27).area = .yes ∧ ∃ k, (e check_6b618fdf92f3_27).category = some k ∧
      k ∉ check_6b618fdf92f3_27.named := other_level_iff check_6b618fdf92f3_27 e
example : tests check_6b618fdf92f3_27 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十九条（节选）　县（市、区）人民政府住房城乡建设主管部门应当编制符合地域文化特质、体现村庄整体风貌、实用性强的农村住房设计通用图集，无偿供村民选用，并根据实际需要提供适当的修改服务。
层级履行核对
-/
def check_6b618fdf92f3_39 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "住房城乡建设主管部门"), false, .duty, "编制符合地域文化特质、体现村庄整体风貌、实用性强的农村住房设计通用图集，无偿供村民选用，并根据实际需要提供适当的修改服务"⟩
theorem rule_6b618fdf92f3_39 (e : Evidence) :
    review check_6b618fdf92f3_39 e = .differentLevel ↔
    (e check_6b618fdf92f3_39).area = .yes ∧ ∃ k, (e check_6b618fdf92f3_39).category = some k ∧
      k ∉ check_6b618fdf92f3_39.named := other_level_iff check_6b618fdf92f3_39 e
example : tests check_6b618fdf92f3_39 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内历史文化遗址保护工作，将历史文化遗址保护依法纳入国土空间规划以及相关专项规划，并统筹制定政策措施，解决历史文化遗址保护和利用工作中的重大问题。
层级职责核对
-/
def check_c2bddb678f07_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化遗址保护工作，将历史文化遗址保护依法纳入国土空间规划以及相关专项规划，并统筹制定政策措施，解决历史文化遗址保护和利用工作中的重大问题"⟩
theorem rule_c2bddb678f07_4 (e : Evidence) :
    review check_c2bddb678f07_4 e = .differentLevel ↔
    (e check_c2bddb678f07_4).area = .yes ∧ ∃ k, (e check_c2bddb678f07_4).category = some k ∧
      k ∉ check_c2bddb678f07_4.named := other_level_iff check_c2bddb678f07_4 e
example : tests check_c2bddb678f07_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第七条（节选）　市、县（市、区）人民政府应当对历史文化遗址保护工作给予经费保障，将保护资金列入同级预算。
层级履行核对
-/
def check_c2bddb678f07_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对历史文化遗址保护工作给予经费保障，将保护资金列入同级预算"⟩
theorem rule_c2bddb678f07_7 (e : Evidence) :
    review check_c2bddb678f07_7 e = .differentLevel ↔
    (e check_c2bddb678f07_7).area = .yes ∧ ∃ k, (e check_c2bddb678f07_7).category = some k ∧
      k ∉ check_c2bddb678f07_7.named := other_level_iff check_c2bddb678f07_7 e
example : tests check_c2bddb678f07_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门应当结合实际，持续治理不文明行为，形成崇尚文明的良好风尚。
层级履行核对
-/
def check_b44bda08991f_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "结合实际，持续治理不文明行为，形成崇尚文明的良好风尚"⟩
theorem rule_b44bda08991f_24 (e : Evidence) :
    review check_b44bda08991f_24 e = .differentLevel ↔
    (e check_b44bda08991f_24).area = .yes ∧ ∃ k, (e check_b44bda08991f_24).category = some k ∧
      k ∉ check_b44bda08991f_24.named := other_level_iff check_b44bda08991f_24 e
example : tests check_b44bda08991f_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十二条（节选）　市、县（市）人民政府住房城乡建设主管部门应当每五年委托第三方评估机构对保障性住房物业服务和前期物业服务等级标准以及相应的基准价与浮动幅度进行评估。
层级履行核对
-/
def check_f64256987074_22 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "住房城乡建设主管部门"), false, .duty, "每五年委托第三方评估机构对保障性住房物业服务和前期物业服务等级标准以及相应的基准价与浮动幅度进行评估"⟩
theorem rule_f64256987074_22 (e : Evidence) :
    review check_f64256987074_22 e = .differentLevel ↔
    (e check_f64256987074_22).area = .yes ∧ ∃ k, (e check_f64256987074_22).category = some k ∧
      k ∉ check_f64256987074_22.named := other_level_iff check_f64256987074_22 e
example : tests check_f64256987074_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第八条（节选）　县（市、区）人民政府应当依法划定社区，并根据城镇化进程和社区治理工作的需要，依法对社区规模进行动态优化调整。
层级履行核对
-/
def check_e431ec3760cc_8 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "依法划定社区，并根据城镇化进程和社区治理工作的需要，依法对社区规模进行动态优化调整"⟩
theorem rule_e431ec3760cc_8 (e : Evidence) :
    review check_e431ec3760cc_8 e = .differentLevel ↔
    (e check_e431ec3760cc_8).area = .yes ∧ ∃ k, (e check_e431ec3760cc_8).category = some k ∧
      k ∉ check_e431ec3760cc_8.named := other_level_iff check_e431ec3760cc_8 e
example : tests check_e431ec3760cc_8 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
