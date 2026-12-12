import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第三十条（节选）　市、区人民政府应当统筹规划，合理利用现有资源，科学确定犬只尸体无害化处理场所。
层级履行核对
-/
def check_95e45d76a4ab_30 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "统筹规划，合理利用现有资源，科学确定犬只尸体无害化处理场所"⟩
theorem rule_95e45d76a4ab_30 (e : Evidence) :
    review check_95e45d76a4ab_30 e = .differentLevel ↔
    (e check_95e45d76a4ab_30).area = .yes ∧ ∃ k, (e check_95e45d76a4ab_30).category = some k ∧
      k ∉ check_95e45d76a4ab_30.named := other_level_iff check_95e45d76a4ab_30 e
example : tests check_95e45d76a4ab_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第六条（节选）　市、区人民政府应当对在城市环境卫生工作中成绩显著的单位和个人给予表彰奖励。
层级履行核对
-/
def check_042c20f82110_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在城市环境卫生工作中成绩显著的单位和个人给予表彰奖励"⟩
theorem rule_042c20f82110_6 (e : Evidence) :
    review check_042c20f82110_6 e = .differentLevel ↔
    (e check_042c20f82110_6).area = .yes ∧ ∃ k, (e check_042c20f82110_6).category = some k ∧
      k ∉ check_042c20f82110_6.named := other_level_iff check_042c20f82110_6 e
example : tests check_042c20f82110_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十九条（节选）　市、区人民政府行政主管部门应当将其基层单位和所属行业的环境卫生监督纳入工作范畴，配合城市市容和环境卫生行政主管部门做好相关工作。
层级履行核对
-/
def check_042c20f82110_19 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "行政主管部门"), false, .duty, "将其基层单位和所属行业的环境卫生监督纳入工作范畴，配合城市市容和环境卫生行政主管部门做好相关工作"⟩
theorem rule_042c20f82110_19 (e : Evidence) :
    review check_042c20f82110_19 e = .differentLevel ↔
    (e check_042c20f82110_19).area = .yes ∧ ∃ k, (e check_042c20f82110_19).category = some k ∧
      k ∉ check_042c20f82110_19.named := other_level_iff check_042c20f82110_19 e
example : tests check_042c20f82110_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第六条（节选）　市、区人民政府应当对保护和管理市政设施做出显著成绩的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_d42ab9f75bbe_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对保护和管理市政设施做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_d42ab9f75bbe_6 (e : Evidence) :
    review check_d42ab9f75bbe_6 e = .differentLevel ↔
    (e check_d42ab9f75bbe_6).area = .yes ∧ ∃ k, (e check_d42ab9f75bbe_6).category = some k ∧
      k ∉ check_d42ab9f75bbe_6.named := other_level_iff check_d42ab9f75bbe_6 e
example : tests check_d42ab9f75bbe_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十六条（节选）　市、区人民政府应当增加城市道路基础设施建设、维护管理经费的投入。
层级履行核对
-/
def check_d42ab9f75bbe_16 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "增加城市道路基础设施建设、维护管理经费的投入"⟩
theorem rule_d42ab9f75bbe_16 (e : Evidence) :
    review check_d42ab9f75bbe_16 e = .differentLevel ↔
    (e check_d42ab9f75bbe_16).area = .yes ∧ ∃ k, (e check_d42ab9f75bbe_16).category = some k ∧
      k ∉ check_d42ab9f75bbe_16.named := other_level_iff check_d42ab9f75bbe_16 e
example : tests check_d42ab9f75bbe_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十七条（节选）　市、区人民政府应当将浑江流域水环境保护纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督。
层级履行核对
-/
def check_d69535dbb2d1_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将浑江流域水环境保护纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督"⟩
theorem rule_d69535dbb2d1_17 (e : Evidence) :
    review check_d69535dbb2d1_17 e = .differentLevel ↔
    (e check_d69535dbb2d1_17).area = .yes ∧ ∃ k, (e check_d69535dbb2d1_17).category = some k ∧
      k ∉ check_d69535dbb2d1_17.named := other_level_iff check_d69535dbb2d1_17 e
example : tests check_d69535dbb2d1_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十条（节选）　市、区人民政府应当合理调整浑江流域产业布局和产业结构，推行清洁生产和资源循环利用，建立绿色产业体系，从源头上控制和减少水环境污染。
层级履行核对
-/
def check_d69535dbb2d1_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "合理调整浑江流域产业布局和产业结构，推行清洁生产和资源循环利用，建立绿色产业体系，从源头上控制和减少水环境污染"⟩
theorem rule_d69535dbb2d1_20 (e : Evidence) :
    review check_d69535dbb2d1_20 e = .differentLevel ↔
    (e check_d69535dbb2d1_20).area = .yes ∧ ∃ k, (e check_d69535dbb2d1_20).category = some k ∧
      k ∉ check_d69535dbb2d1_20.named := other_level_iff check_d69535dbb2d1_20 e
example : tests check_d69535dbb2d1_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第三十二条（节选）　市、区人民政府应当系统推进浑江流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土以及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复。
层级履行核对
-/
def check_d69535dbb2d1_32 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "系统推进浑江流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土以及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复"⟩
theorem rule_d69535dbb2d1_32 (e : Evidence) :
    review check_d69535dbb2d1_32 e = .differentLevel ↔
    (e check_d69535dbb2d1_32).area = .yes ∧ ∃ k, (e check_d69535dbb2d1_32).category = some k ∧
      k ∉ check_d69535dbb2d1_32.named := other_level_iff check_d69535dbb2d1_32 e
example : tests check_d69535dbb2d1_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十四条（节选）　市、县（市、区）人民政府应当合理规划本行政区域生态旅游资源，推进生态旅游项目建设，创建生态旅游示范区，促进生态旅游与经济发展、扶贫开发、美丽乡村建设相融合。
层级履行核对
-/
def check_5aec7c0eed10_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理规划本行政区域生态旅游资源，推进生态旅游项目建设，创建生态旅游示范区，促进生态旅游与经济发展、扶贫开发、美丽乡村建设相融合"⟩
theorem rule_5aec7c0eed10_14 (e : Evidence) :
    review check_5aec7c0eed10_14 e = .differentLevel ↔
    (e check_5aec7c0eed10_14).area = .yes ∧ ∃ k, (e check_5aec7c0eed10_14).category = some k ∧
      k ∉ check_5aec7c0eed10_14.named := other_level_iff check_5aec7c0eed10_14 e
example : tests check_5aec7c0eed10_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当编制具有地方特色的生态文明读本和宣传材料，将生态文明建设纳入教育内容和各级行政学院培训教学计划。
层级履行核对
-/
def check_5aec7c0eed10_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "编制具有地方特色的生态文明读本和宣传材料，将生态文明建设纳入教育内容和各级行政学院培训教学计划"⟩
theorem rule_5aec7c0eed10_27 (e : Evidence) :
    review check_5aec7c0eed10_27 e = .differentLevel ↔
    (e check_5aec7c0eed10_27).area = .yes ∧ ∃ k, (e check_5aec7c0eed10_27).category = some k ∧
      k ∉ check_5aec7c0eed10_27.named := other_level_iff check_5aec7c0eed10_27 e
example : tests check_5aec7c0eed10_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
