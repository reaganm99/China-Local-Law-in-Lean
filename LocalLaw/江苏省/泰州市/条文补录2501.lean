import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十七条（节选）　对市场主体反映的普遍性、共性问题，有关部门应当根据职责纳入优化营商环境改革范围。
行动与明示依据核对
-/
def check_b18b82cdcd80_37 : Rule := ⟨"对市场主体反映的普遍性、共性问题，有关部门", .reference, "根据职责", "纳入优化营商环境改革范围"⟩
theorem rule_b18b82cdcd80_37 (e : Evidence) :
    review check_b18b82cdcd80_37 e = .met ↔ fulfilled check_b18b82cdcd80_37 e :=
  met_iff check_b18b82cdcd80_37 e
example : tests check_b18b82cdcd80_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十九条（节选）　市、县级市（区）人民政府应当充分利用体育产业引导资金，
办理程度核对
-/
def check_213cdfb1590b_39 : Rule := ⟨"市、县级市（区）人民政府", .quality, "充分", "利用体育产业引导资金"⟩
theorem rule_213cdfb1590b_39 (e : Evidence) :
    review check_213cdfb1590b_39 e = .met ↔ fulfilled check_213cdfb1590b_39 e :=
  met_iff check_213cdfb1590b_39 e
example : tests check_213cdfb1590b_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十二条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_d069e9d7b926_12 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_d069e9d7b926_12 (e : Evidence) :
    review check_d069e9d7b926_12 e = .met ↔ fulfilled check_d069e9d7b926_12 e :=
  met_iff check_d069e9d7b926_12 e
example : tests check_d069e9d7b926_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十六条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关方面的法规起草工作，
行动时效性核对
-/
def check_d069e9d7b926_16 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规起草工作"⟩
theorem rule_d069e9d7b926_16 (e : Evidence) :
    review check_d069e9d7b926_16 e = .met ↔ fulfilled check_d069e9d7b926_16 e :=
  met_iff check_d069e9d7b926_16 e
example : tests check_d069e9d7b926_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第七条（节选）　垛田所在镇人民政府、街道办事处以及村（居）民委员会应当依法做好本区域内的垛田保护工作。
行动合法性核对
-/
def check_3da8cfe813da_7 : Rule := ⟨"垛田所在镇人民政府、街道办事处以及村（居）民委员会", .lawful, "依法", "做好本区域内的垛田保护工作"⟩
theorem rule_3da8cfe813da_7 (e : Evidence) :
    review check_3da8cfe813da_7 e = .met ↔ fulfilled check_3da8cfe813da_7 e :=
  met_iff check_3da8cfe813da_7 e
example : tests check_3da8cfe813da_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十五条（节选）　装饰装修企业应当按照设计方案进行施工。
行动与明示依据核对
-/
def check_37e02e8eeca7_15 : Rule := ⟨"装饰装修企业", .reference, "按照设计方案", "进行施工"⟩
theorem rule_37e02e8eeca7_15 (e : Evidence) :
    review check_37e02e8eeca7_15 e = .met ↔ fulfilled check_37e02e8eeca7_15 e :=
  met_iff check_37e02e8eeca7_15 e
example : tests check_37e02e8eeca7_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第三十九条（节选）　符合消防安全重点单位界定标准的个体工商户，应当依法履行消防安全重点单位的消防安全职责，
行动合法性核对
-/
def check_4aaa91f4290a_39 : Rule := ⟨"符合消防安全重点单位界定标准的个体工商户，", .lawful, "依法", "履行消防安全重点单位的消防安全职责"⟩
theorem rule_4aaa91f4290a_39 (e : Evidence) :
    review check_4aaa91f4290a_39 e = .met ↔ fulfilled check_4aaa91f4290a_39 e :=
  met_iff check_4aaa91f4290a_39 e
example : tests check_4aaa91f4290a_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十三条（节选）　承接本市绿化工程的设计、施工、监理单位应当依法纳入信用管理。
行动合法性核对
-/
def check_737f61e9ffd7_13 : Rule := ⟨"承接本市绿化工程的设计、施工、监理单位", .lawful, "依法", "纳入信用管理"⟩
theorem rule_737f61e9ffd7_13 (e : Evidence) :
    review check_737f61e9ffd7_13 e = .met ↔ fulfilled check_737f61e9ffd7_13 e :=
  met_iff check_737f61e9ffd7_13 e
example : tests check_737f61e9ffd7_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
