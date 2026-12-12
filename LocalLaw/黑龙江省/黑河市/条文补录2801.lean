import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d1e809aaf680_34 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d1e809aaf680_34 (e : Evidence) :
    review check_d1e809aaf680_34 e = .met ↔ fulfilled check_d1e809aaf680_34 e :=
  met_iff check_d1e809aaf680_34 e
example : tests check_d1e809aaf680_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d1e809aaf680_48 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d1e809aaf680_48 (e : Evidence) :
    review check_d1e809aaf680_48 e = .met ↔ fulfilled check_d1e809aaf680_48 e :=
  met_iff check_d1e809aaf680_48 e
example : tests check_d1e809aaf680_48 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十九条（节选）　精神文明建设指导委员会工作机构和商务、市场监督管理等部门应当加强反餐饮浪费宣传教育，
加强工作力度核对
-/
def check_4bab1cb1801d_19 : Rule := ⟨"精神文明建设指导委员会工作机构和商务、市场监督管理等部门", .strengthen, "加强", "反餐饮浪费宣传教育"⟩
theorem rule_4bab1cb1801d_19 (e : Evidence) :
    review check_4bab1cb1801d_19 e = .met ↔ fulfilled check_4bab1cb1801d_19 e :=
  met_iff check_4bab1cb1801d_19 e
example : tests check_4bab1cb1801d_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十一条（节选）　广播、电视、报刊、网络等媒体应当加强寒区试车产业有关情况的宣传，
加强工作力度核对
-/
def check_886aef6abb1e_21 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "寒区试车产业有关情况的宣传"⟩
theorem rule_886aef6abb1e_21 (e : Evidence) :
    review check_886aef6abb1e_21 e = .met ↔ fulfilled check_886aef6abb1e_21 e :=
  met_iff check_886aef6abb1e_21 e
example : tests check_886aef6abb1e_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十五条（节选）　经营者应当引导顾客文明用餐，
引导职责核对
-/
def check_0667f4dd3dec_45 : Rule := ⟨"经营者", .promotion, "引导", "顾客文明用餐"⟩
theorem rule_0667f4dd3dec_45 (e : Evidence) :
    review check_0667f4dd3dec_45 e = .met ↔ fulfilled check_0667f4dd3dec_45 e :=
  met_iff check_0667f4dd3dec_45 e
example : tests check_0667f4dd3dec_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十条（节选）　报纸、广播、电视、网络等公共媒体应当加强文明行为宣传和舆论监督。
加强工作力度核对
-/
def check_b6d9d8eb846f_30 : Rule := ⟨"报纸、广播、电视、网络等公共媒体", .strengthen, "加强", "文明行为宣传和舆论监督"⟩
theorem rule_b6d9d8eb846f_30 (e : Evidence) :
    review check_b6d9d8eb846f_30 e = .met ↔ fulfilled check_b6d9d8eb846f_30 e :=
  met_iff check_b6d9d8eb846f_30 e
example : tests check_b6d9d8eb846f_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十条（节选）　县（市、区）人民政府、街道办事处（乡镇人民政府）应当促进网格化管理服务与基层群众自治有效衔接，
促进职责核对
-/
def check_0b076f2f1946_20 : Rule := ⟨"县（市、区）人民政府、街道办事处（乡镇人民政府）", .promotion, "促进", "网格化管理服务与基层群众自治有效衔接"⟩
theorem rule_0b076f2f1946_20 (e : Evidence) :
    review check_0b076f2f1946_20 e = .met ↔ fulfilled check_0b076f2f1946_20 e :=
  met_iff check_0b076f2f1946_20 e
example : tests check_0b076f2f1946_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十九条（节选）　县（市、区）人民政府、街道办事处（乡镇人民政府）应当加强网格员队伍建设，
加强工作力度核对
-/
def check_0b076f2f1946_29 : Rule := ⟨"县（市、区）人民政府、街道办事处（乡镇人民政府）", .strengthen, "加强", "网格员队伍建设"⟩
theorem rule_0b076f2f1946_29 (e : Evidence) :
    review check_0b076f2f1946_29 e = .met ↔ fulfilled check_0b076f2f1946_29 e :=
  met_iff check_0b076f2f1946_29 e
example : tests check_0b076f2f1946_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第三十条（节选）　市、县（市、区）人民政府有关部门、新闻媒体应当加强网格化管理服务宣传，
加强工作力度核对
-/
def check_0b076f2f1946_30 : Rule := ⟨"市、县（市、区）人民政府有关部门、新闻媒体", .strengthen, "加强", "网格化管理服务宣传"⟩
theorem rule_0b076f2f1946_30 (e : Evidence) :
    review check_0b076f2f1946_30 e = .met ↔ fulfilled check_0b076f2f1946_30 e :=
  met_iff check_0b076f2f1946_30 e
example : tests check_0b076f2f1946_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第五条（节选）　各级河（湖）长应当组织领导本行政区域内河流、湖泊、水库等饮用水地表水源的保护工作。
组织职责核对
-/
def check_a86f8e2c5bfa_5 : Rule := ⟨"各级河（湖）长", .coordination, "组织", "领导本行政区域内河流、湖泊、水库等饮用水地表水源的保护工作"⟩
theorem rule_a86f8e2c5bfa_5 (e : Evidence) :
    review check_a86f8e2c5bfa_5 e = .met ↔ fulfilled check_a86f8e2c5bfa_5 e :=
  met_iff check_a86f8e2c5bfa_5 e
example : tests check_a86f8e2c5bfa_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
