import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十八条（节选）　岳麓山风景名胜区管理机构、公安机关交通管理部门应当按照职责，做好景区交通管理的具体工作，保障景区交通安全、畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b07c18552faf_18 : Rule :=
  ⟨"岳麓山风景名胜区管理机构、公安机关交通管理部门", "岳麓山风景名胜区管理机构、公安机关交通管理部门", "", "按照职责，做好景区交通管理的具体工作，保障景区交通安全、畅通", .duty⟩
theorem rule_b07c18552faf_18 (e : Evidence) :
    review check_b07c18552faf_18 e = outcome check_b07c18552faf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b07c18552faf_18.context = .yes ∧ e.party check_b07c18552faf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b07c18552faf_18.action = .yes ∧ qualification check_b07c18552faf_18 e = .yes :=
  review_iff check_b07c18552faf_18 e
example : tests check_b07c18552faf_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第六条（节选）　市、相关县（市、区）人民政府有关部门应当支持工程机械产业技术创新，推动工程机械相关领域基础研究与应用基础研究，搭建各类科技创新平台，推动核心技术自主创新，促进科技成果转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b42d3e9c05b_6 : Rule :=
  ⟨"市、相关县（市、区）人民政府有关部门", "市、相关县（市、区）人民政府有关部门", "", "支持工程机械产业技术创新，推动工程机械相关领域基础研究与应用基础研究，搭建各类科技创新平台，推动核心技术自主创新，促进科技成果转化", .duty⟩
theorem rule_7b42d3e9c05b_6 (e : Evidence) :
    review check_7b42d3e9c05b_6 e = outcome check_7b42d3e9c05b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b42d3e9c05b_6.context = .yes ∧ e.party check_7b42d3e9c05b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b42d3e9c05b_6.action = .yes ∧ qualification check_7b42d3e9c05b_6 e = .yes :=
  review_iff check_7b42d3e9c05b_6 e
example : tests check_7b42d3e9c05b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十一条（节选）　智能犬牌、犬只识别标识损毁、遗失或者失效的，养犬人应当及时申请补发、补植、补识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec363f4c69fb_21 : Rule :=
  ⟨"智能犬牌、犬只识别标识损毁、遗失或者失效的，养犬人", "本分句依上下文确定的适用主体", "及时", "申请补发、补植、补识", .duty⟩
theorem rule_ec363f4c69fb_21 (e : Evidence) :
    review check_ec363f4c69fb_21 e = outcome check_ec363f4c69fb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec363f4c69fb_21.context = .yes ∧ e.party check_ec363f4c69fb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec363f4c69fb_21.action = .yes ∧ qualification check_ec363f4c69fb_21 e = .yes :=
  review_iff check_ec363f4c69fb_21 e
example : tests check_ec363f4c69fb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十三条（节选）　乘坐小型出租汽车的，应当征得驾驶人员同意，或者将犬只装入犬袋、犬笼，或者怀抱。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec363f4c69fb_23 : Rule :=
  ⟨"乘坐小型出租汽车的，", "本分句依上下文确定的适用主体", "", "征得驾驶人员同意，或者将犬只装入犬袋、犬笼，或者怀抱", .duty⟩
theorem rule_ec363f4c69fb_23 (e : Evidence) :
    review check_ec363f4c69fb_23 e = outcome check_ec363f4c69fb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec363f4c69fb_23.context = .yes ∧ e.party check_ec363f4c69fb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec363f4c69fb_23.action = .yes ∧ qualification check_ec363f4c69fb_23 e = .yes :=
  review_iff check_ec363f4c69fb_23 e
example : tests check_ec363f4c69fb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三十二条（节选）　任何单位和个人发现流浪犬只，可以将其送交犬只留检场所或者报告公安机关。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec363f4c69fb_32 : Rule :=
  ⟨"任何单位和个人发现流浪犬只，", "本分句依上下文确定的适用主体", "", "将其送交犬只留检场所或者报告公安机关", .choice⟩
