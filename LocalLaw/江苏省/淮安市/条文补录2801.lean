import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十七条（节选）　市、县（区）物业管理主管部门和街道办事处（镇人民政府）应当组织开展物业管理法律、法规的宣传工作，
组织开展职责核对
-/
def check_103ab5ba880e_77 : Rule := ⟨"市、县（区）物业管理主管部门和街道办事处（镇人民政府）", .combined, "组织开展", "物业管理法律、法规的宣传工作"⟩
theorem rule_103ab5ba880e_77 (e : Evidence) :
    review check_103ab5ba880e_77 e = .met ↔ fulfilled check_103ab5ba880e_77 e :=
  met_iff check_103ab5ba880e_77 e
example : tests check_103ab5ba880e_77 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第四条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，
加强工作力度核对
-/
def check_325438a1a8eb_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对养犬管理工作的领导"⟩
theorem rule_325438a1a8eb_4 (e : Evidence) :
    review check_325438a1a8eb_4 e = .met ↔ fulfilled check_325438a1a8eb_4 e :=
  met_iff check_325438a1a8eb_4 e
example : tests check_325438a1a8eb_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_979ba8366144_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_979ba8366144_21 (e : Evidence) :
    review check_979ba8366144_21 e = .met ↔ fulfilled check_979ba8366144_21 e :=
  met_iff check_979ba8366144_21 e
example : tests check_979ba8366144_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_979ba8366144_36 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_979ba8366144_36 (e : Evidence) :
    review check_979ba8366144_36 e = .met ↔ fulfilled check_979ba8366144_36 e :=
  met_iff check_979ba8366144_36 e
example : tests check_979ba8366144_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第九条（节选）　村（居）民委员会应当协助做好本辖区内古淮河保护工作，
协助职责核对
-/
def check_886a0c835495_9 : Rule := ⟨"村（居）民委员会", .assistance, "协助", "做好本辖区内古淮河保护工作"⟩
theorem rule_886a0c835495_9 (e : Evidence) :
    review check_886a0c835495_9 e = .met ↔ fulfilled check_886a0c835495_9 e :=
  met_iff check_886a0c835495_9 e
example : tests check_886a0c835495_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二十二条（节选）　在纪念地建设控制地带和风貌协调区内，市、区人民政府应当加强广告设施、店招标牌、环境卫生等市容市貌以及可能影响纪念地形象和安全的经营业态的管理，
加强工作力度核对
-/
def check_82a6b1e7246f_22 : Rule := ⟨"在纪念地建设控制地带和风貌协调区内，市、区人民政府", .strengthen, "加强", "广告设施、店招标牌、环境卫生等市容市貌以及可能影响纪念地形象和安全的经营业态的管理"⟩
theorem rule_82a6b1e7246f_22 (e : Evidence) :
    review check_82a6b1e7246f_22 e = .met ↔ fulfilled check_82a6b1e7246f_22 e :=
  met_iff check_82a6b1e7246f_22 e
example : tests check_82a6b1e7246f_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十条（节选）　市、县（区）教育主管部门应当会同文化主管部门编写适合中小学特点的大运河文化读本读物，
会同职责核对
-/
def check_6d9eb4f7537e_30 : Rule := ⟨"市、县（区）教育主管部门", .coordination, "会同", "文化主管部门编写适合中小学特点的大运河文化读本读物"⟩
theorem rule_6d9eb4f7537e_30 (e : Evidence) :
    review check_6d9eb4f7537e_30 e = .met ↔ fulfilled check_6d9eb4f7537e_30 e :=
  met_iff check_6d9eb4f7537e_30 e
example : tests check_6d9eb4f7537e_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
