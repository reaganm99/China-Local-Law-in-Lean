import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第四条（节选）　市、县人民政府应当加强对古梨树保护管理工作的组织领导。
加强工作
-/
def check_452a65d7b3fd_4 : Rule := ⟨"市、县人民政府", .strengthen, "对古梨树保护管理工作的组织领导"⟩
theorem rule_452a65d7b3fd_4 (e : Evidence) :
    review check_452a65d7b3fd_4 e = .missing ↔ gap check_452a65d7b3fd_4 e :=
  gap_iff check_452a65d7b3fd_4 e
example : tests check_452a65d7b3fd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第八条（节选）　市、县、镇人民政府应当加强对古梨树保护的宣传教育，
加强工作
-/
def check_452a65d7b3fd_8 : Rule := ⟨"市、县、镇人民政府", .strengthen, "对古梨树保护的宣传教育"⟩
theorem rule_452a65d7b3fd_8 (e : Evidence) :
    review check_452a65d7b3fd_8 e = .missing ↔ gap check_452a65d7b3fd_8 e :=
  gap_iff check_452a65d7b3fd_8 e
example : tests check_452a65d7b3fd_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第七条（节选）　市、县（区）供水行政主管部门应当加强对供水企业的监督，
加强工作
-/
def check_e6bc8387b3b0_7 : Rule := ⟨"市、县（区）供水行政主管部门", .strengthen, "对供水企业的监督"⟩
theorem rule_e6bc8387b3b0_7 (e : Evidence) :
    review check_e6bc8387b3b0_7 e = .missing ↔ gap check_e6bc8387b3b0_7 e :=
  gap_iff check_e6bc8387b3b0_7 e
example : tests check_e6bc8387b3b0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第九条（节选）　市、县（区）人民政府及其相关部门、供水企业等有关单位应当组织开展供用水安全和节约用水宣传教育，
组织开展活动
-/
def check_e6bc8387b3b0_9 : Rule := ⟨"市、县（区）人民政府及其相关部门、供水企业等有关单位", .organizeConduct, "供用水安全和节约用水宣传教育"⟩
theorem rule_e6bc8387b3b0_9 (e : Evidence) :
    review check_e6bc8387b3b0_9 e = .missing ↔ gap check_e6bc8387b3b0_9 e :=
  gap_iff check_e6bc8387b3b0_9 e
example : tests check_e6bc8387b3b0_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十九条（节选）　市、县（区）人民政府应当加强饮用水水源的保护管理，
加强工作
-/
def check_e6bc8387b3b0_19 : Rule := ⟨"市、县（区）人民政府", .strengthen, "饮用水水源的保护管理"⟩
theorem rule_e6bc8387b3b0_19 (e : Evidence) :
    review check_e6bc8387b3b0_19 e = .missing ↔ gap check_e6bc8387b3b0_19 e :=
  gap_iff check_e6bc8387b3b0_19 e
example : tests check_e6bc8387b3b0_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第三条（节选）　市、区人民政府必须加强对城市重点公共绿地规划、建设和管理工作的领导，
加强工作
-/
def check_e67948b6bf9f_3 : Rule := ⟨"市、区人民政府", .strengthen, "对城市重点公共绿地规划、建设和管理工作的领导"⟩
theorem rule_e67948b6bf9f_3 (e : Evidence) :
    review check_e67948b6bf9f_3 e = .missing ↔ gap check_e67948b6bf9f_3 e :=
  gap_iff check_e67948b6bf9f_3 e
example : tests check_e67948b6bf9f_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内控烟工作的领导，
加强工作
-/
def check_0910a5af7287_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内控烟工作的领导"⟩
theorem rule_0910a5af7287_4 (e : Evidence) :
    review check_0910a5af7287_4 e = .missing ↔ gap check_0910a5af7287_4 e :=
  gap_iff check_0910a5af7287_4 e
example : tests check_0910a5af7287_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十九条（节选）　市、县（区）卫生健康行政主管部门应当组织开展控烟咨询服务。
组织开展活动
-/
def check_0910a5af7287_19 : Rule := ⟨"市、县（区）卫生健康行政主管部门", .organizeConduct, "控烟咨询服务"⟩
theorem rule_0910a5af7287_19 (e : Evidence) :
    review check_0910a5af7287_19 e = .missing ↔ gap check_0910a5af7287_19 e :=
  gap_iff check_0910a5af7287_19 e
