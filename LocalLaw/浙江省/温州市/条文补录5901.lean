import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第三条（节选）　气候资源的保护和利用应当尊重自然生态规律，遵循统筹规划、保护优先、合理利用、趋利避害的原则。
多项原则分项复核
-/
def check_a4f1dc7cdb2e_3 : Rule :=
  ⟨"气候资源的保护和利用应当尊重自然生态规律，", "遵循", "统筹规划", "保护优先", ["合理利用", "趋利避害"]⟩
theorem rule_a4f1dc7cdb2e_3 (e : Evidence) :
    review check_a4f1dc7cdb2e_3 e = .met ↔ confirmed check_a4f1dc7cdb2e_3 e :=
  met_iff check_a4f1dc7cdb2e_3 e
example : tests check_a4f1dc7cdb2e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第三条（节选）　青年发展促进工作应当坚持中国共产党的领导，坚持青年为本、全面统筹、改革创新、分类指导的原则。
多项原则分项复核
-/
def check_6ea74613f973_3 : Rule :=
  ⟨"青年发展促进工作应当坚持中国共产党的领导，", "坚持", "青年为本", "全面统筹", ["改革创新", "分类指导"]⟩
theorem rule_6ea74613f973_3 (e : Evidence) :
    review check_6ea74613f973_3 e = .met ↔ confirmed check_6ea74613f973_3 e :=
  met_iff check_6ea74613f973_3 e
example : tests check_6ea74613f973_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第十七条（节选）　龙港市引导和支持社区根据地域相邻、文化相通、习俗相近以及历史沿革、现实往来等因素，按照自愿自主、优势互补、资源整合原则，
多项原则分项复核
-/
def check_54ff592ae76a_17 : Rule :=
  ⟨"龙港市引导和支持社区根据地域相邻、文化相通、习俗相近以及历史沿革、现实往来等因素，", "按照", "自愿自主", "优势互补", ["资源整合"]⟩
theorem rule_54ff592ae76a_17 (e : Evidence) :
    review check_54ff592ae76a_17 e = .met ↔ confirmed check_54ff592ae76a_17 e :=
  met_iff check_54ff592ae76a_17 e
example : tests check_54ff592ae76a_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
