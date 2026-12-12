import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8dabf71afec6_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8dabf71afec6_20 (e : Evidence) :
    review check_8dabf71afec6_20 e = .met ↔ fulfilled check_8dabf71afec6_20 e :=
  met_iff check_8dabf71afec6_20 e
example : tests check_8dabf71afec6_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8dabf71afec6_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8dabf71afec6_33 (e : Evidence) :
    review check_8dabf71afec6_33 e = .met ↔ fulfilled check_8dabf71afec6_33 e :=
  met_iff check_8dabf71afec6_33 e
example : tests check_8dabf71afec6_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十九条（节选）　市会展行业主管部门应当邀请国内外相关领域的学术精英和行业领军人物担任会议大使，
邀请职责核对
-/
def check_7ab13944d29f_19 : Rule := ⟨"市会展行业主管部门", .procedure, "邀请", "国内外相关领域的学术精英和行业领军人物担任会议大使"⟩
theorem rule_7ab13944d29f_19 (e : Evidence) :
    review check_7ab13944d29f_19 e = .met ↔ fulfilled check_7ab13944d29f_19 e :=
  met_iff check_7ab13944d29f_19 e
example : tests check_7ab13944d29f_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十五条（节选）　市、区（县级市）人民政府应当鼓励和支持开发区、综合保税区和各类产业园区改革创新对外开放工作机制，
鼓励支持职责核对
-/
def check_7ab13944d29f_35 : Rule := ⟨"市、区（县级市）人民政府", .combined, "鼓励和支持", "开发区、综合保税区和各类产业园区改革创新对外开放工作机制"⟩
theorem rule_7ab13944d29f_35 (e : Evidence) :
    review check_7ab13944d29f_35 e = .met ↔ fulfilled check_7ab13944d29f_35 e :=
  met_iff check_7ab13944d29f_35 e
example : tests check_7ab13944d29f_35 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十六条（节选）　城市国际化战略指标体系应当组织专家评审，
组织职责核对
-/
def check_7ab13944d29f_46 : Rule := ⟨"城市国际化战略指标体系", .coordination, "组织", "专家评审"⟩
theorem rule_7ab13944d29f_46 (e : Evidence) :
    review check_7ab13944d29f_46 e = .met ↔ fulfilled check_7ab13944d29f_46 e :=
  met_iff check_7ab13944d29f_46 e
example : tests check_7ab13944d29f_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十二条（节选）　城市风貌保护项目的保护范围内确需建设的，城乡规划部门应当征求城市风貌保护行政主管部门的意见，
征求职责核对
-/
def check_aa6d0d64f364_42 : Rule := ⟨"城市风貌保护项目的保护范围内确需建设的，城乡规划部门", .procedure, "征求", "城市风貌保护行政主管部门的意见"⟩
theorem rule_aa6d0d64f364_42 (e : Evidence) :
    review check_aa6d0d64f364_42 e = .met ↔ fulfilled check_aa6d0d64f364_42 e :=
  met_iff check_aa6d0d64f364_42 e
example : tests check_aa6d0d64f364_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十四条（节选）　镇人民政府、街道办事处应当指导村民委员会、居民委员会制定村规民约、社区居民文明公约，
指导职责核对
-/
def check_7605d4e0e6dc_54 : Rule := ⟨"镇人民政府、街道办事处", .assistance, "指导", "村民委员会、居民委员会制定村规民约、社区居民文明公约"⟩
theorem rule_7605d4e0e6dc_54 (e : Evidence) :
    review check_7605d4e0e6dc_54 e = .met ↔ fulfilled check_7605d4e0e6dc_54 e :=
  met_iff check_7605d4e0e6dc_54 e
example : tests check_7605d4e0e6dc_54 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十三条（节选）　市、区（县级市）人民政府应当组织自然资源、水行政、生态环境等部门对辖区内温泉资源勘查、开采等情况定期开展联合检查。
组织职责核对
-/
def check_5aebaae81f5b_23 : Rule := ⟨"市、区（县级市）人民政府", .coordination, "组织", "自然资源、水行政、生态环境等部门对辖区内温泉资源勘查、开采等情况定期开展联合检查"⟩
theorem rule_5aebaae81f5b_23 (e : Evidence) :
    review check_5aebaae81f5b_23 e = .met ↔ fulfilled check_5aebaae81f5b_23 e :=
  met_iff check_5aebaae81f5b_23 e
example : tests check_5aebaae81f5b_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七条（节选）　详细规划应当统筹现代城市发展与传统街区保护，
统筹职责核对
-/
def check_a351da003a05_7 : Rule := ⟨"详细规划", .coordination, "统筹", "现代城市发展与传统街区保护"⟩
theorem rule_a351da003a05_7 (e : Evidence) :
    review check_a351da003a05_7 e = .met ↔ fulfilled check_a351da003a05_7 e :=
  met_iff check_a351da003a05_7 e
example : tests check_a351da003a05_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十八条（节选）　城乡规划主管部门在审核重大项目和重要地段的建筑设计方案前应当组织相关领域专家进行审查。
组织职责核对
-/
def check_a351da003a05_28 : Rule := ⟨"城乡规划主管部门在审核重大项目和重要地段的建筑设计方案前", .coordination, "组织", "相关领域专家进行审查"⟩
theorem rule_a351da003a05_28 (e : Evidence) :
    review check_a351da003a05_28 e = .met ↔ fulfilled check_a351da003a05_28 e :=
  met_iff check_a351da003a05_28 e
example : tests check_a351da003a05_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第六条（节选）　节水工作应当统筹发展和安全，
统筹职责核对
-/
def check_96c2df1d4fe3_6 : Rule := ⟨"节水工作", .coordination, "统筹", "发展和安全"⟩
theorem rule_96c2df1d4fe3_6 (e : Evidence) :
    review check_96c2df1d4fe3_6 e = .met ↔ fulfilled check_96c2df1d4fe3_6 e :=
  met_iff check_96c2df1d4fe3_6 e
example : tests check_96c2df1d4fe3_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
