import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第五条（节选）　乡镇人民政府、街道办事处配合做好辖区内校外托管机构的日常巡查，发现问题及时报告县级人民政府相关职能部门，相关职能部门应当及时反馈核查处理情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_058ec2872ee9_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处配合做好辖区内校外托管机构的日常巡查，发现问题及时报告县级人民政府相关职能部门", "相关职能部门", "及时", "反馈核查处理情况", .duty⟩
theorem rule_058ec2872ee9_5 (e : Evidence) :
    review check_058ec2872ee9_5 e = outcome check_058ec2872ee9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_058ec2872ee9_5.context = .yes ∧ e.party check_058ec2872ee9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_058ec2872ee9_5.action = .yes ∧ qualification check_058ec2872ee9_5 e = .yes :=
  review_iff check_058ec2872ee9_5 e
example : tests check_058ec2872ee9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十一条（节选）　开办校外托管机构，应当依法取得经营场所消防验收或者备案抽查合格手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_058ec2872ee9_11 : Rule :=
  ⟨"开办校外托管机构，", "本分句依上下文确定的适用主体", "依法", "取得经营场所消防验收或者备案抽查合格手续", .duty⟩
theorem rule_058ec2872ee9_11 (e : Evidence) :
    review check_058ec2872ee9_11 e = outcome check_058ec2872ee9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_058ec2872ee9_11.context = .yes ∧ e.party check_058ec2872ee9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_058ec2872ee9_11.action = .yes ∧ qualification check_058ec2872ee9_11 e = .yes :=
  review_iff check_058ec2872ee9_11 e
example : tests check_058ec2872ee9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十八条（节选）　农业农村主管部门还应当没收禁用的农药。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8afa5423811a_38 : Rule :=
  ⟨"农业农村主管部门还", "本分句依上下文确定的适用主体", "", "没收禁用的农药", .duty⟩
theorem rule_8afa5423811a_38 (e : Evidence) :
    review check_8afa5423811a_38 e = outcome check_8afa5423811a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_38.context = .yes ∧ e.party check_8afa5423811a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_38.action = .yes ∧ qualification check_8afa5423811a_38 e = .yes :=
  review_iff check_8afa5423811a_38 e
example : tests check_8afa5423811a_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第八条（节选）　自治州和相关的县级人民政府有关部门应当加强对水书文化历史文物发掘、抢救和保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73beec086c2f_8 : Rule :=
  ⟨"自治州和相关的县级人民政府有关部门", "自治州和相关的县级人民政府有关部门", "", "加强对水书文化历史文物发掘、抢救和保护工作", .duty⟩
theorem rule_73beec086c2f_8 (e : Evidence) :
    review check_73beec086c2f_8 e = outcome check_73beec086c2f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_8.context = .yes ∧ e.party check_73beec086c2f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_8.action = .yes ∧ qualification check_73beec086c2f_8 e = .yes :=
  review_iff check_73beec086c2f_8 e
example : tests check_73beec086c2f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十条（节选）　自治州和相关的县级人民政府有关馆藏单位，应当加强对散存民间的水书文献典籍及具有代表性的水书文化介质实物载体征集、抢救和保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73beec086c2f_10 : Rule :=
  ⟨"自治州和相关的县级人民政府有关馆藏单位，", "本分句依上下文确定的适用主体", "", "加强对散存民间的水书文献典籍及具有代表性的水书文化介质实物载体征集、抢救和保护", .duty⟩
theorem rule_73beec086c2f_10 (e : Evidence) :
    review check_73beec086c2f_10 e = outcome check_73beec086c2f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_10.context = .yes ∧ e.party check_73beec086c2f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_10.action = .yes ∧ qualification check_73beec086c2f_10 e = .yes :=
  review_iff check_73beec086c2f_10 e
example : tests check_73beec086c2f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十五条（节选）　涟江流域内县级以上人民政府有关部门应当保护涟江流域生物多样性，促进生物良性循环。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_045539edf29e_25 : Rule :=
  ⟨"涟江流域内县级以上人民政府有关部门", "涟江流域内县级以上人民政府有关部门", "", "保护涟江流域生物多样性，促进生物良性循环", .duty⟩
theorem rule_045539edf29e_25 (e : Evidence) :
    review check_045539edf29e_25 e = outcome check_045539edf29e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_045539edf29e_25.context = .yes ∧ e.party check_045539edf29e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_045539edf29e_25.action = .yes ∧ qualification check_045539edf29e_25 e = .yes :=
  review_iff check_045539edf29e_25 e
example : tests check_045539edf29e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十六条（节选）　任何单位和个人不得在禁养区内建设畜禽养殖场或者从事其他畜禽养殖活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_045539edf29e_36 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "在禁养区内建设畜禽养殖场或者从事其他畜禽养殖活动", .ban⟩
theorem rule_045539edf29e_36 (e : Evidence) :
    review check_045539edf29e_36 e = outcome check_045539edf29e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_045539edf29e_36.context = .yes ∧ e.party check_045539edf29e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_045539edf29e_36.action = .yes ∧ qualification check_045539edf29e_36 e = .yes :=
  review_iff check_045539edf29e_36 e
example : tests check_045539edf29e_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十五条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定相关法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6983cc7edef_35 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "协同制定相关法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_e6983cc7edef_35 (e : Evidence) :
    review check_e6983cc7edef_35 e = outcome check_e6983cc7edef_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6983cc7edef_35.context = .yes ∧ e.party check_e6983cc7edef_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6983cc7edef_35.action = .yes ∧ qualification check_e6983cc7edef_35 e = .yes :=
  review_iff check_e6983cc7edef_35 e
example : tests check_e6983cc7edef_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
