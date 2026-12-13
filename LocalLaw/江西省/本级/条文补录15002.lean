import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十五条（节选）　三清山管委会根据森林资源保护、生态恢复和森林防火的需要，可以对重要景区、景点实行临时性封闭，并予以公告。
选项中的两项关联记录
-/
def check_ecad950d4b36_15 : Rule :=
  ⟨"三清山管委会根据森林资源保护、生态恢复和森林防火的需要，可以对重要景区、景点实行临时性封闭，并予以公告。", .option, "对重要景区、景点实行临时性封闭", "予以公告"⟩
theorem rule_ecad950d4b36_15 (e : Evidence)
    (hs : e.scope check_ecad950d4b36_15.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_ecad950d4b36_15 e = .optionTaken ↔
      e.recorded check_ecad950d4b36_15.first = .yes ∧ e.recorded check_ecad950d4b36_15.second = .yes :=
  complete_iff check_ecad950d4b36_15 e hs hm
example : tests check_ecad950d4b36_15 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