theorem rule_ec363f4c69fb_32 (e : Evidence) :
    review check_ec363f4c69fb_32 e = outcome check_ec363f4c69fb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec363f4c69fb_32.context = .yes ∧ e.party check_ec363f4c69fb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec363f4c69fb_32.action = .yes ∧ qualification check_ec363f4c69fb_32 e = .yes :=
  review_iff check_ec363f4c69fb_32 e
example : tests check_ec363f4c69fb_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十三条（节选）　村民建设住宅，应当使用符合国家和省规定标准的建筑材料、建筑构（配）件和设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b7e8ad42dc8_23 : Rule :=
  ⟨"村民建设住宅，", "本分句依上下文确定的适用主体", "", "使用符合国家和省规定标准的建筑材料、建筑构（配）件和设备", .duty⟩
theorem rule_3b7e8ad42dc8_23 (e : Evidence) :
    review check_3b7e8ad42dc8_23 e = outcome check_3b7e8ad42dc8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b7e8ad42dc8_23.context = .yes ∧ e.party check_3b7e8ad42dc8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b7e8ad42dc8_23.action = .yes ∧ qualification check_3b7e8ad42dc8_23 e = .yes :=
  review_iff check_3b7e8ad42dc8_23 e
example : tests check_3b7e8ad42dc8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十七条（节选）　以太平街为中心，东至太平里、江宁里及其北端延长线，南至解放西路，西至卫国街，北至马家巷和太平街以东地段的五一大道南侧，应当保留明清至建国前为重点的历史建筑、街巷格局和整体风貌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cd18d6a2722_17 : Rule :=
  ⟨"以太平街为中心，东至太平里、江宁里及其北端延长线，南至解放西路，西至卫国街，北至马家巷和太平街以东地段的五一大道南侧，", "本分句依上下文确定的适用主体", "", "保留明清至建国前为重点的历史建筑、街巷格局和整体风貌", .duty⟩
theorem rule_8cd18d6a2722_17 (e : Evidence) :
    review check_8cd18d6a2722_17 e = outcome check_8cd18d6a2722_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cd18d6a2722_17.context = .yes ∧ e.party check_8cd18d6a2722_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cd18d6a2722_17.action = .yes ∧ qualification check_8cd18d6a2722_17 e = .yes :=
  review_iff check_8cd18d6a2722_17 e
example : tests check_8cd18d6a2722_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十九条（节选）　历史文化街区应当保留传统街巷格局和路面特色，保留历史地名；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cd18d6a2722_19 : Rule :=
  ⟨"历史文化街区", "本分句依上下文确定的适用主体", "", "保留传统街巷格局和路面特色，保留历史地名", .duty⟩
theorem rule_8cd18d6a2722_19 (e : Evidence) :
    review check_8cd18d6a2722_19 e = outcome check_8cd18d6a2722_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cd18d6a2722_19.context = .yes ∧ e.party check_8cd18d6a2722_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cd18d6a2722_19.action = .yes ∧ qualification check_8cd18d6a2722_19 e = .yes :=
  review_iff check_8cd18d6a2722_19 e
example : tests check_8cd18d6a2722_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十一条（节选）　任何单位和个人不得破坏和占有重要历史遗址（迹）标志设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cd18d6a2722_31 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "破坏和占有重要历史遗址（迹）标志设施", .ban⟩
theorem rule_8cd18d6a2722_31 (e : Evidence) :
    review check_8cd18d6a2722_31 e = outcome check_8cd18d6a2722_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cd18d6a2722_31.context = .yes ∧ e.party check_8cd18d6a2722_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cd18d6a2722_31.action = .yes ∧ qualification check_8cd18d6a2722_31 e = .yes :=
  review_iff check_8cd18d6a2722_31 e
example : tests check_8cd18d6a2722_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第九条（节选）　对改建、扩建和重要部位维修的工程,建设单位应当及时移交补充、变更后的城乡建设工程文件材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9d79e449f34_9 : Rule :=
  ⟨"对改建、扩建和重要部位维修的工程,建设单位", "对改建、扩建和重要部位维修的工程,建设单位", "及时", "移交补充、变更后的城乡建设工程文件材料", .duty⟩
