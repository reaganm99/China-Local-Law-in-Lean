import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十一条（节选）　村民住宅应当建设卫生厕所，新建、改建住房应当配套建设污水收集处理池。
同句分段核对义务与义务
-/
def check_aa0fa60bb8b3_21 : Rule :=
  ⟨⟨"村民住宅", .duty, "建设卫生厕所"⟩, ⟨"新建、改建住房", .duty, "配套建设污水收集处理池"⟩⟩
theorem rule_aa0fa60bb8b3_21 (a b : Evidence) :
    review check_aa0fa60bb8b3_21 a b =
      (interpret check_aa0fa60bb8b3_21.first.mode .yes, interpret check_aa0fa60bb8b3_21.second.mode .yes) ↔
      (a.applies check_aa0fa60bb8b3_21.first = .yes ∧ a.occurrence check_aa0fa60bb8b3_21.first = .yes) ∧
      (b.applies check_aa0fa60bb8b3_21.second = .yes ∧ b.occurrence check_aa0fa60bb8b3_21.second = .yes) :=
  review_iff check_aa0fa60bb8b3_21 a b
example : tests check_aa0fa60bb8b3_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十三条（节选）　在环境协调区进行建设活动的，应当符合保护规划的要求，并与建设控制区风貌、特色相协调，不得破坏田园风光、山形水势等传统农耕文化格局和自然生态环境。
同句分段核对义务与禁止
-/
def check_5fc6dee5a2ec_13 : Rule :=
  ⟨⟨"在环境协调区进行建设活动的，", .duty, "符合保护规划的要求，并与建设控制区风貌、特色相协调"⟩, ⟨"", .ban, "破坏田园风光、山形水势等传统农耕文化格局和自然生态环境"⟩⟩
theorem rule_5fc6dee5a2ec_13 (a b : Evidence) :
    review check_5fc6dee5a2ec_13 a b =
      (interpret check_5fc6dee5a2ec_13.first.mode .yes, interpret check_5fc6dee5a2ec_13.second.mode .yes) ↔
      (a.applies check_5fc6dee5a2ec_13.first = .yes ∧ a.occurrence check_5fc6dee5a2ec_13.first = .yes) ∧
      (b.applies check_5fc6dee5a2ec_13.second = .yes ∧ b.occurrence check_5fc6dee5a2ec_13.second = .yes) :=
  review_iff check_5fc6dee5a2ec_13 a b
example : tests check_5fc6dee5a2ec_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十五条（节选）　集体所有土地上的历史建筑和历史文化名镇、传统村落保护范围内的建筑物、构筑物，可以采用保留其原有集体建设用地性质的方式依法流转利用，也可以将集体建设土地征收为国有土地后进行流转利用。
同句分段核对可选行为与可选行为
-/
def check_5fc6dee5a2ec_25 : Rule :=
  ⟨⟨"集体所有土地上的历史建筑和历史文化名镇、传统村落保护范围内的建筑物、构筑物，", .option, "采用保留其原有集体建设用地性质的方式依法流转利用"⟩, ⟨"也", .option, "将集体建设土地征收为国有土地后进行流转利用"⟩⟩
theorem rule_5fc6dee5a2ec_25 (a b : Evidence) :
    review check_5fc6dee5a2ec_25 a b =
      (interpret check_5fc6dee5a2ec_25.first.mode .yes, interpret check_5fc6dee5a2ec_25.second.mode .yes) ↔
      (a.applies check_5fc6dee5a2ec_25.first = .yes ∧ a.occurrence check_5fc6dee5a2ec_25.first = .yes) ∧
      (b.applies check_5fc6dee5a2ec_25.second = .yes ∧ b.occurrence check_5fc6dee5a2ec_25.second = .yes) :=
  review_iff check_5fc6dee5a2ec_25 a b
example : tests check_5fc6dee5a2ec_25 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第三条（节选）　洱海海西区域、历史文化名城（名镇、名村、街区）以及传统村落保护范围内的民宿建筑层高、建筑风貌等，应当符合相关法律、法规和国土空间、洱海保护等相关规划的管控要求；涉及文物保护利用的，应当符合文物保护法律、法规的规定。
同句分段核对义务与义务
-/
def check_49f3d306932f_3 : Rule :=
  ⟨⟨"洱海海西区域、历史文化名城（名镇、名村、街区）以及传统村落保护范围内的民宿建筑层高、建筑风貌等，", .duty, "符合相关法律、法规和国土空间、洱海保护等相关规划的管控要求"⟩, ⟨"涉及文物保护利用的，", .duty, "符合文物保护法律、法规的规定"⟩⟩
