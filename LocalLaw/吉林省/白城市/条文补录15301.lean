import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十四条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当采取综合防治措施，改善卫生环境，消除老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孽生条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b649b4c03e2e_24 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", "市、县（市、区）、乡（镇）人民政府和街道办事处", "", "采取综合防治措施，改善卫生环境，消除老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孽生条件", .duty⟩
theorem rule_b649b4c03e2e_24 (e : Evidence) :
    review check_b649b4c03e2e_24 e = outcome check_b649b4c03e2e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b649b4c03e2e_24.context = .yes ∧ e.party check_b649b4c03e2e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b649b4c03e2e_24.action = .yes ∧ qualification check_b649b4c03e2e_24 e = .yes :=
  review_iff check_b649b4c03e2e_24 e
example : tests check_b649b4c03e2e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十一条（节选）　市、县（市）人民政府公安机关交通管理部门应当在农忙时节、集市日、节假日等重点时段科学调配警力，增加移动警务执勤点，鼓励运用无人机巡查、电子警察抓拍等技术手段强化道路管控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_909a72c6ec99_11 : Rule :=
  ⟨"市、县（市）人民政府公安机关交通管理部门", "市、县（市）人民政府公安机关交通管理部门", "", "在农忙时节、集市日、节假日等重点时段科学调配警力，增加移动警务执勤点，鼓励运用无人机巡查、电子警察抓拍等技术手段强化道路管控", .duty⟩
theorem rule_909a72c6ec99_11 (e : Evidence) :
    review check_909a72c6ec99_11 e = outcome check_909a72c6ec99_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_909a72c6ec99_11.context = .yes ∧ e.party check_909a72c6ec99_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_909a72c6ec99_11.action = .yes ∧ qualification check_909a72c6ec99_11 e = .yes :=
  review_iff check_909a72c6ec99_11 e
example : tests check_909a72c6ec99_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第二十条（节选）　农贸市场开办者应当按照法律、法规规定，设置指定区域，并定期进行检查，发现违法行为及时报告相关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52ca4ea54e95_20 : Rule :=
  ⟨"农贸市场开办者", "本分句依上下文确定的适用主体", "", "按照法律、法规规定，设置指定区域，并定期进行检查，发现违法行为及时报告相关部门", .duty⟩
theorem rule_52ca4ea54e95_20 (e : Evidence) :
    review check_52ca4ea54e95_20 e = outcome check_52ca4ea54e95_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_52ca4ea54e95_20.context = .yes ∧ e.party check_52ca4ea54e95_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52ca4ea54e95_20.action = .yes ∧ qualification check_52ca4ea54e95_20 e = .yes :=
  review_iff check_52ca4ea54e95_20 e
example : tests check_52ca4ea54e95_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第九条（节选）　旅游区开发应当加强对生态环境和生物多样性的保护，进行资源调查和评估，确定资源的特点和价值，明确开发的目标和定位，制定相应的方案和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84e558ed9ea2_9 : Rule :=
  ⟨"旅游区开发", "本分句依上下文确定的适用主体", "", "加强对生态环境和生物多样性的保护，进行资源调查和评估，确定资源的特点和价值，明确开发的目标和定位，制定相应的方案和措施", .duty⟩
theorem rule_84e558ed9ea2_9 (e : Evidence) :
    review check_84e558ed9ea2_9 e = outcome check_84e558ed9ea2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_84e558ed9ea2_9.context = .yes ∧ e.party check_84e558ed9ea2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84e558ed9ea2_9.action = .yes ∧ qualification check_84e558ed9ea2_9 e = .yes :=
  review_iff check_84e558ed9ea2_9 e
example : tests check_84e558ed9ea2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
