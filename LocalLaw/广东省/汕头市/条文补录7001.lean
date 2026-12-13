import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十五条（节选）　管理专利工作的部门或者人民法院作出侵权认定成立的行政裁决或者判决生效之后，侵权人再次侵犯同一专利权，专利权人或者利害关系人请求处理的，管理专利工作的部门可以直接作出责令侵权人立即停止侵权行为的行政裁决。
条件与规范方向核对
-/
def check_6ee21cddb671_15 : Rule :=
  ⟨"管理专利工作的部门或者人民法院作出侵权认定成立的行政裁决或者判决生效之后，侵权人再次侵犯同一专利权，专利权人或者利害关系人请求处理", .condition, "管理专利工作的部门", .option, "直接作出责令侵权人立即停止侵权行为的行政裁决"⟩
theorem rule_6ee21cddb671_15 (e : Evidence) :
    (review check_6ee21cddb671_15 e = .missing ∨ review check_6ee21cddb671_15 e = .prohibited) ↔
    conflict check_6ee21cddb671_15 e := conflict_iff check_6ee21cddb671_15 e
example : tests check_6ee21cddb671_15 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十五条（节选）　听证会开始时，主持人应当宣布听证人、陈述人名单及听证事项，告知陈述人的权利和义务。
事项发生阶段核对
-/
def check_273e78f1c4f8_25 : Rule :=
  ⟨"听证会开始", .during, "主持人", .duty, "宣布听证人、陈述人名单及听证事项，告知陈述人的权利和义务"⟩
theorem rule_273e78f1c4f8_25 (e : Evidence) :
    (review check_273e78f1c4f8_25 e = .missing ∨ review check_273e78f1c4f8_25 e = .prohibited) ↔
    conflict check_273e78f1c4f8_25 e := conflict_iff check_273e78f1c4f8_25 e
example : tests check_273e78f1c4f8_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十七条（节选）　排水设施发生故障进行抢修或者维护作业时，沿线有关排水户应当服从市政设施管理行政主管部门的统一调度，采取限制排放量、调整排放时间等措施，确保故障及时清除。
事项发生阶段核对
-/
def check_cd6c3d1270a5_27 : Rule :=
  ⟨"排水设施发生故障进行抢修或者维护作业", .during, "沿线有关排水户", .duty, "服从市政设施管理行政主管部门的统一调度，采取限制排放量、调整排放时间等措施，确保故障及时清除"⟩
theorem rule_cd6c3d1270a5_27 (e : Evidence) :
    (review check_cd6c3d1270a5_27 e = .missing ∨ review check_cd6c3d1270a5_27 e = .prohibited) ↔
    conflict check_cd6c3d1270a5_27 e := conflict_iff check_cd6c3d1270a5_27 e
example : tests check_cd6c3d1270a5_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四十四条（节选）　违反本条例规定或者因意外事故等原因造成市政设施损坏的，应当予以修复或者按修复工程造价给予赔偿。
条件与规范方向核对
-/
def check_cd6c3d1270a5_44 : Rule :=
  ⟨"违反本条例规定或者因意外事故等原因造成市政设施损坏", .condition, "", .duty, "予以修复或者按修复工程造价给予赔偿"⟩
theorem rule_cd6c3d1270a5_44 (e : Evidence) :
    (review check_cd6c3d1270a5_44 e = .missing ∨ review check_cd6c3d1270a5_44 e = .prohibited) ↔
    conflict check_cd6c3d1270a5_44 e := conflict_iff check_cd6c3d1270a5_44 e
example : tests check_cd6c3d1270a5_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十八条（节选）　对自愿实行火化的，他人不得干涉。
条件与规范方向核对
-/
def check_f739e30f605d_18 : Rule :=
  ⟨"对自愿实行火化", .condition, "他人", .ban, "干涉"⟩
theorem rule_f739e30f605d_18 (e : Evidence) :
    (review check_f739e30f605d_18 e = .missing ∨ review check_f739e30f605d_18 e = .prohibited) ↔
    conflict check_f739e30f605d_18 e := conflict_iff check_f739e30f605d_18 e
example : tests check_f739e30f605d_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十九条（节选）　需要拆除、迁移建（构）筑物及其他设施或者要求相关权利人采取防护措施的，电力设施建设单位应当与相关权利人达成协议后方可施工，所需费用由电力设施建设单位承担。
条件与规范方向核对
-/
def check_efe8b96558f0_19 : Rule :=
  ⟨"需要拆除、迁移建（构）筑物及其他设施或者要求相关权利人采取防护措施", .condition, "电力设施建设单位", .duty, "与相关权利人达成协议后方可施工，所需费用由电力设施建设单位承担"⟩
theorem rule_efe8b96558f0_19 (e : Evidence) :
    (review check_efe8b96558f0_19 e = .missing ∨ review check_efe8b96558f0_19 e = .prohibited) ↔
    conflict check_efe8b96558f0_19 e := conflict_iff check_efe8b96558f0_19 e
example : tests check_efe8b96558f0_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十八条（节选）　现有电力设施尚未划定保护区的，应当依据本条例划定。
条件与规范方向核对
-/
def check_efe8b96558f0_28 : Rule :=
  ⟨"现有电力设施尚未划定保护区", .condition, "", .duty, "依据本条例划定"⟩
theorem rule_efe8b96558f0_28 (e : Evidence) :
    (review check_efe8b96558f0_28 e = .missing ∨ review check_efe8b96558f0_28 e = .prohibited) ↔
    conflict check_efe8b96558f0_28 e := conflict_iff check_efe8b96558f0_28 e
example : tests check_efe8b96558f0_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第五十条（节选）　违反本条例规定，造成练江流域环境损害或者生态破坏的，应当按照国家规定的要求和范围承担相应的生态环境损害赔偿责任。
条件与规范方向核对
-/
def check_1a86ba00de2b_50 : Rule :=
  ⟨"违反本条例规定，造成练江流域环境损害或者生态破坏", .condition, "", .duty, "按照国家规定的要求和范围承担相应的生态环境损害赔偿责任"⟩
theorem rule_1a86ba00de2b_50 (e : Evidence) :
    (review check_1a86ba00de2b_50 e = .missing ∨ review check_1a86ba00de2b_50 e = .prohibited) ↔
    conflict check_1a86ba00de2b_50 e := conflict_iff check_1a86ba00de2b_50 e
example : tests check_1a86ba00de2b_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
