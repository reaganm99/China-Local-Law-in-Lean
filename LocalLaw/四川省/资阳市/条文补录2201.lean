import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十二条（节选）　城市道路、桥梁、地下通道、公共广场、公共水域等公共区域的容貌和环境卫生，由城市管理行政执法部门负责。
办理管理主体
-/
def check_c5a06f06bd49_12 : Rule := ⟨"城市道路、桥梁、地下通道、公共广场、公共水域等公共区域的容貌和环境卫生，", "城市管理行政执法部门", .administer, "负责", false, false⟩
theorem rule_c5a06f06bd49_12 (e : Evidence) :
    review check_c5a06f06bd49_12 e = .missing ↔ gap check_c5a06f06bd49_12 e :=
  gap_iff check_c5a06f06bd49_12 e
example : tests check_c5a06f06bd49_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十八条（节选）　无法确权的废弃杆、管线，由城市管理行政执法部门组织拆除。
组织实施主体
-/
def check_c5a06f06bd49_18 : Rule := ⟨"无法确权的废弃杆、管线，", "城市管理行政执法部门", .organize, "组织拆除", false, false⟩
theorem rule_c5a06f06bd49_18 (e : Evidence) :
    review check_c5a06f06bd49_18 e = .missing ↔ gap check_c5a06f06bd49_18 e :=
  gap_iff check_c5a06f06bd49_18 e
example : tests check_c5a06f06bd49_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十二条（节选）　具体办法由市、县（区）人民政府制定。
制定编制主体
-/
def check_be2d2b58c510_12 : Rule := ⟨"具体办法", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_be2d2b58c510_12 (e : Evidence) :
    review check_be2d2b58c510_12 e = .missing ↔ gap check_be2d2b58c510_12 e :=
  gap_iff check_be2d2b58c510_12 e
example : tests check_be2d2b58c510_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十六条（节选）　政府投资建设和设置的机动车停车设施，管理主体由同级人民政府依法确定。
决定审批主体
-/
def check_be2d2b58c510_16 : Rule := ⟨"政府投资建设和设置的机动车停车设施，管理主体", "同级人民政府", .decide, "确定", true, false⟩
theorem rule_be2d2b58c510_16 (e : Evidence) :
    review check_be2d2b58c510_16 e = .missing ↔ gap check_be2d2b58c510_16 e :=
  gap_iff check_be2d2b58c510_16 e
example : tests check_be2d2b58c510_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第八条（节选）　实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_575e05332953_8 : Rule := ⟨"实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_575e05332953_8 (e : Evidence) :
    review check_575e05332953_8 e = .missing ↔ gap check_575e05332953_8 e :=
  gap_iff check_575e05332953_8 e
example : tests check_575e05332953_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第三十二条（节选）　安岳县行政区域内尚未核定为文物保护单位的石刻文物，由安岳县人民政府文物主管部门登记并予以公布，
办理管理主体
-/
def check_6ddd552e21a3_32 : Rule := ⟨"安岳县行政区域内尚未核定为文物保护单位的石刻文物，", "安岳县人民政府文物主管部门", .administer, "登记并予以公布", false, false⟩
theorem rule_6ddd552e21a3_32 (e : Evidence) :
    review check_6ddd552e21a3_32 e = .missing ↔ gap check_6ddd552e21a3_32 e :=
  gap_iff check_6ddd552e21a3_32 e
example : tests check_6ddd552e21a3_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第二十条（节选）　具体办法由县级人民政府制定。
制定编制主体
-/
def check_5ac08cec1af6_20 : Rule := ⟨"具体办法", "县级人民政府", .prepare, "制定", false, false⟩
theorem rule_5ac08cec1af6_20 (e : Evidence) :
    review check_5ac08cec1af6_20 e = .missing ↔ gap check_5ac08cec1af6_20 e :=
  gap_iff check_5ac08cec1af6_20 e
example : tests check_5ac08cec1af6_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
