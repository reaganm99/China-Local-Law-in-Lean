import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第四条（节选）　市、县（区）人民政府应当领导和组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划。
层级履行核对
-/
def check_07ae270b0e0c_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "领导和组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间规划"⟩
theorem rule_07ae270b0e0c_4 (e : Evidence) :
    review check_07ae270b0e0c_4 e = .differentLevel ↔
    (e check_07ae270b0e0c_4).area = .yes ∧ ∃ k, (e check_07ae270b0e0c_4).category = some k ∧
      k ∉ check_07ae270b0e0c_4.named := other_level_iff check_07ae270b0e0c_4 e
example : tests check_07ae270b0e0c_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三十一条（节选）　市、县（区）人民政府应当将中小学校、幼儿园的规划建设审批纳入联审联批程序。
层级履行核对
-/
def check_07ae270b0e0c_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将中小学校、幼儿园的规划建设审批纳入联审联批程序"⟩
theorem rule_07ae270b0e0c_31 (e : Evidence) :
    review check_07ae270b0e0c_31 e = .differentLevel ↔
    (e check_07ae270b0e0c_31).area = .yes ∧ ∃ k, (e check_07ae270b0e0c_31).category = some k ∧
      k ∉ check_07ae270b0e0c_31.named := other_level_iff check_07ae270b0e0c_31 e
example : tests check_07ae270b0e0c_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第七条（节选）　市、县、区人民政府及其有关部门应当对照国家和省营商环境评价体系，以经营主体满意度和社会公众满意度为导向，建立营商环境奖惩兑现机制，发挥营商环境评价体系的引领和督促作用。
层级履行核对
-/
def check_d65569935e14_7 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "对照国家和省营商环境评价体系，以经营主体满意度和社会公众满意度为导向，建立营商环境奖惩兑现机制，发挥营商环境评价体系的引领和督促作用"⟩
theorem rule_d65569935e14_7 (e : Evidence) :
    review check_d65569935e14_7 e = .differentLevel ↔
    (e check_d65569935e14_7).area = .yes ∧ ∃ k, (e check_d65569935e14_7).category = some k ∧
      k ∉ check_d65569935e14_7.named := other_level_iff check_d65569935e14_7 e
example : tests check_d65569935e14_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第七条（节选）　市、县（区）人民政府应当建立城市市容和环境卫生举报、投诉、处理和反馈制度。
层级履行核对
-/
def check_9c5f62fb3172_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立城市市容和环境卫生举报、投诉、处理和反馈制度"⟩
theorem rule_9c5f62fb3172_7 (e : Evidence) :
    review check_9c5f62fb3172_7 e = .differentLevel ↔
    (e check_9c5f62fb3172_7).area = .yes ∧ ∃ k, (e check_9c5f62fb3172_7).category = some k ∧
      k ∉ check_9c5f62fb3172_7.named := other_level_iff check_9c5f62fb3172_7 e
example : tests check_9c5f62fb3172_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第五条（节选）　市人民政府负责组织领导全市扬尘污染防治工作，建立扬尘污染防治统筹协调、信息共享、资金保障、责任约束机制，协调跨区域扬尘污染防治。
层级职责核对
-/
def check_c89daa6b24a1_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织领导全市扬尘污染防治工作，建立扬尘污染防治统筹协调、信息共享、资金保障、责任约束机制，协调跨区域扬尘污染防治"⟩
theorem rule_c89daa6b24a1_5 (e : Evidence) :
    review check_c89daa6b24a1_5 e = .differentLevel ↔
    (e check_c89daa6b24a1_5).area = .yes ∧ ∃ k, (e check_c89daa6b24a1_5).category = some k ∧
      k ∉ check_c89daa6b24a1_5.named := other_level_iff check_c89daa6b24a1_5 e
example : tests check_c89daa6b24a1_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十条（节选）　市、县（区）人民政府应当依托现有河湖及水利工程设施和郑开水系连通工程，科学实施开封城区内外河湖水系贯通和全域城乡水系连通，增强河湖水体的流动性和净化能力。
层级履行核对
-/
def check_f8defeea56dd_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托现有河湖及水利工程设施和郑开水系连通工程，科学实施开封城区内外河湖水系贯通和全域城乡水系连通，增强河湖水体的流动性和净化能力"⟩
theorem rule_f8defeea56dd_30 (e : Evidence) :
    review check_f8defeea56dd_30 e = .differentLevel ↔
    (e check_f8defeea56dd_30).area = .yes ∧ ∃ k, (e check_f8defeea56dd_30).category = some k ∧
      k ∉ check_f8defeea56dd_30.named := other_level_iff check_f8defeea56dd_30 e
example : tests check_f8defeea56dd_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十二条（节选）　市、县（区）人民政府应当通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网、污泥无害化处理处置设施，提高城镇污水的收集率和处理率，治理城市黑臭水体。
层级履行核对
-/
def check_f8defeea56dd_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网、污泥无害化处理处置设施，提高城镇污水的收集率和处理率，治理城市黑臭水体"⟩
theorem rule_f8defeea56dd_32 (e : Evidence) :
    review check_f8defeea56dd_32 e = .differentLevel ↔
    (e check_f8defeea56dd_32).area = .yes ∧ ∃ k, (e check_f8defeea56dd_32).category = some k ∧
      k ∉ check_f8defeea56dd_32.named := other_level_iff check_f8defeea56dd_32 e
example : tests check_f8defeea56dd_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十八条（节选）　市、县（区）人民政府及其有关部门应当做好防洪、排涝、供水、工程设施、水污染等河湖突发事件的应急准备、应急处置和事后恢复。
层级履行核对
-/
def check_f8defeea56dd_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "做好防洪、排涝、供水、工程设施、水污染等河湖突发事件的应急准备、应急处置和事后恢复"⟩
theorem rule_f8defeea56dd_38 (e : Evidence) :
    review check_f8defeea56dd_38 e = .differentLevel ↔
    (e check_f8defeea56dd_38).area = .yes ∧ ∃ k, (e check_f8defeea56dd_38).category = some k ∧
      k ∉ check_f8defeea56dd_38.named := other_level_iff check_f8defeea56dd_38 e
example : tests check_f8defeea56dd_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
