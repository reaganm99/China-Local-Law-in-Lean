import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第二十七条（节选）　卫生健康、水利、农业农村、生态环境、教育、市场监督管理和应急管理等主管部门，应当建立食品药品安全、饮用水安全、人畜共患病防控、环境卫生、学校卫生、职业病防治等领域的信息互联互通和工作合作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_27 : Rule :=
  ⟨"卫生健康、水利、农业农村、生态环境、教育、市场监督管理和应急管理等主管部门，", "本分句依上下文确定的适用主体", "", "建立食品药品安全、饮用水安全、人畜共患病防控、环境卫生、学校卫生、职业病防治等领域的信息互联互通和工作合作机制", .duty⟩
theorem rule_e6dcb20bf463_27 (e : Evidence) :
    review check_e6dcb20bf463_27 e = outcome check_e6dcb20bf463_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_27.context = .yes ∧ e.party check_e6dcb20bf463_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_27.action = .yes ∧ qualification check_e6dcb20bf463_27 e = .yes :=
  review_iff check_e6dcb20bf463_27 e
example : tests check_e6dcb20bf463_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强中医药传承和发展的研究，强化体系建设，完善工作机制，夯实发展基础，支持中医医疗机构进行改扩建及功能布局调整，推进中医诊疗标准化、规范化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_36 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强中医药传承和发展的研究，强化体系建设，完善工作机制，夯实发展基础，支持中医医疗机构进行改扩建及功能布局调整，推进中医诊疗标准化、规范化", .duty⟩
theorem rule_e6dcb20bf463_36 (e : Evidence) :
    review check_e6dcb20bf463_36 e = outcome check_e6dcb20bf463_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_36.context = .yes ∧ e.party check_e6dcb20bf463_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_36.action = .yes ∧ qualification check_e6dcb20bf463_36 e = .yes :=
  review_iff check_e6dcb20bf463_36 e
example : tests check_e6dcb20bf463_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当借助京津冀协同发展机遇，引进京津两地优质医疗资源，探索建立区域分级诊疗机制和远程医疗联合体，推进紧密型县域医疗共同体建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_37 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "借助京津冀协同发展机遇，引进京津两地优质医疗资源，探索建立区域分级诊疗机制和远程医疗联合体，推进紧密型县域医疗共同体建设", .duty⟩
theorem rule_e6dcb20bf463_37 (e : Evidence) :
    review check_e6dcb20bf463_37 e = outcome check_e6dcb20bf463_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_37.context = .yes ∧ e.party check_e6dcb20bf463_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_37.action = .yes ∧ qualification check_e6dcb20bf463_37 e = .yes :=
  review_iff check_e6dcb20bf463_37 e
example : tests check_e6dcb20bf463_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第五十条（节选）　市、县（市、区）人民政府应当加强公共卫生服务队伍建设和人才培养，根据服务人口、社会需求和承担的功能任务等情况，按照规定和标准设置公共卫生服务岗位，配备专业技术人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_50 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强公共卫生服务队伍建设和人才培养，根据服务人口、社会需求和承担的功能任务等情况，按照规定和标准设置公共卫生服务岗位，配备专业技术人员", .duty⟩
theorem rule_e6dcb20bf463_50 (e : Evidence) :
    review check_e6dcb20bf463_50 e = outcome check_e6dcb20bf463_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_50.context = .yes ∧ e.party check_e6dcb20bf463_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_50.action = .yes ∧ qualification check_e6dcb20bf463_50 e = .yes :=
  review_iff check_e6dcb20bf463_50 e
example : tests check_e6dcb20bf463_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当强化基本医疗保险、大病保险与医疗救助三重保障功能，完善统一规范的医疗救助制度，提高重特大疾病和多元医疗需求保障水平，保障符合条件的困难群众获得基本医疗服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_53 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "强化基本医疗保险、大病保险与医疗救助三重保障功能，完善统一规范的医疗救助制度，提高重特大疾病和多元医疗需求保障水平，保障符合条件的困难群众获得基本医疗服务", .duty⟩
theorem rule_e6dcb20bf463_53 (e : Evidence) :
    review check_e6dcb20bf463_53 e = outcome check_e6dcb20bf463_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_53.context = .yes ∧ e.party check_e6dcb20bf463_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_53.action = .yes ∧ qualification check_e6dcb20bf463_53 e = .yes :=
  review_iff check_e6dcb20bf463_53 e
