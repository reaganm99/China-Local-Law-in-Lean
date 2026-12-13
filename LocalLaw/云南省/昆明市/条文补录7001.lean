import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十三条（节选）　市人民政府拟提出的地方性法规案，其内容涉及到主管部门之间职责界限不明确，或者意见分歧较大的，市人民政府应当负责协调，形成统一意见或者作出决定后再依法提出地方性法规案。
条件与规范方向核对
-/
def check_ad2f08168a05_13 : Rule :=
  ⟨"市人民政府拟提出的地方性法规案，其内容涉及到主管部门之间职责界限不明确，或者意见分歧较大", .condition, "市人民政府", .duty, "负责协调，形成统一意见或者作出决定后再依法提出地方性法规案"⟩
theorem rule_ad2f08168a05_13 (e : Evidence) :
    (review check_ad2f08168a05_13 e = .missing ∨ review check_ad2f08168a05_13 e = .prohibited) ↔
    conflict check_ad2f08168a05_13 e := conflict_iff check_ad2f08168a05_13 e
example : tests check_ad2f08168a05_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十一条（节选）　常务委员会审议地方性法规案时，常务委员会办公室应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会、法制工作委员会和其他有关委员会，并根据需要印发常务委员会会议。
事项发生阶段核对
-/
def check_ad2f08168a05_31 : Rule :=
  ⟨"常务委员会审议地方性法规案", .during, "常务委员会办公室", .duty, "收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会、法制工作委员会和其他有关委员会，并根据需要印发常务委员会会议"⟩
theorem rule_ad2f08168a05_31 (e : Evidence) :
    (review check_ad2f08168a05_31 e = .missing ∨ review check_ad2f08168a05_31 e = .prohibited) ↔
    conflict check_ad2f08168a05_31 e := conflict_iff check_ad2f08168a05_31 e
example : tests check_ad2f08168a05_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十七条（节选）　如遇票数相等，不能确定当选人时，应当就票数相等的人再次投票选举，以得票多的当选。
事项发生阶段核对
-/
def check_2a43a59234a9_57 : Rule :=
  ⟨"如遇票数相等，不能确定当选人", .during, "", .duty, "就票数相等的人再次投票选举，以得票多的当选"⟩
theorem rule_2a43a59234a9_57 (e : Evidence) :
    (review check_2a43a59234a9_57 e = .missing ∨ review check_2a43a59234a9_57 e = .prohibited) ↔
    conflict check_2a43a59234a9_57 e := conflict_iff check_2a43a59234a9_57 e
example : tests check_2a43a59234a9_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十三条（节选）　代表在大会全体会议上就同一议题发言的，每人可以发言两次，第一次不超过10分钟，第二次不超过5分钟。
条件与规范方向核对
-/
def check_2a43a59234a9_73 : Rule :=
  ⟨"代表在大会全体会议上就同一议题发言", .condition, "每人", .option, "发言两次，第一次不超过10分钟，第二次不超过5分钟"⟩
theorem rule_2a43a59234a9_73 (e : Evidence) :
    (review check_2a43a59234a9_73 e = .missing ∨ review check_2a43a59234a9_73 e = .prohibited) ↔
    conflict check_2a43a59234a9_73 e := conflict_iff check_2a43a59234a9_73 e
example : tests check_2a43a59234a9_73 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十四条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每人可以就同一议题发言两次，第一次不超过15分钟，第二次不超过10分钟。
条件与规范方向核对
-/
def check_2a43a59234a9_74 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过15分钟，第二次不超过10分钟"⟩
theorem rule_2a43a59234a9_74 (e : Evidence) :
    (review check_2a43a59234a9_74 e = .missing ∨ review check_2a43a59234a9_74 e = .prohibited) ↔
    conflict check_2a43a59234a9_74 e := conflict_iff check_2a43a59234a9_74 e
example : tests check_2a43a59234a9_74 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十四条（节选）　对符合本条例第十二条规定，尚未申报市级保护对象的，市自然资源规划行政主管部门和市文物行政主管部门应当要求所在地县（市、区）人民政府申报；
条件与规范方向核对
-/
def check_1fb030bb8a9d_14 : Rule :=
  ⟨"对符合本条例第十二条规定，尚未申报市级保护对象", .condition, "市自然资源规划行政主管部门和市文物行政主管部门", .duty, "要求所在地县（市、区）人民政府申报"⟩
