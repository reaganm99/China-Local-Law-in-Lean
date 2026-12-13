import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第二十二条（节选）　市人民政府住房城乡建设主管部门会同有关部门共同开展传统村落的退出工作，移出传统村落保护名录的，应当向社会公布。
条件与规范方向核对
-/
def check_67f62a34b363_22 : Rule :=
  ⟨"市人民政府住房城乡建设主管部门会同有关部门共同开展传统村落的退出工作，移出传统村落保护名录", .condition, "", .duty, "向社会公布"⟩
theorem rule_67f62a34b363_22 (e : Evidence) :
    (review check_67f62a34b363_22 e = .missing ∨ review check_67f62a34b363_22 e = .prohibited) ↔
    conflict check_67f62a34b363_22 e := conflict_iff check_67f62a34b363_22 e
example : tests check_67f62a34b363_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十九条（节选）　单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害的，应当依法承担相关法律责任。
条件与规范方向核对
-/
def check_c983fd148268_29 : Rule :=
  ⟨"单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害", .condition, "", .duty, "依法承担相关法律责任"⟩
theorem rule_c983fd148268_29 (e : Evidence) :
    (review check_c983fd148268_29 e = .missing ∨ review check_c983fd148268_29 e = .prohibited) ↔
    conflict check_c983fd148268_29 e := conflict_iff check_c983fd148268_29 e
example : tests check_c983fd148268_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十六条（节选）　与本集体经济组织签订退回原有宅基地协议申请新建住房的，新建住房竣工后一年内应当退还原有宅基地。
条件与规范方向核对
-/
def check_410b59294965_36 : Rule :=
  ⟨"与本集体经济组织签订退回原有宅基地协议申请新建住房", .condition, "新建住房竣工后一年内", .duty, "退还原有宅基地"⟩
theorem rule_410b59294965_36 (e : Evidence) :
    (review check_410b59294965_36 e = .missing ∨ review check_410b59294965_36 e = .prohibited) ↔
    conflict check_410b59294965_36 e := conflict_iff check_410b59294965_36 e
example : tests check_410b59294965_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
