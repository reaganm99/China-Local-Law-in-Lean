import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十条（节选）　生活垃圾分类运输应当避让道路交通高峰时段，分类运输车辆应当采取密闭、覆盖、清洗等措施保持车容整洁，
办理要求中的列举方式核对
-/
def check_6677b34f8a8a_30 : Rule :=
  ⟨"生活垃圾分类运输应当避让道路交通高峰时段，分类运输车辆应当采取", ["密闭", "覆盖", "清洗"], "措施", "保持车容整洁"⟩
theorem rule_6677b34f8a8a_30 (e : Evidence) :
    review check_6677b34f8a8a_30 e = .listed ↔ matched check_6677b34f8a8a_30 e :=
  listed_iff check_6677b34f8a8a_30 e
example : tests check_6677b34f8a8a_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