theorem rule_49f3d306932f_3 (a b : Evidence) :
    review check_49f3d306932f_3 a b =
      (interpret check_49f3d306932f_3.first.mode .yes, interpret check_49f3d306932f_3.second.mode .yes) ↔
      (a.applies check_49f3d306932f_3.first = .yes ∧ a.occurrence check_49f3d306932f_3.first = .yes) ∧
      (b.applies check_49f3d306932f_3.second = .yes ∧ b.occurrence check_49f3d306932f_3.second = .yes) :=
  review_iff check_49f3d306932f_3 a b
example : tests check_49f3d306932f_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十一条（节选）　民宿卫生条件、生活用水、公共用品用具等应当符合国家卫生标准和要求，直接为消费者服务的人员应当取得健康合格证明。
同句分段核对义务与义务
-/
def check_49f3d306932f_11 : Rule :=
  ⟨⟨"民宿卫生条件、生活用水、公共用品用具等", .duty, "符合国家卫生标准和要求"⟩, ⟨"直接为消费者服务的人员", .duty, "取得健康合格证明"⟩⟩
theorem rule_49f3d306932f_11 (a b : Evidence) :
    review check_49f3d306932f_11 a b =
      (interpret check_49f3d306932f_11.first.mode .yes, interpret check_49f3d306932f_11.second.mode .yes) ↔
      (a.applies check_49f3d306932f_11.first = .yes ∧ a.occurrence check_49f3d306932f_11.first = .yes) ∧
      (b.applies check_49f3d306932f_11.second = .yes ∧ b.occurrence check_49f3d306932f_11.second = .yes) :=
  review_iff check_49f3d306932f_11 a b
example : tests check_49f3d306932f_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十三条（节选）　提供餐饮服务的，应当配备油烟净化处理设施，油烟排放应当符合相关标准。
同句分段核对义务与义务
-/
def check_49f3d306932f_13 : Rule :=
  ⟨⟨"提供餐饮服务的，", .duty, "配备油烟净化处理设施"⟩, ⟨"油烟排放", .duty, "符合相关标准"⟩⟩
theorem rule_49f3d306932f_13 (a b : Evidence) :
    review check_49f3d306932f_13 a b =
      (interpret check_49f3d306932f_13.first.mode .yes, interpret check_49f3d306932f_13.second.mode .yes) ↔
      (a.applies check_49f3d306932f_13.first = .yes ∧ a.occurrence check_49f3d306932f_13.first = .yes) ∧
      (b.applies check_49f3d306932f_13.second = .yes ∧ b.occurrence check_49f3d306932f_13.second = .yes) :=
  review_iff check_49f3d306932f_13 a b
example : tests check_49f3d306932f_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第四条（节选）　对非物质文化遗产资源的利用，应当尊重其真实性和文化内涵，不得歪曲、贬损、滥用。
同句分段核对义务与禁止
-/
def check_c2540e3171f2_4 : Rule :=
  ⟨⟨"对非物质文化遗产资源的利用，", .duty, "尊重其真实性和文化内涵"⟩, ⟨"", .ban, "歪曲、贬损、滥用"⟩⟩
theorem rule_c2540e3171f2_4 (a b : Evidence) :
    review check_c2540e3171f2_4 a b =
      (interpret check_c2540e3171f2_4.first.mode .yes, interpret check_c2540e3171f2_4.second.mode .yes) ↔
      (a.applies check_c2540e3171f2_4.first = .yes ∧ a.occurrence check_c2540e3171f2_4.first = .yes) ∧
      (b.applies check_c2540e3171f2_4.second = .yes ∧ b.occurrence check_c2540e3171f2_4.second = .yes) :=
  review_iff check_c2540e3171f2_4 a b
example : tests check_c2540e3171f2_4 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十二条（节选）　民族传统文化生态保护区内应当设置非物质文化遗产展示场馆或者传习场所；自治州、县（市）人民政府应当将保护区内非物质文化遗产设施场所建设纳入本级公共文化服务体系。
同句分段核对义务与义务
-/
def check_c2540e3171f2_32 : Rule :=
  ⟨⟨"民族传统文化生态保护区内", .duty, "设置非物质文化遗产展示场馆或者传习场所"⟩, ⟨"自治州、县（市）人民政府", .duty, "将保护区内非物质文化遗产设施场所建设纳入本级公共文化服务体系"⟩⟩
theorem rule_c2540e3171f2_32 (a b : Evidence) :
    review check_c2540e3171f2_32 a b =
      (interpret check_c2540e3171f2_32.first.mode .yes, interpret check_c2540e3171f2_32.second.mode .yes) ↔
      (a.applies check_c2540e3171f2_32.first = .yes ∧ a.occurrence check_c2540e3171f2_32.first = .yes) ∧
      (b.applies check_c2540e3171f2_32.second = .yes ∧ b.occurrence check_c2540e3171f2_32.second = .yes) :=
  review_iff check_c2540e3171f2_32 a b
example : tests check_c2540e3171f2_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