example : tests check_e6dcb20bf463_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第五十九条（节选）　卫生健康主管部门应当加强公共卫生、医疗卫生等监督工作，查处医疗服务市场违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dcb20bf463_59 : Rule :=
  ⟨"卫生健康主管部门", "卫生健康主管部门", "", "加强公共卫生、医疗卫生等监督工作，查处医疗服务市场违法行为", .duty⟩
theorem rule_e6dcb20bf463_59 (e : Evidence) :
    review check_e6dcb20bf463_59 e = outcome check_e6dcb20bf463_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_59.context = .yes ∧ e.party check_e6dcb20bf463_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_59.action = .yes ∧ qualification check_e6dcb20bf463_59 e = .yes :=
  review_iff check_e6dcb20bf463_59 e
example : tests check_e6dcb20bf463_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需经费列入同级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c37eababe586_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需经费列入同级财政预算", .duty⟩
theorem rule_c37eababe586_4 (e : Evidence) :
    review check_c37eababe586_4 e = outcome check_c37eababe586_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c37eababe586_4.context = .yes ∧ e.party check_c37eababe586_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c37eababe586_4.action = .yes ∧ qualification check_c37eababe586_4 e = .yes :=
  review_iff check_c37eababe586_4 e
example : tests check_c37eababe586_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十六条（节选）　单位和个人发现无主犬只、走失犬只的，可以将犬只送交犬只留检所或者告知公安机关依法处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c37eababe586_26 : Rule :=
  ⟨"单位和个人发现无主犬只、走失犬只的，", "本分句依上下文确定的适用主体", "", "将犬只送交犬只留检所或者告知公安机关依法处理", .choice⟩
theorem rule_c37eababe586_26 (e : Evidence) :
    review check_c37eababe586_26 e = outcome check_c37eababe586_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c37eababe586_26.context = .yes ∧ e.party check_c37eababe586_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c37eababe586_26.action = .yes ∧ qualification check_c37eababe586_26 e = .yes :=
  review_iff check_c37eababe586_26 e
example : tests check_c37eababe586_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十九条（节选）　经检测发现农村公路桥梁严重损坏影响通行安全的，应当采取修复措施，及时向社会公告，并通知公安机关交通管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fee6be7c462_29 : Rule :=
  ⟨"经检测发现农村公路桥梁严重损坏影响通行安全的，", "本分句依上下文确定的适用主体", "", "采取修复措施，及时向社会公告，并通知公安机关交通管理部门", .duty⟩
theorem rule_3fee6be7c462_29 (e : Evidence) :
    review check_3fee6be7c462_29 e = outcome check_3fee6be7c462_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fee6be7c462_29.context = .yes ∧ e.party check_3fee6be7c462_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fee6be7c462_29.action = .yes ∧ qualification check_3fee6be7c462_29 e = .yes :=
  review_iff check_3fee6be7c462_29 e
example : tests check_3fee6be7c462_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十七条（节选）　发生或者可能发生用户信息泄露情况时，经营快递业务的企业应当立即采取补救措施，并向市邮政管理部门报告，配合相关部门进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f974640b952f_27 : Rule :=
  ⟨"发生或者可能发生用户信息泄露情况时", "经营快递业务的企业", "立即", "采取补救措施，并向市邮政管理部门报告，配合相关部门进行调查处理", .duty⟩
theorem rule_f974640b952f_27 (e : Evidence) :
    review check_f974640b952f_27 e = outcome check_f974640b952f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f974640b952f_27.context = .yes ∧ e.party check_f974640b952f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f974640b952f_27.action = .yes ∧ qualification check_f974640b952f_27 e = .yes :=
  review_iff check_f974640b952f_27 e
example : tests check_f974640b952f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