theorem rule_1fb030bb8a9d_14 (e : Evidence) :
    (review check_1fb030bb8a9d_14 e = .missing ∨ review check_1fb030bb8a9d_14 e = .prohibited) ↔
    conflict check_1fb030bb8a9d_14 e := conflict_iff check_1fb030bb8a9d_14 e
example : tests check_1fb030bb8a9d_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十三条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_1fb030bb8a9d_33 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_1fb030bb8a9d_33 (e : Evidence) :
    (review check_1fb030bb8a9d_33 e = .missing ∨ review check_1fb030bb8a9d_33 e = .prohibited) ↔
    conflict check_1fb030bb8a9d_33 e := conflict_iff check_1fb030bb8a9d_33 e
example : tests check_1fb030bb8a9d_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第六十四条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_56aa018d56cd_64 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_56aa018d56cd_64 (e : Evidence) :
    (review check_56aa018d56cd_64 e = .missing ∨ review check_56aa018d56cd_64 e = .prohibited) ↔
    conflict check_56aa018d56cd_64 e := conflict_iff check_56aa018d56cd_64 e
example : tests check_56aa018d56cd_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第十二条（节选）　在城市道路两侧新建和改造建筑物的，应当按照城市市容和环境卫生管理标准，选用透景、半透景围墙或者栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁、美观。
条件与规范方向核对
-/
def check_b2c1eed80d09_12 : Rule :=
  ⟨"在城市道路两侧新建和改造建筑物", .condition, "", .duty, "按照城市市容和环境卫生管理标准，选用透景、半透景围墙或者栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁、美观"⟩
theorem rule_b2c1eed80d09_12 (e : Evidence) :
    (review check_b2c1eed80d09_12 e = .missing ∨ review check_b2c1eed80d09_12 e = .prohibited) ↔
    conflict check_b2c1eed80d09_12 e := conflict_iff check_b2c1eed80d09_12 e
example : tests check_b2c1eed80d09_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三十六条（节选）　原已建成使用的工程项目，日可回收水量在75立方米以上，日再生水需水量在50立方米以上，且具备建设场地等条件的，产权单位或者物业管理单位应当按照市节约用水管理机构的要求建设相应规模的再生水利用设施。
条件与规范方向核对
-/
def check_07a174633bef_36 : Rule :=
  ⟨"原已建成使用的工程项目，日可回收水量在75立方米以上，日再生水需水量在50立方米以上，且具备建设场地等条件", .condition, "产权单位或者物业管理单位", .duty, "按照市节约用水管理机构的要求建设相应规模的再生水利用设施"⟩
theorem rule_07a174633bef_36 (e : Evidence) :
    (review check_07a174633bef_36 e = .missing ∨ review check_07a174633bef_36 e = .prohibited) ↔
    conflict check_07a174633bef_36 e := conflict_iff check_07a174633bef_36 e
example : tests check_07a174633bef_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十七条（节选）　生产、进口、销售和使用含挥发性有机物原材料和产品的，其挥发性有机物含量应当符合质量标准或者要求。
条件与规范方向核对
-/
def check_2de1d706e95b_27 : Rule :=
  ⟨"生产、进口、销售和使用含挥发性有机物原材料和产品", .condition, "其挥发性有机物含量", .duty, "符合质量标准或者要求"⟩
theorem rule_2de1d706e95b_27 (e : Evidence) :
    (review check_2de1d706e95b_27 e = .missing ∨ review check_2de1d706e95b_27 e = .prohibited) ↔
    conflict check_2de1d706e95b_27 e := conflict_iff check_2de1d706e95b_27 e
example : tests check_2de1d706e95b_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第七条（节选）　愿意实行火化的，他人不得干涉。
条件与规范方向核对
-/
def check_966939bbf22f_7 : Rule :=
  ⟨"愿意实行火化", .condition, "他人", .ban, "干涉"⟩
theorem rule_966939bbf22f_7 (e : Evidence) :
    (review check_966939bbf22f_7 e = .missing ∨ review check_966939bbf22f_7 e = .prohibited) ↔
    conflict check_966939bbf22f_7 e := conflict_iff check_966939bbf22f_7 e
example : tests check_966939bbf22f_7 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
