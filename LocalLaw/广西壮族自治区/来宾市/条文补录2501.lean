import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第九条（节选）　报刊、广播、电视、网络平台和手机客户端等大众传播媒介应当积极宣传秸秆露天禁烧和综合利用工作，
办理程度核对
-/
def check_cc5b01ca839c_9 : Rule := ⟨"报刊、广播、电视、网络平台和手机客户端等大众传播媒介", .quality, "积极", "宣传秸秆露天禁烧和综合利用工作"⟩
theorem rule_cc5b01ca839c_9 (e : Evidence) :
    review check_cc5b01ca839c_9 e = .met ↔ fulfilled check_cc5b01ca839c_9 e :=
  met_iff check_cc5b01ca839c_9 e
example : tests check_cc5b01ca839c_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十三条（节选）　秸秆限时禁烧区应当根据秸秆露天禁烧工作方案实行分区域、分时段、有组织的秸秆烧除。
行动与明示依据核对
-/
def check_cc5b01ca839c_13 : Rule := ⟨"秸秆限时禁烧区", .reference, "根据秸秆露天禁烧工作方案", "实行分区域、分时段、有组织的秸秆烧除"⟩
theorem rule_cc5b01ca839c_13 (e : Evidence) :
    review check_cc5b01ca839c_13 e = .met ↔ fulfilled check_cc5b01ca839c_13 e :=
  met_iff check_cc5b01ca839c_13 e
example : tests check_cc5b01ca839c_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十条（节选）　有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的立法项目调研、起草、论证等相关工作，
行动时效性核对
-/
def check_7e25c278474b_20 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的立法项目调研、起草、论证等相关工作"⟩
theorem rule_7e25c278474b_20 (e : Evidence) :
    review check_7e25c278474b_20 e = .met ↔ fulfilled check_7e25c278474b_20 e :=
  met_iff check_7e25c278474b_20 e
example : tests check_7e25c278474b_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十三条（节选）　根据年度立法计划安排提请常务委员会审议的法规草案，应当按照年度立法计划确定的时间提出，
行动与明示依据核对
-/
def check_7e25c278474b_23 : Rule := ⟨"根据年度立法计划安排提请常务委员会审议的法规草案，", .reference, "按照年度立法计划", "确定的时间提出"⟩
theorem rule_7e25c278474b_23 (e : Evidence) :
    review check_7e25c278474b_23 e = .met ↔ fulfilled check_7e25c278474b_23 e :=
  met_iff check_7e25c278474b_23 e
example : tests check_7e25c278474b_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
