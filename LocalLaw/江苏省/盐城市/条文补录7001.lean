import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第八条（节选）　依法保障经营主体在经济活动中的权利平等、机会平等、规则平等，在制定市场准入和退出、产业发展、招商引资、招标投标、政府采购、资质标准、监管执法等涉及经营主体经济活动的地方性法规、规章、规范性文件以及具体政策措施时，应当进行公平竞争审查，保障经营主体公平参与市场竞争。
事项发生阶段核对
-/
def check_6933ba02e798_8 : Rule :=
  ⟨"依法保障经营主体在经济活动中的权利平等、机会平等、规则平等，在制定市场准入和退出、产业发展、招商引资、招标投标、政府采购、资质标准、监管执法等涉及经营主体经济活动的地方性法规、规章、规范性文件以及具体政策措施", .during, "", .duty, "进行公平竞争审查，保障经营主体公平参与市场竞争"⟩
theorem rule_6933ba02e798_8 (e : Evidence) :
    (review check_6933ba02e798_8 e = .missing ∨ review check_6933ba02e798_8 e = .prohibited) ↔
    conflict check_6933ba02e798_8 e := conflict_iff check_6933ba02e798_8 e
example : tests check_6933ba02e798_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十五条（节选）　未设置停放地点的，非机动车停放不得妨碍其他车辆和行人通行。
条件与规范方向核对
-/
def check_03b784ddc9c4_35 : Rule :=
  ⟨"未设置停放地点", .condition, "非机动车停放", .ban, "妨碍其他车辆和行人通行"⟩
theorem rule_03b784ddc9c4_35 (e : Evidence) :
    (review check_03b784ddc9c4_35 e = .missing ∨ review check_03b784ddc9c4_35 e = .prohibited) ↔
    conflict check_03b784ddc9c4_35 e := conflict_iff check_03b784ddc9c4_35 e
example : tests check_03b784ddc9c4_35 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十七条（节选）　地方性法规施行满两年的，法规规定的市有关主管部门或者单位应当向常务委员会书面报告法规实施情况。
条件与规范方向核对
-/
def check_3cc0e546483a_67 : Rule :=
  ⟨"地方性法规施行满两年", .condition, "法规规定的市有关主管部门或者单位", .duty, "向常务委员会书面报告法规实施情况"⟩
theorem rule_3cc0e546483a_67 (e : Evidence) :
    (review check_3cc0e546483a_67 e = .missing ∨ review check_3cc0e546483a_67 e = .prohibited) ↔
    conflict check_3cc0e546483a_67 e := conflict_iff check_3cc0e546483a_67 e
example : tests check_3cc0e546483a_67 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