theorem rule_f9d79e449f34_9 (e : Evidence) :
    review check_f9d79e449f34_9 e = outcome check_f9d79e449f34_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d79e449f34_9.context = .yes ∧ e.party check_f9d79e449f34_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d79e449f34_9.action = .yes ∧ qualification check_f9d79e449f34_9 e = .yes :=
  review_iff check_f9d79e449f34_9 e
example : tests check_f9d79e449f34_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十七条（节选）　城市建设档案馆应当建立健全城乡建设档案的接收、收集、鉴定、整理、保管、统计、销毁、保密和提供利用等制度,保障城乡建设档案科学、规范管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9d79e449f34_17 : Rule :=
  ⟨"城市建设档案馆", "本分句依上下文确定的适用主体", "", "建立健全城乡建设档案的接收、收集、鉴定、整理、保管、统计、销毁、保密和提供利用等制度,保障城乡建设档案科学、规范管理", .duty⟩
theorem rule_f9d79e449f34_17 (e : Evidence) :
    review check_f9d79e449f34_17 e = outcome check_f9d79e449f34_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d79e449f34_17.context = .yes ∧ e.party check_f9d79e449f34_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d79e449f34_17.action = .yes ∧ qualification check_f9d79e449f34_17 e = .yes :=
  review_iff check_f9d79e449f34_17 e
example : tests check_f9d79e449f34_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第三条（节选）　市规划、公安、交通、建设、工商、税务、物价、城市管理、环境保护、质量技术监督等行政管理部门，应当依法履行相关监督管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_186f49e2f736_3 : Rule :=
  ⟨"市规划、公安、交通、建设、工商、税务、物价、城市管理、环境保护、质量技术监督等行政管理部门，", "本分句依上下文确定的适用主体", "依法", "履行相关监督管理职责", .duty⟩
theorem rule_186f49e2f736_3 (e : Evidence) :
    review check_186f49e2f736_3 e = outcome check_186f49e2f736_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_186f49e2f736_3.context = .yes ∧ e.party check_186f49e2f736_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_186f49e2f736_3.action = .yes ∧ qualification check_186f49e2f736_3 e = .yes :=
  review_iff check_186f49e2f736_3 e
example : tests check_186f49e2f736_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十八条（节选）　综合管廊周边区域应当划定安全保护区并设置相关标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_526bc4b7236d_38 : Rule :=
  ⟨"综合管廊周边区域", "本分句依上下文确定的适用主体", "", "划定安全保护区并设置相关标识", .duty⟩
theorem rule_526bc4b7236d_38 (e : Evidence) :
    review check_526bc4b7236d_38 e = outcome check_526bc4b7236d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_526bc4b7236d_38.context = .yes ∧ e.party check_526bc4b7236d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_526bc4b7236d_38.action = .yes ∧ qualification check_526bc4b7236d_38 e = .yes :=
  review_iff check_526bc4b7236d_38 e
example : tests check_526bc4b7236d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第九条（节选）　船舶通过城市桥梁下的水域应当采取相应的防护措施，确保城市桥梁安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96d06283357f_9 : Rule :=
  ⟨"船舶通过城市桥梁下的水域", "本分句依上下文确定的适用主体", "", "采取相应的防护措施，确保城市桥梁安全", .duty⟩
theorem rule_96d06283357f_9 (e : Evidence) :
    review check_96d06283357f_9 e = outcome check_96d06283357f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d06283357f_9.context = .yes ∧ e.party check_96d06283357f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d06283357f_9.action = .yes ∧ qualification check_96d06283357f_9 e = .yes :=
  review_iff check_96d06283357f_9 e
