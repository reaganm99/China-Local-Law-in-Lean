import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十四条（节选）　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他有效措施，防止排放恶臭气体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b13ea9cd0e2_24 : Rule :=
  ⟨"企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理的防护距离，并安装净化装置或者采取其他有效措施，防止排放恶臭气体", .duty⟩
theorem rule_4b13ea9cd0e2_24 (e : Evidence) :
    review check_4b13ea9cd0e2_24 e = outcome check_4b13ea9cd0e2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b13ea9cd0e2_24.context = .yes ∧ e.party check_4b13ea9cd0e2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b13ea9cd0e2_24.action = .yes ∧ qualification check_4b13ea9cd0e2_24 e = .yes :=
  review_iff check_4b13ea9cd0e2_24 e
example : tests check_4b13ea9cd0e2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第九条（节选）　生活垃圾处理应当运用先进技术，综合采取资源化利用、无害化焚烧、生化处理等方式，逐步降低生活垃圾卫生填埋比例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3e9e3a88205_9 : Rule :=
  ⟨"生活垃圾处理", "生活垃圾处理", "", "运用先进技术，综合采取资源化利用、无害化焚烧、生化处理等方式，逐步降低生活垃圾卫生填埋比例", .duty⟩
theorem rule_b3e9e3a88205_9 (e : Evidence) :
    review check_b3e9e3a88205_9 e = outcome check_b3e9e3a88205_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e9e3a88205_9.context = .yes ∧ e.party check_b3e9e3a88205_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e9e3a88205_9.action = .yes ∧ qualification check_b3e9e3a88205_9 e = .yes :=
  review_iff check_b3e9e3a88205_9 e
example : tests check_b3e9e3a88205_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
