import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十条（节选）　市、县（市）区人民政府应当支持建筑垃圾利用技术的研究与推广，
支持职责核对
-/
def check_307eb7b3cb39_20 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "建筑垃圾利用技术的研究与推广"⟩
theorem rule_307eb7b3cb39_20 (e : Evidence) :
    review check_307eb7b3cb39_20 e = .met ↔ fulfilled check_307eb7b3cb39_20 e :=
  met_iff check_307eb7b3cb39_20 e
example : tests check_307eb7b3cb39_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第七条（节选）　房屋使用安全主管部门、其他负有监督管理职责的部门、镇人民政府、街道办事处应当组织开展房屋使用安全知识的宣传教育活动，
组织开展职责核对
-/
def check_c2db54eb4bf2_7 : Rule := ⟨"房屋使用安全主管部门、其他负有监督管理职责的部门、镇人民政府、街道办事处", .combined, "组织开展", "房屋使用安全知识的宣传教育活动"⟩
theorem rule_c2db54eb4bf2_7 (e : Evidence) :
    review check_c2db54eb4bf2_7 e = .met ↔ fulfilled check_c2db54eb4bf2_7 e :=
  met_iff check_c2db54eb4bf2_7 e
example : tests check_c2db54eb4bf2_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十五条（节选）　市、县（市）区人民政府水行政主管部门及其他有关部门、镇人民政府和街道办事处应当组织开展河道保洁工作，
组织开展职责核对
-/
def check_f9994dfa1545_15 : Rule := ⟨"市、县（市）区人民政府水行政主管部门及其他有关部门、镇人民政府和街道办事处", .combined, "组织开展", "河道保洁工作"⟩
theorem rule_f9994dfa1545_15 (e : Evidence) :
    review check_f9994dfa1545_15 e = .met ↔ fulfilled check_f9994dfa1545_15 e :=
  met_iff check_f9994dfa1545_15 e
example : tests check_f9994dfa1545_15 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第二十一条（节选）　市、县（市）区人民政府及相关部门应当推动河道管理工作的信息化、网络化、智能化。
推动职责核对
-/
def check_f9994dfa1545_21 : Rule := ⟨"市、县（市）区人民政府及相关部门", .promotion, "推动", "河道管理工作的信息化、网络化、智能化"⟩
theorem rule_f9994dfa1545_21 (e : Evidence) :
    review check_f9994dfa1545_21 e = .met ↔ fulfilled check_f9994dfa1545_21 e :=
  met_iff check_f9994dfa1545_21 e
example : tests check_f9994dfa1545_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第十七条（节选）　建设单位收到建设工程竣工报告后，应当组织设计、施工、工程监理等有关单位进行竣工验收，
组织职责核对
-/
def check_20a3838f59d5_17 : Rule := ⟨"建设单位收到建设工程竣工报告后，", .coordination, "组织", "设计、施工、工程监理等有关单位进行竣工验收"⟩
theorem rule_20a3838f59d5_17 (e : Evidence) :
    review check_20a3838f59d5_17 e = .met ↔ fulfilled check_20a3838f59d5_17 e :=
  met_iff check_20a3838f59d5_17 e
example : tests check_20a3838f59d5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第十六条（节选）　市、县（市）区人民政府应当推进污水统筹治理，
推进职责核对
-/
def check_01d12d6e9bbe_16 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推进", "污水统筹治理"⟩
theorem rule_01d12d6e9bbe_16 (e : Evidence) :
    review check_01d12d6e9bbe_16 e = .met ↔ fulfilled check_01d12d6e9bbe_16 e :=
  met_iff check_01d12d6e9bbe_16 e
example : tests check_01d12d6e9bbe_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第二十三条（节选）　县（市）区人民政府及其有关部门、镇人民政府和街道办事处应当组织非居民用户开展瓶装燃气事故应急演练。
组织职责核对
-/
def check_ad0bf28ba75d_23 : Rule := ⟨"县（市）区人民政府及其有关部门、镇人民政府和街道办事处", .coordination, "组织", "非居民用户开展瓶装燃气事故应急演练"⟩
theorem rule_ad0bf28ba75d_23 (e : Evidence) :
    review check_ad0bf28ba75d_23 e = .met ↔ fulfilled check_ad0bf28ba75d_23 e :=
  met_iff check_ad0bf28ba75d_23 e
example : tests check_ad0bf28ba75d_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十一条（节选）　市和有关县（区）人民政府标准化行政主管部门、工业经济行政主管部门以及芜湖铁画行业促进机构应当推动芜湖铁画产品各类标准的制定。
推动职责核对
-/
def check_6c5f913967a1_31 : Rule := ⟨"市和有关县（区）人民政府标准化行政主管部门、工业经济行政主管部门以及芜湖铁画行业促进机构", .promotion, "推动", "芜湖铁画产品各类标准的制定"⟩
theorem rule_6c5f913967a1_31 (e : Evidence) :
    review check_6c5f913967a1_31 e = .met ↔ fulfilled check_6c5f913967a1_31 e :=
  met_iff check_6c5f913967a1_31 e
example : tests check_6c5f913967a1_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