example : tests check_96d06283357f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十三条（节选）　对城市管理部门依法作出的责令排除妨碍、恢复原状等决定，当事人应当及时履行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_936d43f730bf_33 : Rule :=
  ⟨"对城市管理部门依法作出的责令排除妨碍、恢复原状等决定", "当事人", "", "及时履行", .duty⟩
theorem rule_936d43f730bf_33 (e : Evidence) :
    review check_936d43f730bf_33 e = outcome check_936d43f730bf_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_936d43f730bf_33.context = .yes ∧ e.party check_936d43f730bf_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_936d43f730bf_33.action = .yes ∧ qualification check_936d43f730bf_33 e = .yes :=
  review_iff check_936d43f730bf_33 e
example : tests check_936d43f730bf_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第九条（节选）　民政行政主管部门应当会同自然资源和规划行政主管部门编制与居家养老服务设施相关的专项规划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74641ee329ee_9 : Rule :=
  ⟨"民政行政主管部门", "民政行政主管部门", "", "会同自然资源和规划行政主管部门编制与居家养老服务设施相关的专项规划", .duty⟩
theorem rule_74641ee329ee_9 (e : Evidence) :
    review check_74641ee329ee_9 e = outcome check_74641ee329ee_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_74641ee329ee_9.context = .yes ∧ e.party check_74641ee329ee_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74641ee329ee_9.action = .yes ∧ qualification check_74641ee329ee_9 e = .yes :=
  review_iff check_74641ee329ee_9 e
example : tests check_74641ee329ee_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十条（节选）　市场监督管理、商务、工业和信息化、交通运输等部门应当对共享经济、数字经济、平台经济等新经济、新业态下可能存在的安全风险进行分析、研判，建立相应的防范、监管机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0031ec4127a1_20 : Rule :=
  ⟨"市场监督管理、商务、工业和信息化、交通运输等部门", "市场监督管理、商务、工业和信息化、交通运输等部门", "", "对共享经济、数字经济、平台经济等新经济、新业态下可能存在的安全风险进行分析、研判，建立相应的防范、监管机制", .duty⟩
theorem rule_0031ec4127a1_20 (e : Evidence) :
    review check_0031ec4127a1_20 e = outcome check_0031ec4127a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_20.context = .yes ∧ e.party check_0031ec4127a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_20.action = .yes ∧ qualification check_0031ec4127a1_20 e = .yes :=
  review_iff check_0031ec4127a1_20 e
example : tests check_0031ec4127a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十一条（节选）　给排水、供电、供气、供热、供油等单位，应当履行安全主体责任，加强管理区域内管线和设施设备的安全隐患排查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0031ec4127a1_21 : Rule :=
  ⟨"给排水、供电、供气、供热、供油等单位，", "本分句依上下文确定的适用主体", "", "履行安全主体责任，加强管理区域内管线和设施设备的安全隐患排查", .duty⟩
theorem rule_0031ec4127a1_21 (e : Evidence) :
    review check_0031ec4127a1_21 e = outcome check_0031ec4127a1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_21.context = .yes ∧ e.party check_0031ec4127a1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_21.action = .yes ∧ qualification check_0031ec4127a1_21 e = .yes :=
  review_iff check_0031ec4127a1_21 e
example : tests check_0031ec4127a1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十四条（节选）　有关企业应当建立健全食品药品安全主体责任自查制度，明确企业安全责任人，依法履行食品药品生产经营过程中的义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0031ec4127a1_34 : Rule :=
  ⟨"有关企业", "有关企业", "", "建立健全食品药品安全主体责任自查制度，明确企业安全责任人，依法履行食品药品生产经营过程中的义务", .duty⟩
theorem rule_0031ec4127a1_34 (e : Evidence) :
    review check_0031ec4127a1_34 e = outcome check_0031ec4127a1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_34.context = .yes ∧ e.party check_0031ec4127a1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_34.action = .yes ∧ qualification check_0031ec4127a1_34 e = .yes :=
  review_iff check_0031ec4127a1_34 e
