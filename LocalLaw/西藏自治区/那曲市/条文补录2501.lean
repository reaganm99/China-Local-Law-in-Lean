import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_ad4a4313dbf9_10 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_ad4a4313dbf9_10 (e : Evidence) :
    review check_ad4a4313dbf9_10 e = .met ↔ fulfilled check_ad4a4313dbf9_10 e :=
  met_iff check_ad4a4313dbf9_10 e
example : tests check_ad4a4313dbf9_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构，应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_ad4a4313dbf9_17 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构，", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_ad4a4313dbf9_17 (e : Evidence) :
    review check_ad4a4313dbf9_17 e = .met ↔ fulfilled check_ad4a4313dbf9_17 e :=
  met_iff check_ad4a4313dbf9_17 e
example : tests check_ad4a4313dbf9_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十四条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_758078a36296_34 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_758078a36296_34 (e : Evidence) :
    review check_758078a36296_34 e = .met ↔ fulfilled check_758078a36296_34 e :=
  met_iff check_758078a36296_34 e
example : tests check_758078a36296_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第三十七条（节选）　从事机动车清洗保洁经营活动的经营者，应当规范设置洗车场所和污水排放设施，
办理程度核对
-/
def check_758078a36296_37 : Rule := ⟨"从事机动车清洗保洁经营活动的经营者，", .quality, "规范", "设置洗车场所和污水排放设施"⟩
theorem rule_758078a36296_37 (e : Evidence) :
    review check_758078a36296_37 e = .met ↔ fulfilled check_758078a36296_37 e :=
  met_iff check_758078a36296_37 e
example : tests check_758078a36296_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
