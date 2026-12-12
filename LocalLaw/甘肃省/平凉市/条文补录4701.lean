import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第二十五条（节选）　县（市、区）人民政府应当根据大气污染防治的总体要求，结合当地农业生产、农村生活实际，对农业项目建设、农村道路运输、农村村组道路和街巷绿化保洁、生活垃圾集中收储清运、农村裸露地面等依法制定扬尘污染防治的具体措施，加强对农村扬尘污染的防治。
层级履行核对
-/
def check_73e2ce57868f_25 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据大气污染防治的总体要求，结合当地农业生产、农村生活实际，对农业项目建设、农村道路运输、农村村组道路和街巷绿化保洁、生活垃圾集中收储清运、农村裸露地面等依法制定扬尘污染防治的具体措施，加强对农村扬尘污染的防治"⟩
theorem rule_73e2ce57868f_25 (e : Evidence) :
    review check_73e2ce57868f_25 e = .differentLevel ↔
    (e check_73e2ce57868f_25).area = .yes ∧ ∃ k, (e check_73e2ce57868f_25).category = some k ∧
      k ∉ check_73e2ce57868f_25.named := other_level_iff check_73e2ce57868f_25 e
example : tests check_73e2ce57868f_25 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十五条（节选）　市、县（市、区）人民政府住房和城乡建设部门负责制定海绵城市建设考核管理制度，明确考核对象、考核内容和考核方法。
层级职责核对
-/
def check_472b7fc01d59_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设部门"), false, .assignment, "制定海绵城市建设考核管理制度，明确考核对象、考核内容和考核方法"⟩
theorem rule_472b7fc01d59_25 (e : Evidence) :
    review check_472b7fc01d59_25 e = .differentLevel ↔
    (e check_472b7fc01d59_25).area = .yes ∧ ∃ k, (e check_472b7fc01d59_25).category = some k ∧
      k ∉ check_472b7fc01d59_25.named := other_level_iff check_472b7fc01d59_25 e
example : tests check_472b7fc01d59_25 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当推广新工艺、新材料、新技术在海绵城市建设中的应用。
层级履行核对
-/
def check_472b7fc01d59_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推广新工艺、新材料、新技术在海绵城市建设中的应用"⟩
theorem rule_472b7fc01d59_28 (e : Evidence) :
    review check_472b7fc01d59_28 e = .differentLevel ↔
    (e check_472b7fc01d59_28).area = .yes ∧ ∃ k, (e check_472b7fc01d59_28).category = some k ∧
      k ∉ check_472b7fc01d59_28.named := other_level_iff check_472b7fc01d59_28 e
example : tests check_472b7fc01d59_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当根据保护饮用水水源地的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全。
层级履行核对
-/
def check_a55d12502045_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据保护饮用水水源地的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体，确保饮用水安全"⟩
theorem rule_a55d12502045_25 (e : Evidence) :
    review check_a55d12502045_25 e = .differentLevel ↔
    (e check_a55d12502045_25).area = .yes ∧ ∃ k, (e check_a55d12502045_25).category = some k ∧
      k ∉ check_a55d12502045_25.named := other_level_iff check_a55d12502045_25 e
example : tests check_a55d12502045_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
