import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第十条（节选）　妇女联合会应当健全家庭暴力维权服务网络,通过电话维权服务热线、在线维权服务平台、维权服务站等,及时受理家庭暴力的投诉、举报,提供预防和制止家庭暴力法律法规宣传、政策咨询、纠纷调解等服务,以及为遭受家庭暴力的受害者提供心理辅导等帮助。
整句前提与履行义务
-/
def check_12ca3594e2e8_10 : Rule :=
  ⟨"妇女联合会", "妇女联合会", "", "健全家庭暴力维权服务网络,通过电话维权服务热线、在线维权服务平台、维权服务站等,及时受理家庭暴力的投诉、举报,提供预防和制止家庭暴力法律法规宣传、政策咨询、纠纷调解等服务,以及为遭受家庭暴力的受害者提供心理辅导等帮助", .duty⟩
theorem rule_12ca3594e2e8_10 (e : Evidence) :
    review check_12ca3594e2e8_10 e = outcome check_12ca3594e2e8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_10.context = .yes ∧ e.party check_12ca3594e2e8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_10.action = .yes ∧ qualification check_12ca3594e2e8_10 e = .yes :=
  review_iff check_12ca3594e2e8_10 e
example : tests check_12ca3594e2e8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体应当通过新闻报道、公益广告、专题节目等形式,开展家庭美德、预防和制止家庭暴力的公益宣传,加强对家庭暴力的舆论监督。
整句前提与履行义务
-/
def check_12ca3594e2e8_13 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "通过新闻报道、公益广告、专题节目等形式,开展家庭美德、预防和制止家庭暴力的公益宣传,加强对家庭暴力的舆论监督", .duty⟩
theorem rule_12ca3594e2e8_13 (e : Evidence) :
    review check_12ca3594e2e8_13 e = outcome check_12ca3594e2e8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_13.context = .yes ∧ e.party check_12ca3594e2e8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_13.action = .yes ∧ qualification check_12ca3594e2e8_13 e = .yes :=
  review_iff check_12ca3594e2e8_13 e
example : tests check_12ca3594e2e8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十五条（节选）　市和区（县、市）人民政府负责妇女儿童工作的机构应当协调公安、民政、司法行政、卫生健康、人民法院、人民检察院、妇女联合会等单位建立预防和制止家庭暴力数字化工作流程,制定家庭暴力案件受理转介、快速处置、信息统计、评估分析、跟进查访等制度,实现数据互通和信息共享。
整句前提与履行义务
-/
def check_12ca3594e2e8_25 : Rule :=
  ⟨"市和区（县、市）人民政府负责妇女儿童工作的机构", "市和区（县、市）人民政府负责妇女儿童工作的机构", "", "协调公安、民政、司法行政、卫生健康、人民法院、人民检察院、妇女联合会等单位建立预防和制止家庭暴力数字化工作流程,制定家庭暴力案件受理转介、快速处置、信息统计、评估分析、跟进查访等制度,实现数据互通和信息共享", .duty⟩
theorem rule_12ca3594e2e8_25 (e : Evidence) :
    review check_12ca3594e2e8_25 e = outcome check_12ca3594e2e8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_25.context = .yes ∧ e.party check_12ca3594e2e8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_25.action = .yes ∧ qualification check_12ca3594e2e8_25 e = .yes :=
  review_iff check_12ca3594e2e8_25 e
example : tests check_12ca3594e2e8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
