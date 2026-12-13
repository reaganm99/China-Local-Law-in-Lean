import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十一条（节选）　倡导下列文明健康生活方式：（一）文明就餐，合理消费，使用公筷、公勺；（二）低碳生活，节约水、电、气等资源，分类投放生活垃圾；（三）绿色出行，优先选择乘坐、使用公共交通工具，乘坐公共交通工具主动为老、幼、病、残、孕乘客让座；（四）移风易俗，文明节俭操办婚丧喜庆事宜，以献花、植树、网上祭奠以及清扫墓碑、诵读祭文等方式开展文明祭祀；（五）保护生态环境，保护野生动植物，自觉参加植树造林、护林防火、养绿护绿等活动；（六）其他有益于自然、社会、家庭和谐发展的行为。
按项核对政策支持
-/
def check_70fe7d2fcdf7_11 : Rule :=
  ⟨"倡导下列文明健康生活方式：", .support, ["文明就餐，合理消费，使用公筷、公勺", "低碳生活，节约水、电、气等资源，分类投放生活垃圾", "绿色出行，优先选择乘坐、使用公共交通工具，乘坐公共交通工具主动为老、幼、病、残、孕乘客让座", "移风易俗，文明节俭操办婚丧喜庆事宜，以献花、植树、网上祭奠以及清扫墓碑、诵读祭文等方式开展文明祭祀", "保护生态环境，保护野生动植物，自觉参加植树造林、护林防火、养绿护绿等活动", "其他有益于自然、社会、家庭和谐发展的行为"]⟩
theorem rule_70fe7d2fcdf7_11 (i : Nat) (e : Evidence) :
    review check_70fe7d2fcdf7_11 i e = positive check_70fe7d2fcdf7_11.mode ↔
    e.scope check_70fe7d2fcdf7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70fe7d2fcdf7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70fe7d2fcdf7_11 i e
example : tests check_70fe7d2fcdf7_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
