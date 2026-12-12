import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第二十一条（节选）　中小学校、幼儿园建设应当严格执行国家和省规定的质量安全法律法规、建设标准和建筑设计规范，
办理程度核对
-/
def check_937947e8bcaf_21 : Rule := ⟨"中小学校、幼儿园建设", .quality, "严格", "执行国家和省规定的质量安全法律法规、建设标准和建筑设计规范"⟩
theorem rule_937947e8bcaf_21 (e : Evidence) :
    review check_937947e8bcaf_21 e = .met ↔ fulfilled check_937947e8bcaf_21 e :=
  met_iff check_937947e8bcaf_21 e
example : tests check_937947e8bcaf_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十二条（节选）　乡村绿化应当优先选用乡土树种草种，
行动优先性核对
-/
def check_9fe9c63433b4_12 : Rule := ⟨"乡村绿化", .priority, "优先", "选用乡土树种草种"⟩
theorem rule_9fe9c63433b4_12 (e : Evidence) :
    review check_9fe9c63433b4_12 e = .met ↔ fulfilled check_9fe9c63433b4_12 e :=
  met_iff check_9fe9c63433b4_12 e
example : tests check_9fe9c63433b4_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十八条（节选）　排岩应当优先采取外围排岩、及时绿化的作业方式，
行动优先性核对
-/
def check_c3575f281dbf_28 : Rule := ⟨"排岩", .priority, "优先", "采取外围排岩、及时绿化的作业方式"⟩
theorem rule_c3575f281dbf_28 (e : Evidence) :
    review check_c3575f281dbf_28 e = .met ↔ fulfilled check_c3575f281dbf_28 e :=
  met_iff check_c3575f281dbf_28 e
example : tests check_c3575f281dbf_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十五条（节选）　柳林泉域水资源的开发、利用，应当优先利用地表水,优先保障城乡居民生活用水，
行动优先性核对
-/
def check_df5ebb7a5476_15 : Rule := ⟨"柳林泉域水资源的开发、利用，", .priority, "优先", "利用地表水,优先保障城乡居民生活用水"⟩
theorem rule_df5ebb7a5476_15 (e : Evidence) :
    review check_df5ebb7a5476_15 e = .met ↔ fulfilled check_df5ebb7a5476_15 e :=
  met_iff check_df5ebb7a5476_15 e
example : tests check_df5ebb7a5476_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十五条（节选）　市、县（市、区）人民政府相关部门、乡镇人民政府和街道办事处、村（居）民委员会应当依法做好禁牧、休牧的相关工作。
行动合法性核对
-/
def check_c433522ff25f_15 : Rule := ⟨"市、县（市、区）人民政府相关部门、乡镇人民政府和街道办事处、村（居）民委员会", .lawful, "依法", "做好禁牧、休牧的相关工作"⟩
theorem rule_c433522ff25f_15 (e : Evidence) :
    review check_c433522ff25f_15 e = .met ↔ fulfilled check_c433522ff25f_15 e :=
  met_iff check_c433522ff25f_15 e
example : tests check_c433522ff25f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当逐步建立以信用监管为基础、重点监管为补充的新型监管机制，
办理程度核对
-/
def check_c433522ff25f_34 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "建立以信用监管为基础、重点监管为补充的新型监管机制"⟩
theorem rule_c433522ff25f_34 (e : Evidence) :
    review check_c433522ff25f_34 e = .met ↔ fulfilled check_c433522ff25f_34 e :=
  met_iff check_c433522ff25f_34 e
example : tests check_c433522ff25f_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
