import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第七条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_fa1053320658_7 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_fa1053320658_7 (e : Evidence) :
    review check_fa1053320658_7 e = .met ↔ fulfilled check_fa1053320658_7 e :=
  met_iff check_fa1053320658_7 e
example : tests check_fa1053320658_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_fa1053320658_11 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_fa1053320658_11 (e : Evidence) :
    review check_fa1053320658_11 e = .met ↔ fulfilled check_fa1053320658_11 e :=
  met_iff check_fa1053320658_11 e
example : tests check_fa1053320658_11 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十五条（节选）　新建和已建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计、建设和改造，
行动与明示依据核对
-/
def check_70730fdfe497_15 : Rule := ⟨"新建和已建居民住宅", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计、建设和改造"⟩
theorem rule_70730fdfe497_15 (e : Evidence) :
    review check_70730fdfe497_15 e = .met ↔ fulfilled check_70730fdfe497_15 e :=
  met_iff check_70730fdfe497_15 e
example : tests check_70730fdfe497_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十七条（节选）　市政、绿化、景观、环卫等公用事业用水，应当优先使用再生水、雨水、引江水和地表水，
行动优先性核对
-/
def check_70730fdfe497_27 : Rule := ⟨"市政、绿化、景观、环卫等公用事业用水，", .priority, "优先", "使用再生水、雨水、引江水和地表水"⟩
theorem rule_70730fdfe497_27 (e : Evidence) :
    review check_70730fdfe497_27 e = .met ↔ fulfilled check_70730fdfe497_27 e :=
  met_iff check_70730fdfe497_27 e
example : tests check_70730fdfe497_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第七条（节选）　河道采砂规划应当充分考虑河道防洪安全、涉河建（构）筑物安全的要求，
办理程度核对
-/
def check_f451e0e16617_7 : Rule := ⟨"河道采砂规划", .quality, "充分", "考虑河道防洪安全、涉河建（构）筑物安全的要求"⟩
theorem rule_f451e0e16617_7 (e : Evidence) :
    review check_f451e0e16617_7 e = .met ↔ fulfilled check_f451e0e16617_7 e :=
  met_iff check_f451e0e16617_7 e
example : tests check_f451e0e16617_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十九条（节选）　河道采砂监督管理机构和市、县、乡三级河长应当依法履行监督管理职责，
行动合法性核对
-/
def check_f451e0e16617_19 : Rule := ⟨"河道采砂监督管理机构和市、县、乡三级河长", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_f451e0e16617_19 (e : Evidence) :
    review check_f451e0e16617_19 e = .met ↔ fulfilled check_f451e0e16617_19 e :=
  met_iff check_f451e0e16617_19 e
example : tests check_f451e0e16617_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十一条（节选）　各级各类学校、教育培训机构、新闻媒体等社会各方应当积极参与社会信用体系建设，
办理程度核对
-/
def check_14e16e130e0d_11 : Rule := ⟨"各级各类学校、教育培训机构、新闻媒体等社会各方", .quality, "积极", "参与社会信用体系建设"⟩
theorem rule_14e16e130e0d_11 (e : Evidence) :
    review check_14e16e130e0d_11 e = .met ↔ fulfilled check_14e16e130e0d_11 e :=
  met_iff check_14e16e130e0d_11 e
example : tests check_14e16e130e0d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
