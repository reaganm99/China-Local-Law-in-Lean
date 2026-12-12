import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十五条（节选）　市、县（区）人民政府应当将能够下放的经济管理事项依法通过委托、下放等方式，赋予开发区行使，依据法律法规科学制定开发区赋权清单。
层级履行核对
-/
def check_10063d1d9c6d_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将能够下放的经济管理事项依法通过委托、下放等方式，赋予开发区行使，依据法律法规科学制定开发区赋权清单"⟩
theorem rule_10063d1d9c6d_25 (e : Evidence) :
    review check_10063d1d9c6d_25 e = .differentLevel ↔
    (e check_10063d1d9c6d_25).area = .yes ∧ ∃ k, (e check_10063d1d9c6d_25).category = some k ∧
      k ∉ check_10063d1d9c6d_25.named := other_level_iff check_10063d1d9c6d_25 e
example : tests check_10063d1d9c6d_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十四条（节选）　市、县人民政府应当有计划地组织实施旧城区的更新改造，科学确定更新改造的控制性规划建设指标。
层级履行核对
-/
def check_8f1c9dab5d9a_24 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "有计划地组织实施旧城区的更新改造，科学确定更新改造的控制性规划建设指标"⟩
theorem rule_8f1c9dab5d9a_24 (e : Evidence) :
    review check_8f1c9dab5d9a_24 e = .differentLevel ↔
    (e check_8f1c9dab5d9a_24).area = .yes ∧ ∃ k, (e check_8f1c9dab5d9a_24).category = some k ∧
      k ∉ check_8f1c9dab5d9a_24.named := other_level_iff check_8f1c9dab5d9a_24 e
example : tests check_8f1c9dab5d9a_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十二条（节选）　市、县（区）人民政府应当将宣传和弘扬淮海战役精神作为社会主义精神文明建设的重要内容，树立崇尚英雄、缅怀先烈的良好风尚，发挥好淮海战役红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
层级履行核对
-/
def check_d47625cdd606_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将宣传和弘扬淮海战役精神作为社会主义精神文明建设的重要内容，树立崇尚英雄、缅怀先烈的良好风尚，发挥好淮海战役红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用"⟩
theorem rule_d47625cdd606_22 (e : Evidence) :
    review check_d47625cdd606_22 e = .differentLevel ↔
    (e check_d47625cdd606_22).area = .yes ∧ ∃ k, (e check_d47625cdd606_22).category = some k ∧
      k ∉ check_d47625cdd606_22.named := other_level_iff check_d47625cdd606_22 e
example : tests check_d47625cdd606_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十六条（节选）　市、县（区）人民政府及其相关部门应当将淮海战役红色资源传承弘扬融入文化旅游等活动，利用广场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地，大力弘扬淮海战役精神。
层级履行核对
-/
def check_d47625cdd606_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "相关部门"), true, .duty, "将淮海战役红色资源传承弘扬融入文化旅游等活动，利用广场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地，大力弘扬淮海战役精神"⟩
theorem rule_d47625cdd606_26 (e : Evidence) :
    review check_d47625cdd606_26 e = .differentLevel ↔
    (e check_d47625cdd606_26).area = .yes ∧ ∃ k, (e check_d47625cdd606_26).category = some k ∧
      k ∉ check_d47625cdd606_26.named := other_level_iff check_d47625cdd606_26 e
example : tests check_d47625cdd606_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十一条（节选）　市、县（区）人民政府教育部门应当将淮海战役红色文化融入思想道德、文化知识、社会实践等教育教学内容。
层级履行核对
-/
def check_d47625cdd606_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "教育部门"), false, .duty, "将淮海战役红色文化融入思想道德、文化知识、社会实践等教育教学内容"⟩
theorem rule_d47625cdd606_31 (e : Evidence) :
    review check_d47625cdd606_31 e = .differentLevel ↔
    (e check_d47625cdd606_31).area = .yes ∧ ∃ k, (e check_d47625cdd606_31).category = some k ∧
      k ∉ check_d47625cdd606_31.named := other_level_iff check_d47625cdd606_31 e
example : tests check_d47625cdd606_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十五条（节选）　市、县（区）人民政府应当聚焦本地重点产业领域，健全科技招商工作机制，加强科技招商队伍、专业化科创载体、科技服务体系建设，组织开展招商活动。
层级履行核对
-/
def check_d14acd4ec34f_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "聚焦本地重点产业领域，健全科技招商工作机制，加强科技招商队伍、专业化科创载体、科技服务体系建设，组织开展招商活动"⟩
theorem rule_d14acd4ec34f_25 (e : Evidence) :
    review check_d14acd4ec34f_25 e = .differentLevel ↔
    (e check_d14acd4ec34f_25).area = .yes ∧ ∃ k, (e check_d14acd4ec34f_25).category = some k ∧
      k ∉ check_d14acd4ec34f_25.named := other_level_iff check_d14acd4ec34f_25 e
example : tests check_d14acd4ec34f_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三十九条（节选）　市、县（区）人民政府绿化行政主管部门应当每五年确定一批树龄达到五十年以上一百年以下的树木作为古树后备资源，参照三级古树的保护措施实行保护。
层级履行核对
-/
def check_846c0842bf23_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "绿化行政主管部门"), false, .duty, "每五年确定一批树龄达到五十年以上一百年以下的树木作为古树后备资源，参照三级古树的保护措施实行保护"⟩
theorem rule_846c0842bf23_39 (e : Evidence) :
    review check_846c0842bf23_39 e = .differentLevel ↔
    (e check_846c0842bf23_39).area = .yes ∧ ∃ k, (e check_846c0842bf23_39).category = some k ∧
      k ∉ check_846c0842bf23_39.named := other_level_iff check_846c0842bf23_39 e
example : tests check_846c0842bf23_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
