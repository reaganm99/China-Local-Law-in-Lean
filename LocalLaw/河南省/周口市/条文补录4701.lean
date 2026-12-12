import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当统筹推进智慧助老行动，提供无偿或者低偿智能应用培训，帮助老年人提高智能应用使用能力，适应适老化改造与数智化居家社区养老服务，促进老年人融入智慧社会。
层级履行核对
-/
def check_c46b76b7736f_26 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹推进智慧助老行动，提供无偿或者低偿智能应用培训，帮助老年人提高智能应用使用能力，适应适老化改造与数智化居家社区养老服务，促进老年人融入智慧社会"⟩
theorem rule_c46b76b7736f_26 (e : Evidence) :
    review check_c46b76b7736f_26 e = .differentLevel ↔
    (e check_c46b76b7736f_26).area = .yes ∧ ∃ k, (e check_c46b76b7736f_26).category = some k ∧
      k ∉ check_c46b76b7736f_26.named := other_level_iff check_c46b76b7736f_26 e
example : tests check_c46b76b7736f_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第九条（节选）　市、县（市）、区人民政府应当优先在永久基本农田保护区、粮食生产功能区、重要农产品生产保护区和具备水利灌溉条件区域规划建设高标准农田，逐步把永久基本农田全部建成高标准农田。
层级履行核对
-/
def check_04415d1bb956_9 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优先在永久基本农田保护区、粮食生产功能区、重要农产品生产保护区和具备水利灌溉条件区域规划建设高标准农田，逐步把永久基本农田全部建成高标准农田"⟩
theorem rule_04415d1bb956_9 (e : Evidence) :
    review check_04415d1bb956_9 e = .differentLevel ↔
    (e check_04415d1bb956_9).area = .yes ∧ ∃ k, (e check_04415d1bb956_9).category = some k ∧
      k ∉ check_04415d1bb956_9.named := other_level_iff check_04415d1bb956_9 e
example : tests check_04415d1bb956_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十五条（节选）　市、县（市）、区人民政府应当统筹农业农村、自然资源和规划、发展改革、交通运输、财政等部门，按照农业机械化生产作业要求，开展高标准农田宜机化改造，推动田间道路与地块、地块与地块互联互通，按照规定，合理规划道路宽度，提高农机作业通达率、便捷度。
层级履行核对
-/
def check_04415d1bb956_15 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹农业农村、自然资源和规划、发展改革、交通运输、财政等部门，按照农业机械化生产作业要求，开展高标准农田宜机化改造，推动田间道路与地块、地块与地块互联互通，按照规定，合理规划道路宽度，提高农机作业通达率、便捷度"⟩
theorem rule_04415d1bb956_15 (e : Evidence) :
    review check_04415d1bb956_15 e = .differentLevel ↔
    (e check_04415d1bb956_15).area = .yes ∧ ∃ k, (e check_04415d1bb956_15).category = some k ∧
      k ∉ check_04415d1bb956_15.named := other_level_iff check_04415d1bb956_15 e
example : tests check_04415d1bb956_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十四条（节选）　市、县人民政府及其有关部门应当在产业布局、资金安排、人才引进、创新激励等方面对农高区发展促进给予支持保障。
层级履行核对
-/
def check_35dabc10bc83_34 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "有关部门"), true, .duty, "在产业布局、资金安排、人才引进、创新激励等方面对农高区发展促进给予支持保障"⟩
theorem rule_35dabc10bc83_34 (e : Evidence) :
    review check_35dabc10bc83_34 e = .differentLevel ↔
    (e check_35dabc10bc83_34).area = .yes ∧ ∃ k, (e check_35dabc10bc83_34).category = some k ∧
      k ∉ check_35dabc10bc83_34.named := other_level_iff check_35dabc10bc83_34 e
example : tests check_35dabc10bc83_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
