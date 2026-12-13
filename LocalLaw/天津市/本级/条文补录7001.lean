import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十八条（节选）　房地产开发企业取得商品房销售许可证并办理预售登记后，房地产开发企业和商品房预购人可以按照约定持商品房买卖合同及其他有关材料，向不动产登记机构申请预告登记。
事项发生阶段核对
-/
def check_33d26e8efb13_58 : Rule :=
  ⟨"房地产开发企业取得商品房销售许可证并办理预售登记", .after, "房地产开发企业和商品房预购人", .option, "按照约定持商品房买卖合同及其他有关材料，向不动产登记机构申请预告登记"⟩
theorem rule_33d26e8efb13_58 (e : Evidence) :
    (review check_33d26e8efb13_58 e = .missing ∨ review check_33d26e8efb13_58 e = .prohibited) ↔
    conflict check_33d26e8efb13_58 e := conflict_iff check_33d26e8efb13_58 e
example : tests check_33d26e8efb13_58 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第十三条（节选）　市场监督管理部门对生产、销售的产品进行行政执法检查时，被检查者应当按照规定如实提供检验样品和有效发票、账册、凭证等有关资料，在检验测试手段和工作条件方面提供方便。
事项发生阶段核对
-/
def check_c412e2e5f2d1_13 : Rule :=
  ⟨"市场监督管理部门对生产、销售的产品进行行政执法检查", .during, "被检查者", .duty, "按照规定如实提供检验样品和有效发票、账册、凭证等有关资料，在检验测试手段和工作条件方面提供方便"⟩
theorem rule_c412e2e5f2d1_13 (e : Evidence) :
    (review check_c412e2e5f2d1_13 e = .missing ∨ review check_c412e2e5f2d1_13 e = .prohibited) ↔
    conflict check_c412e2e5f2d1_13 e := conflict_iff check_c412e2e5f2d1_13 e
example : tests check_c412e2e5f2d1_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第三十条（节选）　捐献意愿表达人在办理人体器官捐献登记的同时，表达捐献遗体意愿的，红十字会应当一并办理捐献遗体登记相关事宜。
条件与规范方向核对
-/
def check_d49b3a6daff5_30 : Rule :=
  ⟨"捐献意愿表达人在办理人体器官捐献登记的同时，表达捐献遗体意愿", .condition, "红十字会", .duty, "一并办理捐献遗体登记相关事宜"⟩
theorem rule_d49b3a6daff5_30 (e : Evidence) :
    (review check_d49b3a6daff5_30 e = .missing ∨ review check_d49b3a6daff5_30 e = .prohibited) ↔
    conflict check_d49b3a6daff5_30 e := conflict_iff check_d49b3a6daff5_30 e
example : tests check_d49b3a6daff5_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十七条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_afc2181346ad_67 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_afc2181346ad_67 (e : Evidence) :
    (review check_afc2181346ad_67 e = .missing ∨ review check_afc2181346ad_67 e = .prohibited) ↔
    conflict check_afc2181346ad_67 e := conflict_iff check_afc2181346ad_67 e
example : tests check_afc2181346ad_67 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第三十一条（节选）　协商代表违反本条例规定，泄露企业商业秘密的，应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_47fa301e08d2_31 : Rule :=
  ⟨"协商代表违反本条例规定，泄露企业商业秘密", .condition, "", .duty, "依法承担相应的法律责任"⟩
theorem rule_47fa301e08d2_31 (e : Evidence) :
    (review check_47fa301e08d2_31 e = .missing ∨ review check_47fa301e08d2_31 e = .prohibited) ↔
    conflict check_47fa301e08d2_31 e := conflict_iff check_47fa301e08d2_31 e
example : tests check_47fa301e08d2_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十六条（节选）　陈述人发言结束后，主持人可以询问陈述人；
事项发生阶段核对
-/
def check_e57897d929e7_16 : Rule :=
  ⟨"陈述人发言结束", .after, "主持人", .option, "询问陈述人"⟩
