import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十八条（节选）　现有架空管线应当逐步进行入地改造。
办理程度核对
-/
def check_cb9c55c4cc90_18 : Rule := ⟨"现有架空管线", .quality, "逐步", "进行入地改造"⟩
theorem rule_cb9c55c4cc90_18 (e : Evidence) :
    review check_cb9c55c4cc90_18 e = .met ↔ fulfilled check_cb9c55c4cc90_18 e :=
  met_iff check_cb9c55c4cc90_18 e
example : tests check_cb9c55c4cc90_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十一条（节选）　大型户外广告的设置应当依法办理审批手续。
行动合法性核对
-/
def check_b059d200837b_21 : Rule := ⟨"大型户外广告的设置", .lawful, "依法", "办理审批手续"⟩
theorem rule_b059d200837b_21 (e : Evidence) :
    review check_b059d200837b_21 e = .met ↔ fulfilled check_b059d200837b_21 e :=
  met_iff check_b059d200837b_21 e
example : tests check_b059d200837b_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四十条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_b059d200837b_40 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_b059d200837b_40 (e : Evidence) :
    review check_b059d200837b_40 e = .met ↔ fulfilled check_b059d200837b_40 e :=
  met_iff check_b059d200837b_40 e
example : tests check_b059d200837b_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第十七条（节选）　御窑厂遗址保护范围和建设控制地带内发掘出土的文物，应当按照规定建立文物记录档案，
行动与明示依据核对
-/
def check_8e12f0863989_17 : Rule := ⟨"御窑厂遗址保护范围和建设控制地带内发掘出土的文物，", .reference, "按照规定", "建立文物记录档案"⟩
theorem rule_8e12f0863989_17 (e : Evidence) :
    review check_8e12f0863989_17 e = .met ↔ fulfilled check_8e12f0863989_17 e :=
  met_iff check_8e12f0863989_17 e
example : tests check_8e12f0863989_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第十九条（节选）　对御窑厂遗址保护范围和建设控制地带内不可移动文物进行修缮、迁移、重建，应当依法履行报批手续。
行动合法性核对
-/
def check_8e12f0863989_19 : Rule := ⟨"对御窑厂遗址保护范围和建设控制地带内不可移动文物进行修缮、迁移、重建，", .lawful, "依法", "履行报批手续"⟩
theorem rule_8e12f0863989_19 (e : Evidence) :
    review check_8e12f0863989_19 e = .met ↔ fulfilled check_8e12f0863989_19 e :=
  met_iff check_8e12f0863989_19 e
example : tests check_8e12f0863989_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第六条（节选）　常务委员会编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_f5c889cb55a4_6 : Rule := ⟨"常务委员会编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_f5c889cb55a4_6 (e : Evidence) :
    review check_f5c889cb55a4_6 e = .met ↔ fulfilled check_f5c889cb55a4_6 e :=
  met_iff check_f5c889cb55a4_6 e
example : tests check_f5c889cb55a4_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_f5c889cb55a4_9 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_f5c889cb55a4_9 (e : Evidence) :
    review check_f5c889cb55a4_9 e = .met ↔ fulfilled check_f5c889cb55a4_9 e :=
  met_iff check_f5c889cb55a4_9 e
example : tests check_f5c889cb55a4_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十九条（节选）　风景名胜区管委会应当合理利用风景名胜资源，
办理程度核对
-/
def check_c261f9d6802e_29 : Rule := ⟨"风景名胜区管委会", .quality, "合理", "利用风景名胜资源"⟩
theorem rule_c261f9d6802e_29 (e : Evidence) :
    review check_c261f9d6802e_29 e = .met ↔ fulfilled check_c261f9d6802e_29 e :=
  met_iff check_c261f9d6802e_29 e
example : tests check_c261f9d6802e_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
