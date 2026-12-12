import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十四条（节选）　市、县（市、区）人民政府有关部门应当根据需要，在交通枢纽、商业中心和旅游者集中场所设置旅游咨询中心，向旅游者提供景区（点）、餐饮住宿、线路交通等旅游信息和咨询服务。
层级履行核对
-/
def check_35e5170346a1_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "根据需要，在交通枢纽、商业中心和旅游者集中场所设置旅游咨询中心，向旅游者提供景区（点）、餐饮住宿、线路交通等旅游信息和咨询服务"⟩
theorem rule_35e5170346a1_14 (e : Evidence) :
    review check_35e5170346a1_14 e = .differentLevel ↔
    (e check_35e5170346a1_14).area = .yes ∧ ∃ k, (e check_35e5170346a1_14).category = some k ∧
      k ∉ check_35e5170346a1_14.named := other_level_iff check_35e5170346a1_14 e
example : tests check_35e5170346a1_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当优化乡村旅游营商环境，依法为乡村旅游项目建设、融资信贷、税费减免、奖补申报等事项提供便利，引导和鼓励社会资本投资乡村旅游产业。
层级履行核对
-/
def check_35e5170346a1_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "优化乡村旅游营商环境，依法为乡村旅游项目建设、融资信贷、税费减免、奖补申报等事项提供便利，引导和鼓励社会资本投资乡村旅游产业"⟩
theorem rule_35e5170346a1_19 (e : Evidence) :
    review check_35e5170346a1_19 e = .differentLevel ↔
    (e check_35e5170346a1_19).area = .yes ∧ ∃ k, (e check_35e5170346a1_19).category = some k ∧
      k ∉ check_35e5170346a1_19.named := other_level_iff check_35e5170346a1_19 e
example : tests check_35e5170346a1_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第七条（节选）　市、县（市、区）人民政府应当对农村人居环境治理工作进行定期督导、检查，将农村人居环境治理工作纳入年度考核内容。
层级履行核对
-/
def check_b649b4c03e2e_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对农村人居环境治理工作进行定期督导、检查，将农村人居环境治理工作纳入年度考核内容"⟩
theorem rule_b649b4c03e2e_7 (e : Evidence) :
    review check_b649b4c03e2e_7 e = .differentLevel ↔
    (e check_b649b4c03e2e_7).area = .yes ∧ ∃ k, (e check_b649b4c03e2e_7).category = some k ∧
      k ∉ check_b649b4c03e2e_7.named := other_level_iff check_b649b4c03e2e_7 e
example : tests check_b649b4c03e2e_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当利用广播、电视、报刊、微信公众号等媒介开展农村道路交通安全知识宣传。
层级履行核对
-/
def check_909a72c6ec99_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用广播、电视、报刊、微信公众号等媒介开展农村道路交通安全知识宣传"⟩
theorem rule_909a72c6ec99_8 (e : Evidence) :
    review check_909a72c6ec99_8 e = .differentLevel ↔
    (e check_909a72c6ec99_8).area = .yes ∧ ∃ k, (e check_909a72c6ec99_8).category = some k ∧
      k ∉ check_909a72c6ec99_8.named := other_level_iff check_909a72c6ec99_8 e
example : tests check_909a72c6ec99_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励和加强城市绿化的科学研究和科技成果转化应用，推广城市绿化先进技术，优化城市绿化结构，增强城市绿化的科学性和观赏性。
层级履行核对
-/
def check_4759872cec30_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和加强城市绿化的科学研究和科技成果转化应用，推广城市绿化先进技术，优化城市绿化结构，增强城市绿化的科学性和观赏性"⟩
theorem rule_4759872cec30_7 (e : Evidence) :
    review check_4759872cec30_7 e = .differentLevel ↔
    (e check_4759872cec30_7).area = .yes ∧ ∃ k, (e check_4759872cec30_7).category = some k ∧
      k ∉ check_4759872cec30_7.named := other_level_iff check_4759872cec30_7 e
example : tests check_4759872cec30_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当组织有关部门，加强养老护理从业人员培训，并为长期在家照顾特殊困难老年人的赡养人、扶养人或者专门服务人员提供护理培训。
层级履行核对
-/
def check_9cdedb8abc3d_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，加强养老护理从业人员培训，并为长期在家照顾特殊困难老年人的赡养人、扶养人或者专门服务人员提供护理培训"⟩
theorem rule_9cdedb8abc3d_27 (e : Evidence) :
    review check_9cdedb8abc3d_27 e = .differentLevel ↔
    (e check_9cdedb8abc3d_27).area = .yes ∧ ∃ k, (e check_9cdedb8abc3d_27).category = some k ∧
      k ∉ check_9cdedb8abc3d_27.named := other_level_iff check_9cdedb8abc3d_27 e
example : tests check_9cdedb8abc3d_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第八条（节选）　市、县（市、区）人民政府应当对在市容和环境卫生工作中做出突出贡献的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_0a0afbdea6a5_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在市容和环境卫生工作中做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_0a0afbdea6a5_8 (e : Evidence) :
    review check_0a0afbdea6a5_8 e = .differentLevel ↔
    (e check_0a0afbdea6a5_8).area = .yes ∧ ∃ k, (e check_0a0afbdea6a5_8).category = some k ∧
      k ∉ check_0a0afbdea6a5_8.named := other_level_iff check_0a0afbdea6a5_8 e
example : tests check_0a0afbdea6a5_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第二十三条（节选）　市、县（市、区）人民政府负责统筹安排各类垃圾收集、运输、处置设施建设，推行垃圾分类投放、分类收运和分类处置，做到日产日清，防止污染环境。
层级职责核对
-/
def check_0a0afbdea6a5_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "统筹安排各类垃圾收集、运输、处置设施建设，推行垃圾分类投放、分类收运和分类处置，做到日产日清，防止污染环境"⟩
theorem rule_0a0afbdea6a5_23 (e : Evidence) :
    review check_0a0afbdea6a5_23 e = .differentLevel ↔
    (e check_0a0afbdea6a5_23).area = .yes ∧ ∃ k, (e check_0a0afbdea6a5_23).category = some k ∧
      k ∉ check_0a0afbdea6a5_23.named := other_level_iff check_0a0afbdea6a5_23 e
example : tests check_0a0afbdea6a5_23 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
