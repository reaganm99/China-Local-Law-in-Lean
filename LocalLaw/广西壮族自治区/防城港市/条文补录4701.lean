import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第四条（节选）　市、县（市）人民政府应当加强对本行政区域内公共汽车客运工作的领导，在城市规划、财政金融、用地供给、设施建设、路权分配等方面优先保障公共汽车客运发展，引导公众优先选择公共汽车出行。
层级履行核对
-/
def check_3ef4a50c3a1c_4 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "加强对本行政区域内公共汽车客运工作的领导，在城市规划、财政金融、用地供给、设施建设、路权分配等方面优先保障公共汽车客运发展，引导公众优先选择公共汽车出行"⟩
theorem rule_3ef4a50c3a1c_4 (e : Evidence) :
    review check_3ef4a50c3a1c_4 e = .differentLevel ↔
    (e check_3ef4a50c3a1c_4).area = .yes ∧ ∃ k, (e check_3ef4a50c3a1c_4).category = some k ∧
      k ∉ check_3ef4a50c3a1c_4.named := other_level_iff check_3ef4a50c3a1c_4 e
example : tests check_3ef4a50c3a1c_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当按照绿色发展要求，在产业布局、财政投入、金融支持、土地利用等方面加强对建筑垃圾综合利用产业的扶持，鼓励和引导社会资本参与建筑垃圾综合利用项目。
层级履行核对
-/
def check_896600d8b3fc_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照绿色发展要求，在产业布局、财政投入、金融支持、土地利用等方面加强对建筑垃圾综合利用产业的扶持，鼓励和引导社会资本参与建筑垃圾综合利用项目"⟩
theorem rule_896600d8b3fc_28 (e : Evidence) :
    review check_896600d8b3fc_28 e = .differentLevel ↔
    (e check_896600d8b3fc_28).area = .yes ∧ ∃ k, (e check_896600d8b3fc_28).category = some k ∧
      k ∉ check_896600d8b3fc_28.named := other_level_iff check_896600d8b3fc_28 e
example : tests check_896600d8b3fc_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
