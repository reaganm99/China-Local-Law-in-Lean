import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十四条（节选）　涉及文物保护单位保护范围和建设控制地带的，还应当按程序报请文物部门同意。
行动与明示依据核对
-/
def check_be6abbd573cf_14 : Rule := ⟨"涉及文物保护单位保护范围和建设控制地带的，还", .reference, "按程序", "报请文物部门同意"⟩
theorem rule_be6abbd573cf_14 (e : Evidence) :
    review check_be6abbd573cf_14 e = .met ↔ fulfilled check_be6abbd573cf_14 e :=
  met_iff check_be6abbd573cf_14 e
example : tests check_be6abbd573cf_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十六条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_76a43f957cc2_16 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_76a43f957cc2_16 (e : Evidence) :
    review check_76a43f957cc2_16 e = .met ↔ fulfilled check_76a43f957cc2_16 e :=
  met_iff check_76a43f957cc2_16 e
example : tests check_76a43f957cc2_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十三条（节选）　沮漳河流域水资源保护与利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_eec162da5149_13 : Rule := ⟨"沮漳河流域水资源保护与利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_eec162da5149_13 (e : Evidence) :
    review check_eec162da5149_13 e = .met ↔ fulfilled check_eec162da5149_13 e :=
  met_iff check_eec162da5149_13 e
example : tests check_eec162da5149_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十六条（节选）　规模养殖场应当依法建设畜禽粪污处理设施，
行动合法性核对
-/
def check_da85bf6c716e_26 : Rule := ⟨"规模养殖场", .lawful, "依法", "建设畜禽粪污处理设施"⟩
theorem rule_da85bf6c716e_26 (e : Evidence) :
    review check_da85bf6c716e_26 e = .met ↔ fulfilled check_da85bf6c716e_26 e :=
  met_iff check_da85bf6c716e_26 e
example : tests check_da85bf6c716e_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
