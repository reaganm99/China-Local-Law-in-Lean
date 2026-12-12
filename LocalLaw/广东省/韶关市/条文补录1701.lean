import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内传统村落保护和利用工作的领导，
加强工作
-/
def check_da5f5b2408cd_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内传统村落保护和利用工作的领导"⟩
theorem rule_da5f5b2408cd_4 (e : Evidence) :
    review check_da5f5b2408cd_4 e = .missing ↔ gap check_da5f5b2408cd_4 e :=
  gap_iff check_da5f5b2408cd_4 e
example : tests check_da5f5b2408cd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第三条（节选）　县（市、区）人民政府应当加强农村公共消防设施规划建设，
加强工作
-/
def check_61f57272cf02_3 : Rule := ⟨"县（市、区）人民政府", .strengthen, "农村公共消防设施规划建设"⟩
theorem rule_61f57272cf02_3 (e : Evidence) :
    review check_61f57272cf02_3 e = .missing ↔ gap check_61f57272cf02_3 e :=
  gap_iff check_61f57272cf02_3 e
example : tests check_61f57272cf02_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十二条（节选）　县（市、区）、镇（乡）人民政府应当加强农村消防通道建设和维护。
加强工作
-/
def check_61f57272cf02_12 : Rule := ⟨"县（市、区）、镇（乡）人民政府", .strengthen, "农村消防通道建设和维护"⟩
theorem rule_61f57272cf02_12 (e : Evidence) :
    review check_61f57272cf02_12 e = .missing ↔ gap check_61f57272cf02_12 e :=
  gap_iff check_61f57272cf02_12 e
example : tests check_61f57272cf02_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十三条（节选）　县（市、区）、镇（乡）人民政府应当加强农村消防水源建设。
加强工作
-/
def check_61f57272cf02_13 : Rule := ⟨"县（市、区）、镇（乡）人民政府", .strengthen, "农村消防水源建设"⟩
theorem rule_61f57272cf02_13 (e : Evidence) :
    review check_61f57272cf02_13 e = .missing ↔ gap check_61f57272cf02_13 e :=
  gap_iff check_61f57272cf02_13 e
example : tests check_61f57272cf02_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关主管部门应当组织开展农村饮用水水源保护宣传教育工作。
组织开展活动
-/
def check_8221f45b0d5c_6 : Rule := ⟨"市、县（市、区）人民政府及其有关主管部门", .organizeConduct, "农村饮用水水源保护宣传教育工作"⟩
theorem rule_8221f45b0d5c_6 (e : Evidence) :
    review check_8221f45b0d5c_6 e = .missing ↔ gap check_8221f45b0d5c_6 e :=
  gap_iff check_8221f45b0d5c_6 e
example : tests check_8221f45b0d5c_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十条（节选）　市、县(市、区)人民政府应当加强农村饮用水水源水质监测监督管理，
加强工作
-/
def check_8221f45b0d5c_20 : Rule := ⟨"市、县(市、区)人民政府", .strengthen, "农村饮用水水源水质监测监督管理"⟩
theorem rule_8221f45b0d5c_20 (e : Evidence) :
    review check_8221f45b0d5c_20 e = .missing ↔ gap check_8221f45b0d5c_20 e :=
  gap_iff check_8221f45b0d5c_20 e
example : tests check_8221f45b0d5c_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内城市绿地规划、建设和管理工作的领导，
加强工作
-/
def check_381d4f5ef043_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内城市绿地规划、建设和管理工作的领导"⟩
theorem rule_381d4f5ef043_3 (e : Evidence) :
    review check_381d4f5ef043_3 e = .missing ↔ gap check_381d4f5ef043_3 e :=
  gap_iff check_381d4f5ef043_3 e
example : tests check_381d4f5ef043_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十七条（节选）　市、县（市、区）精神文明建设工作机构和有关部门应当组织开展道德模范、身边好人、最美人物、优秀志愿者、美德少年等道德先进人物评选与表彰活动。
组织开展活动
-/
def check_f2c5ccbe066d_27 : Rule := ⟨"市、县（市、区）精神文明建设工作机构和有关部门", .organizeConduct, "道德模范、身边好人、最美人物、优秀志愿者、美德少年等道德先进人物评选与表彰活动"⟩
theorem rule_f2c5ccbe066d_27 (e : Evidence) :
    review check_f2c5ccbe066d_27 e = .missing ↔ gap check_f2c5ccbe066d_27 e :=
  gap_iff check_f2c5ccbe066d_27 e
example : tests check_f2c5ccbe066d_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十八条（节选）　国家机关、企业事业单位、社会团体应当开展文明行为宣传教育活动，
开展活动
-/
def check_f2c5ccbe066d_38 : Rule := ⟨"国家机关、企业事业单位、社会团体", .conduct, "文明行为宣传教育活动"⟩
theorem rule_f2c5ccbe066d_38 (e : Evidence) :
    review check_f2c5ccbe066d_38 e = .missing ↔ gap check_f2c5ccbe066d_38 e :=
  gap_iff check_f2c5ccbe066d_38 e
example : tests check_f2c5ccbe066d_38 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_696130ab9e2d_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_696130ab9e2d_3 (e : Evidence) :
    review check_696130ab9e2d_3 e = .missing ↔ gap check_696130ab9e2d_3 e :=
  gap_iff check_696130ab9e2d_3 e
example : tests check_696130ab9e2d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
