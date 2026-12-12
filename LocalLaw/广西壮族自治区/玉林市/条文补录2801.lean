import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第十条（节选）　市、县（市、区）、镇人民政府、街道办事处，生态环境主管部门以及其他有关部门应当加强南流江流域水环境保护的宣传教育，
加强工作力度核对
-/
def check_1a77aa2fed82_10 : Rule := ⟨"市、县（市、区）、镇人民政府、街道办事处，生态环境主管部门以及其他有关部门", .strengthen, "加强", "南流江流域水环境保护的宣传教育"⟩
theorem rule_1a77aa2fed82_10 (e : Evidence) :
    review check_1a77aa2fed82_10 e = .met ↔ fulfilled check_1a77aa2fed82_10 e :=
  met_iff check_1a77aa2fed82_10 e
example : tests check_1a77aa2fed82_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加大对镇、村级公共法律服务平台的建设力度，
加强工作力度核对
-/
def check_64aa5dbb1016_13 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对镇、村级公共法律服务平台的建设力度"⟩
theorem rule_64aa5dbb1016_13 (e : Evidence) :
    review check_64aa5dbb1016_13 e = .met ↔ fulfilled check_64aa5dbb1016_13 e :=
  met_iff check_64aa5dbb1016_13 e
example : tests check_64aa5dbb1016_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第六条（节选）　市、县（市、区）人民政府相关部门和新闻媒体应当加强对公众使用无磷洗涤用品的宣传引导，
加强工作力度核对
-/
def check_52205bd049f5_6 : Rule := ⟨"市、县（市、区）人民政府相关部门和新闻媒体", .strengthen, "加强", "对公众使用无磷洗涤用品的宣传引导"⟩
theorem rule_52205bd049f5_6 (e : Evidence) :
    review check_52205bd049f5_6 e = .met ↔ fulfilled check_52205bd049f5_6 e :=
  met_iff check_52205bd049f5_6 e
example : tests check_52205bd049f5_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十六条（节选）　专门委员会审议法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_ff8c0b74d175_26 : Rule := ⟨"专门委员会审议法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_ff8c0b74d175_26 (e : Evidence) :
    review check_ff8c0b74d175_26 e = .met ↔ fulfilled check_ff8c0b74d175_26 e :=
  met_iff check_ff8c0b74d175_26 e
example : tests check_ff8c0b74d175_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff8c0b74d175_29 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff8c0b74d175_29 (e : Evidence) :
    review check_ff8c0b74d175_29 e = .met ↔ fulfilled check_ff8c0b74d175_29 e :=
  met_iff check_ff8c0b74d175_29 e
example : tests check_ff8c0b74d175_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十六条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff8c0b74d175_46 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff8c0b74d175_46 (e : Evidence) :
    review check_ff8c0b74d175_46 e = .met ↔ fulfilled check_ff8c0b74d175_46 e :=
  met_iff check_ff8c0b74d175_46 e
example : tests check_ff8c0b74d175_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
