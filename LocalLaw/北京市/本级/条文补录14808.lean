import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第九十条（节选）　市、区人民政府及相关主管部门在执行本条例过程中发现公职人员涉嫌职务违法或者职务犯罪的，应当移送监察机关依法处理。
条件与规范方向核对
-/
def check_6265f046b122_90 : Rule :=
  ⟨"市、区人民政府及相关主管部门在执行本条例过程中发现公职人员涉嫌职务违法或者职务犯罪", .condition, "", .duty, "移送监察机关依法处理"⟩
theorem rule_6265f046b122_90 (e : Evidence) :
    (review check_6265f046b122_90 e = .missing ∨ review check_6265f046b122_90 e = .prohibited) ↔
    conflict check_6265f046b122_90 e := conflict_iff check_6265f046b122_90 e
example : tests check_6265f046b122_90 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十三条（节选）　没有设置非机动车停车设施和停放区域的，车辆停放不得影响道路通行和市容环境秩序。
条件与规范方向核对
-/
def check_3b6d4c5db074_33 : Rule :=
  ⟨"没有设置非机动车停车设施和停放区域", .condition, "车辆停放", .ban, "影响道路通行和市容环境秩序"⟩
theorem rule_3b6d4c5db074_33 (e : Evidence) :
    (review check_3b6d4c5db074_33 e = .missing ∨ review check_3b6d4c5db074_33 e = .prohibited) ↔
    conflict check_3b6d4c5db074_33 e := conflict_iff check_3b6d4c5db074_33 e
example : tests check_3b6d4c5db074_33 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
