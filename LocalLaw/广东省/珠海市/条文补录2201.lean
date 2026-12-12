import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第五条（节选）　联席会议日常工作由市水行政主管部门负责。
办理管理主体
-/
def check_c3a431782db0_5 : Rule := ⟨"联席会议日常工作", "市水行政主管部门", .administer, "负责", false, false⟩
theorem rule_c3a431782db0_5 (e : Evidence) :
    review check_c3a431782db0_5 e = .missing ↔ gap check_c3a431782db0_5 e :=
  gap_iff check_c3a431782db0_5 e
example : tests check_c3a431782db0_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十四条（节选）　具体办法由市精神文明建设委员会另行制定。
制定编制主体
-/
def check_a7368e6db50d_34 : Rule := ⟨"具体办法", "市精神文明建设委员会", .prepare, "制定", false, true⟩
theorem rule_a7368e6db50d_34 (e : Evidence) :
    review check_a7368e6db50d_34 e = .missing ↔ gap check_a7368e6db50d_34 e :=
  gap_iff check_a7368e6db50d_34 e
example : tests check_a7368e6db50d_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十条（节选）　合并单位档案的处置，由同级档案行政管理部门确定。
决定审批主体
-/
def check_fe9a5c343e04_30 : Rule := ⟨"合并单位档案的处置，", "同级档案行政管理部门", .decide, "确定", false, false⟩
theorem rule_fe9a5c343e04_30 (e : Evidence) :
    review check_fe9a5c343e04_30 e = .missing ↔ gap check_fe9a5c343e04_30 e :=
  gap_iff check_fe9a5c343e04_30 e
example : tests check_fe9a5c343e04_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十一条（节选）　市政府投资建设的港口公用性基础设施由港口主管部门负责管理和维护。
办理管理主体
-/
def check_4ad8bd349c7e_21 : Rule := ⟨"市政府投资建设的港口公用性基础设施", "港口主管部门", .administer, "负责管理和维护", false, false⟩
theorem rule_4ad8bd349c7e_21 (e : Evidence) :
    review check_4ad8bd349c7e_21 e = .missing ↔ gap check_4ad8bd349c7e_21 e :=
  gap_iff check_4ad8bd349c7e_21 e
example : tests check_4ad8bd349c7e_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十二条（节选）　港区内各种标志、标识由港口主管部门及其他有关部门和单位负责按有关规定设置、管理和维护。
办理管理主体
-/
def check_4ad8bd349c7e_22 : Rule := ⟨"港区内各种标志、标识", "港口主管部门及其他有关部门和单位", .administer, "负责按有关规定设置、管理和维护", false, false⟩
theorem rule_4ad8bd349c7e_22 (e : Evidence) :
    review check_4ad8bd349c7e_22 e = .missing ↔ gap check_4ad8bd349c7e_22 e :=
  gap_iff check_4ad8bd349c7e_22 e
example : tests check_4ad8bd349c7e_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五十四条（节选）　敏感岸线和特殊保护水域由市人民政府公布。
公告发布主体
-/
def check_0624062ffdf0_54 : Rule := ⟨"敏感岸线和特殊保护水域", "市人民政府", .publish, "公布", false, false⟩
theorem rule_0624062ffdf0_54 (e : Evidence) :
    review check_0624062ffdf0_54 e = .missing ↔ gap check_0624062ffdf0_54 e :=
  gap_iff check_0624062ffdf0_54 e
example : tests check_0624062ffdf0_54 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
