import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第八条（节选）　在本条例实施前未配建停车场或者配建停车场达不到标准的，应当根据实际情况补建。
条件与规范方向核对
-/
def check_c803c10c221d_8 : Rule :=
  ⟨"在本条例实施前未配建停车场或者配建停车场达不到标准", .condition, "", .duty, "根据实际情况补建"⟩
theorem rule_c803c10c221d_8 (e : Evidence) :
    (review check_c803c10c221d_8 e = .missing ∨ review check_c803c10c221d_8 e = .prohibited) ↔
    conflict check_c803c10c221d_8 e := conflict_iff check_c803c10c221d_8 e
example : tests check_c803c10c221d_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第二十三条（节选）　违反本规定第十一条第二项规定，用户逾期不缴纳水费的，城市供水企业可以按照供用水合同约定收取违约金。
条件与规范方向核对
-/
def check_22bbf3183a68_23 : Rule :=
  ⟨"违反本规定第十一条第二项规定，用户逾期不缴纳水费", .condition, "城市供水企业", .option, "按照供用水合同约定收取违约金"⟩
theorem rule_22bbf3183a68_23 (e : Evidence) :
    (review check_22bbf3183a68_23 e = .missing ∨ review check_22bbf3183a68_23 e = .prohibited) ↔
    conflict check_22bbf3183a68_23 e := conflict_iff check_22bbf3183a68_23 e
example : tests check_22bbf3183a68_23 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三十一条（节选）　城市排水设施发生故障或者险情需要停止排放、抢修、排险时，有关排水用户应当按照市政设施管理部门的要求，采取措施，配合抢修、排险。
事项发生阶段核对
-/
def check_4af20b95db40_31 : Rule :=
  ⟨"城市排水设施发生故障或者险情需要停止排放、抢修、排险", .during, "有关排水用户", .duty, "按照市政设施管理部门的要求，采取措施，配合抢修、排险"⟩
theorem rule_4af20b95db40_31 (e : Evidence) :
    (review check_4af20b95db40_31 e = .missing ∨ review check_4af20b95db40_31 e = .prohibited) ↔
    conflict check_4af20b95db40_31 e := conflict_iff check_4af20b95db40_31 e
example : tests check_4af20b95db40_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第四十一条（节选）　违反本条例第三条规定，废止、中止实施生态文明建设发展目标，或者对生态文明建设发展目标进行重大变更的，应当依照有关规定对作出相应决定的负责人从重问责，直至免职。
条件与规范方向核对
-/
def check_870b444ca203_41 : Rule :=
  ⟨"违反本条例第三条规定，废止、中止实施生态文明建设发展目标，或者对生态文明建设发展目标进行重大变更", .condition, "", .duty, "依照有关规定对作出相应决定的负责人从重问责，直至免职"⟩
theorem rule_870b444ca203_41 (e : Evidence) :
    (review check_870b444ca203_41 e = .missing ∨ review check_870b444ca203_41 e = .prohibited) ↔
    conflict check_870b444ca203_41 e := conflict_iff check_870b444ca203_41 e
example : tests check_870b444ca203_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
