import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第九条（节选）　市、县（区）人民政府应当对在市容和环境卫生工作中取得显著成绩的单位和个人，给予表彰和奖励。
层级履行核对
-/
def check_758078a36296_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在市容和环境卫生工作中取得显著成绩的单位和个人，给予表彰和奖励"⟩
theorem rule_758078a36296_9 (e : Evidence) :
    review check_758078a36296_9 e = .differentLevel ↔
    (e check_758078a36296_9).area = .yes ∧ ∃ k, (e check_758078a36296_9).category = some k ∧
      k ∉ check_758078a36296_9.named := other_level_iff check_758078a36296_9 e
example : tests check_758078a36296_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十一条（节选）　市、县（区）人民政府应当合理施划互联网租赁车辆集中停放点。
层级履行核对
-/
def check_758078a36296_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "合理施划互联网租赁车辆集中停放点"⟩
theorem rule_758078a36296_31 (e : Evidence) :
    review check_758078a36296_31 e = .differentLevel ↔
    (e check_758078a36296_31).area = .yes ∧ ∃ k, (e check_758078a36296_31).category = some k ∧
      k ∉ check_758078a36296_31.named := other_level_iff check_758078a36296_31 e
example : tests check_758078a36296_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十二条（节选）　市、县（区）人民政府应当加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖。
层级履行核对
-/
def check_758078a36296_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖"⟩
theorem rule_758078a36296_32 (e : Evidence) :
    review check_758078a36296_32 e = .differentLevel ↔
    (e check_758078a36296_32).area = .yes ∧ ∃ k, (e check_758078a36296_32).category = some k ∧
      k ∉ check_758078a36296_32.named := other_level_iff check_758078a36296_32 e
example : tests check_758078a36296_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十条（节选）　市、县（区）人民政府应当在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为等模范人物和先进事迹。
层级履行核对
-/
def check_ab5c970de08e_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为等模范人物和先进事迹"⟩
theorem rule_ab5c970de08e_20 (e : Evidence) :
    review check_ab5c970de08e_20 e = .differentLevel ↔
    (e check_ab5c970de08e_20).area = .yes ∧ ∃ k, (e check_ab5c970de08e_20).category = some k ∧
      k ∉ check_ab5c970de08e_20.named := other_level_iff check_ab5c970de08e_20 e
example : tests check_ab5c970de08e_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全饮用水水源地保护部门联动工作机制和重大事项会商机制，及时协调解决保护中的重大问题，根据需要组织开展联合执法、联动应急演练，将饮用水水源地保护工作情况纳入生态保护工作情况中，定期向本级人民代表大会或者其常务委员会报告。
层级履行核对
-/
def check_fad54f77c27e_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立健全饮用水水源地保护部门联动工作机制和重大事项会商机制，及时协调解决保护中的重大问题，根据需要组织开展联合执法、联动应急演练，将饮用水水源地保护工作情况纳入生态保护工作情况中，定期向本级人民代表大会或者其常务委员会报告"⟩
theorem rule_fad54f77c27e_5 (e : Evidence) :
    review check_fad54f77c27e_5 e = .differentLevel ↔
    (e check_fad54f77c27e_5).area = .yes ∧ ∃ k, (e check_fad54f77c27e_5).category = some k ∧
      k ∉ check_fad54f77c27e_5.named := other_level_iff check_fad54f77c27e_5 e
example : tests check_fad54f77c27e_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
