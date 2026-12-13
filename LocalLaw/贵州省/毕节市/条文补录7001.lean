import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十条（节选）　热用户发生变更的，热用户应当及时与供热单位办理供用热合同变更手续。
条件与规范方向核对
-/
def check_16409ff17925_10 : Rule :=
  ⟨"热用户发生变更", .condition, "热用户", .duty, "及时与供热单位办理供用热合同变更手续"⟩
theorem rule_16409ff17925_10 (e : Evidence) :
    (review check_16409ff17925_10 e = .missing ∨ review check_16409ff17925_10 e = .prohibited) ↔
    conflict check_16409ff17925_10 e := conflict_iff check_16409ff17925_10 e
example : tests check_16409ff17925_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委提出审议结果报告前，法工委可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事项发生阶段核对
-/
def check_637dda4ef60e_43 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案，在法制委提出审议结果报告", .before, "法工委", .option, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_637dda4ef60e_43 (e : Evidence) :
    (review check_637dda4ef60e_43 e = .missing ∨ review check_637dda4ef60e_43 e = .prohibited) ↔
    conflict check_637dda4ef60e_43 e := conflict_iff check_637dda4ef60e_43 e
example : tests check_637dda4ef60e_43 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第五十条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_2022ca70e534_50 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_2022ca70e534_50 (e : Evidence) :
    (review check_2022ca70e534_50 e = .missing ∨ review check_2022ca70e534_50 e = .prohibited) ↔
    conflict check_2022ca70e534_50 e := conflict_iff check_2022ca70e534_50 e
example : tests check_2022ca70e534_50 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第五十二条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_2022ca70e534_52 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_2022ca70e534_52 (e : Evidence) :
    (review check_2022ca70e534_52 e = .missing ∨ review check_2022ca70e534_52 e = .prohibited) ↔
    conflict check_2022ca70e534_52 e := conflict_iff check_2022ca70e534_52 e
example : tests check_2022ca70e534_52 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第十四条（节选）　现有管网设施入地埋设确有困难的，架空线路及其附属设施应当规范有序。
条件与规范方向核对
-/
def check_3ce9f09745cc_14 : Rule :=
  ⟨"现有管网设施入地埋设确有困难", .condition, "架空线路及其附属设施", .duty, "规范有序"⟩
theorem rule_3ce9f09745cc_14 (e : Evidence) :
    (review check_3ce9f09745cc_14 e = .missing ∨ review check_3ce9f09745cc_14 e = .prohibited) ↔
    conflict check_3ce9f09745cc_14 e := conflict_iff check_3ce9f09745cc_14 e
example : tests check_3ce9f09745cc_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
