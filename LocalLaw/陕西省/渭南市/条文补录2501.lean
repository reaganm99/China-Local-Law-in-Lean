import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织应当积极参与全民健身工作，
办理程度核对
-/
def check_c77e3f17aa62_7 : Rule := ⟨"国家机关、企业事业单位和其他组织", .quality, "积极", "参与全民健身工作"⟩
theorem rule_c77e3f17aa62_7 (e : Evidence) :
    review check_c77e3f17aa62_7 e = .met ↔ fulfilled check_c77e3f17aa62_7 e :=
  met_iff check_c77e3f17aa62_7 e
example : tests check_c77e3f17aa62_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十四条（节选）　在文物保护单位的保护范围和建设控制地带内进行工程建设，应当严格遵守文物保护有关法律、法规的规定。
办理程度核对
-/
def check_0373655375c3_34 : Rule := ⟨"在文物保护单位的保护范围和建设控制地带内进行工程建设，", .quality, "严格", "遵守文物保护有关法律、法规的规定"⟩
theorem rule_0373655375c3_34 (e : Evidence) :
    review check_0373655375c3_34 e = .met ↔ fulfilled check_0373655375c3_34 e :=
  met_iff check_0373655375c3_34 e
example : tests check_0373655375c3_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十四条（节选）　北部山区范围内的旅游景区、农家乐、民宿及其他有关单位应当优先选用电能、太阳能、天然气、液化气等清洁能源。
行动优先性核对
-/
def check_0373655375c3_44 : Rule := ⟨"北部山区范围内的旅游景区、农家乐、民宿及其他有关单位", .priority, "优先", "选用电能、太阳能、天然气、液化气等清洁能源"⟩
theorem rule_0373655375c3_44 (e : Evidence) :
    review check_0373655375c3_44 e = .met ↔ fulfilled check_0373655375c3_44 e :=
  met_iff check_0373655375c3_44 e
example : tests check_0373655375c3_44 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当逐步采取发放垃圾分类收集袋、设置垃圾分类投放设施等措施，
办理程度核对
-/
def check_b8fd2ca845e3_36 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "采取发放垃圾分类收集袋、设置垃圾分类投放设施等措施"⟩
theorem rule_b8fd2ca845e3_36 (e : Evidence) :
    review check_b8fd2ca845e3_36 e = .met ↔ fulfilled check_b8fd2ca845e3_36 e :=
  met_iff check_b8fd2ca845e3_36 e
example : tests check_b8fd2ca845e3_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十五条（节选）　一般湿地范围内从事农业、渔业、旅游等生产经营活动，应当充分考虑湿地资源承载能力，
办理程度核对
-/
def check_fa2fa2b150d9_15 : Rule := ⟨"一般湿地范围内从事农业、渔业、旅游等生产经营活动，", .quality, "充分", "考虑湿地资源承载能力"⟩
theorem rule_fa2fa2b150d9_15 (e : Evidence) :
    review check_fa2fa2b150d9_15 e = .met ↔ fulfilled check_fa2fa2b150d9_15 e :=
  met_iff check_fa2fa2b150d9_15 e
example : tests check_fa2fa2b150d9_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十六条（节选）　保护修缮魏长城应当依法办理文物保护工程审批手续，
行动合法性核对
-/
def check_96824477e22c_16 : Rule := ⟨"保护修缮魏长城", .lawful, "依法", "办理文物保护工程审批手续"⟩
theorem rule_96824477e22c_16 (e : Evidence) :
    review check_96824477e22c_16 e = .met ↔ fulfilled check_96824477e22c_16 e :=
  met_iff check_96824477e22c_16 e
example : tests check_96824477e22c_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
