import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十条（节选）　五台山管委会应当加强对各类建设项目、建设施工活动的监督管理。
加强工作力度核对
-/
def check_0862ef7bf1b2_20 : Rule := ⟨"五台山管委会", .strengthen, "加强", "对各类建设项目、建设施工活动的监督管理"⟩
theorem rule_0862ef7bf1b2_20 (e : Evidence) :
    review check_0862ef7bf1b2_20 e = .met ↔ fulfilled check_0862ef7bf1b2_20 e :=
  met_iff check_0862ef7bf1b2_20 e
example : tests check_0862ef7bf1b2_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第八条（节选）　市、县（市、区）人民政府草原行政主管部门应当会同同级有关部门依据上一级草原保护、利用规划，
会同职责核对
-/
def check_a749ce24d6e2_8 : Rule := ⟨"市、县（市、区）人民政府草原行政主管部门", .coordination, "会同", "同级有关部门依据上一级草原保护、利用规划"⟩
theorem rule_a749ce24d6e2_8 (e : Evidence) :
    review check_a749ce24d6e2_8 e = .met ↔ fulfilled check_a749ce24d6e2_8 e :=
  met_iff check_a749ce24d6e2_8 e
example : tests check_a749ce24d6e2_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十一条（节选）　市、县（市、区）人民政府草原行政主管部门应当会同统计部门依法对亚高山草甸的面积、等级、产草量、载畜量等进行统计，
会同职责核对
-/
def check_a749ce24d6e2_11 : Rule := ⟨"市、县（市、区）人民政府草原行政主管部门", .coordination, "会同", "统计部门依法对亚高山草甸的面积、等级、产草量、载畜量等进行统计"⟩
theorem rule_a749ce24d6e2_11 (e : Evidence) :
    review check_a749ce24d6e2_11 e = .met ↔ fulfilled check_a749ce24d6e2_11 e :=
  met_iff check_a749ce24d6e2_11 e
example : tests check_a749ce24d6e2_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十三条（节选）　市人民代表大会财政经济委员会进行初步审查时，应当邀请有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见，
邀请职责核对
-/
def check_7984eee300de_33 : Rule := ⟨"市人民代表大会财政经济委员会进行初步审查时，", .procedure, "邀请", "有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见"⟩
theorem rule_7984eee300de_33 (e : Evidence) :
    review check_7984eee300de_33 e = .met ↔ fulfilled check_7984eee300de_33 e :=
  met_iff check_7984eee300de_33 e
example : tests check_7984eee300de_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十六条（节选）　代表大会举行投票选举前，主席团应当组织常务委员会主任、副主任，
组织职责核对
-/
def check_7984eee300de_46 : Rule := ⟨"代表大会举行投票选举前，主席团", .coordination, "组织", "常务委员会主任、副主任"⟩
theorem rule_7984eee300de_46 (e : Evidence) :
    review check_7984eee300de_46 e = .met ↔ fulfilled check_7984eee300de_46 e :=
  met_iff check_7984eee300de_46 e
example : tests check_7984eee300de_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十四条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_d7404f1a78c8_24 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d7404f1a78c8_24 (e : Evidence) :
    review check_d7404f1a78c8_24 e = .met ↔ fulfilled check_d7404f1a78c8_24 e :=
  met_iff check_d7404f1a78c8_24 e
example : tests check_d7404f1a78c8_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十六条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d7404f1a78c8_46 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d7404f1a78c8_46 (e : Evidence) :
    review check_d7404f1a78c8_46 e = .met ↔ fulfilled check_d7404f1a78c8_46 e :=
  met_iff check_d7404f1a78c8_46 e
example : tests check_d7404f1a78c8_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第四条（节选）　市、与法兰产业发展相关的县（市、区）人民政府（以下简称相关县（市、区）人民政府）应当加强对法兰产业工作的组织领导，
加强工作力度核对
-/
def check_30a8bf37de5d_4 : Rule := ⟨"市、与法兰产业发展相关的县（市、区）人民政府（以下简称相关县（市、区）人民政府）", .strengthen, "加强", "对法兰产业工作的组织领导"⟩
theorem rule_30a8bf37de5d_4 (e : Evidence) :
    review check_30a8bf37de5d_4 e = .met ↔ fulfilled check_30a8bf37de5d_4 e :=
  met_iff check_30a8bf37de5d_4 e
