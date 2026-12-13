import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十九条（节选）　常务委员会会议审议议案和有关报告时，有关机关负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_fa0928595963_29 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告", .during, "有关机关负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_fa0928595963_29 (e : Evidence) :
    (review check_fa0928595963_29 e = .missing ∨ review check_fa0928595963_29 e = .prohibited) ↔
    conflict check_fa0928595963_29 e := conflict_iff check_fa0928595963_29 e
example : tests check_fa0928595963_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十六条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_e0f536742ce6_56 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_e0f536742ce6_56 (e : Evidence) :
    (review check_e0f536742ce6_56 e = .missing ∨ review check_e0f536742ce6_56 e = .prohibited) ↔
    conflict check_e0f536742ce6_56 e := conflict_iff check_e0f536742ce6_56 e
example : tests check_e0f536742ce6_56 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十七条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次。
条件与规范方向核对
-/
def check_e0f536742ce6_57 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次"⟩
theorem rule_e0f536742ce6_57 (e : Evidence) :
    (review check_e0f536742ce6_57 e = .missing ∨ review check_e0f536742ce6_57 e = .prohibited) ↔
    conflict check_e0f536742ce6_57 e := conflict_iff check_e0f536742ce6_57 e
example : tests check_e0f536742ce6_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十三条（节选）　妇女的合法权益受到侵害的，受侵害妇女有权要求有关部门依法处理或者向人民法院起诉。
条件与规范方向核对
-/
def check_c06d4353a3e2_43 : Rule :=
  ⟨"妇女的合法权益受到侵害", .condition, "受侵害妇女", .right, "要求有关部门依法处理或者向人民法院起诉"⟩
theorem rule_c06d4353a3e2_43 (e : Evidence) :
    (review check_c06d4353a3e2_43 e = .missing ∨ review check_c06d4353a3e2_43 e = .prohibited) ↔
    conflict check_c06d4353a3e2_43 e := conflict_iff check_c06d4353a3e2_43 e
example : tests check_c06d4353a3e2_43 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第七十一条（节选）　违反本办法规定，实施就业歧视的，劳动者可以向人民法院提起诉讼。
条件与规范方向核对
-/
def check_c2c340bb3ca0_71 : Rule :=
  ⟨"违反本办法规定，实施就业歧视", .condition, "劳动者", .option, "向人民法院提起诉讼"⟩
theorem rule_c2c340bb3ca0_71 (e : Evidence) :
    (review check_c2c340bb3ca0_71 e = .missing ∨ review check_c2c340bb3ca0_71 e = .prohibited) ↔
    conflict check_c2c340bb3ca0_71 e := conflict_iff check_c2c340bb3ca0_71 e
example : tests check_c2c340bb3ca0_71 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十条（节选）　既是文物、图书资料又是档案的，县级以上综合档案馆可以与文物保护单位、博物馆、宗教活动场所、纪念馆、图书馆等单位相互交换重复件、复制件或者目录。
条件与规范方向核对
-/
def check_2baa97a9bbce_30 : Rule :=
  ⟨"既是文物、图书资料又是档案", .condition, "县级以上综合档案馆", .option, "与文物保护单位、博物馆、宗教活动场所、纪念馆、图书馆等单位相互交换重复件、复制件或者目录"⟩
theorem rule_2baa97a9bbce_30 (e : Evidence) :
    (review check_2baa97a9bbce_30 e = .missing ∨ review check_2baa97a9bbce_30 e = .prohibited) ↔
    conflict check_2baa97a9bbce_30 e := conflict_iff check_2baa97a9bbce_30 e
example : tests check_2baa97a9bbce_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十一条（节选）　生产建设单位未编制水土保持方案或者水土保持方案未经批准的，生产建设项目不得开工建设。
条件与规范方向核对
-/
def check_e236ca883642_21 : Rule :=
  ⟨"生产建设单位未编制水土保持方案或者水土保持方案未经批准", .condition, "生产建设项目", .ban, "开工建设"⟩
theorem rule_e236ca883642_21 (e : Evidence) :
    (review check_e236ca883642_21 e = .missing ∨ review check_e236ca883642_21 e = .prohibited) ↔
    conflict check_e236ca883642_21 e := conflict_iff check_e236ca883642_21 e
example : tests check_e236ca883642_21 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二十条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录以备查验。
条件与规范方向核对
-/
def check_6a78d5be8e88_20 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "做好相关记录以备查验"⟩
theorem rule_6a78d5be8e88_20 (e : Evidence) :
    (review check_6a78d5be8e88_20 e = .missing ∨ review check_6a78d5be8e88_20 e = .prohibited) ↔
    conflict check_6a78d5be8e88_20 e := conflict_iff check_6a78d5be8e88_20 e
example : tests check_6a78d5be8e88_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十条（节选）　草原承包经营权转让后，受让方再次转让的，应当经原发包方和承包方的同意，方可依法进行。
条件与规范方向核对
-/
def check_8d22e6f31869_20 : Rule :=
  ⟨"草原承包经营权转让后，受让方再次转让", .condition, "", .duty, "经原发包方和承包方的同意，方可依法进行"⟩
theorem rule_8d22e6f31869_20 (e : Evidence) :
    (review check_8d22e6f31869_20 e = .missing ∨ review check_8d22e6f31869_20 e = .prohibited) ↔
    conflict check_8d22e6f31869_20 e := conflict_iff check_8d22e6f31869_20 e
example : tests check_8d22e6f31869_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第九条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_8f54429fa6d9_9 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_8f54429fa6d9_9 (e : Evidence) :
    (review check_8f54429fa6d9_9 e = .missing ∨ review check_8f54429fa6d9_9 e = .prohibited) ↔
    conflict check_8f54429fa6d9_9 e := conflict_iff check_8f54429fa6d9_9 e
