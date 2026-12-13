import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十二条（节选）　中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费项目，国家和省规定予以减免的，应当减免；
条件与规范方向核对
-/
def check_8fee1b776d0f_22 : Rule :=
  ⟨"中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费项目，国家和省规定予以减免", .condition, "", .duty, "减免"⟩
theorem rule_8fee1b776d0f_22 (e : Evidence) :
    (review check_8fee1b776d0f_22 e = .missing ∨ review check_8fee1b776d0f_22 e = .prohibited) ↔
    conflict check_8fee1b776d0f_22 e := conflict_iff check_8fee1b776d0f_22 e
example : tests check_8fee1b776d0f_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十五条（节选）　无法实施原址保护，需要迁移异地保护的，应当报市文物行政主管部门审查，经市人民政府批准后实施。
条件与规范方向核对
-/
def check_0f896e9abd33_25 : Rule :=
  ⟨"无法实施原址保护，需要迁移异地保护", .condition, "", .duty, "报市文物行政主管部门审查，经市人民政府批准后实施"⟩
theorem rule_0f896e9abd33_25 (e : Evidence) :
    (review check_0f896e9abd33_25 e = .missing ∨ review check_0f896e9abd33_25 e = .prohibited) ↔
    conflict check_0f896e9abd33_25 e := conflict_iff check_0f896e9abd33_25 e
example : tests check_0f896e9abd33_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
