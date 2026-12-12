import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十一条（节选）　市、县（市）、区人民政府应当推动落实乡村旅游用地政策，
推动职责核对
-/
def check_f379102c28b8_11 : Rule := ⟨"市、县（市）、区人民政府", .promotion, "推动", "落实乡村旅游用地政策"⟩
theorem rule_f379102c28b8_11 (e : Evidence) :
    review check_f379102c28b8_11 e = .met ↔ fulfilled check_f379102c28b8_11 e :=
  met_iff check_f379102c28b8_11 e
example : tests check_f379102c28b8_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十七条（节选）　市、县（市）、区人民政府应当支持引入国际、国内民宿品牌和民宿投资者，
支持职责核对
-/
def check_f379102c28b8_17 : Rule := ⟨"市、县（市）、区人民政府", .assistance, "支持", "引入国际、国内民宿品牌和民宿投资者"⟩
theorem rule_f379102c28b8_17 (e : Evidence) :
    review check_f379102c28b8_17 e = .met ↔ fulfilled check_f379102c28b8_17 e :=
  met_iff check_f379102c28b8_17 e
example : tests check_f379102c28b8_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十九条（节选）　市、县（市、区）人民政府有关部门应当推进不动产登记信息平台建设，
推进职责核对
-/
def check_7cdc6358b6c6_29 : Rule := ⟨"市、县（市、区）人民政府有关部门", .promotion, "推进", "不动产登记信息平台建设"⟩
theorem rule_7cdc6358b6c6_29 (e : Evidence) :
    review check_7cdc6358b6c6_29 e = .met ↔ fulfilled check_7cdc6358b6c6_29 e :=
  met_iff check_7cdc6358b6c6_29 e
example : tests check_7cdc6358b6c6_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加大对传统村落及其传统建筑保护的投入和扶持，
加强工作力度核对
-/
def check_1e79e6de61e2_17 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对传统村落及其传统建筑保护的投入和扶持"⟩
theorem rule_1e79e6de61e2_17 (e : Evidence) :
    review check_1e79e6de61e2_17 e = .met ↔ fulfilled check_1e79e6de61e2_17 e :=
  met_iff check_1e79e6de61e2_17 e
example : tests check_1e79e6de61e2_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第四条（节选）　市人民政府应当加强对养犬管理工作的领导，
加强工作力度核对
-/
def check_0c9fa7fb8606_4 : Rule := ⟨"市人民政府", .strengthen, "加强", "对养犬管理工作的领导"⟩
theorem rule_0c9fa7fb8606_4 (e : Evidence) :
    review check_0c9fa7fb8606_4 e = .met ↔ fulfilled check_0c9fa7fb8606_4 e :=
  met_iff check_0c9fa7fb8606_4 e
example : tests check_0c9fa7fb8606_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第九条（节选）　城市管理活动中应当加强城市管理队伍建设，
加强工作力度核对
-/
def check_574d7433afa3_9 : Rule := ⟨"城市管理活动中", .strengthen, "加强", "城市管理队伍建设"⟩
theorem rule_574d7433afa3_9 (e : Evidence) :
    review check_574d7433afa3_9 e = .met ↔ fulfilled check_574d7433afa3_9 e :=
  met_iff check_574d7433afa3_9 e
example : tests check_574d7433afa3_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十六条（节选）　发展改革、商务、城市管理等部门应当统筹废旧塑料、废纸、废旧金属、废玻璃、废旧纺织品、废旧橡胶轮胎、废旧车用动力电池、废旧光伏太阳能电池板、废旧家电、废旧电子产品、报废机动车、废旧农机具等再生资源分类收集、中转贮存场所、设施和循环利用产业布局，
统筹职责核对
-/
def check_2460bbe74fb5_26 : Rule := ⟨"发展改革、商务、城市管理等部门", .coordination, "统筹", "废旧塑料、废纸、废旧金属、废玻璃、废旧纺织品、废旧橡胶轮胎、废旧车用动力电池、废旧光伏太阳能电池板、废旧家电、废旧电子产品、报废机动车、废旧农机具等再生资源分类收集、中转贮存场所、设施和循环利用产业布局"⟩
theorem rule_2460bbe74fb5_26 (e : Evidence) :
    review check_2460bbe74fb5_26 e = .met ↔ fulfilled check_2460bbe74fb5_26 e :=
  met_iff check_2460bbe74fb5_26 e
example : tests check_2460bbe74fb5_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当加大无废城市建设力度，
加强工作力度核对
-/
def check_2460bbe74fb5_27 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "加大", "无废城市建设力度"⟩
theorem rule_2460bbe74fb5_27 (e : Evidence) :
    review check_2460bbe74fb5_27 e = .met ↔ fulfilled check_2460bbe74fb5_27 e :=
  met_iff check_2460bbe74fb5_27 e
example : tests check_2460bbe74fb5_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
