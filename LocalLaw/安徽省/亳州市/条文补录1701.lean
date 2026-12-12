import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第九条（节选）　市、区人民政府应当组织开展历史文化名城保护的宣传教育活动，
组织开展活动
-/
def check_58af7047817d_9 : Rule := ⟨"市、区人民政府", .organizeConduct, "历史文化名城保护的宣传教育活动"⟩
theorem rule_58af7047817d_9 (e : Evidence) :
    review check_58af7047817d_9 e = .missing ↔ gap check_58af7047817d_9 e :=
  gap_iff check_58af7047817d_9 e
example : tests check_58af7047817d_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第四条（节选）　市、县（区）人民政府应当加强对住宅小区物业管理工作的领导，
加强工作
-/
def check_fc821af5943a_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对住宅小区物业管理工作的领导"⟩
theorem rule_fc821af5943a_4 (e : Evidence) :
    review check_fc821af5943a_4 e = .missing ↔ gap check_fc821af5943a_4 e :=
  gap_iff check_fc821af5943a_4 e
example : tests check_fc821af5943a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第三条（节选）　市、县（区）人民政府应当加强对本行政区域内住宅电梯安全管理工作的领导，
加强工作
-/
def check_d66c86b18850_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内住宅电梯安全管理工作的领导"⟩
theorem rule_d66c86b18850_3 (e : Evidence) :
    review check_d66c86b18850_3 e = .missing ↔ gap check_d66c86b18850_3 e :=
  gap_iff check_d66c86b18850_3 e
example : tests check_d66c86b18850_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_ba2e2f132241_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_ba2e2f132241_4 (e : Evidence) :
    review check_ba2e2f132241_4 e = .missing ↔ gap check_ba2e2f132241_4 e :=
  gap_iff check_ba2e2f132241_4 e
example : tests check_ba2e2f132241_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第七条（节选）　市、县（区）人民政府应当加强城市市容和环境卫生法律法规、科学知识的宣传教育，
加强工作
-/
def check_ba2e2f132241_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市市容和环境卫生法律法规、科学知识的宣传教育"⟩
theorem rule_ba2e2f132241_7 (e : Evidence) :
    review check_ba2e2f132241_7 e = .missing ↔ gap check_ba2e2f132241_7 e :=
  gap_iff check_ba2e2f132241_7 e
example : tests check_ba2e2f132241_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第八条（节选）　市、县人民政府应当组织城乡规划行政主管部门、城市绿化行政主管部门等共同编制城市绿化规划，
组织活动
-/
def check_cf94f0279985_8 : Rule := ⟨"市、县人民政府", .organize, "城乡规划行政主管部门、城市绿化行政主管部门等共同编制城市绿化规划"⟩
theorem rule_cf94f0279985_8 (e : Evidence) :
    review check_cf94f0279985_8 e = .missing ↔ gap check_cf94f0279985_8 e :=
  gap_iff check_cf94f0279985_8 e
example : tests check_cf94f0279985_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第三条（节选）　市、县（区）人民政府应当加强本行政区域内城市道路交通秩序管理工作的领导，
加强工作
-/
def check_cec91aac5cfd_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "本行政区域内城市道路交通秩序管理工作的领导"⟩
theorem rule_cec91aac5cfd_3 (e : Evidence) :
    review check_cec91aac5cfd_3 e = .missing ↔ gap check_cec91aac5cfd_3 e :=
  gap_iff check_cec91aac5cfd_3 e
example : tests check_cec91aac5cfd_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十三条（节选）　各级人民政府应当开展吸烟危害和公共场所控制吸烟宣传教育，
开展活动
-/
def check_10f7a59474f3_13 : Rule := ⟨"各级人民政府", .conduct, "吸烟危害和公共场所控制吸烟宣传教育"⟩
theorem rule_10f7a59474f3_13 (e : Evidence) :
    review check_10f7a59474f3_13 e = .missing ↔ gap check_10f7a59474f3_13 e :=
  gap_iff check_10f7a59474f3_13 e
example : tests check_10f7a59474f3_13 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第三条（节选）　市、县（区）人民政府应当加强对餐饮业油烟污染防治工作的领导，
加强工作
-/
def check_4f72969ad21d_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对餐饮业油烟污染防治工作的领导"⟩
theorem rule_4f72969ad21d_3 (e : Evidence) :
    review check_4f72969ad21d_3 e = .missing ↔ gap check_4f72969ad21d_3 e :=
  gap_iff check_4f72969ad21d_3 e
example : tests check_4f72969ad21d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
