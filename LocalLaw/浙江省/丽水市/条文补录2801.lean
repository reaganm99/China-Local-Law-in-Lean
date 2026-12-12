import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_e412f7978218_12 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e412f7978218_12 (e : Evidence) :
    review check_e412f7978218_12 e = .met ↔ fulfilled check_e412f7978218_12 e :=
  met_iff check_e412f7978218_12 e
example : tests check_e412f7978218_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e412f7978218_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e412f7978218_14 (e : Evidence) :
    review check_e412f7978218_14 e = .met ↔ fulfilled check_e412f7978218_14 e :=
  met_iff check_e412f7978218_14 e
example : tests check_e412f7978218_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e412f7978218_32 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e412f7978218_32 (e : Evidence) :
    review check_e412f7978218_32 e = .met ↔ fulfilled check_e412f7978218_32 e :=
  met_iff check_e412f7978218_32 e
example : tests check_e412f7978218_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十七条（节选）　县（市、区）人民政府应当统筹协调有关部门和乡（镇）人民政府、街道办事处，
统筹协调职责核对
-/
def check_30d928cca349_17 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹协调", "有关部门和乡（镇）人民政府、街道办事处"⟩
theorem rule_30d928cca349_17 (e : Evidence) :
    review check_30d928cca349_17 e = .met ↔ fulfilled check_30d928cca349_17 e :=
  met_iff check_30d928cca349_17 e
example : tests check_30d928cca349_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十四条（节选）　稻渔综合种养发展区域的设置条件和扶持政策由各县（市、区）人民政府具体制定，相关政策制定应当征求市农业农村主管部门意见。
征求职责核对
-/
def check_5fe519a4b377_24 : Rule := ⟨"稻渔综合种养发展区域的设置条件和扶持政策由各县（市、区）人民政府具体制定，相关政策制定", .procedure, "征求", "市农业农村主管部门意见"⟩
theorem rule_5fe519a4b377_24 (e : Evidence) :
    review check_5fe519a4b377_24 e = .met ↔ fulfilled check_5fe519a4b377_24 e :=
  met_iff check_5fe519a4b377_24 e
example : tests check_5fe519a4b377_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
