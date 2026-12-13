import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十三条（节选）　对市场主体和社会公众有关营商环境工作的投诉、举报或者咨询，应当分级分类办理、限时办结回复。
主语或事项与履行记录
-/
def check_86e46b5115c1_33 : Rule :=
  ⟨"对市场主体和社会公众有关营商环境工作的投诉、举报或者咨询，", .subject, "应当分级分类办理、限时办结回复"⟩
theorem rule_86e46b5115c1_33 (e : Evidence) :
    review check_86e46b5115c1_33 e = .supports ↔ e.scope check_86e46b5115c1_33.lead = .yes ∧
      e.subject check_86e46b5115c1_33.lead = .yes ∧ frameMatches check_86e46b5115c1_33 e = .yes ∧ e.excepted = .no ∧
      found check_86e46b5115c1_33 e true = true ∧ found check_86e46b5115c1_33 e false = false :=
  support_iff check_86e46b5115c1_33 e
example : tests check_86e46b5115c1_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十三条（节选）　起草地方性法规，应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调查研究和论证，征求人大代表、相关部门、基层单位、管理相对人、基层立法联系点和立法咨询专家的意见。
主语或事项与履行记录
-/
def check_979ba8366144_13 : Rule :=
  ⟨"起草地方性法规，", .subject, "应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调查研究和论证，征求人大代表、相关部门、基层单位、管理相对人、基层立法联系点和立法咨询专家的意见"⟩
theorem rule_979ba8366144_13 (e : Evidence) :
    review check_979ba8366144_13 e = .supports ↔ e.scope check_979ba8366144_13.lead = .yes ∧
      e.subject check_979ba8366144_13.lead = .yes ∧ frameMatches check_979ba8366144_13 e = .yes ∧ e.excepted = .no ∧
      found check_979ba8366144_13 e true = true ∧ found check_979ba8366144_13 e false = false :=
  support_iff check_979ba8366144_13 e
set_option maxRecDepth 4096 in
example : tests check_979ba8366144_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第八条（节选）　文物、教育、科技、文化广电新闻出版等有关行政部门，学校、社区，以及广播电台、电视台、报刊、网站等单位，应当加强对文物保护法律、法规的宣传教育，普及文物保护知识，提高全社会文物保护意识。
主语或事项与履行记录
-/
def check_0cf3cf18efbb_8 : Rule :=
  ⟨"文物、教育、科技、文化广电新闻出版等有关行政部门，学校、社区，以及广播电台、电视台、报刊、网站等单位，", .subject, "应当加强对文物保护法律、法规的宣传教育，普及文物保护知识，提高全社会文物保护意识"⟩
theorem rule_0cf3cf18efbb_8 (e : Evidence) :
    review check_0cf3cf18efbb_8 e = .supports ↔ e.scope check_0cf3cf18efbb_8.lead = .yes ∧
      e.subject check_0cf3cf18efbb_8.lead = .yes ∧ frameMatches check_0cf3cf18efbb_8 e = .yes ∧ e.excepted = .no ∧
      found check_0cf3cf18efbb_8 e true = true ∧ found check_0cf3cf18efbb_8 e false = false :=
  support_iff check_0cf3cf18efbb_8 e
example : tests check_0cf3cf18efbb_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
