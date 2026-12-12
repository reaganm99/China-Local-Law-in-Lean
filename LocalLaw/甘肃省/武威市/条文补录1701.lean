import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强社会生活噪声污染防治法律法规和知识的宣传教育普及工作，
加强工作
-/
def check_f9203c805ef7_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "社会生活噪声污染防治法律法规和知识的宣传教育普及工作"⟩
theorem rule_f9203c805ef7_6 (e : Evidence) :
    review check_f9203c805ef7_6 e = .missing ↔ gap check_f9203c805ef7_6 e :=
  gap_iff check_f9203c805ef7_6 e
example : tests check_f9203c805ef7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第七条（节选）　市、县（区）人民政府及其相关部门应当加强绿化法律法规、绿化科学知识和建设生态宜居城市的宣传，
加强工作
-/
def check_4ab6886f219c_7 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "绿化法律法规、绿化科学知识和建设生态宜居城市的宣传"⟩
theorem rule_4ab6886f219c_7 (e : Evidence) :
    review check_4ab6886f219c_7 e = .missing ↔ gap check_4ab6886f219c_7 e :=
  gap_iff check_4ab6886f219c_7 e
example : tests check_4ab6886f219c_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十四条（节选）　市、县（区）人民政府住房和城乡建设、生态环境、交通运输、自然资源、水务、农业农村、城市管理等有关部门应当加强对建设施工和道路运输的监督管理，
加强工作
-/
def check_ded606e038a1_34 : Rule := ⟨"市、县（区）人民政府住房和城乡建设、生态环境、交通运输、自然资源、水务、农业农村、城市管理等有关部门", .strengthen, "对建设施工和道路运输的监督管理"⟩
theorem rule_ded606e038a1_34 (e : Evidence) :
    review check_ded606e038a1_34 e = .missing ↔ gap check_ded606e038a1_34 e :=
  gap_iff check_ded606e038a1_34 e
example : tests check_ded606e038a1_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第五十五条（节选）　市、县（区）人民政府应当加强对祭祀活动的监督管理，
加强工作
-/
def check_ded606e038a1_55 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对祭祀活动的监督管理"⟩
theorem rule_ded606e038a1_55 (e : Evidence) :
    review check_ded606e038a1_55 e = .missing ↔ gap check_ded606e038a1_55 e :=
  gap_iff check_ded606e038a1_55 e
example : tests check_ded606e038a1_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第五条（节选）　市、县（区）人民政府应当加强对本行政区域献血工作的领导，
加强工作
-/
def check_cffd34ff9a46_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域献血工作的领导"⟩
theorem rule_cffd34ff9a46_5 (e : Evidence) :
    review check_cffd34ff9a46_5 e = .missing ↔ gap check_cffd34ff9a46_5 e :=
  gap_iff check_cffd34ff9a46_5 e
example : tests check_cffd34ff9a46_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十六条（节选）　市、县（区）人民政府应当加强沙区植被管护，
加强工作
-/
def check_39c0eee88c4c_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "沙区植被管护"⟩
theorem rule_39c0eee88c4c_16 (e : Evidence) :
    review check_39c0eee88c4c_16 e = .missing ↔ gap check_39c0eee88c4c_16 e :=
  gap_iff check_39c0eee88c4c_16 e
example : tests check_39c0eee88c4c_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十一条（节选）　市、县（区）人民政府林业草原行政主管部门及有关湿地保护管理机构应当加强沙区湿地保护和建设，
加强工作
-/
def check_39c0eee88c4c_21 : Rule := ⟨"市、县（区）人民政府林业草原行政主管部门及有关湿地保护管理机构", .strengthen, "沙区湿地保护和建设"⟩
theorem rule_39c0eee88c4c_21 (e : Evidence) :
    review check_39c0eee88c4c_21 e = .missing ↔ gap check_39c0eee88c4c_21 e :=
  gap_iff check_39c0eee88c4c_21 e
example : tests check_39c0eee88c4c_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十四条（节选）　市、县（区）人民政府应当加强对重点设施、村庄、道路、河流等重点风沙危害区域和重点风沙口的治理，
加强工作
-/
def check_39c0eee88c4c_24 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对重点设施、村庄、道路、河流等重点风沙危害区域和重点风沙口的治理"⟩
theorem rule_39c0eee88c4c_24 (e : Evidence) :
    review check_39c0eee88c4c_24 e = .missing ↔ gap check_39c0eee88c4c_24 e :=
  gap_iff check_39c0eee88c4c_24 e
example : tests check_39c0eee88c4c_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
