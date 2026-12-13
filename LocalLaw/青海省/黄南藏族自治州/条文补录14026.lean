import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第七条（节选）　州、县（市）人民政府住房和城乡建设部门负责本行政区域内传统村落保护发展的指导和监督管理，与相关部门建立联系协商机制，协同开展传统村落保护发展工作。
指定主体实际经办的核对
-/
def check_7bc50d582a7c_7 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设部门", "州、县（市）人民政府住房和城乡建设部门", "负责本行政区域内传统村落保护发展的指导和监督管理，与相关部门建立联系协商机制，协同开展传统村落保护发展工作", .routine⟩
theorem rule_7bc50d582a7c_7 (e : Evidence) :
    completed check_7bc50d582a7c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_7bc50d582a7c_7.scope = .yes ∧
    e.identity check_7bc50d582a7c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7bc50d582a7c_7.office check_7bc50d582a7c_7.task = .yes ∧
    e.recorded check_7bc50d582a7c_7.office check_7bc50d582a7c_7.task = .yes ∧ routeCheck check_7bc50d582a7c_7.route e = .yes :=
  completed_iff check_7bc50d582a7c_7 e
example : tests check_7bc50d582a7c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十七条（节选）　州、县（市）人民政府及其有关部门对在传统村落保护发展工作中做出突出成绩的单位和个人，按照有关规定给予表彰和奖励。
指定主体实际经办的核对
-/
def check_7bc50d582a7c_37 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "州、县（市）人民政府及其有关部门", "对在传统村落保护发展工作中做出突出成绩的单位和个人，按照有关规定给予表彰和奖励", .routine⟩
theorem rule_7bc50d582a7c_37 (e : Evidence) :
    completed check_7bc50d582a7c_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_7bc50d582a7c_37.scope = .yes ∧
    e.identity check_7bc50d582a7c_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7bc50d582a7c_37.office check_7bc50d582a7c_37.task = .yes ∧
    e.recorded check_7bc50d582a7c_37.office check_7bc50d582a7c_37.task = .yes ∧ routeCheck check_7bc50d582a7c_37.route e = .yes :=
  completed_iff check_7bc50d582a7c_37 e
example : tests check_7bc50d582a7c_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十四条（节选）　州、市人民政府对历史建筑的维护和修缮给予资金补助。
指定主体实际经办的核对
-/
def check_a2c899b65792_14 : Rule :=
  ⟨"州、市人民政府", "州、市人民政府", "对历史建筑的维护和修缮给予资金补助", .routine⟩
theorem rule_a2c899b65792_14 (e : Evidence) :
    completed check_a2c899b65792_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2c899b65792_14.scope = .yes ∧
    e.identity check_a2c899b65792_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2c899b65792_14.office check_a2c899b65792_14.task = .yes ∧
    e.recorded check_a2c899b65792_14.office check_a2c899b65792_14.task = .yes ∧ routeCheck check_a2c899b65792_14.route e = .yes :=
  completed_iff check_a2c899b65792_14 e
example : tests check_a2c899b65792_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十七条（节选）　州、市人民政府及其有关部门对在历史文化名城保护工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
指定主体实际经办的核对
-/
def check_a2c899b65792_37 : Rule :=
  ⟨"州、市人民政府及其有关部门", "州、市人民政府及其有关部门", "对在历史文化名城保护工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励", .routine⟩
theorem rule_a2c899b65792_37 (e : Evidence) :
    completed check_a2c899b65792_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2c899b65792_37.scope = .yes ∧
    e.identity check_a2c899b65792_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2c899b65792_37.office check_a2c899b65792_37.task = .yes ∧
    e.recorded check_a2c899b65792_37.office check_a2c899b65792_37.task = .yes ∧ routeCheck check_a2c899b65792_37.route e = .yes :=
  completed_iff check_a2c899b65792_37 e
example : tests check_a2c899b65792_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十二条（节选）　在河流、湖泊、水库上建设取水工程，由州、县（市）人民政府水行政主管部门按照管理权限对取水工程建设方案进行审查。
指定主体实际经办的核对
-/
def check_77c69c4c8cf1_22 : Rule :=
  ⟨"在河流、湖泊、水库上建设取水工程，由", "州、县（市）人民政府水行政主管部门", "按照管理权限对取水工程建设方案进行审查", .routine⟩