theorem rule_e57897d929e7_16 (e : Evidence) :
    (review check_e57897d929e7_16 e = .missing ∨ review check_e57897d929e7_16 e = .prohibited) ↔
    conflict check_e57897d929e7_16 e := conflict_iff check_e57897d929e7_16 e
example : tests check_e57897d929e7_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十七条（节选）　城市建设中发现有保护价值建筑尚未确定为历史风貌建筑的，在按照本条例第十四条的规定确定为历史风貌建筑前，房地产行政管理部门和建设单位应当采取保护措施。
事项发生阶段核对
-/
def check_69180cb24895_17 : Rule :=
  ⟨"城市建设中发现有保护价值建筑尚未确定为历史风貌建筑的，在按照本条例第十四条的规定确定为历史风貌建筑", .before, "房地产行政管理部门和建设单位", .duty, "采取保护措施"⟩
theorem rule_69180cb24895_17 (e : Evidence) :
    (review check_69180cb24895_17 e = .missing ∨ review check_69180cb24895_17 e = .prohibited) ↔
    conflict check_69180cb24895_17 e := conflict_iff check_69180cb24895_17 e
example : tests check_69180cb24895_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十二条（节选）　多人参加的鉴定，对鉴定意见有不同意见的，应当注明。
条件与规范方向核对
-/
def check_ee98dc9bc782_32 : Rule :=
  ⟨"多人参加的鉴定，对鉴定意见有不同意见", .condition, "", .duty, "注明"⟩
theorem rule_ee98dc9bc782_32 (e : Evidence) :
    (review check_ee98dc9bc782_32 e = .missing ∨ review check_ee98dc9bc782_32 e = .prohibited) ↔
    conflict check_ee98dc9bc782_32 e := conflict_iff check_ee98dc9bc782_32 e
example : tests check_ee98dc9bc782_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三十七条（节选）　建设项目占用国土空间规划确定的未利用地的，必须经过科学论证和评估，参照农用地转用审批程序，经依法批准后进行；
条件与规范方向核对
-/
def check_a4b35057b5bb_37 : Rule :=
  ⟨"建设项目占用国土空间规划确定的未利用地", .condition, "", .duty, "经过科学论证和评估，参照农用地转用审批程序，经依法批准后进行"⟩
theorem rule_a4b35057b5bb_37 (e : Evidence) :
    (review check_a4b35057b5bb_37 e = .missing ∨ review check_a4b35057b5bb_37 e = .prohibited) ↔
    conflict check_a4b35057b5bb_37 e := conflict_iff check_a4b35057b5bb_37 e
example : tests check_a4b35057b5bb_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十八条（节选）　建设项目选址临近或者位于历史文化街区、临近文物保护单位和历史建筑的，其使用性质、建筑风貌应当有利于体现城市传统风貌和文化氛围。
条件与规范方向核对
-/
def check_c2f1437f4504_38 : Rule :=
  ⟨"建设项目选址临近或者位于历史文化街区、临近文物保护单位和历史建筑", .condition, "其使用性质、建筑风貌", .duty, "有利于体现城市传统风貌和文化氛围"⟩
theorem rule_c2f1437f4504_38 (e : Evidence) :
    (review check_c2f1437f4504_38 e = .missing ∨ review check_c2f1437f4504_38 e = .prohibited) ↔
    conflict check_c2f1437f4504_38 e := conflict_iff check_c2f1437f4504_38 e
example : tests check_c2f1437f4504_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十四条（节选）　申请办理选址意见书的，应当持申请书、现势地形图等有关材料，向城乡规划主管部门提出申请。
条件与规范方向核对
-/
def check_c2f1437f4504_44 : Rule :=
  ⟨"申请办理选址意见书", .condition, "", .duty, "持申请书、现势地形图等有关材料，向城乡规划主管部门提出申请"⟩
theorem rule_c2f1437f4504_44 (e : Evidence) :
    (review check_c2f1437f4504_44 e = .missing ∨ review check_c2f1437f4504_44 e = .prohibited) ↔
    conflict check_c2f1437f4504_44 e := conflict_iff check_c2f1437f4504_44 e
