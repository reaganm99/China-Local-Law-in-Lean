import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十三条（节选）　市和县区人民政府、九华山风景区管委会应当加强九华黄精品牌展示和宣传推介，
加强工作力度核对
-/
def check_0d26eba84595_13 : Rule := ⟨"市和县区人民政府、九华山风景区管委会", .strengthen, "加强", "九华黄精品牌展示和宣传推介"⟩
theorem rule_0d26eba84595_13 (e : Evidence) :
    review check_0d26eba84595_13 e = .met ↔ fulfilled check_0d26eba84595_13 e :=
  met_iff check_0d26eba84595_13 e
example : tests check_0d26eba84595_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十六条（节选）　市和县区人民政府、九华山风景区管委会应当加强九华黄精区域公用品牌的保护和运用。
加强工作力度核对
-/
def check_0d26eba84595_16 : Rule := ⟨"市和县区人民政府、九华山风景区管委会", .strengthen, "加强", "九华黄精区域公用品牌的保护和运用"⟩
theorem rule_0d26eba84595_16 (e : Evidence) :
    review check_0d26eba84595_16 e = .met ↔ fulfilled check_0d26eba84595_16 e :=
  met_iff check_0d26eba84595_16 e
example : tests check_0d26eba84595_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十三条（节选）　市和县、区精神文明建设指导委员会办事机构应当组织开展社会主义核心价值观教育和公民道德教育，
组织开展职责核对
-/
def check_13d2d2e04aa2_23 : Rule := ⟨"市和县、区精神文明建设指导委员会办事机构", .combined, "组织开展", "社会主义核心价值观教育和公民道德教育"⟩
theorem rule_13d2d2e04aa2_23 (e : Evidence) :
    review check_13d2d2e04aa2_23 e = .met ↔ fulfilled check_13d2d2e04aa2_23 e :=
  met_iff check_13d2d2e04aa2_23 e
example : tests check_13d2d2e04aa2_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第八条（节选）　A级景区、历史文化街区、省级以上乡村旅游重点村应当加强客流高峰期等时段旅游垃圾的清理收运，
加强工作力度核对
-/
def check_258bd5866c6b_8 : Rule := ⟨"A级景区、历史文化街区、省级以上乡村旅游重点村", .strengthen, "加强", "客流高峰期等时段旅游垃圾的清理收运"⟩
theorem rule_258bd5866c6b_8 (e : Evidence) :
    review check_258bd5866c6b_8 e = .met ↔ fulfilled check_258bd5866c6b_8 e :=
  met_iff check_258bd5866c6b_8 e
example : tests check_258bd5866c6b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第九条（节选）　河道采砂规划涉及铁路、公路、航道、电力、通信、油气管道等设施保护范围的，还应当征求有关单位的意见。
征求职责核对
-/
def check_5d04df693b27_9 : Rule := ⟨"河道采砂规划涉及铁路、公路、航道、电力、通信、油气管道等设施保护范围的，还", .procedure, "征求", "有关单位的意见"⟩
theorem rule_5d04df693b27_9 (e : Evidence) :
    review check_5d04df693b27_9 e = .met ↔ fulfilled check_5d04df693b27_9 e :=
  met_iff check_5d04df693b27_9 e
example : tests check_5d04df693b27_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十七条（节选）　建设单位在建设工程项目竣工后，应当组织勘察、设计、施工、工程监理等有关单位进行竣工验收，
组织职责核对
-/
def check_6f9b970f7a58_17 : Rule := ⟨"建设单位在建设工程项目竣工后，", .coordination, "组织", "勘察、设计、施工、工程监理等有关单位进行竣工验收"⟩
theorem rule_6f9b970f7a58_17 (e : Evidence) :
    review check_6f9b970f7a58_17 e = .met ↔ fulfilled check_6f9b970f7a58_17 e :=
  met_iff check_6f9b970f7a58_17 e
example : tests check_6f9b970f7a58_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
