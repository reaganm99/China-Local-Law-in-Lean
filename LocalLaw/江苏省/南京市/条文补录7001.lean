import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十九条（节选）　在历史文化街区、名镇、名村核心保护范围内，因特殊情况需要拆除传统风貌建筑的，应当经市规划和自然资源主管部门会同文物主管部门批准；
条件与规范方向核对
-/
def check_9c6f3c48c5e0_29 : Rule :=
  ⟨"在历史文化街区、名镇、名村核心保护范围内，因特殊情况需要拆除传统风貌建筑", .condition, "", .duty, "经市规划和自然资源主管部门会同文物主管部门批准"⟩
theorem rule_9c6f3c48c5e0_29 (e : Evidence) :
    (review check_9c6f3c48c5e0_29 e = .missing ∨ review check_9c6f3c48c5e0_29 e = .prohibited) ↔
    conflict check_9c6f3c48c5e0_29 e := conflict_iff check_9c6f3c48c5e0_29 e
example : tests check_9c6f3c48c5e0_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十三条（节选）　违反本条例规定，造成保护对象严重损毁或者存在严重损毁风险，损害社会公共利益的，人民检察院等法律规定的机关和有关组织可以依法提起公益诉讼。
条件与规范方向核对
-/
def check_9c6f3c48c5e0_53 : Rule :=
  ⟨"违反本条例规定，造成保护对象严重损毁或者存在严重损毁风险，损害社会公共利益", .condition, "人民检察院等法律规定的机关和有关组织", .option, "依法提起公益诉讼"⟩
theorem rule_9c6f3c48c5e0_53 (e : Evidence) :
    (review check_9c6f3c48c5e0_53 e = .missing ∨ review check_9c6f3c48c5e0_53 e = .prohibited) ↔
    conflict check_9c6f3c48c5e0_53 e := conflict_iff check_9c6f3c48c5e0_53 e
example : tests check_9c6f3c48c5e0_53 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第十四条（节选）　体育经营活动对参与者年龄、身体、技能等有特殊要求或者可能危及人身安全的，体育经营者应当进行风险告知，明示注意事项，设立明确的警示标识。
条件与规范方向核对
-/
def check_74cb355ed501_14 : Rule :=
  ⟨"体育经营活动对参与者年龄、身体、技能等有特殊要求或者可能危及人身安全", .condition, "体育经营者", .duty, "进行风险告知，明示注意事项，设立明确的警示标识"⟩
theorem rule_74cb355ed501_14 (e : Evidence) :
    (review check_74cb355ed501_14 e = .missing ∨ review check_74cb355ed501_14 e = .prohibited) ↔
    conflict check_74cb355ed501_14 e := conflict_iff check_74cb355ed501_14 e
example : tests check_74cb355ed501_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十条（节选）　农村公路养护用地、砂石料场以及养护需要挖砂、采石、取土和取水的，县（区）、镇人民政府（街道办事处）应当给予支持和帮助。
条件与规范方向核对
-/
def check_a7603b28a18e_20 : Rule :=
  ⟨"农村公路养护用地、砂石料场以及养护需要挖砂、采石、取土和取水", .condition, "县（区）、镇人民政府（街道办事处）", .duty, "给予支持和帮助"⟩
theorem rule_a7603b28a18e_20 (e : Evidence) :
    (review check_a7603b28a18e_20 e = .missing ∨ review check_a7603b28a18e_20 e = .prohibited) ↔
    conflict check_a7603b28a18e_20 e := conflict_iff check_a7603b28a18e_20 e
example : tests check_a7603b28a18e_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，回答询问；
事项发生阶段核对
-/
def check_6e31a4b6b7a9_45 : Rule :=
  ⟨"常务委员会分组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_6e31a4b6b7a9_45 (e : Evidence) :
    (review check_6e31a4b6b7a9_45 e = .missing ∨ review check_6e31a4b6b7a9_45 e = .prohibited) ↔
    conflict check_6e31a4b6b7a9_45 e := conflict_iff check_6e31a4b6b7a9_45 e
example : tests check_6e31a4b6b7a9_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十六条（节选）　以划拨方式提供国有建设用地使用权，需要核发选址意见书的，规划和自然资源行政主管部门应当合并办理审批手续，核发建设项目用地预审与选址意见书。
条件与规范方向核对
-/
def check_569a40208a01_36 : Rule :=
  ⟨"以划拨方式提供国有建设用地使用权，需要核发选址意见书", .condition, "规划和自然资源行政主管部门", .duty, "合并办理审批手续，核发建设项目用地预审与选址意见书"⟩