example : tests check_0910a5af7287_19 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第四十条（节选）　市、县（区）人民政府及其交通运输行政主管部门、国资监管机构、道路运输管理机构以及公共汽车客运经营者应当加强公共汽车客运安全管理工作，
加强工作
-/
def check_22902c37acd9_40 : Rule := ⟨"市、县（区）人民政府及其交通运输行政主管部门、国资监管机构、道路运输管理机构以及公共汽车客运经营者", .strengthen, "公共汽车客运安全管理工作"⟩
theorem rule_22902c37acd9_40 (e : Evidence) :
    review check_22902c37acd9_40 e = .missing ↔ gap check_22902c37acd9_40 e :=
  gap_iff check_22902c37acd9_40 e
example : tests check_22902c37acd9_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第五条（节选）　市、区（县）人民政府必须加强对城市园林绿化工作的领导，
加强工作
-/
def check_ea376b4fdee0_5 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对城市园林绿化工作的领导"⟩
theorem rule_ea376b4fdee0_5 (e : Evidence) :
    review check_ea376b4fdee0_5 e = .missing ↔ gap check_ea376b4fdee0_5 e :=
  gap_iff check_ea376b4fdee0_5 e
example : tests check_ea376b4fdee0_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市节约用水工作的领导，
加强工作
-/
def check_56c3efcd5cb8_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市节约用水工作的领导"⟩
theorem rule_56c3efcd5cb8_4 (e : Evidence) :
    review check_56c3efcd5cb8_4 e = .missing ↔ gap check_56c3efcd5cb8_4 e :=
  gap_iff check_56c3efcd5cb8_4 e
example : tests check_56c3efcd5cb8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十四条（节选）　县（区）、乡镇人民政府应当组织建立秸秆收集、贮存、运输和综合利用服务体系，
组织活动
-/
def check_50618bb65177_44 : Rule := ⟨"县（区）、乡镇人民政府", .organize, "建立秸秆收集、贮存、运输和综合利用服务体系"⟩
theorem rule_50618bb65177_44 (e : Evidence) :
    review check_50618bb65177_44 e = .missing ↔ gap check_50618bb65177_44 e :=
  gap_iff check_50618bb65177_44 e
example : tests check_50618bb65177_44 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十条（节选）　市、县（区）人民政府城管、市容环境卫生、住建、生态环境、交通运输、自然资源、水务等有关部门应当加强对建设施工和运输的监督管理，
加强工作
-/
def check_50618bb65177_50 : Rule := ⟨"市、县（区）人民政府城管、市容环境卫生、住建、生态环境、交通运输、自然资源、水务等有关部门", .strengthen, "对建设施工和运输的监督管理"⟩
theorem rule_50618bb65177_50 (e : Evidence) :
    review check_50618bb65177_50 e = .missing ↔ gap check_50618bb65177_50 e :=
  gap_iff check_50618bb65177_50 e
example : tests check_50618bb65177_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第四十八条（节选）　市、县（区）交通运输主管部门应当加强对客运出租汽车驾驶员的动态监管，
加强工作
-/
def check_b5f79c8eeb78_48 : Rule := ⟨"市、县（区）交通运输主管部门", .strengthen, "对客运出租汽车驾驶员的动态监管"⟩
theorem rule_b5f79c8eeb78_48 (e : Evidence) :
    review check_b5f79c8eeb78_48 e = .missing ↔ gap check_b5f79c8eeb78_48 e :=
  gap_iff check_b5f79c8eeb78_48 e
example : tests check_b5f79c8eeb78_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门应当加强科技馆、青少年科技活动中心科普设施和科普基地建设，
加强工作
-/
def check_24ab4220355f_22 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "科技馆、青少年科技活动中心科普设施和科普基地建设"⟩
theorem rule_24ab4220355f_22 (e : Evidence) :
    review check_24ab4220355f_22 e = .missing ↔ gap check_24ab4220355f_22 e :=
  gap_iff check_24ab4220355f_22 e
example : tests check_24ab4220355f_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_24ab4220355f_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_24ab4220355f_23 (e : Evidence) :
    review check_24ab4220355f_23 e = .missing ↔ gap check_24ab4220355f_23 e :=
  gap_iff check_24ab4220355f_23 e
example : tests check_24ab4220355f_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当开展军民共建文明活动，
开展活动
-/
def check_24ab4220355f_26 : Rule := ⟨"市、县（区）人民政府及其有关部门", .conduct, "军民共建文明活动"⟩
theorem rule_24ab4220355f_26 (e : Evidence) :
    review check_24ab4220355f_26 e = .missing ↔ gap check_24ab4220355f_26 e :=
  gap_iff check_24ab4220355f_26 e
