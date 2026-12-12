import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第五条（节选）　市、县（市、区）人民政府及有关部门应当常态化对标学习先进地区经验做法，推动建立统一的市场服务体系。
层级履行核对
-/
def check_3c6a2eefc720_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "常态化对标学习先进地区经验做法，推动建立统一的市场服务体系"⟩
theorem rule_3c6a2eefc720_5 (e : Evidence) :
    review check_3c6a2eefc720_5 e = .differentLevel ↔
    (e check_3c6a2eefc720_5).area = .yes ∧ ∃ k, (e check_3c6a2eefc720_5).category = some k ∧
      k ∉ check_3c6a2eefc720_5.named := other_level_iff check_3c6a2eefc720_5 e
example : tests check_3c6a2eefc720_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加快推进开发园区依法赋权工作，结合实际编制开发园区赋权清单，通过授权、委托等方式将经济管理等权限赋予开发园区实施。
层级履行核对
-/
def check_3c6a2eefc720_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快推进开发园区依法赋权工作，结合实际编制开发园区赋权清单，通过授权、委托等方式将经济管理等权限赋予开发园区实施"⟩
theorem rule_3c6a2eefc720_30 (e : Evidence) :
    review check_3c6a2eefc720_30 e = .differentLevel ↔
    (e check_3c6a2eefc720_30).area = .yes ∧ ∃ k, (e check_3c6a2eefc720_30).category = some k ∧
      k ∉ check_3c6a2eefc720_30.named := other_level_iff check_3c6a2eefc720_30 e
example : tests check_3c6a2eefc720_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立犬只收容场所，对流浪犬、弃养犬、没收犬只等实施收容、留检、免疫、救助、处置。
层级履行核对
-/
def check_4f3fb5581378_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立犬只收容场所，对流浪犬、弃养犬、没收犬只等实施收容、留检、免疫、救助、处置"⟩
theorem rule_4f3fb5581378_23 (e : Evidence) :
    review check_4f3fb5581378_23 e = .differentLevel ↔
    (e check_4f3fb5581378_23).area = .yes ∧ ∃ k, (e check_4f3fb5581378_23).category = some k ∧
      k ∉ check_4f3fb5581378_23.named := other_level_iff check_4f3fb5581378_23 e
example : tests check_4f3fb5581378_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十九条（节选）　市、县（市、区）人民政府应当统一规划，合理设置公共吊唁场所。
层级履行核对
-/
def check_9747cfaed074_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统一规划，合理设置公共吊唁场所"⟩
theorem rule_9747cfaed074_19 (e : Evidence) :
    review check_9747cfaed074_19 e = .differentLevel ↔
    (e check_9747cfaed074_19).area = .yes ∧ ∃ k, (e check_9747cfaed074_19).category = some k ∧
      k ∉ check_9747cfaed074_19.named := other_level_iff check_9747cfaed074_19 e
example : tests check_9747cfaed074_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强饮用水水源保护区以及相关流域、区域的生态环境建设，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全。
层级履行核对
-/
def check_52420e97313a_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强饮用水水源保护区以及相关流域、区域的生态环境建设，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全"⟩
theorem rule_52420e97313a_22 (e : Evidence) :
    review check_52420e97313a_22 e = .differentLevel ↔
    (e check_52420e97313a_22).area = .yes ∧ ∃ k, (e check_52420e97313a_22).category = some k ∧
      k ∉ check_52420e97313a_22.named := other_level_iff check_52420e97313a_22 e
example : tests check_52420e97313a_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
