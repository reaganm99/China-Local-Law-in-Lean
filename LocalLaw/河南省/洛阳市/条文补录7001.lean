import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六十一条（节选）　在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡、镇人民政府责令停止建设、限期改正，逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_a3a759068a4b_61 : Rule :=
  ⟨"在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡、镇人民政府责令停止建设、限期改正，逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_a3a759068a4b_61 (e : Evidence) :
    (review check_a3a759068a4b_61 e = .missing ∨ review check_a3a759068a4b_61 e = .prohibited) ↔
    conflict check_a3a759068a4b_61 e := conflict_iff check_a3a759068a4b_61 e
example : tests check_a3a759068a4b_61 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十二条（节选）　建设工程项目因特殊情况不能按照本条例第十一条规定标准进行建设的，建设单位应当就近补建；
条件与规范方向核对
-/
def check_c00ed16539d1_12 : Rule :=
  ⟨"建设工程项目因特殊情况不能按照本条例第十一条规定标准进行建设", .condition, "建设单位", .duty, "就近补建"⟩
theorem rule_c00ed16539d1_12 (e : Evidence) :
    (review check_c00ed16539d1_12 e = .missing ∨ review check_c00ed16539d1_12 e = .prohibited) ↔
    conflict check_c00ed16539d1_12 e := conflict_iff check_c00ed16539d1_12 e
example : tests check_c00ed16539d1_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十三条（节选）　已形成民宿集群的，新建民宿应当符合集群整体风貌。
条件与规范方向核对
-/
def check_b15aa76890a7_23 : Rule :=
  ⟨"已形成民宿集群", .condition, "新建民宿", .duty, "符合集群整体风貌"⟩
theorem rule_b15aa76890a7_23 (e : Evidence) :
    (review check_b15aa76890a7_23 e = .missing ∨ review check_b15aa76890a7_23 e = .prohibited) ↔
    conflict check_b15aa76890a7_23 e := conflict_iff check_b15aa76890a7_23 e
example : tests check_b15aa76890a7_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十六条（节选）　受损湿地无法修复或者无法完全修复的，违法主体应当承担赔偿责任。
条件与规范方向核对
-/
def check_feaebb307d06_26 : Rule :=
  ⟨"受损湿地无法修复或者无法完全修复", .condition, "违法主体", .duty, "承担赔偿责任"⟩
theorem rule_feaebb307d06_26 (e : Evidence) :
    (review check_feaebb307d06_26 e = .missing ∨ review check_feaebb307d06_26 e = .prohibited) ↔
    conflict check_feaebb307d06_26 e := conflict_iff check_feaebb307d06_26 e
example : tests check_feaebb307d06_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第七条（节选）　以国家机关、社会团体、企业、事业组织的名义组织或者参加集会、游行、示威的，申请书必须经本单位负责人签字并加盖公章。
条件与规范方向核对
-/
def check_75a7336ad78d_7 : Rule :=
  ⟨"以国家机关、社会团体、企业、事业组织的名义组织或者参加集会、游行、示威", .condition, "申请书", .duty, "经本单位负责人签字并加盖公章"⟩
theorem rule_75a7336ad78d_7 (e : Evidence) :
    (review check_75a7336ad78d_7 e = .missing ∨ review check_75a7336ad78d_7 e = .prohibited) ↔
    conflict check_75a7336ad78d_7 e := conflict_iff check_75a7336ad78d_7 e
example : tests check_75a7336ad78d_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
