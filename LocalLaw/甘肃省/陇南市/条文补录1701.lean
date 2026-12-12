import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第二十七条（节选）　生态环境、农业农村主管部门应当加强土壤保护和污染防治，
加强工作
-/
def check_a64400ca802b_27 : Rule := ⟨"生态环境、农业农村主管部门", .strengthen, "土壤保护和污染防治"⟩
theorem rule_a64400ca802b_27 (e : Evidence) :
    review check_a64400ca802b_27 e = .missing ↔ gap check_a64400ca802b_27 e :=
  gap_iff check_a64400ca802b_27 e
example : tests check_a64400ca802b_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十四条（节选）　市、县（区）国家机关、企业事业单位、人民团体、社会组织应当加强对哈达铺红军长征精神思想内涵和时代价值的研究阐释，
加强工作
-/
def check_df932d460ccb_24 : Rule := ⟨"市、县（区）国家机关、企业事业单位、人民团体、社会组织", .strengthen, "对哈达铺红军长征精神思想内涵和时代价值的研究阐释"⟩
theorem rule_df932d460ccb_24 (e : Evidence) :
    review check_df932d460ccb_24 e = .missing ↔ gap check_df932d460ccb_24 e :=
  gap_iff check_df932d460ccb_24 e
example : tests check_df932d460ccb_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城乡环境卫生综合治理的组织领导，
加强工作
-/
def check_f6fb202c9c35_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城乡环境卫生综合治理的组织领导"⟩
theorem rule_f6fb202c9c35_4 (e : Evidence) :
    review check_f6fb202c9c35_4 e = .missing ↔ gap check_f6fb202c9c35_4 e :=
  gap_iff check_f6fb202c9c35_4 e
example : tests check_f6fb202c9c35_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强城乡环境卫生综合治理的宣传教育，
加强工作
-/
def check_f6fb202c9c35_6 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .strengthen, "城乡环境卫生综合治理的宣传教育"⟩
theorem rule_f6fb202c9c35_6 (e : Evidence) :
    review check_f6fb202c9c35_6 e = .missing ↔ gap check_f6fb202c9c35_6 e :=
  gap_iff check_f6fb202c9c35_6 e
example : tests check_f6fb202c9c35_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十九条（节选）　市、县（区）人民政府及其相关部门应当加强协调配合，
加强工作
-/
def check_0eab1c420efe_19 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "协调配合"⟩
theorem rule_0eab1c420efe_19 (e : Evidence) :
    review check_0eab1c420efe_19 e = .missing ↔ gap check_0eab1c420efe_19 e :=
  gap_iff check_0eab1c420efe_19 e
example : tests check_0eab1c420efe_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十一条（节选）　市、武都区林业和草原主管部门应当加强南北两山绿化科学技术研究与创新，
加强工作
-/
def check_2147d27e730c_11 : Rule := ⟨"市、武都区林业和草原主管部门", .strengthen, "南北两山绿化科学技术研究与创新"⟩
theorem rule_2147d27e730c_11 (e : Evidence) :
    review check_2147d27e730c_11 e = .missing ↔ gap check_2147d27e730c_11 e :=
  gap_iff check_2147d27e730c_11 e
example : tests check_2147d27e730c_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
