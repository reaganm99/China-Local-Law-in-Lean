import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第十一条（节选）　市、县人民政府应当组织交通运输、公安机关交通管理等部门，
组织活动
-/
def check_897f0c3823e0_11 : Rule := ⟨"市、县人民政府", .organize, "交通运输、公安机关交通管理等部门"⟩
theorem rule_897f0c3823e0_11 (e : Evidence) :
    review check_897f0c3823e0_11 e = .missing ↔ gap check_897f0c3823e0_11 e :=
  gap_iff check_897f0c3823e0_11 e
example : tests check_897f0c3823e0_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_b10c271d7b12_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_b10c271d7b12_4 (e : Evidence) :
    review check_b10c271d7b12_4 e = .missing ↔ gap check_b10c271d7b12_4 e :=
  gap_iff check_b10c271d7b12_4 e
example : tests check_b10c271d7b12_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第九条（节选）　市、县（区）人民政府应当加强城市市容和环境卫生宣传教育，
加强工作
-/
def check_b10c271d7b12_9 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市市容和环境卫生宣传教育"⟩
theorem rule_b10c271d7b12_9 (e : Evidence) :
    review check_b10c271d7b12_9 e = .missing ↔ gap check_b10c271d7b12_9 e :=
  gap_iff check_b10c271d7b12_9 e
example : tests check_b10c271d7b12_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强城市生活垃圾分类的宣传教育，
加强工作
-/
def check_7c1199979800_7 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .strengthen, "城市生活垃圾分类的宣传教育"⟩
theorem rule_7c1199979800_7 (e : Evidence) :
    review check_7c1199979800_7 e = .missing ↔ gap check_7c1199979800_7 e :=
  gap_iff check_7c1199979800_7 e
example : tests check_7c1199979800_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第三条（节选）　市、县（区）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_669c880f94e6_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_669c880f94e6_3 (e : Evidence) :
    review check_669c880f94e6_3 e = .missing ↔ gap check_669c880f94e6_3 e :=
  gap_iff check_669c880f94e6_3 e
example : tests check_669c880f94e6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第三条（节选）　市、县（区）人民政府应当加强对机动车和非道路移动机械排气污染防治工作的领导，
加强工作
-/
def check_d63706766b0d_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对机动车和非道路移动机械排气污染防治工作的领导"⟩
theorem rule_d63706766b0d_3 (e : Evidence) :
    review check_d63706766b0d_3 e = .missing ↔ gap check_d63706766b0d_3 e :=
  gap_iff check_d63706766b0d_3 e
example : tests check_d63706766b0d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强机动车和非道路移动机械排气污染防治法律、法规和有关知识的宣传教育工作。
加强工作
-/
def check_d63706766b0d_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "机动车和非道路移动机械排气污染防治法律、法规和有关知识的宣传教育工作"⟩
theorem rule_d63706766b0d_6 (e : Evidence) :
    review check_d63706766b0d_6 e = .missing ↔ gap check_d63706766b0d_6 e :=
  gap_iff check_d63706766b0d_6 e
example : tests check_d63706766b0d_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十七条（节选）　市、县、区人民政府应当加强对具有历史、艺术、科学价值的河湖工程建（构）筑物和遗址（迹）等的保护，
加强工作
-/
def check_dca7a61bd553_27 : Rule := ⟨"市、县、区人民政府", .strengthen, "对具有历史、艺术、科学价值的河湖工程建（构）筑物和遗址（迹）等的保护"⟩
theorem rule_dca7a61bd553_27 (e : Evidence) :
    review check_dca7a61bd553_27 e = .missing ↔ gap check_dca7a61bd553_27 e :=
  gap_iff check_dca7a61bd553_27 e
example : tests check_dca7a61bd553_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十九条（节选）　市、县、区人民政府应当加强对防洪工作的统一领导，
加强工作
-/
def check_dca7a61bd553_29 : Rule := ⟨"市、县、区人民政府", .strengthen, "对防洪工作的统一领导"⟩
theorem rule_dca7a61bd553_29 (e : Evidence) :
    review check_dca7a61bd553_29 e = .missing ↔ gap check_dca7a61bd553_29 e :=
  gap_iff check_dca7a61bd553_29 e
example : tests check_dca7a61bd553_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第五条（节选）　市人民政府及澧河干支流所在地县、区人民政府应当加强澧河集中式饮用水水源地保护工作的领导，
加强工作
-/
def check_3f0334e0b49b_5 : Rule := ⟨"市人民政府及澧河干支流所在地县、区人民政府", .strengthen, "澧河集中式饮用水水源地保护工作的领导"⟩
theorem rule_3f0334e0b49b_5 (e : Evidence) :
    review check_3f0334e0b49b_5 e = .missing ↔ gap check_3f0334e0b49b_5 e :=
  gap_iff check_3f0334e0b49b_5 e
example : tests check_3f0334e0b49b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第十四条（节选）　市人民政府及澧河干支流所在地县、区人民政府应当加强澧河集中式饮用水水源污染事故应急处置工作，
加强工作
-/
def check_3f0334e0b49b_14 : Rule := ⟨"市人民政府及澧河干支流所在地县、区人民政府", .strengthen, "澧河集中式饮用水水源污染事故应急处置工作"⟩
theorem rule_3f0334e0b49b_14 (e : Evidence) :
    review check_3f0334e0b49b_14 e = .missing ↔ gap check_3f0334e0b49b_14 e :=
  gap_iff check_3f0334e0b49b_14 e
example : tests check_3f0334e0b49b_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第三条（节选）　市、县、区人民政府应当加强对本行政区域内电动自行车管理工作的组织领导，
加强工作
-/
def check_ba19949f90c4_3 : Rule := ⟨"市、县、区人民政府", .strengthen, "对本行政区域内电动自行车管理工作的组织领导"⟩
theorem rule_ba19949f90c4_3 (e : Evidence) :
    review check_ba19949f90c4_3 e = .missing ↔ gap check_ba19949f90c4_3 e :=
  gap_iff check_ba19949f90c4_3 e
example : tests check_ba19949f90c4_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第八条（节选）　市、舞阳县人民政府及其有关部门应当加强贾湖遗址保护的宣传教育，
加强工作
-/
def check_76d96d07e4de_8 : Rule := ⟨"市、舞阳县人民政府及其有关部门", .strengthen, "贾湖遗址保护的宣传教育"⟩
theorem rule_76d96d07e4de_8 (e : Evidence) :
    review check_76d96d07e4de_8 e = .missing ↔ gap check_76d96d07e4de_8 e :=
  gap_iff check_76d96d07e4de_8 e
example : tests check_76d96d07e4de_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第七条（节选）　市、县（区）、乡（镇）人民政府、街道办事处以及有关部门应当加强黑臭水体防治相关法律法规和科普知识的宣传教育。
加强工作
-/
def check_eef22d6a95b2_7 : Rule := ⟨"市、县（区）、乡（镇）人民政府、街道办事处以及有关部门", .strengthen, "黑臭水体防治相关法律法规和科普知识的宣传教育"⟩
theorem rule_eef22d6a95b2_7 (e : Evidence) :
    review check_eef22d6a95b2_7 e = .missing ↔ gap check_eef22d6a95b2_7 e :=
  gap_iff check_eef22d6a95b2_7 e
example : tests check_eef22d6a95b2_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
