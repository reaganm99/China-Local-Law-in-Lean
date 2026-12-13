import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第二十九条（节选）　住宅电梯自行检测可以由符合条件的使用单位、维护保养单位或者经核准的检验检测机构进行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff2e9311b668_29 : Rule :=
  ⟨"住宅电梯自行检测", "本分句依上下文确定的适用主体", "", "由符合条件的使用单位、维护保养单位或者经核准的检验检测机构进行", .choice⟩
theorem rule_ff2e9311b668_29 (e : Evidence) :
    review check_ff2e9311b668_29 e = outcome check_ff2e9311b668_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff2e9311b668_29.context = .yes ∧ e.party check_ff2e9311b668_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff2e9311b668_29.action = .yes ∧ qualification check_ff2e9311b668_29 e = .yes :=
  review_iff check_ff2e9311b668_29 e
example : tests check_ff2e9311b668_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十八条（节选）　市、县（区）人民政府应当设立犬只收容留检场所，用于收容、检验、处理流浪犬只和依法没收、暂扣、留检以及养犬人送交的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_325438a1a8eb_28 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "设立犬只收容留检场所，用于收容、检验、处理流浪犬只和依法没收、暂扣、留检以及养犬人送交的犬只", .duty⟩
theorem rule_325438a1a8eb_28 (e : Evidence) :
    review check_325438a1a8eb_28 e = outcome check_325438a1a8eb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_325438a1a8eb_28.context = .yes ∧ e.party check_325438a1a8eb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325438a1a8eb_28.action = .yes ∧ qualification check_325438a1a8eb_28 e = .yes :=
  review_iff check_325438a1a8eb_28 e
example : tests check_325438a1a8eb_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第三十条（节选）　领养人不得出售、遗弃、虐待领养的犬只。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_325438a1a8eb_30 : Rule :=
  ⟨"领养人", "本分句依上下文确定的适用主体", "", "出售、遗弃、虐待领养的犬只", .ban⟩
theorem rule_325438a1a8eb_30 (e : Evidence) :
    review check_325438a1a8eb_30 e = outcome check_325438a1a8eb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_325438a1a8eb_30.context = .yes ∧ e.party check_325438a1a8eb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325438a1a8eb_30.action = .yes ∧ qualification check_325438a1a8eb_30 e = .yes :=
  review_iff check_325438a1a8eb_30 e
example : tests check_325438a1a8eb_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四条（节选）　地方性法规的规范内容应当明确、具体，具有针对性和可执行性；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_979ba8366144_4 : Rule :=
  ⟨"地方性法规的规范内容", "地方性法规的规范内容", "", "明确、具体，具有针对性和可执行性", .duty⟩
theorem rule_979ba8366144_4 (e : Evidence) :
    review check_979ba8366144_4 e = outcome check_979ba8366144_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_979ba8366144_4.context = .yes ∧ e.party check_979ba8366144_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979ba8366144_4.action = .yes ∧ qualification check_979ba8366144_4 e = .yes :=
  review_iff check_979ba8366144_4 e
example : tests check_979ba8366144_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本市行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_979ba8366144_59 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本市行政区域或者有关区域内实施", .choice⟩
theorem rule_979ba8366144_59 (e : Evidence) :
    review check_979ba8366144_59 e = outcome check_979ba8366144_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_979ba8366144_59.context = .yes ∧ e.party check_979ba8366144_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979ba8366144_59.action = .yes ∧ qualification check_979ba8366144_59 e = .yes :=
  review_iff check_979ba8366144_59 e
example : tests check_979ba8366144_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十一条（节选）　建设地下管线工程，地下管线建设单位应当向自然资源和规划部门申请办理规划许可手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_519bd1f33e7f_11 : Rule :=
  ⟨"建设地下管线工程", "地下管线建设单位", "", "向自然资源和规划部门申请办理规划许可手续", .duty⟩
theorem rule_519bd1f33e7f_11 (e : Evidence) :
    review check_519bd1f33e7f_11 e = outcome check_519bd1f33e7f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_519bd1f33e7f_11.context = .yes ∧ e.party check_519bd1f33e7f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_519bd1f33e7f_11.action = .yes ∧ qualification check_519bd1f33e7f_11 e = .yes :=
  review_iff check_519bd1f33e7f_11 e
example : tests check_519bd1f33e7f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十三条（节选）　在大运河文化遗产保护区域内，建设项目的布局、高度、体量、造型、风格和色调，应当与大运河文化遗产的历史风貌和景观环境相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d9eb4f7537e_13 : Rule :=
  ⟨"在大运河文化遗产保护区域内，建设项目的布局、高度、体量、造型、风格和色调，", "本分句依上下文确定的适用主体", "", "与大运河文化遗产的历史风貌和景观环境相协调", .duty⟩
theorem rule_6d9eb4f7537e_13 (e : Evidence) :
    review check_6d9eb4f7537e_13 e = outcome check_6d9eb4f7537e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d9eb4f7537e_13.context = .yes ∧ e.party check_6d9eb4f7537e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d9eb4f7537e_13.action = .yes ∧ qualification check_6d9eb4f7537e_13 e = .yes :=
  review_iff check_6d9eb4f7537e_13 e
example : tests check_6d9eb4f7537e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十一条（节选）　市、县（区）文化主管部门应当利用各类公共文化服务设施，以及大运河沿线景区景点、古镇古村、名人故居等场所，通过举办大运河非物质文化遗产展、大运河文化创意集市、大运河美食嘉年华等文化主题活动，传承弘扬大运河文化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d9eb4f7537e_31 : Rule :=
  ⟨"市、县（区）文化主管部门", "市、县（区）文化主管部门", "", "利用各类公共文化服务设施，以及大运河沿线景区景点、古镇古村、名人故居等场所，通过举办大运河非物质文化遗产展、大运河文化创意集市、大运河美食嘉年华等文化主题活动，传承弘扬大运河文化", .duty⟩
theorem rule_6d9eb4f7537e_31 (e : Evidence) :
    review check_6d9eb4f7537e_31 e = outcome check_6d9eb4f7537e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d9eb4f7537e_31.context = .yes ∧ e.party check_6d9eb4f7537e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d9eb4f7537e_31.action = .yes ∧ qualification check_6d9eb4f7537e_31 e = .yes :=
  review_iff check_6d9eb4f7537e_31 e
example : tests check_6d9eb4f7537e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十七条（节选）　对生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有其他特殊保护价值的湿地，应当根据保护需要申请设立自然保护区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfc91567ae57_17 : Rule :=
  ⟨"对生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有其他特殊保护价值的湿地，", "本分句依上下文确定的适用主体", "", "根据保护需要申请设立自然保护区", .duty⟩
theorem rule_bfc91567ae57_17 (e : Evidence) :
    review check_bfc91567ae57_17 e = outcome check_bfc91567ae57_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfc91567ae57_17.context = .yes ∧ e.party check_bfc91567ae57_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfc91567ae57_17.action = .yes ∧ qualification check_bfc91567ae57_17 e = .yes :=
  review_iff check_bfc91567ae57_17 e
example : tests check_bfc91567ae57_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
