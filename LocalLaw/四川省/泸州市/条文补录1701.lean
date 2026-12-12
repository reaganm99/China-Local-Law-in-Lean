import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第六条（节选）　市、区人民政府应当组织开展宣传教育活动，
组织开展活动
-/
def check_351d3dfb8959_6 : Rule := ⟨"市、区人民政府", .organizeConduct, "宣传教育活动"⟩
theorem rule_351d3dfb8959_6 (e : Evidence) :
    review check_351d3dfb8959_6 e = .missing ↔ gap check_351d3dfb8959_6 e :=
  gap_iff check_351d3dfb8959_6 e
example : tests check_351d3dfb8959_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第二十三条（节选）　市、县（区）网格化工作机构应当加强信息安全管理，
加强工作
-/
def check_d6dd2227706e_23 : Rule := ⟨"市、县（区）网格化工作机构", .strengthen, "信息安全管理"⟩
theorem rule_d6dd2227706e_23 (e : Evidence) :
    review check_d6dd2227706e_23 e = .missing ↔ gap check_d6dd2227706e_23 e :=
  gap_iff check_d6dd2227706e_23 e
example : tests check_d6dd2227706e_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内历史风貌建筑和历史风貌建筑区的保护利用和监督管理，
加强工作
-/
def check_05671ee0ffd9_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内历史风貌建筑和历史风貌建筑区的保护利用和监督管理"⟩
theorem rule_05671ee0ffd9_4 (e : Evidence) :
    review check_05671ee0ffd9_4 e = .missing ↔ gap check_05671ee0ffd9_4 e :=
  gap_iff check_05671ee0ffd9_4 e
example : tests check_05671ee0ffd9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第九条（节选）　机关、团体、企业事业单位、居（村）民委员会应当加强对市容和环境卫生法律法规和相关知识的宣传，
加强工作
-/
def check_e4c724de63d9_9 : Rule := ⟨"机关、团体、企业事业单位、居（村）民委员会", .strengthen, "对市容和环境卫生法律法规和相关知识的宣传"⟩
theorem rule_e4c724de63d9_9 (e : Evidence) :
    review check_e4c724de63d9_9 e = .missing ↔ gap check_e4c724de63d9_9 e :=
  gap_iff check_e4c724de63d9_9 e
example : tests check_e4c724de63d9_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十三条（节选）　市、县（区）人民政府应当加强太平渡、二郎渡等红军四渡赤水战役重要革命遗址遗迹和纪念设施的保护，
加强工作
-/
def check_7794bf47bbd3_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "太平渡、二郎渡等红军四渡赤水战役重要革命遗址遗迹和纪念设施的保护"⟩
theorem rule_7794bf47bbd3_13 (e : Evidence) :
    review check_7794bf47bbd3_13 e = .missing ↔ gap check_7794bf47bbd3_13 e :=
  gap_iff check_7794bf47bbd3_13 e
example : tests check_7794bf47bbd3_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十五条（节选）　市、县（区）人民政府应当加强对老窖池、老作坊、储酒空间和酿酒技艺等白酒历史文化遗产的保护和利用，
加强工作
-/
def check_7794bf47bbd3_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对老窖池、老作坊、储酒空间和酿酒技艺等白酒历史文化遗产的保护和利用"⟩
theorem rule_7794bf47bbd3_15 (e : Evidence) :
    review check_7794bf47bbd3_15 e = .missing ↔ gap check_7794bf47bbd3_15 e :=
  gap_iff check_7794bf47bbd3_15 e
example : tests check_7794bf47bbd3_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强国内和国际文化旅游交流合作，
加强工作
-/
def check_7794bf47bbd3_21 : Rule := ⟨"市、县（区）人民政府", .strengthen, "国内和国际文化旅游交流合作"⟩
theorem rule_7794bf47bbd3_21 (e : Evidence) :
    review check_7794bf47bbd3_21 e = .missing ↔ gap check_7794bf47bbd3_21 e :=
  gap_iff check_7794bf47bbd3_21 e
example : tests check_7794bf47bbd3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十二条（节选）　市、县（区）人民政府应当加强对红军四渡赤水太平渡陈列馆、石厢子会议旧址、泸顺起义旧址—龙透关以及护国战争战壕遗址等爱国主义教育基地、国防教育基地以及革命纪念设施的建设、管理和使用，
加强工作
-/
def check_7271edafc76c_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对红军四渡赤水太平渡陈列馆、石厢子会议旧址、泸顺起义旧址—龙透关以及护国战争战壕遗址等爱国主义教育基地、国防教育基地以及革命纪念设施的建设、管理和使用"⟩
theorem rule_7271edafc76c_12 (e : Evidence) :
    review check_7271edafc76c_12 e = .missing ↔ gap check_7271edafc76c_12 e :=
  gap_iff check_7271edafc76c_12 e
example : tests check_7271edafc76c_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十七条（节选）　建设单位应当组织对建设项目中海绵城市建设内容进行专项验收。
组织活动
-/
def check_23566d75acb0_17 : Rule := ⟨"建设单位", .organize, "对建设项目中海绵城市建设内容进行专项验收"⟩
theorem rule_23566d75acb0_17 (e : Evidence) :
    review check_23566d75acb0_17 e = .missing ↔ gap check_23566d75acb0_17 e :=
  gap_iff check_23566d75acb0_17 e
example : tests check_23566d75acb0_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第九条（节选）　各级各类学校应当组织开展生活垃圾分类知识普及教育。
组织开展活动
-/
def check_9ddc0d9a03f8_9 : Rule := ⟨"各级各类学校", .organizeConduct, "生活垃圾分类知识普及教育"⟩
theorem rule_9ddc0d9a03f8_9 (e : Evidence) :
    review check_9ddc0d9a03f8_9 e = .missing ↔ gap check_9ddc0d9a03f8_9 e :=
  gap_iff check_9ddc0d9a03f8_9 e
example : tests check_9ddc0d9a03f8_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十八条（节选）　市、县（区）人民政府及有关部门应当加强红色精神资源的收集、整理、传承、传播，
加强工作
-/
def check_4236045c0ac9_28 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "红色精神资源的收集、整理、传承、传播"⟩
theorem rule_4236045c0ac9_28 (e : Evidence) :
    review check_4236045c0ac9_28 e = .missing ↔ gap check_4236045c0ac9_28 e :=
  gap_iff check_4236045c0ac9_28 e
example : tests check_4236045c0ac9_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第九条（节选）　市、县（区）、乡（镇）人民政府应当加强对城乡规划法律、法规和违法建设治理的宣传，
加强工作
-/
def check_c33ddbb2cd12_9 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .strengthen, "对城乡规划法律、法规和违法建设治理的宣传"⟩
theorem rule_c33ddbb2cd12_9 (e : Evidence) :
    review check_c33ddbb2cd12_9 e = .missing ↔ gap check_c33ddbb2cd12_9 e :=
  gap_iff check_c33ddbb2cd12_9 e
example : tests check_c33ddbb2cd12_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