example : tests check_c2f1437f4504_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十八条（节选）　大气污染防治设施未经验收合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_9a0d228dba15_18 : Rule :=
  ⟨"大气污染防治设施未经验收合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_9a0d228dba15_18 (e : Evidence) :
    (review check_9a0d228dba15_18 e = .missing ∨ review check_9a0d228dba15_18 e = .prohibited) ↔
    conflict check_9a0d228dba15_18 e := conflict_iff check_9a0d228dba15_18 e
example : tests check_9a0d228dba15_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四十九条（节选）　农村妇女结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。
条件与规范方向核对
-/
def check_a245b9d067f2_49 : Rule :=
  ⟨"农村妇女结婚，未取得其他农村集体经济组织成员身份", .condition, "原农村集体经济组织", .ban, "取消其成员身份"⟩
theorem rule_a245b9d067f2_49 (e : Evidence) :
    (review check_a245b9d067f2_49 e = .missing ∨ review check_a245b9d067f2_49 e = .prohibited) ↔
    conflict check_a245b9d067f2_49 e := conflict_iff check_a245b9d067f2_49 e
example : tests check_a245b9d067f2_49 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十八条（节选）　违反本办法规定，向农业劳动者、农业生产经营组织推广未经试验证明具有先进性、适用性或者安全性的农业技术，造成损失的，应当承担赔偿责任。
条件与规范方向核对
-/
def check_dbe5e9489fa4_38 : Rule :=
  ⟨"违反本办法规定，向农业劳动者、农业生产经营组织推广未经试验证明具有先进性、适用性或者安全性的农业技术，造成损失", .condition, "", .duty, "承担赔偿责任"⟩
theorem rule_dbe5e9489fa4_38 (e : Evidence) :
    (review check_dbe5e9489fa4_38 e = .missing ∨ review check_dbe5e9489fa4_38 e = .prohibited) ↔
    conflict check_dbe5e9489fa4_38 e := conflict_iff check_dbe5e9489fa4_38 e
example : tests check_dbe5e9489fa4_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十七条（节选）　归侨、侨眷需要赴境外处分财产或者接受遗产、遗赠、赠与的，市和区、县人民政府负责侨务工作的机构和有关部门可以根据归侨、侨眷的请求提供必要的协助。
条件与规范方向核对
-/
def check_c74f1b2cd4e7_17 : Rule :=
  ⟨"归侨、侨眷需要赴境外处分财产或者接受遗产、遗赠、赠与", .condition, "市和区、县人民政府负责侨务工作的机构和有关部门", .option, "根据归侨、侨眷的请求提供必要的协助"⟩
theorem rule_c74f1b2cd4e7_17 (e : Evidence) :
    (review check_c74f1b2cd4e7_17 e = .missing ∨ review check_c74f1b2cd4e7_17 e = .prohibited) ↔
    conflict check_c74f1b2cd4e7_17 e := conflict_iff check_c74f1b2cd4e7_17 e
example : tests check_c74f1b2cd4e7_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十三条（节选）　违反本办法，非法侵占归侨、侨眷在本市私有房屋的，有关主管部门应当责令退还；
条件与规范方向核对
-/
def check_c74f1b2cd4e7_23 : Rule :=
  ⟨"违反本办法，非法侵占归侨、侨眷在本市私有房屋", .condition, "有关主管部门", .duty, "责令退还"⟩
theorem rule_c74f1b2cd4e7_23 (e : Evidence) :
    (review check_c74f1b2cd4e7_23 e = .missing ∨ review check_c74f1b2cd4e7_23 e = .prohibited) ↔
    conflict check_c74f1b2cd4e7_23 e := conflict_iff check_c74f1b2cd4e7_23 e
example : tests check_c74f1b2cd4e7_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十七条（节选）　生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，生产建设项目不得开工建设。
条件与规范方向核对
-/
def check_7f837aac0764_17 : Rule :=
  ⟨"生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准", .condition, "生产建设项目", .ban, "开工建设"⟩