example : tests check_0031ec4127a1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第七条（节选）　发布征收土地预公告时，县（市、区）土地征收实施机构应当将拟征收范围、征收目的、开展土地现状调查的安排等情况书面通知自然资源和规划、公安、住房和城乡建设、农业农村、林业、市场监管等部门和乡（镇）人民政府、街道办事处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5d8a3f74220_7 : Rule :=
  ⟨"发布征收土地预公告时", "县（市、区）土地征收实施机构", "", "将拟征收范围、征收目的、开展土地现状调查的安排等情况书面通知自然资源和规划、公安、住房和城乡建设、农业农村、林业、市场监管等部门和乡（镇）人民政府、街道办事处", .duty⟩
theorem rule_c5d8a3f74220_7 (e : Evidence) :
    review check_c5d8a3f74220_7 e = outcome check_c5d8a3f74220_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5d8a3f74220_7.context = .yes ∧ e.party check_c5d8a3f74220_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5d8a3f74220_7.action = .yes ∧ qualification check_c5d8a3f74220_7 e = .yes :=
  review_iff check_c5d8a3f74220_7 e
example : tests check_c5d8a3f74220_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十五条（节选）　在用机动车、非道路移动机械不得超过标准排放大气污染物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_007f4facfc71_15 : Rule :=
  ⟨"在用机动车、非道路移动机械", "本分句依上下文确定的适用主体", "", "超过标准排放大气污染物", .ban⟩
theorem rule_007f4facfc71_15 (e : Evidence) :
    review check_007f4facfc71_15 e = outcome check_007f4facfc71_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_007f4facfc71_15.context = .yes ∧ e.party check_007f4facfc71_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_007f4facfc71_15.action = .yes ∧ qualification check_007f4facfc71_15 e = .yes :=
  review_iff check_007f4facfc71_15 e
example : tests check_007f4facfc71_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十二条（节选）　殡葬服务机构应当加强对殡葬设施的管理，及时更新、改造陈旧的火化设备，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7017398b2769_32 : Rule :=
  ⟨"殡葬服务机构", "殡葬服务机构", "", "加强对殡葬设施的管理，及时更新、改造陈旧的火化设备，防止污染环境", .duty⟩
theorem rule_7017398b2769_32 (e : Evidence) :
    review check_7017398b2769_32 e = outcome check_7017398b2769_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7017398b2769_32.context = .yes ∧ e.party check_7017398b2769_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7017398b2769_32.action = .yes ∧ qualification check_7017398b2769_32 e = .yes :=
  review_iff check_7017398b2769_32 e
example : tests check_7017398b2769_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十五条（节选）　河道整治、堤防工程建设应当遵循河流自然规律，注重河道洲滩保护和河流生态系统修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93c037c72ffe_35 : Rule :=
  ⟨"河道整治、堤防工程建设", "河道整治、堤防工程建设", "", "遵循河流自然规律，注重河道洲滩保护和河流生态系统修复", .duty⟩
theorem rule_93c037c72ffe_35 (e : Evidence) :
    review check_93c037c72ffe_35 e = outcome check_93c037c72ffe_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_93c037c72ffe_35.context = .yes ∧ e.party check_93c037c72ffe_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93c037c72ffe_35.action = .yes ∧ qualification check_93c037c72ffe_35 e = .yes :=
  review_iff check_93c037c72ffe_35 e
example : tests check_93c037c72ffe_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十五条（节选）　市、县（市）人民政府燃气主管部门应当会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a17f0c8551a5_25 : Rule :=
  ⟨"市、县（市）人民政府燃气主管部门", "市、县（市）人民政府燃气主管部门", "", "会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_a17f0c8551a5_25 (e : Evidence) :
    review check_a17f0c8551a5_25 e = outcome check_a17f0c8551a5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17f0c8551a5_25.context = .yes ∧ e.party check_a17f0c8551a5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17f0c8551a5_25.action = .yes ∧ qualification check_a17f0c8551a5_25 e = .yes :=
  review_iff check_a17f0c8551a5_25 e