example : tests check_30a8bf37de5d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十一条（节选）　市、相关县（市、区）人民政府及有关部门应当支持法兰产业链发展，
支持职责核对
-/
def check_30a8bf37de5d_11 : Rule := ⟨"市、相关县（市、区）人民政府及有关部门", .assistance, "支持", "法兰产业链发展"⟩
theorem rule_30a8bf37de5d_11 (e : Evidence) :
    review check_30a8bf37de5d_11 e = .met ↔ fulfilled check_30a8bf37de5d_11 e :=
  met_iff check_30a8bf37de5d_11 e
example : tests check_30a8bf37de5d_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十条（节选）　市、相关县（市、区）人民政府应当推进温泉资源富集区域与自然保护区、风景名胜区、旅游度假区、医疗康养区等协同发展，
推进职责核对
-/
def check_f3026c79a05e_10 : Rule := ⟨"市、相关县（市、区）人民政府", .promotion, "推进", "温泉资源富集区域与自然保护区、风景名胜区、旅游度假区、医疗康养区等协同发展"⟩
theorem rule_f3026c79a05e_10 (e : Evidence) :
    review check_f3026c79a05e_10 e = .met ↔ fulfilled check_f3026c79a05e_10 e :=
  met_iff check_f3026c79a05e_10 e
example : tests check_f3026c79a05e_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十一条（节选）　市文旅、交通等部门应当支持温泉康养企业与区域内文旅资源深度联动，
支持职责核对
-/
def check_f3026c79a05e_21 : Rule := ⟨"市文旅、交通等部门", .assistance, "支持", "温泉康养企业与区域内文旅资源深度联动"⟩
theorem rule_f3026c79a05e_21 (e : Evidence) :
    review check_f3026c79a05e_21 e = .met ↔ fulfilled check_f3026c79a05e_21 e :=
  met_iff check_f3026c79a05e_21 e
example : tests check_f3026c79a05e_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第三十二条（节选）　市、相关县（市、区）政府应当加大对温泉康养产业的宣传推广力度，
加强工作力度核对
-/
def check_f3026c79a05e_32 : Rule := ⟨"市、相关县（市、区）政府", .strengthen, "加大", "对温泉康养产业的宣传推广力度"⟩
theorem rule_f3026c79a05e_32 (e : Evidence) :
    review check_f3026c79a05e_32 e = .met ↔ fulfilled check_f3026c79a05e_32 e :=
  met_iff check_f3026c79a05e_32 e
example : tests check_f3026c79a05e_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十四条（节选）　市和相关县（市、区）人民政府应当支持黄酒生产企业依法进行资产重组、兼并收购，
支持职责核对
-/
def check_c7661b942355_14 : Rule := ⟨"市和相关县（市、区）人民政府", .assistance, "支持", "黄酒生产企业依法进行资产重组、兼并收购"⟩
theorem rule_c7661b942355_14 (e : Evidence) :
    review check_c7661b942355_14 e = .met ↔ fulfilled check_c7661b942355_14 e :=
  met_iff check_c7661b942355_14 e
example : tests check_c7661b942355_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十九条（节选）　市和相关县（市、区）人民政府应当支持有条件的高等院校和中职学校加强黄酒相关专业学科建设，
支持职责核对
-/
def check_c7661b942355_19 : Rule := ⟨"市和相关县（市、区）人民政府", .assistance, "支持", "有条件的高等院校和中职学校加强黄酒相关专业学科建设"⟩
theorem rule_c7661b942355_19 (e : Evidence) :
    review check_c7661b942355_19 e = .met ↔ fulfilled check_c7661b942355_19 e :=
  met_iff check_c7661b942355_19 e
example : tests check_c7661b942355_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
