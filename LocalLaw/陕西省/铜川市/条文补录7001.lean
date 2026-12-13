import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第三十七条（节选）　依据本条例对单位处以十万元以上、对个人处以一万元以上罚款的，当事人有权要求举行听证。
条件与规范方向核对
-/
def check_a8855950f0cf_37 : Rule :=
  ⟨"依据本条例对单位处以十万元以上、对个人处以一万元以上罚款", .condition, "当事人", .right, "要求举行听证"⟩
theorem rule_a8855950f0cf_37 (e : Evidence) :
    (review check_a8855950f0cf_37 e = .missing ∨ review check_a8855950f0cf_37 e = .prohibited) ↔
    conflict check_a8855950f0cf_37 e := conflict_iff check_a8855950f0cf_37 e
example : tests check_a8855950f0cf_37 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十一条（节选）　确需停业、歇业的，应当提前半年向市环境卫生主管部门提交书面申请，经同意后方可停业、歇业；
条件与规范方向核对
-/
def check_b3e9e3a88205_41 : Rule :=
  ⟨"确需停业、歇业", .condition, "", .duty, "提前半年向市环境卫生主管部门提交书面申请，经同意后方可停业、歇业"⟩
theorem rule_b3e9e3a88205_41 (e : Evidence) :
    (review check_b3e9e3a88205_41 e = .missing ∨ review check_b3e9e3a88205_41 e = .prohibited) ↔
    conflict check_b3e9e3a88205_41 e := conflict_iff check_b3e9e3a88205_41 e
example : tests check_b3e9e3a88205_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第三十条（节选）　利用照金革命旧址拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当依法制定文物和环境保护方案并按照审批权限报相应的文物行政主管部门批准。
条件与规范方向核对
-/
def check_0b59817a509b_30 : Rule :=
  ⟨"利用照金革命旧址拍摄电影、电视、广告和其他音像资料或者举办大型活动", .condition, "拍摄单位或者举办者", .duty, "依法制定文物和环境保护方案并按照审批权限报相应的文物行政主管部门批准"⟩
theorem rule_0b59817a509b_30 (e : Evidence) :
    (review check_0b59817a509b_30 e = .missing ∨ review check_0b59817a509b_30 e = .prohibited) ↔
    conflict check_0b59817a509b_30 e := conflict_iff check_0b59817a509b_30 e
example : tests check_0b59817a509b_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
