import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第七条（节选）　景德镇陶瓷协会为“景德镇制”地理标志证明商标注册人，应当发挥行业服务、行业管理、行业协调、行业维权的作用，推动“景德镇制”陶瓷品牌建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efecfacbb795_7 : Rule :=
  ⟨"景德镇陶瓷协会为“景德镇制”地理标志证明商标注册人，", "本分句依上下文确定的适用主体", "", "发挥行业服务、行业管理、行业协调、行业维权的作用，推动“景德镇制”陶瓷品牌建设", .duty⟩
theorem rule_efecfacbb795_7 (e : Evidence) :
    review check_efecfacbb795_7 e = outcome check_efecfacbb795_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_efecfacbb795_7.context = .yes ∧ e.party check_efecfacbb795_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efecfacbb795_7.action = .yes ∧ qualification check_efecfacbb795_7 e = .yes :=
  review_iff check_efecfacbb795_7 e
example : tests check_efecfacbb795_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二十条（节选）　遇有管线突发事故急需挖掘道路的，地下管线权属单位可以先行施工，做好记录，并在二十四小时内到县级以上人民政府公安交通管理部门和市政工程行政主管部门补办相关手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb9c55c4cc90_20 : Rule :=
  ⟨"遇有管线突发事故急需挖掘道路的", "地下管线权属单位", "", "先行施工，做好记录，并在二十四小时内到县级以上人民政府公安交通管理部门和市政工程行政主管部门补办相关手续", .choice⟩
theorem rule_cb9c55c4cc90_20 (e : Evidence) :
    review check_cb9c55c4cc90_20 e = outcome check_cb9c55c4cc90_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb9c55c4cc90_20.context = .yes ∧ e.party check_cb9c55c4cc90_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb9c55c4cc90_20.action = .yes ∧ qualification check_cb9c55c4cc90_20 e = .yes :=
  review_iff check_cb9c55c4cc90_20 e
example : tests check_cb9c55c4cc90_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第四十一条（节选）　建设单位确需进行以上活动的，应当在施工前会同施工单位制定综合管廊保护方案，并书面征求综合管廊运营单位意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb9c55c4cc90_41 : Rule :=
  ⟨"建设单位确需进行以上活动的，", "本分句依上下文确定的适用主体", "", "在施工前会同施工单位制定综合管廊保护方案，并书面征求综合管廊运营单位意见", .duty⟩
theorem rule_cb9c55c4cc90_41 (e : Evidence) :
    review check_cb9c55c4cc90_41 e = outcome check_cb9c55c4cc90_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb9c55c4cc90_41.context = .yes ∧ e.party check_cb9c55c4cc90_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb9c55c4cc90_41.action = .yes ∧ qualification check_cb9c55c4cc90_41 e = .yes :=
  review_iff check_cb9c55c4cc90_41 e
example : tests check_cb9c55c4cc90_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十七条（节选）　前两款规定的建设项目，由建设单位依照法律法规有关规定办理审批手续，办理审批手续时所提交的文件和资料应当包括城市山体保护和修复治理方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a0ac92ed24_17 : Rule :=
  ⟨"前两款规定的建设项目，由建设单位依照法律法规有关规定办理审批手续", "办理审批手续时所提交的文件和资料", "", "包括城市山体保护和修复治理方案", .duty⟩
theorem rule_01a0ac92ed24_17 (e : Evidence) :
    review check_01a0ac92ed24_17 e = outcome check_01a0ac92ed24_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a0ac92ed24_17.context = .yes ∧ e.party check_01a0ac92ed24_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a0ac92ed24_17.action = .yes ∧ qualification check_01a0ac92ed24_17 e = .yes :=
  review_iff check_01a0ac92ed24_17 e
example : tests check_01a0ac92ed24_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
