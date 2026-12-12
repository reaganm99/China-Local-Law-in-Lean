import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十条（节选）　因公共利益需要调整城市绿地控制线、减少规划绿地的，城乡规划行政主管部门应当会同城市绿化、国土资源行政主管部门规划落实新的城市绿化用地，
会同职责核对
-/
def check_a46551985046_10 : Rule := ⟨"因公共利益需要调整城市绿地控制线、减少规划绿地的，城乡规划行政主管部门", .coordination, "会同", "城市绿化、国土资源行政主管部门规划落实新的城市绿化用地"⟩
theorem rule_a46551985046_10 (e : Evidence) :
    review check_a46551985046_10 e = .met ↔ fulfilled check_a46551985046_10 e :=
  met_iff check_a46551985046_10 e
example : tests check_a46551985046_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十五条（节选）　市、县（市、区）人民政府应当推进既有住宅小区电动车停放场所和集中充电设施的增建、改建工作。
推进职责核对
-/
def check_d5d737dec897_15 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "既有住宅小区电动车停放场所和集中充电设施的增建、改建工作"⟩
theorem rule_d5d737dec897_15 (e : Evidence) :
    review check_d5d737dec897_15 e = .met ↔ fulfilled check_d5d737dec897_15 e :=
  met_iff check_d5d737dec897_15 e
example : tests check_d5d737dec897_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十八条（节选）　电梯存在严重事故隐患，不采取修理、改造、更新难以消除隐患且相关方对经费筹集、整改方案等未达成一致的，所在地街道办事处、乡镇人民政府应当组织电梯使用单位、业主代表共同商议，
组织职责核对
-/
def check_c3bd49e4f748_18 : Rule := ⟨"电梯存在严重事故隐患，不采取修理、改造、更新难以消除隐患且相关方对经费筹集、整改方案等未达成一致的，所在地街道办事处、乡镇人民政府", .coordination, "组织", "电梯使用单位、业主代表共同商议"⟩
theorem rule_c3bd49e4f748_18 (e : Evidence) :
    review check_c3bd49e4f748_18 e = .met ↔ fulfilled check_c3bd49e4f748_18 e :=
  met_iff check_c3bd49e4f748_18 e
example : tests check_c3bd49e4f748_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强非物质文化遗产保护人才队伍建设，
加强工作力度核对
-/
def check_32ac79206290_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "非物质文化遗产保护人才队伍建设"⟩
theorem rule_32ac79206290_14 (e : Evidence) :
    review check_32ac79206290_14 e = .met ↔ fulfilled check_32ac79206290_14 e :=
  met_iff check_32ac79206290_14 e
example : tests check_32ac79206290_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