example : tests check_a17f0c8551a5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十七条（节选）　燃气用户应当在具备安全用气条件的场所正确使用燃气和管道燃气自闭阀、气瓶调压器等设施设备；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a17f0c8551a5_27 : Rule :=
  ⟨"燃气用户", "本分句依上下文确定的适用主体", "", "在具备安全用气条件的场所正确使用燃气和管道燃气自闭阀、气瓶调压器等设施设备", .duty⟩
theorem rule_a17f0c8551a5_27 (e : Evidence) :
    review check_a17f0c8551a5_27 e = outcome check_a17f0c8551a5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17f0c8551a5_27.context = .yes ∧ e.party check_a17f0c8551a5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17f0c8551a5_27.action = .yes ∧ qualification check_a17f0c8551a5_27 e = .yes :=
  review_iff check_a17f0c8551a5_27 e
example : tests check_a17f0c8551a5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第十条（节选）　农贸市场应当建立健全环境卫生管理制度，合理规划做好功能分区，设置符合卫生要求的垃圾收集容器和供排水等公共卫生设施，保持市场环境整洁有序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_372cb2d91895_10 : Rule :=
  ⟨"农贸市场", "本分句依上下文确定的适用主体", "", "建立健全环境卫生管理制度，合理规划做好功能分区，设置符合卫生要求的垃圾收集容器和供排水等公共卫生设施，保持市场环境整洁有序", .duty⟩
theorem rule_372cb2d91895_10 (e : Evidence) :
    review check_372cb2d91895_10 e = outcome check_372cb2d91895_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_372cb2d91895_10.context = .yes ∧ e.party check_372cb2d91895_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_372cb2d91895_10.action = .yes ∧ qualification check_372cb2d91895_10 e = .yes :=
  review_iff check_372cb2d91895_10 e
example : tests check_372cb2d91895_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十四条（节选）　建筑垃圾（含装饰装修垃圾）、园林绿化垃圾、市政污泥、医疗废物、工业固体废物、危险废物等，按照相关法律法规管理，不得投入本条例规定的生活垃圾投放容器。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a13eacbc090_24 : Rule :=
  ⟨"建筑垃圾（含装饰装修垃圾）、园林绿化垃圾、市政污泥、医疗废物、工业固体废物、危险废物等，按照相关法律法规管理，", "本分句依上下文确定的适用主体", "", "投入本条例规定的生活垃圾投放容器", .ban⟩
theorem rule_9a13eacbc090_24 (e : Evidence) :
    review check_9a13eacbc090_24 e = outcome check_9a13eacbc090_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a13eacbc090_24.context = .yes ∧ e.party check_9a13eacbc090_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a13eacbc090_24.action = .yes ∧ qualification check_9a13eacbc090_24 e = .yes :=
  review_iff check_9a13eacbc090_24 e
example : tests check_9a13eacbc090_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十三条（节选）　乘客应当遵守乘客守则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22e2bec29548_43 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "遵守乘客守则", .duty⟩
theorem rule_22e2bec29548_43 (e : Evidence) :
    review check_22e2bec29548_43 e = outcome check_22e2bec29548_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_43.context = .yes ∧ e.party check_22e2bec29548_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_43.action = .yes ∧ qualification check_22e2bec29548_43 e = .yes :=
  review_iff check_22e2bec29548_43 e
example : tests check_22e2bec29548_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十四条（节选）　发现违禁品和管制物品，应当予以扣留并立即向公安机关报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22e2bec29548_44 : Rule :=
  ⟨"发现违禁品和管制物品，", "本分句依上下文确定的适用主体", "", "予以扣留并立即向公安机关报告", .duty⟩
theorem rule_22e2bec29548_44 (e : Evidence) :
    review check_22e2bec29548_44 e = outcome check_22e2bec29548_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_44.context = .yes ∧ e.party check_22e2bec29548_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_44.action = .yes ∧ qualification check_22e2bec29548_44 e = .yes :=
  review_iff check_22e2bec29548_44 e
example : tests check_22e2bec29548_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
