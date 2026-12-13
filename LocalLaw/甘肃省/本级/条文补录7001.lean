import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十八条（节选）　常务委员会召开分组会议、联组会议审议议案或者报告时，有关部门和单位的负责人应当到会，听取意见，回答询问。
事项发生阶段核对
-/
def check_98e040e8498d_38 : Rule :=
  ⟨"常务委员会召开分组会议、联组会议审议议案或者报告", .during, "有关部门和单位的负责人", .duty, "到会，听取意见，回答询问"⟩
theorem rule_98e040e8498d_38 (e : Evidence) :
    (review check_98e040e8498d_38 e = .missing ∨ review check_98e040e8498d_38 e = .prohibited) ↔
    conflict check_98e040e8498d_38 e := conflict_iff check_98e040e8498d_38 e
example : tests check_98e040e8498d_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_12b985e4e692_60 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_12b985e4e692_60 (e : Evidence) :
    (review check_12b985e4e692_60 e = .missing ∨ review check_12b985e4e692_60 e = .prohibited) ↔
    conflict check_12b985e4e692_60 e := conflict_iff check_12b985e4e692_60 e
example : tests check_12b985e4e692_60 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十三条（节选）　县级以上各级人大常委会审议审计查出问题整改情况报告时，相关部门、单位主要负责人应当列席会议，听取意见，接受询问。
事项发生阶段核对
-/
def check_703e67c27460_13 : Rule :=
  ⟨"县级以上各级人大常委会审议审计查出问题整改情况报告", .during, "相关部门、单位主要负责人", .duty, "列席会议，听取意见，接受询问"⟩
theorem rule_703e67c27460_13 (e : Evidence) :
    (review check_703e67c27460_13 e = .missing ∨ review check_703e67c27460_13 e = .prohibited) ↔
    conflict check_703e67c27460_13 e := conflict_iff check_703e67c27460_13 e
example : tests check_703e67c27460_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十五条（节选）　经沟通未能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在三十日内提出书面处理意见。
条件与规范方向核对
-/
def check_d8449a05defa_35 : Rule :=
  ⟨"经沟通未能取得一致意见", .condition, "备案审查工作机构", .option, "提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在三十日内提出书面处理意见"⟩
theorem rule_d8449a05defa_35 (e : Evidence) :
    (review check_d8449a05defa_35 e = .missing ∨ review check_d8449a05defa_35 e = .prohibited) ↔
    conflict check_d8449a05defa_35 e := conflict_iff check_d8449a05defa_35 e
example : tests check_d8449a05defa_35 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十五条（节选）　规范性文件审查终结后，备案审查工作机构、相关专工委应当做好相关资料的整理、存档和移交工作。
事项发生阶段核对
-/
def check_d8449a05defa_45 : Rule :=
  ⟨"规范性文件审查终结", .after, "备案审查工作机构、相关专工委", .duty, "做好相关资料的整理、存档和移交工作"⟩
theorem rule_d8449a05defa_45 (e : Evidence) :
    (review check_d8449a05defa_45 e = .missing ∨ review check_d8449a05defa_45 e = .prohibited) ↔
    conflict check_d8449a05defa_45 e := conflict_iff check_d8449a05defa_45 e
example : tests check_d8449a05defa_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十八条（节选）　列入年度立法计划的法规项目，有关单位和部门未按时提出法规案草稿的，应当向常务委员会主任会议作出书面说明；
条件与规范方向核对
-/
def check_32091514bb1a_28 : Rule :=
  ⟨"列入年度立法计划的法规项目，有关单位和部门未按时提出法规案草稿", .condition, "", .duty, "向常务委员会主任会议作出书面说明"⟩
theorem rule_32091514bb1a_28 (e : Evidence) :
    (review check_32091514bb1a_28 e = .missing ∨ review check_32091514bb1a_28 e = .prohibited) ↔
    conflict check_32091514bb1a_28 e := conflict_iff check_32091514bb1a_28 e
example : tests check_32091514bb1a_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十三条（节选）　见义勇为没有申报人、推荐人的，由行为发生地的县（市、区）见义勇为工作机构进行调查核实，情况属实的，应当按照程序组织评审。
条件与规范方向核对
-/
def check_17d1838a5481_13 : Rule :=
  ⟨"见义勇为没有申报人、推荐人的，由行为发生地的县（市、区）见义勇为工作机构进行调查核实，情况属实", .condition, "", .duty, "按照程序组织评审"⟩
theorem rule_17d1838a5481_13 (e : Evidence) :
    (review check_17d1838a5481_13 e = .missing ∨ review check_17d1838a5481_13 e = .prohibited) ↔
    conflict check_17d1838a5481_13 e := conflict_iff check_17d1838a5481_13 e
example : tests check_17d1838a5481_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十五条（节选）　在法定期限内，因事故伤亡人数或者直接经济损失变化导致事故等级发生变化的，应当按照变化后的事故等级组织事故调查组进行调查。
条件与规范方向核对
-/
def check_2c9bd9d35166_65 : Rule :=
  ⟨"在法定期限内，因事故伤亡人数或者直接经济损失变化导致事故等级发生变化", .condition, "", .duty, "按照变化后的事故等级组织事故调查组进行调查"⟩