example : tests check_24ab4220355f_26 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当开展诚信教育活动，
开展活动
-/
def check_24ab4220355f_27 : Rule := ⟨"市、县（区）人民政府及其有关部门", .conduct, "诚信教育活动"⟩
theorem rule_24ab4220355f_27 (e : Evidence) :
    review check_24ab4220355f_27 e = .missing ↔ gap check_24ab4220355f_27 e :=
  gap_iff check_24ab4220355f_27 e
example : tests check_24ab4220355f_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十五条（节选）　市、县（区）人民政府应当开展文明培育活动，
开展活动
-/
def check_24ab4220355f_45 : Rule := ⟨"市、县（区）人民政府", .conduct, "文明培育活动"⟩
theorem rule_24ab4220355f_45 (e : Evidence) :
    review check_24ab4220355f_45 e = .missing ↔ gap check_24ab4220355f_45 e :=
  gap_iff check_24ab4220355f_45 e
example : tests check_24ab4220355f_45 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十七条（节选）　市、县（区）人民政府应当开展群众性精神文明创建活动。
开展活动
-/
def check_24ab4220355f_47 : Rule := ⟨"市、县（区）人民政府", .conduct, "群众性精神文明创建活动"⟩
theorem rule_24ab4220355f_47 (e : Evidence) :
    review check_24ab4220355f_47 e = .missing ↔ gap check_24ab4220355f_47 e :=
  gap_iff check_24ab4220355f_47 e
example : tests check_24ab4220355f_47 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十四条（节选）　市、县(区)人民政府应当加强对无公害蔬菜基地的环境保护。
加强工作
-/
def check_903d833d992e_14 : Rule := ⟨"市、县(区)人民政府", .strengthen, "对无公害蔬菜基地的环境保护"⟩
theorem rule_903d833d992e_14 (e : Evidence) :
    review check_903d833d992e_14 e = .missing ↔ gap check_903d833d992e_14 e :=
  gap_iff check_903d833d992e_14 e
example : tests check_903d833d992e_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第四条（节选）　市、县（区）人民政府应当加强对殡葬改革和管理工作的领导，
加强工作
-/
def check_1bbf353f357e_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对殡葬改革和管理工作的领导"⟩
theorem rule_1bbf353f357e_4 (e : Evidence) :
    review check_1bbf353f357e_4 e = .missing ↔ gap check_1bbf353f357e_4 e :=
  gap_iff check_1bbf353f357e_4 e
example : tests check_1bbf353f357e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四条（节选）　市、县（区）人民政府应当加强对气象灾害防御工作的组织领导，
加强工作
-/
def check_dd3e8bf2a08b_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对气象灾害防御工作的组织领导"⟩
theorem rule_dd3e8bf2a08b_4 (e : Evidence) :
    review check_dd3e8bf2a08b_4 e = .missing ↔ gap check_dd3e8bf2a08b_4 e :=
  gap_iff check_dd3e8bf2a08b_4 e
example : tests check_dd3e8bf2a08b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十九条（节选）　水务部门应当开展农田水利基本建设，
开展活动
-/
def check_dd3e8bf2a08b_29 : Rule := ⟨"水务部门", .conduct, "农田水利基本建设"⟩
theorem rule_dd3e8bf2a08b_29 (e : Evidence) :
    review check_dd3e8bf2a08b_29 e = .missing ↔ gap check_dd3e8bf2a08b_29 e :=
  gap_iff check_dd3e8bf2a08b_29 e
example : tests check_dd3e8bf2a08b_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第三十八条（节选）　市、县（区）人民政府应当加强对人工影响天气工作的领导和协调，
加强工作
-/
def check_dd3e8bf2a08b_38 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对人工影响天气工作的领导和协调"⟩
theorem rule_dd3e8bf2a08b_38 (e : Evidence) :
    review check_dd3e8bf2a08b_38 e = .missing ↔ gap check_dd3e8bf2a08b_38 e :=
  gap_iff check_dd3e8bf2a08b_38 e