theorem rule_569a40208a01_36 (e : Evidence) :
    (review check_569a40208a01_36 e = .missing ∨ review check_569a40208a01_36 e = .prohibited) ↔
    conflict check_569a40208a01_36 e := conflict_iff check_569a40208a01_36 e
example : tests check_569a40208a01_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第八十五条（节选）　本条例施行后，市人民政府可以根据实际情况，制定相应的具体规定。
事项发生阶段核对
-/
def check_d8a6dd6de064_85 : Rule :=
  ⟨"本条例施行", .after, "市人民政府", .option, "根据实际情况，制定相应的具体规定"⟩
theorem rule_d8a6dd6de064_85 (e : Evidence) :
    (review check_d8a6dd6de064_85 e = .missing ∨ review check_d8a6dd6de064_85 e = .prohibited) ↔
    conflict check_d8a6dd6de064_85 e := conflict_iff check_d8a6dd6de064_85 e
example : tests check_d8a6dd6de064_85 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四十二条（节选）　因违法占用、开采、开垦、填埋、取土、排污等活动，导致湿地破坏的，违法行为人应当负责修复。
条件与规范方向核对
-/
def check_917950f65257_42 : Rule :=
  ⟨"因违法占用、开采、开垦、填埋、取土、排污等活动，导致湿地破坏", .condition, "违法行为人", .duty, "负责修复"⟩
theorem rule_917950f65257_42 (e : Evidence) :
    (review check_917950f65257_42 e = .missing ∨ review check_917950f65257_42 e = .prohibited) ↔
    conflict check_917950f65257_42 e := conflict_iff check_917950f65257_42 e
example : tests check_917950f65257_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十三条（节选）　严重失信主体是法人、非法人组织的，在记录该单位严重失信信息时，应当同步将该严重失信行为记入负有责任的法定代表人、实际控制人、主要负责人和其他直接责任人信用档案。
事项发生阶段核对
-/
def check_515e0fb155dc_43 : Rule :=
  ⟨"严重失信主体是法人、非法人组织的，在记录该单位严重失信信息", .during, "", .duty, "同步将该严重失信行为记入负有责任的法定代表人、实际控制人、主要负责人和其他直接责任人信用档案"⟩
theorem rule_515e0fb155dc_43 (e : Evidence) :
    (review check_515e0fb155dc_43 e = .missing ∨ review check_515e0fb155dc_43 e = .prohibited) ↔
    conflict check_515e0fb155dc_43 e := conflict_iff check_515e0fb155dc_43 e
example : tests check_515e0fb155dc_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十九条（节选）　捐献人近亲属有告别要求的，接受单位应当协助安排简朴的告别仪式。
条件与规范方向核对
-/
def check_54df3155a453_19 : Rule :=
  ⟨"捐献人近亲属有告别要求", .condition, "接受单位", .duty, "协助安排简朴的告别仪式"⟩
theorem rule_54df3155a453_19 (e : Evidence) :
    (review check_54df3155a453_19 e = .missing ∨ review check_54df3155a453_19 e = .prohibited) ↔
    conflict check_54df3155a453_19 e := conflict_iff check_54df3155a453_19 e
example : tests check_54df3155a453_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十条（节选）　遗体捐献完成后，红十字会应当向捐献执行人出具遗体捐献证明，捐献执行人凭遗体捐献证明办理领取丧葬费等相关事宜。
事项发生阶段核对
-/
def check_54df3155a453_20 : Rule :=
  ⟨"遗体捐献完成", .after, "红十字会", .duty, "向捐献执行人出具遗体捐献证明，捐献执行人凭遗体捐献证明办理领取丧葬费等相关事宜"⟩
theorem rule_54df3155a453_20 (e : Evidence) :
    (review check_54df3155a453_20 e = .missing ∨ review check_54df3155a453_20 e = .prohibited) ↔
    conflict check_54df3155a453_20 e := conflict_iff check_54df3155a453_20 e
example : tests check_54df3155a453_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第五十九条（节选）　违反本条例规定，对长江桥梁隧道造成损害的，应当依法承担民事责任；
条件与规范方向核对
-/
def check_0bd80b8b2bd0_59 : Rule :=
  ⟨"违反本条例规定，对长江桥梁隧道造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_0bd80b8b2bd0_59 (e : Evidence) :
    (review check_0bd80b8b2bd0_59 e = .missing ∨ review check_0bd80b8b2bd0_59 e = .prohibited) ↔
    conflict check_0bd80b8b2bd0_59 e := conflict_iff check_0bd80b8b2bd0_59 e
example : tests check_0bd80b8b2bd0_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