theorem rule_7f837aac0764_17 (e : Evidence) :
    (review check_7f837aac0764_17 e = .missing ∨ review check_7f837aac0764_17 e = .prohibited) ↔
    conflict check_7f837aac0764_17 e := conflict_iff check_7f837aac0764_17 e
example : tests check_7f837aac0764_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十四条（节选）　房屋转让的，其土地使用权应当同时转让。
条件与规范方向核对
-/
def check_fd2c5a07b0f7_14 : Rule :=
  ⟨"房屋转让", .condition, "其土地使用权", .duty, "同时转让"⟩
theorem rule_fd2c5a07b0f7_14 (e : Evidence) :
    (review check_fd2c5a07b0f7_14 e = .missing ∨ review check_fd2c5a07b0f7_14 e = .prohibited) ↔
    conflict check_fd2c5a07b0f7_14 e := conflict_iff check_fd2c5a07b0f7_14 e
example : tests check_fd2c5a07b0f7_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十二条（节选）　在两家以上媒介发布同一项目招标公告的，公告内容应当一致。
条件与规范方向核对
-/
def check_ace1addfd1ec_12 : Rule :=
  ⟨"在两家以上媒介发布同一项目招标公告", .condition, "公告内容", .duty, "一致"⟩
theorem rule_ace1addfd1ec_12 (e : Evidence) :
    (review check_ace1addfd1ec_12 e = .missing ∨ review check_ace1addfd1ec_12 e = .prohibited) ↔
    conflict check_ace1addfd1ec_12 e := conflict_iff check_ace1addfd1ec_12 e
example : tests check_ace1addfd1ec_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十七条（节选）　经市无线电管理部门确定的产生无线电波辐射的工程设施，可能对已依法设置、使用的无线电台（站）造成有害干扰的，其选址定点应当由市规划资源部门、市生态环境部门与市无线电管理部门协商确定。
条件与规范方向核对
-/
def check_a9f4e770646b_27 : Rule :=
  ⟨"经市无线电管理部门确定的产生无线电波辐射的工程设施，可能对已依法设置、使用的无线电台（站）造成有害干扰", .condition, "其选址定点", .duty, "由市规划资源部门、市生态环境部门与市无线电管理部门协商确定"⟩
theorem rule_a9f4e770646b_27 (e : Evidence) :
    (review check_a9f4e770646b_27 e = .missing ∨ review check_a9f4e770646b_27 e = .prohibited) ↔
    conflict check_a9f4e770646b_27 e := conflict_iff check_a9f4e770646b_27 e
example : tests check_a9f4e770646b_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二条（节选）　几个自然村联合设立村民委员会的，其成员分布应当照顾村落状况。
条件与规范方向核对
-/
def check_86e101a0c174_2 : Rule :=
  ⟨"几个自然村联合设立村民委员会", .condition, "其成员分布", .duty, "照顾村落状况"⟩
theorem rule_86e101a0c174_2 (e : Evidence) :
    (review check_86e101a0c174_2 e = .missing ∨ review check_86e101a0c174_2 e = .prohibited) ↔
    conflict check_86e101a0c174_2 e := conflict_iff check_86e101a0c174_2 e
example : tests check_86e101a0c174_2 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第六条（节选）　自愿改革丧葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_64835e543afa_6 : Rule :=
  ⟨"自愿改革丧葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_64835e543afa_6 (e : Evidence) :
    (review check_64835e543afa_6 e = .missing ∨ review check_64835e543afa_6 e = .prohibited) ↔
    conflict check_64835e543afa_6 e := conflict_iff check_64835e543afa_6 e
example : tests check_64835e543afa_6 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十一条（节选）　水污染防治设施未经验收或者验收不合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_6796228f520e_21 : Rule :=
  ⟨"水污染防治设施未经验收或者验收不合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_6796228f520e_21 (e : Evidence) :
    (review check_6796228f520e_21 e = .missing ∨ review check_6796228f520e_21 e = .prohibited) ↔
    conflict check_6796228f520e_21 e := conflict_iff check_6796228f520e_21 e