theorem rule_2c9bd9d35166_65 (e : Evidence) :
    (review check_2c9bd9d35166_65 e = .missing ∨ review check_2c9bd9d35166_65 e = .prohibited) ↔
    conflict check_2c9bd9d35166_65 e := conflict_iff check_2c9bd9d35166_65 e
example : tests check_2c9bd9d35166_65 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第五条（节选）　两个以上自然村联合设立村民委员会的，其成员分布应当考虑村落状况。
条件与规范方向核对
-/
def check_6171613955d9_5 : Rule :=
  ⟨"两个以上自然村联合设立村民委员会", .condition, "其成员分布", .duty, "考虑村落状况"⟩
theorem rule_6171613955d9_5 (e : Evidence) :
    (review check_6171613955d9_5 e = .missing ∨ review check_6171613955d9_5 e = .prohibited) ↔
    conflict check_6171613955d9_5 e := conflict_iff check_6171613955d9_5 e
example : tests check_6171613955d9_5 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第四十八条（节选）　在撤销村民委员会设置居民委员会的地方，农村集体经济改制未完成的，选举时应当适用本办法规定。
条件与规范方向核对
-/
def check_6171613955d9_48 : Rule :=
  ⟨"在撤销村民委员会设置居民委员会的地方，农村集体经济改制未完成", .condition, "选举时", .duty, "适用本办法规定"⟩
theorem rule_6171613955d9_48 (e : Evidence) :
    (review check_6171613955d9_48 e = .missing ∨ review check_6171613955d9_48 e = .prohibited) ↔
    conflict check_6171613955d9_48 e := conflict_iff check_6171613955d9_48 e
example : tests check_6171613955d9_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第十条（节选）　配套建设燃气设施的，其安全设施应当与主体工程同时设计、同时施工、同时投入生产和使用。
条件与规范方向核对
-/
def check_35cd305b4b5f_10 : Rule :=
  ⟨"配套建设燃气设施", .condition, "其安全设施", .duty, "与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_35cd305b4b5f_10 (e : Evidence) :
    (review check_35cd305b4b5f_10 e = .missing ∨ review check_35cd305b4b5f_10 e = .prohibited) ↔
    conflict check_35cd305b4b5f_10 e := conflict_iff check_35cd305b4b5f_10 e
example : tests check_35cd305b4b5f_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十五条（节选）　新建、改建、扩建的供电设施所在区域规划采用综合管廊建设方式建设地下管线的，供电设施应当纳入综合管廊的规划、建设和管理。
条件与规范方向核对
-/
def check_24a561237054_15 : Rule :=
  ⟨"新建、改建、扩建的供电设施所在区域规划采用综合管廊建设方式建设地下管线", .condition, "供电设施", .duty, "纳入综合管廊的规划、建设和管理"⟩
theorem rule_24a561237054_15 (e : Evidence) :
    (review check_24a561237054_15 e = .missing ∨ review check_24a561237054_15 e = .prohibited) ↔
    conflict check_24a561237054_15 e := conflict_iff check_24a561237054_15 e
example : tests check_24a561237054_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十四条（节选）　公用工程、城市绿化和其他工程在新建、改建或者扩建中妨碍电力设施时，或者电力设施在新建、改建或者扩建中妨碍公用工程、城市绿化和其他工程时，双方有关单位应当依照法律法规和国家有关规定协商，就迁移、采取必要的防护措施和补偿等问题达成协议后方可施工。
事项发生阶段核对
-/
def check_24a561237054_24 : Rule :=
  ⟨"公用工程、城市绿化和其他工程在新建、改建或者扩建中妨碍电力设施时，或者电力设施在新建、改建或者扩建中妨碍公用工程、城市绿化和其他工程", .during, "双方有关单位", .duty, "依照法律法规和国家有关规定协商，就迁移、采取必要的防护措施和补偿等问题达成协议后方可施工"⟩
theorem rule_24a561237054_24 (e : Evidence) :
    (review check_24a561237054_24 e = .missing ∨ review check_24a561237054_24 e = .prohibited) ↔
    conflict check_24a561237054_24 e := conflict_iff check_24a561237054_24 e
example : tests check_24a561237054_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十五条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当尊重捐赠人意愿并做好相关记录。
条件与规范方向核对
-/
def check_1fd4b000f950_25 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "尊重捐赠人意愿并做好相关记录"⟩
theorem rule_1fd4b000f950_25 (e : Evidence) :
    (review check_1fd4b000f950_25 e = .missing ∨ review check_1fd4b000f950_25 e = .prohibited) ↔
    conflict check_1fd4b000f950_25 e := conflict_iff check_1fd4b000f950_25 e
example : tests check_1fd4b000f950_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十七条（节选）　县级以上人大常委会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告时，本级人民政府审计部门主要负责人、有关被审计单位主要负责人应当到会听取人大常委会组成人员的审议意见，接受询问。
事项发生阶段核对
-/
def check_82d8b8c1f167_57 : Rule :=
  ⟨"县级以上人大常委会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告", .during, "本级人民政府审计部门主要负责人、有关被审计单位主要负责人", .duty, "到会听取人大常委会组成人员的审议意见，接受询问"⟩
theorem rule_82d8b8c1f167_57 (e : Evidence) :
    (review check_82d8b8c1f167_57 e = .missing ∨ review check_82d8b8c1f167_57 e = .prohibited) ↔
    conflict check_82d8b8c1f167_57 e := conflict_iff check_82d8b8c1f167_57 e
example : tests check_82d8b8c1f167_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
