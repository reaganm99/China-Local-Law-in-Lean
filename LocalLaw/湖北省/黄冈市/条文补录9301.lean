import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十六条（节选）　市和县(市、区)人民政府及其有关工作部门应当科学规划、合理布局，建设完善下列公共设施，保障文明行为促进工作的实施:（一）公共交通站台、站点配套设施和交通标志标线等交通设施;（二）人行横道、过街天桥、地下通道、停车泊位、绿化、照明等市政设施;（三）公共厕所、生活垃圾分类处置和污水收集处理设施、垃圾中转站等环卫设施;（四）盲道、缘石坡道等无障碍设施;（五）体育场（馆）、图书馆、影剧院、博物馆等公共文化设施；（六）广告栏、宣传栏、电子显示屏等宣传设施；（七）其他与文明行为促进工作有关的设施。
按项核对办理要求
-/
def check_32969c8180e7_26 : Rule :=
  ⟨"市和县(市、区)人民政府及其有关工作部门应当科学规划、合理布局，建设完善下列公共设施，保障文明行为促进工作的实施:", .duty, ["公共交通站台、站点配套设施和交通标志标线等交通设施", "人行横道、过街天桥、地下通道、停车泊位、绿化、照明等市政设施", "公共厕所、生活垃圾分类处置和污水收集处理设施、垃圾中转站等环卫设施", "盲道、缘石坡道等无障碍设施", "体育场（馆）、图书馆、影剧院、博物馆等公共文化设施", "广告栏、宣传栏、电子显示屏等宣传设施", "其他与文明行为促进工作有关的设施"]⟩
theorem rule_32969c8180e7_26 (i : Nat) (e : Evidence) :
    review check_32969c8180e7_26 i e = positive check_32969c8180e7_26.mode ↔
    e.scope check_32969c8180e7_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32969c8180e7_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32969c8180e7_26 i e
example : tests check_32969c8180e7_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十条（节选）　革命遗址遗迹的日常管理维护，按照下列规定确定管护责任人：（一）革命遗址遗迹所依存的建筑物、构筑物为国有的，其法定代表人或者使用人为管护责任人；（二）革命遗址遗迹所依存的建筑物、构筑物为集体所有的，其所在地村（居）民委员会或者使用人为管护责任人；（三）革命遗址遗迹所依存的建筑物、构筑物为共有的，其共有人或者使用人为管护责任人；（四）革命遗址遗迹所依存的建筑物、构筑物为个人所有的，其所有人或者使用人为管护责任人；（五）革命遗址遗迹所有人或者使用人不明确的，由所在地县（市、区）人民政府指定管护责任人。
按项核对办理规定
-/
def check_4b8fcd4debff_20 : Rule :=
  ⟨"革命遗址遗迹的日常管理维护，按照下列规定确定管护责任人：", .standard, ["革命遗址遗迹所依存的建筑物、构筑物为国有的，其法定代表人或者使用人为管护责任人", "革命遗址遗迹所依存的建筑物、构筑物为集体所有的，其所在地村（居）民委员会或者使用人为管护责任人", "革命遗址遗迹所依存的建筑物、构筑物为共有的，其共有人或者使用人为管护责任人", "革命遗址遗迹所依存的建筑物、构筑物为个人所有的，其所有人或者使用人为管护责任人", "革命遗址遗迹所有人或者使用人不明确的，由所在地县（市、区）人民政府指定管护责任人"]⟩
theorem rule_4b8fcd4debff_20 (i : Nat) (e : Evidence) :
    review check_4b8fcd4debff_20 i e = positive check_4b8fcd4debff_20.mode ↔
    e.scope check_4b8fcd4debff_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b8fcd4debff_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b8fcd4debff_20 i e
example : tests check_4b8fcd4debff_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