theorem rule_77c69c4c8cf1_22 (e : Evidence) :
    completed check_77c69c4c8cf1_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_77c69c4c8cf1_22.scope = .yes ∧
    e.identity check_77c69c4c8cf1_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77c69c4c8cf1_22.office check_77c69c4c8cf1_22.task = .yes ∧
    e.recorded check_77c69c4c8cf1_22.office check_77c69c4c8cf1_22.task = .yes ∧ routeCheck check_77c69c4c8cf1_22.route e = .yes :=
  completed_iff check_77c69c4c8cf1_22 e
example : tests check_77c69c4c8cf1_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十二条（节选）　排污口设置单位负责监测入河（湖）排污口的水量和水质，并定期向生态环境主管部门报告。
指定主体实际经办的核对
-/
def check_77c69c4c8cf1_42 : Rule :=
  ⟨"排污口设置单位", "排污口设置单位", "负责监测入河（湖）排污口的水量和水质，并定期向生态环境主管部门报告", .routine⟩
theorem rule_77c69c4c8cf1_42 (e : Evidence) :
    completed check_77c69c4c8cf1_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_77c69c4c8cf1_42.scope = .yes ∧
    e.identity check_77c69c4c8cf1_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77c69c4c8cf1_42.office check_77c69c4c8cf1_42.task = .yes ∧
    e.recorded check_77c69c4c8cf1_42.office check_77c69c4c8cf1_42.task = .yes ∧ routeCheck check_77c69c4c8cf1_42.route e = .yes :=
  completed_iff check_77c69c4c8cf1_42 e
example : tests check_77c69c4c8cf1_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十八条（节选）　对评估结果优秀的县级代表性传承人，由文化和旅游主管部门予以通报表扬。
指定主体实际经办的核对
-/
def check_dd80a416f643_18 : Rule :=
  ⟨"对评估结果优秀的县级代表性传承人，由", "文化和旅游主管部门", "予以通报表扬", .routine⟩
theorem rule_dd80a416f643_18 (e : Evidence) :
    completed check_dd80a416f643_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd80a416f643_18.scope = .yes ∧
    e.identity check_dd80a416f643_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd80a416f643_18.office check_dd80a416f643_18.task = .yes ∧
    e.recorded check_dd80a416f643_18.office check_dd80a416f643_18.task = .yes ∧ routeCheck check_dd80a416f643_18.route e = .yes :=
  completed_iff check_dd80a416f643_18 e
example : tests check_dd80a416f643_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第五条（节选）　自治州、县（市）人民政府负责本行政区域内黄河支流生态环境保护和流域高质量发展工作。
指定主体实际经办的核对
-/
def check_9b4c7cf3796f_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "负责本行政区域内黄河支流生态环境保护和流域高质量发展工作", .routine⟩
theorem rule_9b4c7cf3796f_5 (e : Evidence) :
    completed check_9b4c7cf3796f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9b4c7cf3796f_5.scope = .yes ∧
    e.identity check_9b4c7cf3796f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9b4c7cf3796f_5.office check_9b4c7cf3796f_5.task = .yes ∧
    e.recorded check_9b4c7cf3796f_5.office check_9b4c7cf3796f_5.task = .yes ∧ routeCheck check_9b4c7cf3796f_5.route e = .yes :=
  completed_iff check_9b4c7cf3796f_5 e
example : tests check_9b4c7cf3796f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第六条（节选）　自治州、县（市）人民政府水行政主管部门负责本行政区域内黄河支流水行政监督管理相关工作。
指定主体实际经办的核对
-/
def check_9b4c7cf3796f_6 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门", "自治州、县（市）人民政府水行政主管部门", "负责本行政区域内黄河支流水行政监督管理相关工作", .routine⟩
theorem rule_9b4c7cf3796f_6 (e : Evidence) :
    completed check_9b4c7cf3796f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9b4c7cf3796f_6.scope = .yes ∧
    e.identity check_9b4c7cf3796f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9b4c7cf3796f_6.office check_9b4c7cf3796f_6.task = .yes ∧
    e.recorded check_9b4c7cf3796f_6.office check_9b4c7cf3796f_6.task = .yes ∧ routeCheck check_9b4c7cf3796f_6.route e = .yes :=
  completed_iff check_9b4c7cf3796f_6 e
example : tests check_9b4c7cf3796f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
