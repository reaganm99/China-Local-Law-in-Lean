import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十七条（节选）　遗址的展示和利用应当以确保遗址安全为前提，不得损害遗址和影响遗址历史风貌，防止过度商业化。
义务和禁令分句分别核对
-/
def check_842378fc4b13_27 : Rule :=
  ⟨⟨"遗址的展示和利用", .duty, "以确保遗址安全为前提"⟩, ⟨"", .ban, "损害遗址和影响遗址历史风貌，防止过度商业化"⟩⟩
theorem rule_842378fc4b13_27 (a b : Evidence) :
    verified check_842378fc4b13_27.first a (review check_842378fc4b13_27 a b).1 ∧
    verified check_842378fc4b13_27.second b (review check_842378fc4b13_27 a b).2 :=
  verified_pair check_842378fc4b13_27 a b
example : tests check_842378fc4b13_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十一条（节选）　学生不得擅自携带可能危及自身或者他人人身安全的物品进入学校，不得从事危及人身安全的活动。
禁令和禁令分句分别核对
-/
def check_5aca8cfa0025_21 : Rule :=
  ⟨⟨"学生", .ban, "擅自携带可能危及自身或者他人人身安全的物品进入学校"⟩, ⟨"", .ban, "从事危及人身安全的活动"⟩⟩
theorem rule_5aca8cfa0025_21 (a b : Evidence) :
    verified check_5aca8cfa0025_21.first a (review check_5aca8cfa0025_21 a b).1 ∧
    verified check_5aca8cfa0025_21.second b (review check_5aca8cfa0025_21 a b).2 :=
  verified_pair check_5aca8cfa0025_21 a b
example : tests check_5aca8cfa0025_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十七条（节选）　县（市）公共场所禁止吸烟工作，可以参照本条例执行。
禁令和选项分句分别核对
-/
def check_c7120acc21f7_17 : Rule :=
  ⟨⟨"县（市）公共场所", .ban, "吸烟工作"⟩, ⟨"", .option, "参照本条例执行"⟩⟩
theorem rule_c7120acc21f7_17 (a b : Evidence) :
    verified check_c7120acc21f7_17.first a (review check_c7120acc21f7_17 a b).1 ∧
    verified check_c7120acc21f7_17.second b (review check_c7120acc21f7_17 a b).2 :=
  verified_pair check_c7120acc21f7_17 a b
