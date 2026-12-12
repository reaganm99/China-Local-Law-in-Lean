import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十二条（节选）　县（市、区）人民政府应当采取向村民无偿提供住房建筑设计示范图集、给予适当奖励或者补助等措施，鼓励村民建设具有地方特色的民居村落，创建美丽乡村和生态旅游示范村。
层级履行核对
-/
def check_22518f8f11f9_22 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "采取向村民无偿提供住房建筑设计示范图集、给予适当奖励或者补助等措施，鼓励村民建设具有地方特色的民居村落，创建美丽乡村和生态旅游示范村"⟩
theorem rule_22518f8f11f9_22 (e : Evidence) :
    review check_22518f8f11f9_22 e = .differentLevel ↔
    (e check_22518f8f11f9_22).area = .yes ∧ ∃ k, (e check_22518f8f11f9_22).category = some k ∧
      k ∉ check_22518f8f11f9_22.named := other_level_iff check_22518f8f11f9_22 e
example : tests check_22518f8f11f9_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十四条（节选）　市、区人民政府及其有关部门应当对违反市城市规划区山体水体保护规划，非法侵占、破坏山体水体的违法行为，依照各自法定职责依法进行查处；
层级履行核对
-/
def check_0aa0c0866e5c_24 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "对违反市城市规划区山体水体保护规划，非法侵占、破坏山体水体的违法行为，依照各自法定职责依法进行查处"⟩
theorem rule_0aa0c0866e5c_24 (e : Evidence) :
    review check_0aa0c0866e5c_24 e = .differentLevel ↔
    (e check_0aa0c0866e5c_24).area = .yes ∧ ∃ k, (e check_0aa0c0866e5c_24).category = some k ∧
      k ∉ check_0aa0c0866e5c_24.named := other_level_iff check_0aa0c0866e5c_24 e
example : tests check_0aa0c0866e5c_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立不文明行为的投诉和举报制度，向社会公布统一的举报和投诉平台。
层级履行核对
-/
def check_9c19719dea49_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立不文明行为的投诉和举报制度，向社会公布统一的举报和投诉平台"⟩
theorem rule_9c19719dea49_25 (e : Evidence) :
    review check_9c19719dea49_25 e = .differentLevel ↔
    (e check_9c19719dea49_25).area = .yes ∧ ∃ k, (e check_9c19719dea49_25).category = some k ∧
      k ∉ check_9c19719dea49_25.named := other_level_iff check_9c19719dea49_25 e
example : tests check_9c19719dea49_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
