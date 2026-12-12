import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第八条（节选）　县（市、区）人民政府应当组织有关部门编制本行政区域内农村饮用水水源规划，
组织职责核对
-/
def check_8221f45b0d5c_8 : Rule := ⟨"县（市、区）人民政府", .coordination, "组织", "有关部门编制本行政区域内农村饮用水水源规划"⟩
theorem rule_8221f45b0d5c_8 (e : Evidence) :
    review check_8221f45b0d5c_8 e = .met ↔ fulfilled check_8221f45b0d5c_8 e :=
  met_iff check_8221f45b0d5c_8 e
example : tests check_8221f45b0d5c_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_a8ca1805338b_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_a8ca1805338b_22 (e : Evidence) :
    review check_a8ca1805338b_22 e = .met ↔ fulfilled check_a8ca1805338b_22 e :=
  met_iff check_a8ca1805338b_22 e
example : tests check_a8ca1805338b_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十九条（节选）　法制委员会审议法规案时，应当邀请有关的专门委员会的成员列席会议，
邀请职责核对
-/
def check_a8ca1805338b_39 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关的专门委员会的成员列席会议"⟩
theorem rule_a8ca1805338b_39 (e : Evidence) :
    review check_a8ca1805338b_39 e = .met ↔ fulfilled check_a8ca1805338b_39 e :=
  met_iff check_a8ca1805338b_39 e
example : tests check_a8ca1805338b_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十二条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_a8ca1805338b_42 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_a8ca1805338b_42 (e : Evidence) :
    review check_a8ca1805338b_42 e = .met ↔ fulfilled check_a8ca1805338b_42 e :=
  met_iff check_a8ca1805338b_42 e
example : tests check_a8ca1805338b_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_a8ca1805338b_45 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_a8ca1805338b_45 (e : Evidence) :
    review check_a8ca1805338b_45 e = .met ↔ fulfilled check_a8ca1805338b_45 e :=
  met_iff check_a8ca1805338b_45 e
example : tests check_a8ca1805338b_45 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十七条（节选）　镇、民族乡人民政府和街道办事处应当督促辖区内建设农村住房的居民及时清理建筑垃圾。
督促职责核对
-/
def check_48c968b262ab_27 : Rule := ⟨"镇、民族乡人民政府和街道办事处", .procedure, "督促", "辖区内建设农村住房的居民及时清理建筑垃圾"⟩
theorem rule_48c968b262ab_27 (e : Evidence) :
    review check_48c968b262ab_27 e = .met ↔ fulfilled check_48c968b262ab_27 e :=
  met_iff check_48c968b262ab_27 e
example : tests check_48c968b262ab_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十二条（节选）　县（市、区）文化行政主管部门应当会同住房和城乡建设行政主管部门、退役军人事务行政主管部门、党史地方志工作机构对本行政区域内的红色资源进行调查，
会同职责核对
-/
def check_6ed8869a1378_12 : Rule := ⟨"县（市、区）文化行政主管部门", .coordination, "会同", "住房和城乡建设行政主管部门、退役军人事务行政主管部门、党史地方志工作机构对本行政区域内的红色资源进行调查"⟩
theorem rule_6ed8869a1378_12 (e : Evidence) :
    review check_6ed8869a1378_12 e = .met ↔ fulfilled check_6ed8869a1378_12 e :=
  met_iff check_6ed8869a1378_12 e
example : tests check_6ed8869a1378_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