example : tests check_6796228f520e_21 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十条（节选）　当事人不服司法机关生效裁判或者决定提出申诉或者申请再审，人民法院决定、裁定再审或者人民检察院提出抗诉，因经济困难没有委托辩护人或者诉讼代理人的，本人及其近亲属可以向法律援助机构申请法律援助。
条件与规范方向核对
-/
def check_8a4910fa2c92_20 : Rule :=
  ⟨"当事人不服司法机关生效裁判或者决定提出申诉或者申请再审，人民法院决定、裁定再审或者人民检察院提出抗诉，因经济困难没有委托辩护人或者诉讼代理人", .condition, "本人及其近亲属", .option, "向法律援助机构申请法律援助"⟩
theorem rule_8a4910fa2c92_20 (e : Evidence) :
    (review check_8a4910fa2c92_20 e = .missing ∨ review check_8a4910fa2c92_20 e = .prohibited) ↔
    conflict check_8a4910fa2c92_20 e := conflict_iff check_8a4910fa2c92_20 e
example : tests check_8a4910fa2c92_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十条（节选）　法律规定免缴海域使用金的，其使用的海域不得用于经营性活动。
条件与规范方向核对
-/
def check_8d1b01266d62_20 : Rule :=
  ⟨"法律规定免缴海域使用金", .condition, "其使用的海域", .ban, "用于经营性活动"⟩
theorem rule_8d1b01266d62_20 (e : Evidence) :
    (review check_8d1b01266d62_20 e = .missing ∨ review check_8d1b01266d62_20 e = .prohibited) ↔
    conflict check_8d1b01266d62_20 e := conflict_iff check_8d1b01266d62_20 e
example : tests check_8d1b01266d62_20 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十条（节选）　因违法占用、开采、开垦、填埋、排污等活动导致湿地破坏的，违法行为人应当负责修复。
条件与规范方向核对
-/
def check_39ebd596ca3b_40 : Rule :=
  ⟨"因违法占用、开采、开垦、填埋、排污等活动导致湿地破坏", .condition, "违法行为人", .duty, "负责修复"⟩
theorem rule_39ebd596ca3b_40 (e : Evidence) :
    (review check_39ebd596ca3b_40 e = .missing ∨ review check_39ebd596ca3b_40 e = .prohibited) ↔
    conflict check_39ebd596ca3b_40 e := conflict_iff check_39ebd596ca3b_40 e
example : tests check_39ebd596ca3b_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十八条（节选）　编制环境影响报告书、环境影响报告表的建设项目，其配套建设的环境保护设施未经验收或者验收不合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_bff3b40f8659_18 : Rule :=
  ⟨"编制环境影响报告书、环境影响报告表的建设项目，其配套建设的环境保护设施未经验收或者验收不合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_bff3b40f8659_18 (e : Evidence) :
    (review check_bff3b40f8659_18 e = .missing ∨ review check_bff3b40f8659_18 e = .prohibited) ↔
    conflict check_bff3b40f8659_18 e := conflict_iff check_bff3b40f8659_18 e
example : tests check_bff3b40f8659_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十九条（节选）　查处知识产权案件，发现侵权人多次实施知识产权违法行为且未经行政处理的，其违法经营额应当累计计算。
条件与规范方向核对
-/
def check_9845eba9a994_39 : Rule :=
  ⟨"查处知识产权案件，发现侵权人多次实施知识产权违法行为且未经行政处理", .condition, "其违法经营额", .duty, "累计计算"⟩
theorem rule_9845eba9a994_39 (e : Evidence) :
    (review check_9845eba9a994_39 e = .missing ∨ review check_9845eba9a994_39 e = .prohibited) ↔
    conflict check_9845eba9a994_39 e := conflict_iff check_9845eba9a994_39 e
example : tests check_9845eba9a994_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
