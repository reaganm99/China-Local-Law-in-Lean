import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第七条（节选）　市、县级人民政府应当加强对属地投资项目引进的统筹协调，
加强工作
-/
def check_485ca466dd1f_7 : Rule := ⟨"市、县级人民政府", .strengthen, "对属地投资项目引进的统筹协调"⟩
theorem rule_485ca466dd1f_7 (e : Evidence) :
    review check_485ca466dd1f_7 e = .missing ↔ gap check_485ca466dd1f_7 e :=
  gap_iff check_485ca466dd1f_7 e
example : tests check_485ca466dd1f_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十二条（节选）　市、城区人民政府应当组织开展品清湖潮汐论证，
组织开展活动
-/
def check_413127287423_12 : Rule := ⟨"市、城区人民政府", .organizeConduct, "品清湖潮汐论证"⟩
theorem rule_413127287423_12 (e : Evidence) :
    review check_413127287423_12 e = .missing ↔ gap check_413127287423_12 e :=
  gap_iff check_413127287423_12 e
example : tests check_413127287423_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四条（节选）　市、县级人民政府应当加强对市容和环境卫生管理工作的领导，
加强工作
-/
def check_54e14f82404f_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对市容和环境卫生管理工作的领导"⟩
theorem rule_54e14f82404f_4 (e : Evidence) :
    review check_54e14f82404f_4 e = .missing ↔ gap check_54e14f82404f_4 e :=
  gap_iff check_54e14f82404f_4 e
example : tests check_54e14f82404f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第四条（节选）　市、县级人民政府应当加强对城市管理工作的领导，
加强工作
-/
def check_a24f30ef88c4_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对城市管理工作的领导"⟩
theorem rule_a24f30ef88c4_4 (e : Evidence) :
    review check_a24f30ef88c4_4 e = .missing ↔ gap check_a24f30ef88c4_4 e :=
  gap_iff check_a24f30ef88c4_4 e
example : tests check_a24f30ef88c4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第六条（节选）　市、县级人民政府及其城市管理行政主管部门和有关部门应当加强城市管理宣传工作，
加强工作
-/
def check_a24f30ef88c4_6 : Rule := ⟨"市、县级人民政府及其城市管理行政主管部门和有关部门", .strengthen, "城市管理宣传工作"⟩
theorem rule_a24f30ef88c4_6 (e : Evidence) :
    review check_a24f30ef88c4_6 e = .missing ↔ gap check_a24f30ef88c4_6 e :=
  gap_iff check_a24f30ef88c4_6 e
example : tests check_a24f30ef88c4_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第四条（节选）　市、县级人民政府应当加强文化旅游发展工作的领导，
加强工作
-/
def check_fb670b6773b9_4 : Rule := ⟨"市、县级人民政府", .strengthen, "文化旅游发展工作的领导"⟩
theorem rule_fb670b6773b9_4 (e : Evidence) :
    review check_fb670b6773b9_4 e = .missing ↔ gap check_fb670b6773b9_4 e :=
  gap_iff check_fb670b6773b9_4 e
example : tests check_fb670b6773b9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第六条（节选）　市、县级人民政府应当加强本地文化旅游资源的宣传推广，
加强工作
-/
def check_fb670b6773b9_6 : Rule := ⟨"市、县级人民政府", .strengthen, "本地文化旅游资源的宣传推广"⟩
theorem rule_fb670b6773b9_6 (e : Evidence) :
    review check_fb670b6773b9_6 e = .missing ↔ gap check_fb670b6773b9_6 e :=
  gap_iff check_fb670b6773b9_6 e
example : tests check_fb670b6773b9_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第四条（节选）　市、县级人民政府应当加强对促进现代化海洋牧场发展工作的领导，
加强工作
-/
def check_b1902ca1f376_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对促进现代化海洋牧场发展工作的领导"⟩
theorem rule_b1902ca1f376_4 (e : Evidence) :
    review check_b1902ca1f376_4 e = .missing ↔ gap check_b1902ca1f376_4 e :=
  gap_iff check_b1902ca1f376_4 e
example : tests check_b1902ca1f376_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强海洋意识教育、海洋科普和海洋资源保护利用宣传，
加强工作
-/
def check_b1902ca1f376_7 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "海洋意识教育、海洋科普和海洋资源保护利用宣传"⟩
theorem rule_b1902ca1f376_7 (e : Evidence) :
    review check_b1902ca1f376_7 e = .missing ↔ gap check_b1902ca1f376_7 e :=
  gap_iff check_b1902ca1f376_7 e
example : tests check_b1902ca1f376_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十五条（节选）　市人民政府应当加强休闲渔业制度建设，
加强工作
-/
def check_b1902ca1f376_15 : Rule := ⟨"市人民政府", .strengthen, "休闲渔业制度建设"⟩
theorem rule_b1902ca1f376_15 (e : Evidence) :
    review check_b1902ca1f376_15 e = .missing ↔ gap check_b1902ca1f376_15 e :=
  gap_iff check_b1902ca1f376_15 e
example : tests check_b1902ca1f376_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第四条（节选）　市、县级人民政府应当加强对本行政区域内电力设施规划、建设、保护和供用电秩序维护工作的领导，
加强工作
-/
def check_0a0db946e73b_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对本行政区域内电力设施规划、建设、保护和供用电秩序维护工作的领导"⟩
theorem rule_0a0db946e73b_4 (e : Evidence) :
    review check_0a0db946e73b_4 e = .missing ↔ gap check_0a0db946e73b_4 e :=
  gap_iff check_0a0db946e73b_4 e
example : tests check_0a0db946e73b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第八条（节选）　各级机关、群团组织、企业事业单位、基层群众性自治组织、新闻媒体以及其他社会组织应当加强法治宣传教育，
加强工作
-/
def check_9cb46f0e8a75_8 : Rule := ⟨"各级机关、群团组织、企业事业单位、基层群众性自治组织、新闻媒体以及其他社会组织", .strengthen, "法治宣传教育"⟩
theorem rule_9cb46f0e8a75_8 (e : Evidence) :
    review check_9cb46f0e8a75_8 e = .missing ↔ gap check_9cb46f0e8a75_8 e :=
  gap_iff check_9cb46f0e8a75_8 e
example : tests check_9cb46f0e8a75_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第五条（节选）　市、县级人民政府应当加强对本行政区域内红色资源保护工作的领导和统筹协调，
加强工作
-/
def check_af3e5da15d36_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对本行政区域内红色资源保护工作的领导和统筹协调"⟩
theorem rule_af3e5da15d36_5 (e : Evidence) :
    review check_af3e5da15d36_5 e = .missing ↔ gap check_af3e5da15d36_5 e :=
  gap_iff check_af3e5da15d36_5 e
example : tests check_af3e5da15d36_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十条（节选）　市、县级人民政府应当组织开展红色资源调查工作，
组织开展活动
-/
def check_af3e5da15d36_10 : Rule := ⟨"市、县级人民政府", .organizeConduct, "红色资源调查工作"⟩
theorem rule_af3e5da15d36_10 (e : Evidence) :
    review check_af3e5da15d36_10 e = .missing ↔ gap check_af3e5da15d36_10 e :=
  gap_iff check_af3e5da15d36_10 e
example : tests check_af3e5da15d36_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
