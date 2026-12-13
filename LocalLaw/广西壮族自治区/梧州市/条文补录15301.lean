import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十五条（节选）　文化主管部门发现濒临消失或者毁损的六堡茶文化资源，应当会同有关部门及时采取抢救性保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679791455ea8_15 : Rule :=
  ⟨"文化主管部门发现濒临消失或者毁损的六堡茶文化资源，", "本分句依上下文确定的适用主体", "", "会同有关部门及时采取抢救性保护措施", .duty⟩
theorem rule_679791455ea8_15 (e : Evidence) :
    review check_679791455ea8_15 e = outcome check_679791455ea8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_679791455ea8_15.context = .yes ∧ e.party check_679791455ea8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679791455ea8_15.action = .yes ∧ qualification check_679791455ea8_15 e = .yes :=
  review_iff check_679791455ea8_15 e
example : tests check_679791455ea8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十二条（节选）　市、县（市、区）人民政府文化和旅游、体育、新闻出版等部门应当会同科协、文联等单位健全公共文化体育服务体系，弘扬中华优秀传统文化，按照规定向公众免费或者优惠开放图书馆、博物馆、文化馆（站）、科技馆、美术馆、纪念馆、体育场馆等公共文化体育设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e87e22ea954_12 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游、体育、新闻出版等部门", "市、县（市、区）人民政府文化和旅游、体育、新闻出版等部门", "", "会同科协、文联等单位健全公共文化体育服务体系，弘扬中华优秀传统文化，按照规定向公众免费或者优惠开放图书馆、博物馆、文化馆（站）、科技馆、美术馆、纪念馆、体育场馆等公共文化体育设施", .duty⟩
theorem rule_1e87e22ea954_12 (e : Evidence) :
    review check_1e87e22ea954_12 e = outcome check_1e87e22ea954_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e87e22ea954_12.context = .yes ∧ e.party check_1e87e22ea954_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e87e22ea954_12.action = .yes ∧ qualification check_1e87e22ea954_12 e = .yes :=
  review_iff check_1e87e22ea954_12 e
example : tests check_1e87e22ea954_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十二条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当组织普查当地文化旅游资源，提升历史文化街区、历史文化名镇名村的旅游功能，加强岭南历史文化遗址遗迹的依法保护和活化利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45404e6a94eb_12 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游主管部门", "市、县（市、区）人民政府文化和旅游主管部门", "", "组织普查当地文化旅游资源，提升历史文化街区、历史文化名镇名村的旅游功能，加强岭南历史文化遗址遗迹的依法保护和活化利用", .duty⟩
theorem rule_45404e6a94eb_12 (e : Evidence) :
    review check_45404e6a94eb_12 e = outcome check_45404e6a94eb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_45404e6a94eb_12.context = .yes ∧ e.party check_45404e6a94eb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45404e6a94eb_12.action = .yes ∧ qualification check_45404e6a94eb_12 e = .yes :=
  review_iff check_45404e6a94eb_12 e
example : tests check_45404e6a94eb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十九条（节选）　市、县（市、区）人民政府应当结合当地中医药健康养生文化，推动康养旅游发展，加快康养小城、康养小镇、康养小区建设，开发休闲观光、中医养生、运动康体等康养旅游项目，推动康养产业与文化旅游融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45404e6a94eb_19 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "结合当地中医药健康养生文化，推动康养旅游发展，加快康养小城、康养小镇、康养小区建设，开发休闲观光、中医养生、运动康体等康养旅游项目，推动康养产业与文化旅游融合发展", .duty⟩
theorem rule_45404e6a94eb_19 (e : Evidence) :
    review check_45404e6a94eb_19 e = outcome check_45404e6a94eb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_45404e6a94eb_19.context = .yes ∧ e.party check_45404e6a94eb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45404e6a94eb_19.action = .yes ∧ qualification check_45404e6a94eb_19 e = .yes :=
  review_iff check_45404e6a94eb_19 e
example : tests check_45404e6a94eb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第三十二条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同公安、发展改革、交通运输、市场监督管理、城市管理等部门，建立健全文化旅游综合协调、执法信息共享、投诉快速反应等监管机制，依法查处违法行为，规范文化旅游市场管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45404e6a94eb_32 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游主管部门", "市、县（市、区）人民政府文化和旅游主管部门", "", "会同公安、发展改革、交通运输、市场监督管理、城市管理等部门，建立健全文化旅游综合协调、执法信息共享、投诉快速反应等监管机制，依法查处违法行为，规范文化旅游市场管理", .duty⟩
theorem rule_45404e6a94eb_32 (e : Evidence) :
    review check_45404e6a94eb_32 e = outcome check_45404e6a94eb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_45404e6a94eb_32.context = .yes ∧ e.party check_45404e6a94eb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45404e6a94eb_32.action = .yes ∧ qualification check_45404e6a94eb_32 e = .yes :=
  review_iff check_45404e6a94eb_32 e
example : tests check_45404e6a94eb_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
