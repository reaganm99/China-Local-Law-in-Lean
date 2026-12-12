import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十条（节选）　常务委员会全体会议、分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_72594047bd5b_40 : Rule := ⟨"常务委员会全体会议、分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_72594047bd5b_40 (e : Evidence) :
    review check_72594047bd5b_40 e = .met ↔ fulfilled check_72594047bd5b_40 e :=
  met_iff check_72594047bd5b_40 e
example : tests check_72594047bd5b_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第九条（节选）　镇（乡）人民政府、街道办事处应当组织协调居（村）民委员会，
组织协调职责核对
-/
def check_f16a70cecd1a_9 : Rule := ⟨"镇（乡）人民政府、街道办事处", .combined, "组织协调", "居（村）民委员会"⟩
theorem rule_f16a70cecd1a_9 (e : Evidence) :
    review check_f16a70cecd1a_9 e = .met ↔ fulfilled check_f16a70cecd1a_9 e :=
  met_iff check_f16a70cecd1a_9 e
example : tests check_f16a70cecd1a_9 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门，乡（镇）人民政府、街道办事处应当加强农村人居环境治理宣传教育，
加强工作力度核对
-/
def check_6b618fdf92f3_13 : Rule := ⟨"市、县（市、区）人民政府及其有关部门，乡（镇）人民政府、街道办事处", .strengthen, "加强", "农村人居环境治理宣传教育"⟩
theorem rule_6b618fdf92f3_13 (e : Evidence) :
    review check_6b618fdf92f3_13 e = .met ↔ fulfilled check_6b618fdf92f3_13 e :=
  met_iff check_6b618fdf92f3_13 e
example : tests check_6b618fdf92f3_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十五条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当加强农村饮用水水源保护工作，
加强工作力度核对
-/
def check_6b618fdf92f3_15 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .strengthen, "加强", "农村饮用水水源保护工作"⟩
theorem rule_6b618fdf92f3_15 (e : Evidence) :
    review check_6b618fdf92f3_15 e = .met ↔ fulfilled check_6b618fdf92f3_15 e :=
  met_iff check_6b618fdf92f3_15 e
example : tests check_6b618fdf92f3_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十一条（节选）　县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处应当组织村民开展村庄绿化美化活动，
组织职责核对
-/
def check_6b618fdf92f3_41 : Rule := ⟨"县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处", .coordination, "组织", "村民开展村庄绿化美化活动"⟩
theorem rule_6b618fdf92f3_41 (e : Evidence) :
    review check_6b618fdf92f3_41 e = .met ↔ fulfilled check_6b618fdf92f3_41 e :=
  met_iff check_6b618fdf92f3_41 e
example : tests check_6b618fdf92f3_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十八条（节选）　市、县（市、区）人民政府及有关部门、镇（乡）人民政府、街道办事处应当推进农村生活垃圾处理，
推进职责核对
-/
def check_b44bda08991f_38 : Rule := ⟨"市、县（市、区）人民政府及有关部门、镇（乡）人民政府、街道办事处", .promotion, "推进", "农村生活垃圾处理"⟩
theorem rule_b44bda08991f_38 (e : Evidence) :
    review check_b44bda08991f_38 e = .met ↔ fulfilled check_b44bda08991f_38 e :=
  met_iff check_b44bda08991f_38 e
example : tests check_b44bda08991f_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第四十一条（节选）　报刊、广播、电视、网络等媒体应当加强文明行为促进工作宣传，
加强工作力度核对
-/
def check_b44bda08991f_41 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "文明行为促进工作宣传"⟩
theorem rule_b44bda08991f_41 (e : Evidence) :
    review check_b44bda08991f_41 e = .met ↔ fulfilled check_b44bda08991f_41 e :=
  met_iff check_b44bda08991f_41 e
example : tests check_b44bda08991f_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十七条（节选）　县（市、区）人民政府住房城乡建设主管部门接到申请后应当征求街道办事处（乡镇人民政府）、居（村）民委员会、业主代表意见，
征求职责核对
-/
def check_f64256987074_37 : Rule := ⟨"县（市、区）人民政府住房城乡建设主管部门接到申请后", .procedure, "征求", "街道办事处（乡镇人民政府）、居（村）民委员会、业主代表意见"⟩
theorem rule_f64256987074_37 (e : Evidence) :
    review check_f64256987074_37 e = .met ↔ fulfilled check_f64256987074_37 e :=
  met_iff check_f64256987074_37 e
example : tests check_f64256987074_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十二条（节选）　县（市、区）人民政府、街道办事处（乡镇人民政府）应当指导城中村居民小区开展自治管理，
指导职责核对
-/
def check_f64256987074_42 : Rule := ⟨"县（市、区）人民政府、街道办事处（乡镇人民政府）", .assistance, "指导", "城中村居民小区开展自治管理"⟩
theorem rule_f64256987074_42 (e : Evidence) :
    review check_f64256987074_42 e = .met ↔ fulfilled check_f64256987074_42 e :=
  met_iff check_f64256987074_42 e
example : tests check_f64256987074_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处应当组织动员居民开展新时代爱国卫生运动，
组织职责核对
-/
def check_e431ec3760cc_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处", .coordination, "组织", "动员居民开展新时代爱国卫生运动"⟩
theorem rule_e431ec3760cc_16 (e : Evidence) :
    review check_e431ec3760cc_16 e = .met ↔ fulfilled check_e431ec3760cc_16 e :=
  met_iff check_e431ec3760cc_16 e
example : tests check_e431ec3760cc_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处应当加强劳动保障、教育卫生、文化体育、养老托幼等公共服务供给，
加强工作力度核对
-/
def check_e431ec3760cc_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处", .strengthen, "加强", "劳动保障、教育卫生、文化体育、养老托幼等公共服务供给"⟩
theorem rule_e431ec3760cc_19 (e : Evidence) :
    review check_e431ec3760cc_19 e = .met ↔ fulfilled check_e431ec3760cc_19 e :=
  met_iff check_e431ec3760cc_19 e
example : tests check_e431ec3760cc_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
