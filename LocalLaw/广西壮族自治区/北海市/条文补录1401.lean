import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第八条（节选）　农贸市场的新建、改建、扩建应当符合本市、县农贸市场专项规划和农贸市场建设与管理规范要求。
规定要求核对
-/
def check_1ceda34ac6d6_8 : Rule := ⟨.provisions, "农贸市场的新建、改建、扩建", "符合", "本市、县农贸市场专项规划和农贸市场建设与管理规范要求", []⟩
theorem rule_1ceda34ac6d6_8 (e : Evidence) :
    review check_1ceda34ac6d6_8 e = .unmet ↔ gap check_1ceda34ac6d6_8 e :=
  gap_iff check_1ceda34ac6d6_8 e
example : tests check_1ceda34ac6d6_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第十三条（节选）　建（构）筑物的外立面应当符合城市容貌标准，
标准规范核对
-/
def check_1a2c3b94b74e_13 : Rule := ⟨.technical, "建（构）筑物的外立面", "符合", "城市容貌标准", []⟩
theorem rule_1a2c3b94b74e_13 (e : Evidence) :
    review check_1a2c3b94b74e_13 e = .unmet ↔ gap check_1a2c3b94b74e_13 e :=
  gap_iff check_1a2c3b94b74e_13 e
example : tests check_1a2c3b94b74e_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第十六条（节选）　临时经营摊点的经营者应当遵守有关经营时间、地点等管理规定，
规定要求核对
-/
def check_1a2c3b94b74e_16 : Rule := ⟨.provisions, "临时经营摊点的经营者", "遵守", "有关经营时间、地点等管理规定", []⟩
theorem rule_1a2c3b94b74e_16 (e : Evidence) :
    review check_1a2c3b94b74e_16 e = .unmet ↔ gap check_1a2c3b94b74e_16 e :=
  gap_iff check_1a2c3b94b74e_16 e
example : tests check_1a2c3b94b74e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第二十四条（节选）　户外广告设施应当符合城市容貌标准和技术规范，
标准规范核对
-/
def check_1a2c3b94b74e_24 : Rule := ⟨.technical, "户外广告设施", "符合", "城市容貌标准和技术规范", []⟩
theorem rule_1a2c3b94b74e_24 (e : Evidence) :
    review check_1a2c3b94b74e_24 e = .unmet ↔ gap check_1a2c3b94b74e_24 e :=
  gap_iff check_1a2c3b94b74e_24 e
example : tests check_1a2c3b94b74e_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十八条（节选）　修剪树木应当遵循兼顾树木正常生长、美观和设施安全使用的原则，
并列原则核对
-/
def check_5beb8b9688e2_18 : Rule := ⟨.principles, "修剪树木", "遵循", "兼顾树木正常生长", ["美观和设施安全使用"]⟩
theorem rule_5beb8b9688e2_18 (e : Evidence) :
    review check_5beb8b9688e2_18 e = .unmet ↔ gap check_5beb8b9688e2_18 e :=
  gap_iff check_5beb8b9688e2_18 e
example : tests check_5beb8b9688e2_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第四条（节选）　民宿的发展应当遵循政策引导、属地统筹、部门监管、行业自律、便利准入的原则，
并列原则核对
-/
def check_81b656b923e3_4 : Rule := ⟨.principles, "民宿的发展", "遵循", "政策引导", ["属地统筹", "部门监管", "行业自律", "便利准入"]⟩
theorem rule_81b656b923e3_4 (e : Evidence) :
    review check_81b656b923e3_4 e = .unmet ↔ gap check_81b656b923e3_4 e :=
  gap_iff check_81b656b923e3_4 e
example : tests check_81b656b923e3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十条（节选）　海丝史迹的展示与利用应当符合有关法律法规的规定，
规定要求核对
-/
def check_cdb6d0aa831b_20 : Rule := ⟨.provisions, "海丝史迹的展示与利用", "符合", "有关法律法规的规定", []⟩
theorem rule_cdb6d0aa831b_20 (e : Evidence) :
    review check_cdb6d0aa831b_20 e = .unmet ↔ gap check_cdb6d0aa831b_20 e :=
  gap_iff check_cdb6d0aa831b_20 e
example : tests check_cdb6d0aa831b_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十七条（节选）　交通设施建设、村镇建设、旅游设施建设等建设项目，应当符合涠洲岛生态环境保护规划要求，
规划方案核对
-/
def check_f3bf2095b7ad_27 : Rule := ⟨.planning, "交通设施建设、村镇建设、旅游设施建设等建设项目，", "符合", "涠洲岛生态环境保护规划要求", []⟩
theorem rule_f3bf2095b7ad_27 (e : Evidence) :
    review check_f3bf2095b7ad_27 e = .unmet ↔ gap check_f3bf2095b7ad_27 e :=
  gap_iff check_f3bf2095b7ad_27 e
example : tests check_f3bf2095b7ad_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十四条（节选）　在涠洲岛进行文艺演出、影视拍摄、教学科研、参观考察等活动的单位和个人，应当遵守有关管理制度，
规定要求核对
-/
def check_f3bf2095b7ad_34 : Rule := ⟨.provisions, "在涠洲岛进行文艺演出、影视拍摄、教学科研、参观考察等活动的单位和个人，", "遵守", "有关管理制度", []⟩
theorem rule_f3bf2095b7ad_34 (e : Evidence) :
    review check_f3bf2095b7ad_34 e = .unmet ↔ gap check_f3bf2095b7ad_34 e :=
  gap_iff check_f3bf2095b7ad_34 e
example : tests check_f3bf2095b7ad_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十一条（节选）　勘查矿产资源，必须遵守有关环境保护的法律规定，
规定要求核对
-/
def check_acc68d3d4573_11 : Rule := ⟨.provisions, "勘查矿产资源，", "遵守", "有关环境保护的法律规定", []⟩
theorem rule_acc68d3d4573_11 (e : Evidence) :
    review check_acc68d3d4573_11 e = .unmet ↔ gap check_acc68d3d4573_11 e :=
  gap_iff check_acc68d3d4573_11 e
example : tests check_acc68d3d4573_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十三条（节选）　在重点历史文化街区保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_8ac48433caf4_13 : Rule := ⟨.planning, "在重点历史文化街区保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_8ac48433caf4_13 (e : Evidence) :
    review check_8ac48433caf4_13 e = .unmet ↔ gap check_8ac48433caf4_13 e :=
  gap_iff check_8ac48433caf4_13 e
example : tests check_8ac48433caf4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十条（节选）　重点历史文化街区建设控制地带内的土地利用，应当符合保护规划的要求，
规划方案核对
-/
def check_8ac48433caf4_20 : Rule := ⟨.planning, "重点历史文化街区建设控制地带内的土地利用，", "符合", "保护规划的要求", []⟩
theorem rule_8ac48433caf4_20 (e : Evidence) :
    review check_8ac48433caf4_20 e = .unmet ↔ gap check_8ac48433caf4_20 e :=
  gap_iff check_8ac48433caf4_20 e
example : tests check_8ac48433caf4_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
