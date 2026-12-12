import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强科技特派员创业基地建设，
加强工作
-/
def check_1337f75b0e61_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "科技特派员创业基地建设"⟩
theorem rule_1337f75b0e61_20 (e : Evidence) :
    review check_1337f75b0e61_20 e = .missing ↔ gap check_1337f75b0e61_20 e :=
  gap_iff check_1337f75b0e61_20 e
example : tests check_1337f75b0e61_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第六条（节选）　市、县级人民政府应当组织城乡规划、城市园林绿化等行政主管部门共同编制城市绿地系统规划，
组织活动
-/
def check_fb5617368fec_6 : Rule := ⟨"市、县级人民政府", .organize, "城乡规划、城市园林绿化等行政主管部门共同编制城市绿地系统规划"⟩
theorem rule_fb5617368fec_6 (e : Evidence) :
    review check_fb5617368fec_6 e = .missing ↔ gap check_fb5617368fec_6 e :=
  gap_iff check_fb5617368fec_6 e
example : tests check_fb5617368fec_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市防洪排涝工作信息化建设，
加强工作
-/
def check_1d6a08926a99_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市防洪排涝工作信息化建设"⟩
theorem rule_1d6a08926a99_7 (e : Evidence) :
    review check_1d6a08926a99_7 e = .missing ↔ gap check_1d6a08926a99_7 e :=
  gap_iff check_1d6a08926a99_7 e
example : tests check_1d6a08926a99_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织水行政主管部门、城市排水主管部门和其他有关部门依据流域防洪规划、上一级人民政府区域防洪规划，
组织活动
-/
def check_1d6a08926a99_10 : Rule := ⟨"市、县（市、区）人民政府", .organize, "水行政主管部门、城市排水主管部门和其他有关部门依据流域防洪规划、上一级人民政府区域防洪规划"⟩
theorem rule_1d6a08926a99_10 (e : Evidence) :
    review check_1d6a08926a99_10 e = .missing ↔ gap check_1d6a08926a99_10 e :=
  gap_iff check_1d6a08926a99_10 e
example : tests check_1d6a08926a99_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_0d5594b6f57e_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_0d5594b6f57e_4 (e : Evidence) :
    review check_0d5594b6f57e_4 e = .missing ↔ gap check_0d5594b6f57e_4 e :=
  gap_iff check_0d5594b6f57e_4 e
example : tests check_0d5594b6f57e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十三条（节选）　建瓯历史文化名城保护主管部门应当加强对历史建筑构件回收、存储、保护、再利用的管理监督。
加强工作
-/
def check_9db674fea313_33 : Rule := ⟨"建瓯历史文化名城保护主管部门", .strengthen, "对历史建筑构件回收、存储、保护、再利用的管理监督"⟩
theorem rule_9db674fea313_33 (e : Evidence) :
    review check_9db674fea313_33 e = .missing ↔ gap check_9db674fea313_33 e :=
  gap_iff check_9db674fea313_33 e
example : tests check_9db674fea313_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第九条（节选）　市、县两级人民政府及其有关部门应当加强朱子文化遗存保护的宣传教育，
加强工作
-/
def check_e2baa7a7ae66_9 : Rule := ⟨"市、县两级人民政府及其有关部门", .strengthen, "朱子文化遗存保护的宣传教育"⟩
theorem rule_e2baa7a7ae66_9 (e : Evidence) :
    review check_e2baa7a7ae66_9 e = .missing ↔ gap check_e2baa7a7ae66_9 e :=
  gap_iff check_e2baa7a7ae66_9 e
example : tests check_e2baa7a7ae66_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十四条（节选）　市、县、乡三级人民政府应当加强朱子文化遗存周边区域的环境保护，
加强工作
-/
def check_e2baa7a7ae66_24 : Rule := ⟨"市、县、乡三级人民政府", .strengthen, "朱子文化遗存周边区域的环境保护"⟩
theorem rule_e2baa7a7ae66_24 (e : Evidence) :
    review check_e2baa7a7ae66_24 e = .missing ↔ gap check_e2baa7a7ae66_24 e :=
  gap_iff check_e2baa7a7ae66_24 e
example : tests check_e2baa7a7ae66_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第七条（节选）　市、县（市、区）人民政府及相关部门应当加强海绵城市建设管理的智能化和信息化建设，
加强工作
-/
def check_fe51e9f285c0_7 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .strengthen, "海绵城市建设管理的智能化和信息化建设"⟩
theorem rule_fe51e9f285c0_7 (e : Evidence) :
    review check_fe51e9f285c0_7 e = .missing ↔ gap check_fe51e9f285c0_7 e :=
  gap_iff check_fe51e9f285c0_7 e
example : tests check_fe51e9f285c0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十二条（节选）　市、县级文物行政主管部门应当开展革命标语、题刻、宣传画、墨书等的专题调查和研究，
开展活动
-/
def check_d39b0398f916_22 : Rule := ⟨"市、县级文物行政主管部门", .conduct, "革命标语、题刻、宣传画、墨书等的专题调查和研究"⟩
theorem rule_d39b0398f916_22 (e : Evidence) :
    review check_d39b0398f916_22 e = .missing ↔ gap check_d39b0398f916_22 e :=
  gap_iff check_d39b0398f916_22 e
example : tests check_d39b0398f916_22 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
