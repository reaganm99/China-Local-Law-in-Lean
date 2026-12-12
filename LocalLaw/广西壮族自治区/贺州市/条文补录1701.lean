import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第五条（节选）　市、县（区）人民政府应当加强本行政区域内历史文化街区和历史建筑的保护和监督管理工作，
加强工作
-/
def check_cea88217bc4f_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "本行政区域内历史文化街区和历史建筑的保护和监督管理工作"⟩
theorem rule_cea88217bc4f_5 (e : Evidence) :
    review check_cea88217bc4f_5 e = .missing ↔ gap check_cea88217bc4f_5 e :=
  gap_iff check_cea88217bc4f_5 e
example : tests check_cea88217bc4f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第九条（节选）　市、县（区）人民政府以及有关部门应当组织开展历史文化街区和历史建筑保护的宣传教育活动，
组织开展活动
-/
def check_cea88217bc4f_9 : Rule := ⟨"市、县（区）人民政府以及有关部门", .organizeConduct, "历史文化街区和历史建筑保护的宣传教育活动"⟩
theorem rule_cea88217bc4f_9 (e : Evidence) :
    review check_cea88217bc4f_9 e = .missing ↔ gap check_cea88217bc4f_9 e :=
  gap_iff check_cea88217bc4f_9 e
example : tests check_cea88217bc4f_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第三十九条（节选）　城市管理主管部门应当组织开展地下管线普查；
组织开展活动
-/
def check_aff1c7d77bbf_39 : Rule := ⟨"城市管理主管部门", .organizeConduct, "地下管线普查"⟩
theorem rule_aff1c7d77bbf_39 (e : Evidence) :
    review check_aff1c7d77bbf_39 e = .missing ↔ gap check_aff1c7d77bbf_39 e :=
  gap_iff check_aff1c7d77bbf_39 e
example : tests check_aff1c7d77bbf_39 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第四条（节选）　市、城区人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_0905b5692c5c_4 : Rule := ⟨"市、城区人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_0905b5692c5c_4 (e : Evidence) :
    review check_0905b5692c5c_4 e = .missing ↔ gap check_0905b5692c5c_4 e :=
  gap_iff check_0905b5692c5c_4 e
example : tests check_0905b5692c5c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第十六条（节选）　市城市绿化行政主管部门应当加强对绿化工程施工过程的监督检查。
加强工作
-/
def check_0905b5692c5c_16 : Rule := ⟨"市城市绿化行政主管部门", .strengthen, "对绿化工程施工过程的监督检查"⟩
theorem rule_0905b5692c5c_16 (e : Evidence) :
    review check_0905b5692c5c_16 e = .missing ↔ gap check_0905b5692c5c_16 e :=
  gap_iff check_0905b5692c5c_16 e
example : tests check_0905b5692c5c_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十二条（节选）　市、县（区）人民政府工业和信息化主管部门应当加强碳酸钙行业规范管理，
加强工作
-/
def check_611785c54e3e_12 : Rule := ⟨"市、县（区）人民政府工业和信息化主管部门", .strengthen, "碳酸钙行业规范管理"⟩
theorem rule_611785c54e3e_12 (e : Evidence) :
    review check_611785c54e3e_12 e = .missing ↔ gap check_611785c54e3e_12 e :=
  gap_iff check_611785c54e3e_12 e
example : tests check_611785c54e3e_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十九条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构应当加强立法宣传工作，
加强工作
-/
def check_89df44f09412_69 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_89df44f09412_69 (e : Evidence) :
    review check_89df44f09412_69 e = .missing ↔ gap check_89df44f09412_69 e :=
  gap_iff check_89df44f09412_69 e
example : tests check_89df44f09412_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第七条（节选）　市、县（区）人民政府及防控查处机关、自然资源部门应当组织开展城乡规划法律法规宣传教育，
组织开展活动
-/
def check_feb7e2f8412a_7 : Rule := ⟨"市、县（区）人民政府及防控查处机关、自然资源部门", .organizeConduct, "城乡规划法律法规宣传教育"⟩
theorem rule_feb7e2f8412a_7 (e : Evidence) :
    review check_feb7e2f8412a_7 e = .missing ↔ gap check_feb7e2f8412a_7 e :=
  gap_iff check_feb7e2f8412a_7 e
example : tests check_feb7e2f8412a_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十条（节选）　古镇管理机构应当加强垃圾站点的标准化建设，
加强工作
-/
def check_ce885d2d1320_20 : Rule := ⟨"古镇管理机构", .strengthen, "垃圾站点的标准化建设"⟩
theorem rule_ce885d2d1320_20 (e : Evidence) :
    review check_ce885d2d1320_20 e = .missing ↔ gap check_ce885d2d1320_20 e :=
  gap_iff check_ce885d2d1320_20 e
example : tests check_ce885d2d1320_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
