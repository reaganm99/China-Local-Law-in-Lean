import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十七条（节选）　经省人民代表大会常务委员会批准的地方性法规文本以及草案的说明、审议结果的报告和地方性法规修改、废止决定及解释，由常务委员会公布，
公告发布主体
-/
def check_d5f91d80b5c7_37 : Rule := ⟨"经省人民代表大会常务委员会批准的地方性法规文本以及草案的说明、审议结果的报告和地方性法规修改、废止决定及解释，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_d5f91d80b5c7_37 (e : Evidence) :
    review check_d5f91d80b5c7_37 e = .missing ↔ gap check_d5f91d80b5c7_37 e :=
  gap_iff check_d5f91d80b5c7_37 e
example : tests check_d5f91d80b5c7_37 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十八条（节选）　报请、批准、公布、印制、汇编等地方性法规及相关材料的审定工作由法制工作委员会负责。
办理管理主体
-/
def check_d5f91d80b5c7_38 : Rule := ⟨"报请、批准、公布、印制、汇编等地方性法规及相关材料的审定工作", "法制工作委员会", .administer, "负责", false, false⟩
theorem rule_d5f91d80b5c7_38 (e : Evidence) :
    review check_d5f91d80b5c7_38 e = .missing ↔ gap check_d5f91d80b5c7_38 e :=
  gap_iff check_d5f91d80b5c7_38 e
example : tests check_d5f91d80b5c7_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十九条（节选）　鼓励社会力量建设公共停车设施的具体办法，由市人民政府制定。
制定编制主体
-/
def check_c0ab153d938a_19 : Rule := ⟨"鼓励社会力量建设公共停车设施的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c0ab153d938a_19 (e : Evidence) :
    review check_c0ab153d938a_19 e = .missing ↔ gap check_c0ab153d938a_19 e :=
  gap_iff check_c0ab153d938a_19 e
example : tests check_c0ab153d938a_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三十七条（节选）　城市绿化补偿费标准和管理办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_a7dab256e405_37 : Rule := ⟨"城市绿化补偿费标准和管理办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_a7dab256e405_37 (e : Evidence) :
    review check_a7dab256e405_37 e = .missing ↔ gap check_a7dab256e405_37 e :=
  gap_iff check_a7dab256e405_37 e
example : tests check_a7dab256e405_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_b0b99f4349c8_9 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b0b99f4349c8_9 (e : Evidence) :
    review check_b0b99f4349c8_9 e = .missing ↔ gap check_b0b99f4349c8_9 e :=
  gap_iff check_b0b99f4349c8_9 e
example : tests check_b0b99f4349c8_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十二条（节选）　实施备案制度的具体办法由市人民政府制定，
制定编制主体
-/
def check_5b4100ec8d2b_22 : Rule := ⟨"实施备案制度的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5b4100ec8d2b_22 (e : Evidence) :
    review check_5b4100ec8d2b_22 e = .missing ↔ gap check_5b4100ec8d2b_22 e :=
  gap_iff check_5b4100ec8d2b_22 e
example : tests check_5b4100ec8d2b_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十八条（节选）　县（区）岩溶地下水取水量分配由市水行政主管部门确定。
决定审批主体
-/
def check_df5ebb7a5476_18 : Rule := ⟨"县（区）岩溶地下水取水量分配", "市水行政主管部门", .decide, "确定", false, false⟩
theorem rule_df5ebb7a5476_18 (e : Evidence) :
    review check_df5ebb7a5476_18 e = .missing ↔ gap check_df5ebb7a5476_18 e :=
  gap_iff check_df5ebb7a5476_18 e
example : tests check_df5ebb7a5476_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十一条（节选）　建筑区划内的供热管网、换热站等供热设施由建设单位负责建设。
办理管理主体
-/
def check_a3c4bd92e616_11 : Rule := ⟨"建筑区划内的供热管网、换热站等供热设施", "建设单位", .administer, "负责建设", false, false⟩
theorem rule_a3c4bd92e616_11 (e : Evidence) :
    review check_a3c4bd92e616_11 e = .missing ↔ gap check_a3c4bd92e616_11 e :=
  gap_iff check_a3c4bd92e616_11 e
example : tests check_a3c4bd92e616_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
