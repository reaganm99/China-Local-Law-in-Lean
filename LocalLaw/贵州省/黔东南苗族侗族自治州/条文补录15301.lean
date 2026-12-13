import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十条（节选）　渔业主管部门应当定期对本行政区域内的渔业资源进行调查、监测、评估，加强㵲阳河流域珍稀特有鱼类保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1b3fc336a1_30 : Rule :=
  ⟨"渔业主管部门", "渔业主管部门", "定期", "对本行政区域内的渔业资源进行调查、监测、评估，加强㵲阳河流域珍稀特有鱼类保护", .duty⟩
theorem rule_5a1b3fc336a1_30 (e : Evidence) :
    review check_5a1b3fc336a1_30 e = outcome check_5a1b3fc336a1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_30.context = .yes ∧ e.party check_5a1b3fc336a1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_30.action = .yes ∧ qualification check_5a1b3fc336a1_30 e = .yes :=
  review_iff check_5a1b3fc336a1_30 e
example : tests check_5a1b3fc336a1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十一条（节选）　州、流域内县级人民政府应当对体现㵲阳河沿线人民治水、用水、亲水的水文化历史遗产进行挖掘、整理、抢救、保护，加强㵲阳河水文化宣传与资源合理开发，发掘、传承并展示㵲阳河历史文化遗产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1b3fc336a1_31 : Rule :=
  ⟨"州、流域内县级人民政府", "州、流域内县级人民政府", "", "对体现㵲阳河沿线人民治水、用水、亲水的水文化历史遗产进行挖掘、整理、抢救、保护，加强㵲阳河水文化宣传与资源合理开发，发掘、传承并展示㵲阳河历史文化遗产", .duty⟩
theorem rule_5a1b3fc336a1_31 (e : Evidence) :
    review check_5a1b3fc336a1_31 e = outcome check_5a1b3fc336a1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_31.context = .yes ∧ e.party check_5a1b3fc336a1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_31.action = .yes ∧ qualification check_5a1b3fc336a1_31 e = .yes :=
  review_iff check_5a1b3fc336a1_31 e
example : tests check_5a1b3fc336a1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十四条（节选）　穿越饮用水水源保护区的道路应当配备安保设施和警示标识，明确禁行和限行的交通工具类型。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1b3fc336a1_34 : Rule :=
  ⟨"穿越饮用水水源保护区的道路", "穿越饮用水水源保护区的道路", "", "配备安保设施和警示标识，明确禁行和限行的交通工具类型", .duty⟩
theorem rule_5a1b3fc336a1_34 (e : Evidence) :
    review check_5a1b3fc336a1_34 e = outcome check_5a1b3fc336a1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_34.context = .yes ∧ e.party check_5a1b3fc336a1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_34.action = .yes ∧ qualification check_5a1b3fc336a1_34 e = .yes :=
  review_iff check_5a1b3fc336a1_34 e
example : tests check_5a1b3fc336a1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十八条（节选）　单位和个人设置的废弃物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1b3fc336a1_38 : Rule :=
  ⟨"单位和个人设置的废弃物储存、处理设施或者场所，", "本分句依上下文确定的适用主体", "", "采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染", .duty⟩
theorem rule_5a1b3fc336a1_38 (e : Evidence) :
    review check_5a1b3fc336a1_38 e = outcome check_5a1b3fc336a1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_38.context = .yes ∧ e.party check_5a1b3fc336a1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_38.action = .yes ∧ qualification check_5a1b3fc336a1_38 e = .yes :=
  review_iff check_5a1b3fc336a1_38 e
example : tests check_5a1b3fc336a1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十五条（节选）　州、流域内县级人民政府及其相关行政主管部门应当指导㵲阳河流域内的农业生产者科学种植、养殖，科学合理施用农药、化肥等农业投入品，防止农业生产化学污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1b3fc336a1_45 : Rule :=
  ⟨"州、流域内县级人民政府及其相关行政主管部门", "州、流域内县级人民政府及其相关行政主管部门", "", "指导㵲阳河流域内的农业生产者科学种植、养殖，科学合理施用农药、化肥等农业投入品，防止农业生产化学污染", .duty⟩
theorem rule_5a1b3fc336a1_45 (e : Evidence) :
    review check_5a1b3fc336a1_45 e = outcome check_5a1b3fc336a1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_45.context = .yes ∧ e.party check_5a1b3fc336a1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_45.action = .yes ∧ qualification check_5a1b3fc336a1_45 e = .yes :=
  review_iff check_5a1b3fc336a1_45 e
example : tests check_5a1b3fc336a1_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十三条（节选）　每年四月为自治州乡村清洁活动月，各级人民政府及其有关部门、村（居）民委员会应当广泛开展爱国卫生运动、乡村清洁公益活动，动员、引导单位和个人积极参与义务大扫除、清洁志愿者等活动，提高清洁卫生意识和环境卫生公德意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b92b0c33d88_33 : Rule :=
  ⟨"每年四月为自治州乡村清洁活动月", "各级人民政府及其有关部门、村（居）民委员会", "", "广泛开展爱国卫生运动、乡村清洁公益活动，动员、引导单位和个人积极参与义务大扫除、清洁志愿者等活动，提高清洁卫生意识和环境卫生公德意识", .duty⟩
theorem rule_1b92b0c33d88_33 (e : Evidence) :
    review check_1b92b0c33d88_33 e = outcome check_1b92b0c33d88_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_33.context = .yes ∧ e.party check_1b92b0c33d88_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_33.action = .yes ∧ qualification check_1b92b0c33d88_33 e = .yes :=
  review_iff check_1b92b0c33d88_33 e
example : tests check_1b92b0c33d88_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
