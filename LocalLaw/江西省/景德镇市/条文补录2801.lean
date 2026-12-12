import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第十二条（节选）　编制、修改御窑厂遗址保护规划以及御窑厂遗址保护方案，应当听取社会各界的意见，
听取职责核对
-/
def check_8e12f0863989_12 : Rule := ⟨"编制、修改御窑厂遗址保护规划以及御窑厂遗址保护方案，", .procedure, "听取", "社会各界的意见"⟩
theorem rule_8e12f0863989_12 (e : Evidence) :
    review check_8e12f0863989_12 e = .met ↔ fulfilled check_8e12f0863989_12 e :=
  met_iff check_8e12f0863989_12 e
example : tests check_8e12f0863989_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十一条（节选）　保护区划内遗产的保护和展示、环境整治、建设工程等方案，应当征求瓷业文化遗产保护管理机构的意见。
征求职责核对
-/
def check_aead137d30ba_11 : Rule := ⟨"保护区划内遗产的保护和展示、环境整治、建设工程等方案，", .procedure, "征求", "瓷业文化遗产保护管理机构的意见"⟩
theorem rule_aead137d30ba_11 (e : Evidence) :
    review check_aead137d30ba_11 e = .met ↔ fulfilled check_aead137d30ba_11 e :=
  met_iff check_aead137d30ba_11 e
example : tests check_aead137d30ba_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第十五条（节选）　各代表团审议时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_f5c889cb55a4_15 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_f5c889cb55a4_15 (e : Evidence) :
    review check_f5c889cb55a4_15 e = .met ↔ fulfilled check_f5c889cb55a4_15 e :=
  met_iff check_f5c889cb55a4_15 e
example : tests check_f5c889cb55a4_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第二十五条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_f5c889cb55a4_25 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_f5c889cb55a4_25 (e : Evidence) :
    review check_f5c889cb55a4_25 e = .met ↔ fulfilled check_f5c889cb55a4_25 e :=
  met_iff check_f5c889cb55a4_25 e
example : tests check_f5c889cb55a4_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第七条（节选）　风景名胜区管委会应当加强风景名胜区保护管理方面的法律、法规和科普知识的宣传教育。
加强工作力度核对
-/
def check_c261f9d6802e_7 : Rule := ⟨"风景名胜区管委会", .strengthen, "加强", "风景名胜区保护管理方面的法律、法规和科普知识的宣传教育"⟩
theorem rule_c261f9d6802e_7 (e : Evidence) :
    review check_c261f9d6802e_7 e = .met ↔ fulfilled check_c261f9d6802e_7 e :=
  met_iff check_c261f9d6802e_7 e
example : tests check_c261f9d6802e_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