example : tests check_8f54429fa6d9_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第七十二条（节选）　民航管理机构等有关主管部门的工作人员违反本条例规定，在民用机场保护工作中滥用职权、徇私舞弊、玩忽职守的，应当依法给予行政处分。
条件与规范方向核对
-/
def check_655d09f74285_72 : Rule :=
  ⟨"民航管理机构等有关主管部门的工作人员违反本条例规定，在民用机场保护工作中滥用职权、徇私舞弊、玩忽职守", .condition, "", .duty, "依法给予行政处分"⟩
theorem rule_655d09f74285_72 (e : Evidence) :
    (review check_655d09f74285_72 e = .missing ∨ review check_655d09f74285_72 e = .prohibited) ↔
    conflict check_655d09f74285_72 e := conflict_iff check_655d09f74285_72 e
example : tests check_655d09f74285_72 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十条（节选）　利用地下热水资源进行取暖、洗浴、水上娱乐等经营活动的，应当对尾水进行降温或者净化处理，符合相应的排放标准后方可排放。
条件与规范方向核对
-/
def check_1b3607fc53e0_50 : Rule :=
  ⟨"利用地下热水资源进行取暖、洗浴、水上娱乐等经营活动", .condition, "", .duty, "对尾水进行降温或者净化处理，符合相应的排放标准后方可排放"⟩
theorem rule_1b3607fc53e0_50 (e : Evidence) :
    (review check_1b3607fc53e0_50 e = .missing ∨ review check_1b3607fc53e0_50 e = .prohibited) ↔
    conflict check_1b3607fc53e0_50 e := conflict_iff check_1b3607fc53e0_50 e
example : tests check_1b3607fc53e0_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十八条（节选）　行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理的，应当自行回避；
条件与规范方向核对
-/
def check_d6e4d08b4c84_28 : Rule :=
  ⟨"行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理", .condition, "", .duty, "自行回避"⟩
theorem rule_d6e4d08b4c84_28 (e : Evidence) :
    (review check_d6e4d08b4c84_28 e = .missing ∨ review check_d6e4d08b4c84_28 e = .prohibited) ↔
    conflict check_d6e4d08b4c84_28 e := conflict_iff check_d6e4d08b4c84_28 e
example : tests check_d6e4d08b4c84_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十三条（节选）　自治区人民政府对见义勇为事迹特别突出、在自治区范围内有重大影响的个人或者集体，授予相应见义勇为荣誉称号，并分别给予个人不低于4万元、7万元、10万元的奖励，对做出特殊贡献的，可以给予特殊奖励。
条件与规范方向核对
-/
def check_9964549933cd_23 : Rule :=
  ⟨"自治区人民政府对见义勇为事迹特别突出、在自治区范围内有重大影响的个人或者集体，授予相应见义勇为荣誉称号，并分别给予个人不低于4万元、7万元、10万元的奖励，对做出特殊贡献", .condition, "", .option, "给予特殊奖励"⟩
theorem rule_9964549933cd_23 (e : Evidence) :
    (review check_9964549933cd_23 e = .missing ∨ review check_9964549933cd_23 e = .prohibited) ↔
    conflict check_9964549933cd_23 e := conflict_iff check_9964549933cd_23 e
example : tests check_9964549933cd_23 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十四条（节选）　城市客运车辆搭载乘客时，应当提前开启转向灯，并靠道路右侧停稳，确认安全后方可启动行驶。
事项发生阶段核对
-/
def check_cd73cbb174f5_44 : Rule :=
  ⟨"城市客运车辆搭载乘客", .during, "", .duty, "提前开启转向灯，并靠道路右侧停稳，确认安全后方可启动行驶"⟩
theorem rule_cd73cbb174f5_44 (e : Evidence) :
    (review check_cd73cbb174f5_44 e = .missing ∨ review check_cd73cbb174f5_44 e = .prohibited) ↔
    conflict check_cd73cbb174f5_44 e := conflict_iff check_cd73cbb174f5_44 e
example : tests check_cd73cbb174f5_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十四条（节选）　对上一级主管部门的复议决定不服的，可以在接到复议决定通知之日起十五日内，向人民法院起诉。
条件与规范方向核对
-/
def check_c351da1cef2c_64 : Rule :=
  ⟨"对上一级主管部门的复议决定不服", .condition, "", .option, "在接到复议决定通知之日起十五日内，向人民法院起诉"⟩
theorem rule_c351da1cef2c_64 (e : Evidence) :
    (review check_c351da1cef2c_64 e = .missing ∨ review check_c351da1cef2c_64 e = .prohibited) ↔
    conflict check_c351da1cef2c_64 e := conflict_iff check_c351da1cef2c_64 e
example : tests check_c351da1cef2c_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会听取和审议审计工作报告及审计查出问题整改情况报告时，本级人民政府审计机关、被审计单位相关负责人应当到会听取审议意见，回答询问。
事项发生阶段核对
-/
def check_fff913ea8e78_44 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取和审议审计工作报告及审计查出问题整改情况报告", .during, "本级人民政府审计机关、被审计单位相关负责人", .duty, "到会听取审议意见，回答询问"⟩
theorem rule_fff913ea8e78_44 (e : Evidence) :
    (review check_fff913ea8e78_44 e = .missing ∨ review check_fff913ea8e78_44 e = .prohibited) ↔
    conflict check_fff913ea8e78_44 e := conflict_iff check_fff913ea8e78_44 e
example : tests check_fff913ea8e78_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