example : tests check_dd3e8bf2a08b_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十九条（节选）　市、县（区）人民政府市容环境、住房和城乡建设、市场监管、农业农村行政主管部门应当加强城乡建筑垃圾、餐厨垃圾、生活垃圾收集、运输、处置设施建设，
加强工作
-/
def check_8633607682b5_19 : Rule := ⟨"市、县（区）人民政府市容环境、住房和城乡建设、市场监管、农业农村行政主管部门", .strengthen, "城乡建筑垃圾、餐厨垃圾、生活垃圾收集、运输、处置设施建设"⟩
theorem rule_8633607682b5_19 (e : Evidence) :
    review check_8633607682b5_19 e = .missing ↔ gap check_8633607682b5_19 e :=
  gap_iff check_8633607682b5_19 e
example : tests check_8633607682b5_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四条（节选）　市、区（县）人民政府应当加强对本行政区域内物业管理工作的组织领导，
加强工作
-/
def check_1688784fbd3c_4 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对本行政区域内物业管理工作的组织领导"⟩
theorem rule_1688784fbd3c_4 (e : Evidence) :
    review check_1688784fbd3c_4 e = .missing ↔ gap check_1688784fbd3c_4 e :=
  gap_iff check_1688784fbd3c_4 e
example : tests check_1688784fbd3c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十六条（节选）　轨道交通运营单位应当加强对广告设施、商业网点的安全检查。
加强工作
-/
def check_2472ad7ec116_46 : Rule := ⟨"轨道交通运营单位", .strengthen, "对广告设施、商业网点的安全检查"⟩
theorem rule_2472ad7ec116_46 (e : Evidence) :
    review check_2472ad7ec116_46 e = .missing ↔ gap check_2472ad7ec116_46 e :=
  gap_iff check_2472ad7ec116_46 e
example : tests check_2472ad7ec116_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护，
加强工作
-/
def check_e5b7f3e671d2_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护"⟩
theorem rule_e5b7f3e671d2_14 (e : Evidence) :
    review check_e5b7f3e671d2_14 e = .missing ↔ gap check_e5b7f3e671d2_14 e :=
  gap_iff check_e5b7f3e671d2_14 e
example : tests check_e5b7f3e671d2_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当加强对农耕文化遗产的整体保护，
加强工作
-/
def check_e5b7f3e671d2_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对农耕文化遗产的整体保护"⟩
theorem rule_e5b7f3e671d2_15 (e : Evidence) :
    review check_e5b7f3e671d2_15 e = .missing ↔ gap check_e5b7f3e671d2_15 e :=
  gap_iff check_e5b7f3e671d2_15 e
example : tests check_e5b7f3e671d2_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释，
加强工作
-/
def check_e5b7f3e671d2_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释"⟩
theorem rule_e5b7f3e671d2_18 (e : Evidence) :
    review check_e5b7f3e671d2_18 e = .missing ↔ gap check_e5b7f3e671d2_18 e :=
  gap_iff check_e5b7f3e671d2_18 e
example : tests check_e5b7f3e671d2_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四条（节选）　市、县（区）人民政府应当加强对兰州牛肉拉面产业促进工作的组织领导，
加强工作
-/
def check_738d7c8bed5c_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对兰州牛肉拉面产业促进工作的组织领导"⟩
theorem rule_738d7c8bed5c_4 (e : Evidence) :
    review check_738d7c8bed5c_4 e = .missing ↔ gap check_738d7c8bed5c_4 e :=
  gap_iff check_738d7c8bed5c_4 e
example : tests check_738d7c8bed5c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当加强对兰州牛肉拉面原材料的种植养殖、加工、贮存，
加强工作
-/
def check_738d7c8bed5c_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对兰州牛肉拉面原材料的种植养殖、加工、贮存"⟩
theorem rule_738d7c8bed5c_9 (e : Evidence) :
    review check_738d7c8bed5c_9 e = .missing ↔ gap check_738d7c8bed5c_9 e :=
  gap_iff check_738d7c8bed5c_9 e
example : tests check_738d7c8bed5c_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十一条（节选）　市、县（区）人民政府文旅部门应当加强本级非物质文化遗产代表性传承人认定工作，
加强工作
-/
def check_738d7c8bed5c_41 : Rule := ⟨"市、县（区）人民政府文旅部门", .strengthen, "本级非物质文化遗产代表性传承人认定工作"⟩
theorem rule_738d7c8bed5c_41 (e : Evidence) :
    review check_738d7c8bed5c_41 e = .missing ↔ gap check_738d7c8bed5c_41 e :=
  gap_iff check_738d7c8bed5c_41 e
example : tests check_738d7c8bed5c_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
