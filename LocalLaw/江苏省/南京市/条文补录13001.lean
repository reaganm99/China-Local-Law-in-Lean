import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第十九条（节选）　城墙的城砖、条石、内包夯土、门楣、碑石、擂石及古建构件等属文物，任何单位和个人不得买卖，城墙上的城砖铭文不得擅自拓印。
同句分段核对禁止与禁止
-/
def check_36ace71d0dac_19 : Rule :=
  ⟨⟨"城墙的城砖、条石、内包夯土、门楣、碑石、擂石及古建构件等属文物，任何单位和个人", .ban, "买卖"⟩, ⟨"城墙上的城砖铭文", .ban, "擅自拓印"⟩⟩
theorem rule_36ace71d0dac_19 (a b : Evidence) :
    review check_36ace71d0dac_19 a b =
      (interpret check_36ace71d0dac_19.first.mode .yes, interpret check_36ace71d0dac_19.second.mode .yes) ↔
      (a.applies check_36ace71d0dac_19.first = .yes ∧ a.occurrence check_36ace71d0dac_19.first = .yes) ∧
      (b.applies check_36ace71d0dac_19.second = .yes ∧ b.occurrence check_36ace71d0dac_19.second = .yes) :=
  review_iff check_36ace71d0dac_19 a b
example : tests check_36ace71d0dac_19 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十三条（节选）　县道、乡道的施工应当报县（区）交通主管部门批准，村道的施工应当报县（区）交通主管部门备案。
同句分段核对义务与义务
-/
def check_a7603b28a18e_13 : Rule :=
  ⟨⟨"县道、乡道的施工", .duty, "报县（区）交通主管部门批准"⟩, ⟨"村道的施工", .duty, "报县（区）交通主管部门备案"⟩⟩
theorem rule_a7603b28a18e_13 (a b : Evidence) :
    review check_a7603b28a18e_13 a b =
      (interpret check_a7603b28a18e_13.first.mode .yes, interpret check_a7603b28a18e_13.second.mode .yes) ↔
      (a.applies check_a7603b28a18e_13.first = .yes ∧ a.occurrence check_a7603b28a18e_13.first = .yes) ∧
      (b.applies check_a7603b28a18e_13.second = .yes ∧ b.occurrence check_a7603b28a18e_13.second = .yes) :=
  review_iff check_a7603b28a18e_13 a b
example : tests check_a7603b28a18e_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十二条（节选）　文物行政主管部门接到考古调查、勘探申请后，应当按照国家、省、市有关规定及时组织开展考古调查、勘探工作，并告知建设单位或者土储单位开展考古调查、勘探必须具备的条件。
同句分段核对义务与义务
-/
def check_e5fb432bb24b_12 : Rule :=
  ⟨⟨"文物行政主管部门接到考古调查、勘探申请后，", .duty, "按照国家、省、市有关规定及时组织开展考古调查、勘探工作"⟩, ⟨"并告知建设单位或者土储单位开展考古调查、勘探", .duty, "具备的条件"⟩⟩
theorem rule_e5fb432bb24b_12 (a b : Evidence) :
    review check_e5fb432bb24b_12 a b =
      (interpret check_e5fb432bb24b_12.first.mode .yes, interpret check_e5fb432bb24b_12.second.mode .yes) ↔
      (a.applies check_e5fb432bb24b_12.first = .yes ∧ a.occurrence check_e5fb432bb24b_12.first = .yes) ∧
      (b.applies check_e5fb432bb24b_12.second = .yes ∧ b.occurrence check_e5fb432bb24b_12.second = .yes) :=
  review_iff check_e5fb432bb24b_12 a b
example : tests check_e5fb432bb24b_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十二条（节选）　建设工程项目附属绿化工程，应当与主体工程同时规划、同时设计，其设计方案应当与主体工程设计方案同时报批。
同句分段核对义务与义务
-/
def check_6b6011b9f5ed_12 : Rule :=
  ⟨⟨"建设工程项目附属绿化工程，", .duty, "与主体工程同时规划、同时设计"⟩, ⟨"其设计方案", .duty, "与主体工程设计方案同时报批"⟩⟩
theorem rule_6b6011b9f5ed_12 (a b : Evidence) :
    review check_6b6011b9f5ed_12 a b =
      (interpret check_6b6011b9f5ed_12.first.mode .yes, interpret check_6b6011b9f5ed_12.second.mode .yes) ↔
      (a.applies check_6b6011b9f5ed_12.first = .yes ∧ a.occurrence check_6b6011b9f5ed_12.first = .yes) ∧
      (b.applies check_6b6011b9f5ed_12.second = .yes ∧ b.occurrence check_6b6011b9f5ed_12.second = .yes) :=
  review_iff check_6b6011b9f5ed_12 a b
example : tests check_6b6011b9f5ed_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十二条（节选）　旅游者的人身、财产安全和卫生条件应当得到保障，人格尊严、民族风俗习惯和宗教信仰应当得到尊重。
同句分段核对义务与义务
-/
def check_8467310cf4b0_12 : Rule :=
  ⟨⟨"旅游者的人身、财产安全和卫生条件", .duty, "得到保障"⟩, ⟨"人格尊严、民族风俗习惯和宗教信仰", .duty, "得到尊重"⟩⟩
theorem rule_8467310cf4b0_12 (a b : Evidence) :
    review check_8467310cf4b0_12 a b =
      (interpret check_8467310cf4b0_12.first.mode .yes, interpret check_8467310cf4b0_12.second.mode .yes) ↔
      (a.applies check_8467310cf4b0_12.first = .yes ∧ a.occurrence check_8467310cf4b0_12.first = .yes) ∧
      (b.applies check_8467310cf4b0_12.second = .yes ∧ b.occurrence check_8467310cf4b0_12.second = .yes) :=
  review_iff check_8467310cf4b0_12 a b
example : tests check_8467310cf4b0_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十三条（节选）　经营快递业务的企业应当通过电话或者网络等方式提供快件跟踪查询服务，快件跟踪查询信息应当及时准确。
同句分段核对义务与义务
-/
def check_263f170233a2_23 : Rule :=
  ⟨⟨"经营快递业务的企业", .duty, "通过电话或者网络等方式提供快件跟踪查询服务"⟩, ⟨"快件跟踪查询信息", .duty, "及时准确"⟩⟩
theorem rule_263f170233a2_23 (a b : Evidence) :
    review check_263f170233a2_23 a b =
      (interpret check_263f170233a2_23.first.mode .yes, interpret check_263f170233a2_23.second.mode .yes) ↔
      (a.applies check_263f170233a2_23.first = .yes ∧ a.occurrence check_263f170233a2_23.first = .yes) ∧
      (b.applies check_263f170233a2_23.second = .yes ∧ b.occurrence check_263f170233a2_23.second = .yes) :=
  review_iff check_263f170233a2_23 a b
example : tests check_263f170233a2_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