example : tests check_c7120acc21f7_17 =
    [.prohibitedSeen, .chosen, .prohibitedSeen, .unused, .notSeen, .chosen, .notSeen, .unused, .outside, .chosen,
     .notSeen, .outside, .pending, .chosen, .notSeen, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第二十二条（节选）　犬只死亡的，养犬单位或者个人应当将犬尸运至城市建成区外深埋，或者密封后委托环境卫生专业单位进行无害化处理，严禁随处遗弃或者混入生活垃圾。
义务和禁令分句分别核对
-/
def check_09c82f26625d_22 : Rule :=
  ⟨⟨"犬只死亡的，养犬单位或者个人", .duty, "将犬尸运至城市建成区外深埋，或者密封后委托环境卫生专业单位进行无害化处理"⟩, ⟨"", .ban, "随处遗弃或者混入生活垃圾"⟩⟩
theorem rule_09c82f26625d_22 (a b : Evidence) :
    verified check_09c82f26625d_22.first a (review check_09c82f26625d_22 a b).1 ∧
    verified check_09c82f26625d_22.second b (review check_09c82f26625d_22 a b).2 :=
  verified_pair check_09c82f26625d_22 a b
example : tests check_09c82f26625d_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十条（节选）　新建区的绿地面积，应当占总用地面积的百分之三十五以上；改建旧城区的绿地面积，应当占总用地面积的百分之二十五以上。
义务和义务分句分别核对
-/
def check_69f5f8104f3f_10 : Rule :=
  ⟨⟨"新建区的绿地面积，", .duty, "占总用地面积的百分之三十五以上"⟩, ⟨"改建旧城区的绿地面积，", .duty, "占总用地面积的百分之二十五以上"⟩⟩
theorem rule_69f5f8104f3f_10 (a b : Evidence) :
    verified check_69f5f8104f3f_10.first a (review check_69f5f8104f3f_10 a b).1 ∧
    verified check_69f5f8104f3f_10.second b (review check_69f5f8104f3f_10 a b).2 :=
  verified_pair check_69f5f8104f3f_10 a b
example : tests check_69f5f8104f3f_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第九条（节选）　机动车号牌应当悬挂在车前后规定位置，保持清晰、完整，不得故意倒置、折叠、重叠、遮挡、涂改、污损或有其他影响号牌识别的行为。
义务和禁令分句分别核对
-/
def check_aa2dbb1b1725_9 : Rule :=
  ⟨⟨"机动车号牌", .duty, "悬挂在车前后规定位置，保持清晰、完整"⟩, ⟨"", .ban, "故意倒置、折叠、重叠、遮挡、涂改、污损或有其他影响号牌识别的行为"⟩⟩
theorem rule_aa2dbb1b1725_9 (a b : Evidence) :
    verified check_aa2dbb1b1725_9.first a (review check_aa2dbb1b1725_9 a b).1 ∧
    verified check_aa2dbb1b1725_9.second b (review check_aa2dbb1b1725_9 a b).2 :=
  verified_pair check_aa2dbb1b1725_9 a b
example : tests check_aa2dbb1b1725_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第九条（节选）　禁止在铺装路面上焚烧物品、拌和、存放砂浆、石灰、混凝土，禁止擅自移动、掘动道路设施及其他损害道路设施的行为。
禁令和禁令分句分别核对
-/
def check_dacd27a390c5_9 : Rule :=
  ⟨⟨"", .ban, "在铺装路面上焚烧物品、拌和、存放砂浆、石灰、混凝土"⟩, ⟨"", .ban, "擅自移动、掘动道路设施及其他损害道路设施的行为"⟩⟩
theorem rule_dacd27a390c5_9 (a b : Evidence) :
    verified check_dacd27a390c5_9.first a (review check_dacd27a390c5_9 a b).1 ∧
    verified check_dacd27a390c5_9.second b (review check_dacd27a390c5_9 a b).2 :=
  verified_pair check_dacd27a390c5_9 a b
example : tests check_dacd27a390c5_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十三条（节选）　督学履行职责时，如与被督导单位有利害关系，可能影响教育督导工作正常进行的，督学应当自行回避，被督导单位有权申请督学回避。
义务和权利分句分别核对
-/
def check_e4da6c259e93_13 : Rule :=
  ⟨⟨"督学履行职责时，如与被督导单位有利害关系，可能影响教育督导工作正常进行的，督学", .duty, "自行回避"⟩, ⟨"被督导单位", .right, "申请督学回避"⟩⟩
theorem rule_e4da6c259e93_13 (a b : Evidence) :
    verified check_e4da6c259e93_13.first a (review check_e4da6c259e93_13 a b).1 ∧
    verified check_e4da6c259e93_13.second b (review check_e4da6c259e93_13 a b).2 :=
  verified_pair check_e4da6c259e93_13 a b
example : tests check_e4da6c259e93_13 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十六条（节选）　矿产品加工企业在选主要矿产的同时，对具有工业价值的共生、伴生矿产应当综合回收；对暂时不能综合回收利用的矿产，应当采取有效的保护措施。
义务和义务分句分别核对
-/
def check_6360480652f7_36 : Rule :=
  ⟨⟨"矿产品加工企业在选主要矿产的同时，对具有工业价值的共生、伴生矿产", .duty, "综合回收"⟩, ⟨"对暂时不能综合回收利用的矿产，", .duty, "采取有效的保护措施"⟩⟩
theorem rule_6360480652f7_36 (a b : Evidence) :
    verified check_6360480652f7_36.first a (review check_6360480652f7_36 a b).1 ∧
    verified check_6360480652f7_36.second b (review check_6360480652f7_36 a b).2 :=
  verified_pair check_6360480652f7_36 a b
example : tests check_6360480652f7_36 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十四条（节选）　科学技术投入资金必须专款专用，任何组织和个人不得挪用、克扣和截留。
义务和禁令分句分别核对
-/
def check_f1bcee1d83e9_34 : Rule :=
  ⟨⟨"科学技术投入资金", .duty, "专款专用"⟩, ⟨"任何组织和个人", .ban, "挪用、克扣和截留"⟩⟩
theorem rule_f1bcee1d83e9_34 (a b : Evidence) :
    verified check_f1bcee1d83e9_34.first a (review check_f1bcee1d83e9_34 a b).1 ∧
    verified check_f1bcee1d83e9_34.second b (review check_f1bcee1d83e9_34 a b).2 :=
  verified_pair check_f1bcee1d83e9_34 a b
example : tests check_f1bcee1d83e9_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十七条（节选）　在贾鲁河保护管理区域内，除依法可以设置的污水集中处理设施排污口外，禁止其他单位和个人设置入河排污口。
选项和禁令分句分别核对
-/
def check_630ed554cab9_37 : Rule :=
  ⟨⟨"在贾鲁河保护管理区域内，除依法", .option, "设置的污水集中处理设施排污口外"⟩, ⟨"", .ban, "其他单位和个人设置入河排污口"⟩⟩
theorem rule_630ed554cab9_37 (a b : Evidence) :
    verified check_630ed554cab9_37.first a (review check_630ed554cab9_37 a b).1 ∧
    verified check_630ed554cab9_37.second b (review check_630ed554cab9_37 a b).2 :=
  verified_pair check_630ed554cab9_37 a b
example : tests check_630ed554cab9_37 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

end LocalLaw.Supplement
