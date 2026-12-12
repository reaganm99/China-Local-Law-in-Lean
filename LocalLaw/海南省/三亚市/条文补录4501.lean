import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第七条（节选）　市自然资源和规划主管部门应当会同有关部门，根据国土空间总体规划和中小学校、幼儿园发展布局规划，组织编制中小学校、幼儿园用地布局专项规划，按照生活圈理念和服务半径合理、资源配置有效原则，差异化布局与预留教育设施空间，落实中小学校、幼儿园建设用地需求，明确各中小学校、幼儿园的用地范围、用地面积等内容，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_b5a4d57e07a4_7 : Rule := ⟨"市自然资源和规划主管部门应当会同有关部门，根据国土空间总体规划和中小学校、幼儿园发展布局规划，组织编制中小学校、幼儿园用地布局专项规划，按照生活圈理念和服务半径合理、资源配置有效原则，差异化布局与预留教育设施空间，落实中小学校、幼儿园建设用地需求，明确各中小学校、幼儿园的用地范围、用地面积等内容，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_b5a4d57e07a4_7 (e : Evidence) : review check_b5a4d57e07a4_7 e = .met ↔ inOrder check_b5a4d57e07a4_7 e :=
  ordered_iff check_b5a4d57e07a4_7 e
example : tests check_b5a4d57e07a4_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十二条（节选）　中小学校、幼儿园因停办、扩建、合并、分立、搬迁等需要对原建设用地进行调整的，由教育主管部门会同自然资源和规划、发展改革、财政等部门，根据优化教育资源配置的原则提出调整方案，报有批准权的人民政府批准后实施。
报批后单项程序核对
-/
def check_b5a4d57e07a4_12 : Rule := ⟨"中小学校、幼儿园因停办、扩建、合并、分立、搬迁等需要对原建设用地进行调整的，由教育主管部门会同自然资源和规划、发展改革、财政等部门，根据优化教育资源配置的原则提出调整方案，", "报", "有批准权的人民政府", .approval, .implement, none⟩
theorem rule_b5a4d57e07a4_12 (e : Evidence) : review check_b5a4d57e07a4_12 e = .met ↔ inOrder check_b5a4d57e07a4_12 e :=
  ordered_iff check_b5a4d57e07a4_12 e
example : tests check_b5a4d57e07a4_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二十五条（节选）　市旅游文化主管部门会同市自然资源和规划、住房和城乡建设等部门及崖州区人民政府，在保持历史文化名镇、名村历史风貌和整体风格的前提下，制定历史文化名镇、名村保护性开发利用方案，统筹大小洞天风景区、南山文化旅游区及本地乡村旅游等资源，发展历史文化名镇、名村文化旅游等产业，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_f3a2a7d50f39_25 : Rule := ⟨"市旅游文化主管部门会同市自然资源和规划、住房和城乡建设等部门及崖州区人民政府，在保持历史文化名镇、名村历史风貌和整体风格的前提下，制定历史文化名镇、名村保护性开发利用方案，统筹大小洞天风景区、南山文化旅游区及本地乡村旅游等资源，发展历史文化名镇、名村文化旅游等产业，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_f3a2a7d50f39_25 (e : Evidence) : review check_f3a2a7d50f39_25 e = .met ↔ inOrder check_f3a2a7d50f39_25 e :=
  ordered_iff check_f3a2a7d50f39_25 e
example : tests check_f3a2a7d50f39_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
