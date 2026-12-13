import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第十四条（节选）　工程设计方案应当依法履行报批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_842378fc4b13_14 : Rule :=
  ⟨"工程设计方案", "工程设计方案", "依法", "履行报批手续", .duty⟩
theorem rule_842378fc4b13_14 (e : Evidence) :
    review check_842378fc4b13_14 e = outcome check_842378fc4b13_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_842378fc4b13_14.context = .yes ∧ e.party check_842378fc4b13_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_842378fc4b13_14.action = .yes ∧ qualification check_842378fc4b13_14 e = .yes :=
  review_iff check_842378fc4b13_14 e
example : tests check_842378fc4b13_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第八条（节选）　公路路政管理人员应当尽职尽责，秉公执法；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af0f8ff53a8a_8 : Rule :=
  ⟨"公路路政管理人员", "公路路政管理人员", "", "尽职尽责，秉公执法", .duty⟩
theorem rule_af0f8ff53a8a_8 (e : Evidence) :
    review check_af0f8ff53a8a_8 e = outcome check_af0f8ff53a8a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0f8ff53a8a_8.context = .yes ∧ e.party check_af0f8ff53a8a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0f8ff53a8a_8.action = .yes ∧ qualification check_af0f8ff53a8a_8 e = .yes :=
  review_iff check_af0f8ff53a8a_8 e
example : tests check_af0f8ff53a8a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十一条（节选）　在公路上进行施工作业，施工单位应当采取措施维持交通；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af0f8ff53a8a_21 : Rule :=
  ⟨"在公路上进行施工作业", "施工单位", "", "采取措施维持交通", .duty⟩
theorem rule_af0f8ff53a8a_21 (e : Evidence) :
    review check_af0f8ff53a8a_21 e = outcome check_af0f8ff53a8a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0f8ff53a8a_21.context = .yes ∧ e.party check_af0f8ff53a8a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0f8ff53a8a_21.action = .yes ∧ qualification check_af0f8ff53a8a_21 e = .yes :=
  review_iff check_af0f8ff53a8a_21 e
example : tests check_af0f8ff53a8a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十六条（节选）　用人单位支付劳动者的工资不得低于当地最低工资标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2dff372d98cb_26 : Rule :=
  ⟨"用人单位支付劳动者的工资", "本分句依上下文确定的适用主体", "", "低于当地最低工资标准", .ban⟩
theorem rule_2dff372d98cb_26 (e : Evidence) :
    review check_2dff372d98cb_26 e = outcome check_2dff372d98cb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dff372d98cb_26.context = .yes ∧ e.party check_2dff372d98cb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dff372d98cb_26.action = .yes ∧ qualification check_2dff372d98cb_26 e = .yes :=
  review_iff check_2dff372d98cb_26 e
example : tests check_2dff372d98cb_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第十九条（节选）　遇有严重干旱、洪涝、大风等自然灾害时，应当及时采取保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7ab1e3d7b23_19 : Rule :=
  ⟨"遇有严重干旱、洪涝、大风等自然灾害时，", "本分句依上下文确定的适用主体", "及时", "采取保护措施", .duty⟩
theorem rule_c7ab1e3d7b23_19 (e : Evidence) :
    review check_c7ab1e3d7b23_19 e = outcome check_c7ab1e3d7b23_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7ab1e3d7b23_19.context = .yes ∧ e.party check_c7ab1e3d7b23_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7ab1e3d7b23_19.action = .yes ∧ qualification check_c7ab1e3d7b23_19 e = .yes :=
  review_iff check_c7ab1e3d7b23_19 e
example : tests check_c7ab1e3d7b23_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十二条（节选）　规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61601bbe5521_12 : Rule :=
  ⟨"规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，", "本分句依上下文确定的适用主体", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_61601bbe5521_12 (e : Evidence) :
    review check_61601bbe5521_12 e = outcome check_61601bbe5521_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_61601bbe5521_12.context = .yes ∧ e.party check_61601bbe5521_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61601bbe5521_12.action = .yes ∧ qualification check_61601bbe5521_12 e = .yes :=
  review_iff check_61601bbe5521_12 e
example : tests check_61601bbe5521_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十六条（节选）　控制性详细规划确定的各地块的主要用途、建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定，应当作为强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61601bbe5521_16 : Rule :=
  ⟨"控制性详细规划确定的各地块的主要用途、建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定，", "本分句依上下文确定的适用主体", "", "作为强制性内容", .duty⟩
theorem rule_61601bbe5521_16 (e : Evidence) :
    review check_61601bbe5521_16 e = outcome check_61601bbe5521_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_61601bbe5521_16.context = .yes ∧ e.party check_61601bbe5521_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61601bbe5521_16.action = .yes ∧ qualification check_61601bbe5521_16 e = .yes :=
  review_iff check_61601bbe5521_16 e
example : tests check_61601bbe5521_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十条（节选）　市、县（市）、上街区人民政府应当划定城市公共供水设施安全保护范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ce0e58db64b_20 : Rule :=
  ⟨"市、县（市）、上街区人民政府", "市、县（市）、上街区人民政府", "", "划定城市公共供水设施安全保护范围", .duty⟩
theorem rule_9ce0e58db64b_20 (e : Evidence) :
    review check_9ce0e58db64b_20 e = outcome check_9ce0e58db64b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ce0e58db64b_20.context = .yes ∧ e.party check_9ce0e58db64b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ce0e58db64b_20.action = .yes ∧ qualification check_9ce0e58db64b_20 e = .yes :=
  review_iff check_9ce0e58db64b_20 e
example : tests check_9ce0e58db64b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三十二条（节选）　发生自然灾害及其他突发事件时，城市公共汽车客运经营者应当服从当地人民政府对城市公共汽车客运车辆的统一调度和指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30f08d120002_32 : Rule :=
  ⟨"发生自然灾害及其他突发事件时", "城市公共汽车客运经营者", "", "服从当地人民政府对城市公共汽车客运车辆的统一调度和指挥", .duty⟩
theorem rule_30f08d120002_32 (e : Evidence) :
    review check_30f08d120002_32 e = outcome check_30f08d120002_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_30f08d120002_32.context = .yes ∧ e.party check_30f08d120002_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30f08d120002_32.action = .yes ∧ qualification check_30f08d120002_32 e = .yes :=
  review_iff check_30f08d120002_32 e
example : tests check_30f08d120002_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第四十九条（节选）　发生城市公共汽车客运安全事故的，城市公共汽车客运经营者应当按照国家生产安全事故报告的规定，报告城市公共交通主管部门和其他有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30f08d120002_49 : Rule :=
  ⟨"发生城市公共汽车客运安全事故的", "城市公共汽车客运经营者", "", "按照国家生产安全事故报告的规定，报告城市公共交通主管部门和其他有关部门", .duty⟩
theorem rule_30f08d120002_49 (e : Evidence) :
    review check_30f08d120002_49 e = outcome check_30f08d120002_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_30f08d120002_49.context = .yes ∧ e.party check_30f08d120002_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30f08d120002_49.action = .yes ∧ qualification check_30f08d120002_49 e = .yes :=
  review_iff check_30f08d120002_49 e
example : tests check_30f08d120002_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十五条（节选）　公有房屋经房屋安全鉴定机构鉴定为危险房屋的，所有权人应当按照鉴定治理意见及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_412aa4014a8c_45 : Rule :=
  ⟨"公有房屋经房屋安全鉴定机构鉴定为危险房屋的", "所有权人", "", "按照鉴定治理意见及时处理", .duty⟩
theorem rule_412aa4014a8c_45 (e : Evidence) :
    review check_412aa4014a8c_45 e = outcome check_412aa4014a8c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_412aa4014a8c_45.context = .yes ∧ e.party check_412aa4014a8c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_412aa4014a8c_45.action = .yes ∧ qualification check_412aa4014a8c_45 e = .yes :=
  review_iff check_412aa4014a8c_45 e
example : tests check_412aa4014a8c_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第四条（节选）　公安、畜牧、卫生、工商等部门和城市街道办事处、居（村）民委员会应当协同做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09c82f26625d_4 : Rule :=
  ⟨"公安、畜牧、卫生、工商等部门和城市街道办事处、居（村）民委员会", "公安、畜牧、卫生、工商等部门和城市街道办事处、居（村）民委员会", "", "协同做好养犬管理工作", .duty⟩
theorem rule_09c82f26625d_4 (e : Evidence) :
    review check_09c82f26625d_4 e = outcome check_09c82f26625d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_09c82f26625d_4.context = .yes ∧ e.party check_09c82f26625d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09c82f26625d_4.action = .yes ∧ qualification check_09c82f26625d_4 e = .yes :=
  review_iff check_09c82f26625d_4 e
example : tests check_09c82f26625d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十九条（节选）　犬只给他人造成人身伤害或者财产损失的，养犬人应当依法承担民事责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09c82f26625d_19 : Rule :=
  ⟨"犬只给他人造成人身伤害或者财产损失的，养犬人", "本分句依上下文确定的适用主体", "依法", "承担民事责任", .duty⟩
theorem rule_09c82f26625d_19 (e : Evidence) :
    review check_09c82f26625d_19 e = outcome check_09c82f26625d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_09c82f26625d_19.context = .yes ∧ e.party check_09c82f26625d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09c82f26625d_19.action = .yes ∧ qualification check_09c82f26625d_19 e = .yes :=
  review_iff check_09c82f26625d_19 e
example : tests check_09c82f26625d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第五条（节选）　城市园林绿化应当坚持以人为本、生态优先、科学规划、严格保护、因地制宜、节约资源，注重植物景观营造、生物多样性保护和乡土植物应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69f5f8104f3f_5 : Rule :=
  ⟨"城市园林绿化", "本分句依上下文确定的适用主体", "", "坚持以人为本、生态优先、科学规划、严格保护、因地制宜、节约资源，注重植物景观营造、生物多样性保护和乡土植物应用", .duty⟩
theorem rule_69f5f8104f3f_5 (e : Evidence) :
    review check_69f5f8104f3f_5 e = outcome check_69f5f8104f3f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_69f5f8104f3f_5.context = .yes ∧ e.party check_69f5f8104f3f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69f5f8104f3f_5.action = .yes ∧ qualification check_69f5f8104f3f_5 e = .yes :=
  review_iff check_69f5f8104f3f_5 e
example : tests check_69f5f8104f3f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十一条（节选）　公园、绿化广场沿街部分，城市主要道路两侧沿线单位，除有特殊安全需要外，应当实施开放式绿化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69f5f8104f3f_21 : Rule :=
  ⟨"公园、绿化广场沿街部分，城市主要道路两侧沿线单位，除有特殊安全需要外，", "本分句依上下文确定的适用主体", "", "实施开放式绿化", .duty⟩
theorem rule_69f5f8104f3f_21 (e : Evidence) :
    review check_69f5f8104f3f_21 e = outcome check_69f5f8104f3f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_69f5f8104f3f_21.context = .yes ∧ e.party check_69f5f8104f3f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69f5f8104f3f_21.action = .yes ∧ qualification check_69f5f8104f3f_21 e = .yes :=
  review_iff check_69f5f8104f3f_21 e
example : tests check_69f5f8104f3f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十九条（节选）　实行房地产成交价申报制度，房地产转让权利人申报登记时，应如实申报成交价，不得隐报或瞒报。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f60d6f30c91_19 : Rule :=
  ⟨"实行房地产成交价申报制度，房地产转让权利人申报登记时，应如实申报成交价，", "本分句依上下文确定的适用主体", "", "隐报或瞒报", .ban⟩
theorem rule_1f60d6f30c91_19 (e : Evidence) :
    review check_1f60d6f30c91_19 e = outcome check_1f60d6f30c91_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f60d6f30c91_19.context = .yes ∧ e.party check_1f60d6f30c91_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f60d6f30c91_19.action = .yes ∧ qualification check_1f60d6f30c91_19 e = .yes :=
  review_iff check_1f60d6f30c91_19 e
example : tests check_1f60d6f30c91_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第七条（节选）　从事道路营运的单位和个人，必须严格遵守道路交通安全法律、法规及有关安全规定，在市公安机关交通管理部门的指导下开展交通安全学习和宣传教育活动，预防道路交通安全事故发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa2dbb1b1725_7 : Rule :=
  ⟨"从事道路营运的单位和个人，", "本分句依上下文确定的适用主体", "", "严格遵守道路交通安全法律、法规及有关安全规定，在市公安机关交通管理部门的指导下开展交通安全学习和宣传教育活动，预防道路交通安全事故发生", .duty⟩
theorem rule_aa2dbb1b1725_7 (e : Evidence) :
    review check_aa2dbb1b1725_7 e = outcome check_aa2dbb1b1725_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2dbb1b1725_7.context = .yes ∧ e.party check_aa2dbb1b1725_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2dbb1b1725_7.action = .yes ∧ qualification check_aa2dbb1b1725_7 e = .yes :=
  review_iff check_aa2dbb1b1725_7 e
example : tests check_aa2dbb1b1725_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十五条（节选）　因紧急抢修地下设施影响道路交通的，施工单位应当在抢修的同时报告市公安机关交通管理部门和市政工程管理机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa2dbb1b1725_15 : Rule :=
  ⟨"因紧急抢修地下设施影响道路交通的", "施工单位", "", "在抢修的同时报告市公安机关交通管理部门和市政工程管理机构", .duty⟩
theorem rule_aa2dbb1b1725_15 (e : Evidence) :
    review check_aa2dbb1b1725_15 e = outcome check_aa2dbb1b1725_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2dbb1b1725_15.context = .yes ∧ e.party check_aa2dbb1b1725_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2dbb1b1725_15.action = .yes ∧ qualification check_aa2dbb1b1725_15 e = .yes :=
  review_iff check_aa2dbb1b1725_15 e
example : tests check_aa2dbb1b1725_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十六条（节选）　确需通行的，应当经公安机关交通管理部门批准，办理通行证件，并按照指定的时间和路线行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa2dbb1b1725_26 : Rule :=
  ⟨"确需通行的，", "本分句依上下文确定的适用主体", "", "经公安机关交通管理部门批准，办理通行证件，并按照指定的时间和路线行驶", .duty⟩
theorem rule_aa2dbb1b1725_26 (e : Evidence) :
    review check_aa2dbb1b1725_26 e = outcome check_aa2dbb1b1725_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2dbb1b1725_26.context = .yes ∧ e.party check_aa2dbb1b1725_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2dbb1b1725_26.action = .yes ∧ qualification check_aa2dbb1b1725_26 e = .yes :=
  review_iff check_aa2dbb1b1725_26 e
example : tests check_aa2dbb1b1725_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十五条（节选）　在大气受到严重污染、发生或者可能发生危害公众健康和安全的紧急情况下，市人民政府应当及时发布空气重污染预警信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9879d3c21ec6_25 : Rule :=
  ⟨"在大气受到严重污染、发生或者可能发生危害公众健康和安全的紧急情况下", "市人民政府", "及时", "发布空气重污染预警信息", .duty⟩
theorem rule_9879d3c21ec6_25 (e : Evidence) :
    review check_9879d3c21ec6_25 e = outcome check_9879d3c21ec6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9879d3c21ec6_25.context = .yes ∧ e.party check_9879d3c21ec6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9879d3c21ec6_25.action = .yes ∧ qualification check_9879d3c21ec6_25 e = .yes :=
  review_iff check_9879d3c21ec6_25 e
example : tests check_9879d3c21ec6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十一条（节选）　污染物排放超过国家和省规定排放标准的机动车，不得上路行驶。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9879d3c21ec6_31 : Rule :=
  ⟨"污染物排放超过国家和省规定排放标准的机动车，", "本分句依上下文确定的适用主体", "", "上路行驶", .ban⟩
theorem rule_9879d3c21ec6_31 (e : Evidence) :
    review check_9879d3c21ec6_31 e = outcome check_9879d3c21ec6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9879d3c21ec6_31.context = .yes ∧ e.party check_9879d3c21ec6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9879d3c21ec6_31.action = .yes ∧ qualification check_9879d3c21ec6_31 e = .yes :=
  review_iff check_9879d3c21ec6_31 e
example : tests check_9879d3c21ec6_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十一条（节选）　客运出租汽车驾驶员，不得利用车辆进行违法犯罪活动，发现犯罪嫌疑人应及时报告。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab3eb89e0c19_31 : Rule :=
  ⟨"客运出租汽车驾驶员，", "本分句依上下文确定的适用主体", "", "利用车辆进行违法犯罪活动，发现犯罪嫌疑人应及时报告", .ban⟩
theorem rule_ab3eb89e0c19_31 (e : Evidence) :
    review check_ab3eb89e0c19_31 e = outcome check_ab3eb89e0c19_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab3eb89e0c19_31.context = .yes ∧ e.party check_ab3eb89e0c19_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab3eb89e0c19_31.action = .yes ∧ qualification check_ab3eb89e0c19_31 e = .yes :=
  review_iff check_ab3eb89e0c19_31 e
example : tests check_ab3eb89e0c19_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十条（节选）　履带式、铁轮式车辆和超过道路限定荷载的机动车需要在铺装路面上行驶的，应当经市市政行政主管部门同意，按公安机关交通管理部门限定的时间、路线通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dacd27a390c5_10 : Rule :=
  ⟨"履带式、铁轮式车辆和超过道路限定荷载的机动车需要在铺装路面上行驶的，", "本分句依上下文确定的适用主体", "", "经市市政行政主管部门同意，按公安机关交通管理部门限定的时间、路线通行", .duty⟩
theorem rule_dacd27a390c5_10 (e : Evidence) :
    review check_dacd27a390c5_10 e = outcome check_dacd27a390c5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_10.context = .yes ∧ e.party check_dacd27a390c5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_10.action = .yes ∧ qualification check_dacd27a390c5_10 e = .yes :=
  review_iff check_dacd27a390c5_10 e
example : tests check_dacd27a390c5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十一条（节选）　施工现场的办公区和生活区应当与施工区、加工区分开设置，保持安全距离，并符合环境、卫生、消防、交通、安全和文明施工、绿色施工管理的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679eae8673c3_31 : Rule :=
  ⟨"施工现场的办公区和生活区", "本分句依上下文确定的适用主体", "", "与施工区、加工区分开设置，保持安全距离，并符合环境、卫生、消防、交通、安全和文明施工、绿色施工管理的有关规定", .duty⟩
theorem rule_679eae8673c3_31 (e : Evidence) :
    review check_679eae8673c3_31 e = outcome check_679eae8673c3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_679eae8673c3_31.context = .yes ∧ e.party check_679eae8673c3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679eae8673c3_31.action = .yes ∧ qualification check_679eae8673c3_31 e = .yes :=
  review_iff check_679eae8673c3_31 e
example : tests check_679eae8673c3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第四十条（节选）　建设工程安全事故的调查处理应当依法由相应行业主管部门参与或者组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679eae8673c3_40 : Rule :=
  ⟨"建设工程安全事故的调查处理", "建设工程安全事故的调查处理", "依法", "由相应行业主管部门参与或者组织实施", .duty⟩
theorem rule_679eae8673c3_40 (e : Evidence) :
    review check_679eae8673c3_40 e = outcome check_679eae8673c3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_679eae8673c3_40.context = .yes ∧ e.party check_679eae8673c3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679eae8673c3_40.action = .yes ∧ qualification check_679eae8673c3_40 e = .yes :=
  review_iff check_679eae8673c3_40 e
example : tests check_679eae8673c3_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十五条（节选）　市住房保障和房地产管理部门、县（市）、上街区房屋使用安全管理部门，应当会同自然资源和规划等部门，根据国土空间规划和城市设计的要求，组织编制本行政区域内危险房屋改造治理计划，报同级人民政府批准后予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46296775661d_25 : Rule :=
  ⟨"市住房保障和房地产管理部门、县（市）、上街区房屋使用安全管理部门，", "本分句依上下文确定的适用主体", "", "会同自然资源和规划等部门，根据国土空间规划和城市设计的要求，组织编制本行政区域内危险房屋改造治理计划，报同级人民政府批准后予以公布", .duty⟩
theorem rule_46296775661d_25 (e : Evidence) :
    review check_46296775661d_25 e = outcome check_46296775661d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_46296775661d_25.context = .yes ∧ e.party check_46296775661d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46296775661d_25.action = .yes ∧ qualification check_46296775661d_25 e = .yes :=
  review_iff check_46296775661d_25 e
example : tests check_46296775661d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十一条（节选）　危险房屋为唯一居住用房的，房屋所有权人或者居住权人可以向县（市）、区人民政府申请政策性住房作为临时过渡住房。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46296775661d_31 : Rule :=
  ⟨"危险房屋为唯一居住用房的，房屋所有权人或者居住权人", "本分句依上下文确定的适用主体", "", "向县（市）、区人民政府申请政策性住房作为临时过渡住房", .choice⟩
theorem rule_46296775661d_31 (e : Evidence) :
    review check_46296775661d_31 e = outcome check_46296775661d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_46296775661d_31.context = .yes ∧ e.party check_46296775661d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46296775661d_31.action = .yes ∧ qualification check_46296775661d_31 e = .yes :=
  review_iff check_46296775661d_31 e
example : tests check_46296775661d_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十三条（节选）　自然资源和规划、水利、应急管理以及有关部门应当按照职责分工，指导预警范围内的乡镇人民政府、街道办事处以及村（居）民委员会，对辖区内的山洪灾害危险区、地质灾害隐患点、低洼易涝点、道路和桥梁隐患风险点等地点加强巡查，加密监测，分析灾害风险，做好防范应对。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eb365395497_23 : Rule :=
  ⟨"自然资源和规划、水利、应急管理以及有关部门", "自然资源和规划、水利、应急管理以及有关部门", "", "按照职责分工，指导预警范围内的乡镇人民政府、街道办事处以及村（居）民委员会，对辖区内的山洪灾害危险区、地质灾害隐患点、低洼易涝点、道路和桥梁隐患风险点等地点加强巡查，加密监测，分析灾害风险，做好防范应对", .duty⟩
theorem rule_9eb365395497_23 (e : Evidence) :
    review check_9eb365395497_23 e = outcome check_9eb365395497_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb365395497_23.context = .yes ∧ e.party check_9eb365395497_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb365395497_23.action = .yes ∧ qualification check_9eb365395497_23 e = .yes :=
  review_iff check_9eb365395497_23 e
example : tests check_9eb365395497_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十五条（节选）　供电、供水单位应当落实电力错峰避峰措施，加强供水运行调度管理，优先保障居民及医院、养老院、福利院等重点场所用电、用水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eb365395497_25 : Rule :=
  ⟨"供电、供水单位", "供电、供水单位", "", "落实电力错峰避峰措施，加强供水运行调度管理，优先保障居民及医院、养老院、福利院等重点场所用电、用水", .duty⟩
theorem rule_9eb365395497_25 (e : Evidence) :
    review check_9eb365395497_25 e = outcome check_9eb365395497_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb365395497_25.context = .yes ∧ e.party check_9eb365395497_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb365395497_25.action = .yes ∧ qualification check_9eb365395497_25 e = .yes :=
  review_iff check_9eb365395497_25 e
example : tests check_9eb365395497_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十八条（节选）　大雾红色预警信号发布后，公安、交通运输等部门应当加强交通疏导，采取封闭高风险路段等交通管制措施，并及时通过多种渠道向社会发布交通管制、路况提示信息，保障低能见度天气状况下的交通安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eb365395497_28 : Rule :=
  ⟨"大雾红色预警信号发布后", "公安、交通运输等部门", "", "加强交通疏导，采取封闭高风险路段等交通管制措施，并及时通过多种渠道向社会发布交通管制、路况提示信息，保障低能见度天气状况下的交通安全", .duty⟩
theorem rule_9eb365395497_28 (e : Evidence) :
    review check_9eb365395497_28 e = outcome check_9eb365395497_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb365395497_28.context = .yes ∧ e.party check_9eb365395497_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb365395497_28.action = .yes ∧ qualification check_9eb365395497_28 e = .yes :=
  review_iff check_9eb365395497_28 e
example : tests check_9eb365395497_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十二条（节选）　殡仪馆、殡仪服务站应当凭公安机关或者医疗机构出具的死亡证明接运遗体，并对遗体进行必要的技术处理，确保卫生，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4793a41b5594_12 : Rule :=
  ⟨"殡仪馆、殡仪服务站", "本分句依上下文确定的适用主体", "", "凭公安机关或者医疗机构出具的死亡证明接运遗体，并对遗体进行必要的技术处理，确保卫生，防止污染环境", .duty⟩
theorem rule_4793a41b5594_12 (e : Evidence) :
    review check_4793a41b5594_12 e = outcome check_4793a41b5594_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4793a41b5594_12.context = .yes ∧ e.party check_4793a41b5594_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4793a41b5594_12.action = .yes ∧ qualification check_4793a41b5594_12 e = .yes :=
  review_iff check_4793a41b5594_12 e
example : tests check_4793a41b5594_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十一条（节选）　有土葬习俗的少数民族的人死亡后进行土葬的，丧事承办人应当持死者户口簿、身份证和医疗单位出具的死亡证明或者当地公安派出所出具的证明，到市、县（市）殡葬管理机构办理自运证明，凭此证明接运遗体和土葬。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4793a41b5594_21 : Rule :=
  ⟨"有土葬习俗的少数民族的人死亡后进行土葬的，丧事承办人", "本分句依上下文确定的适用主体", "", "持死者户口簿、身份证和医疗单位出具的死亡证明或者当地公安派出所出具的证明，到市、县（市）殡葬管理机构办理自运证明，凭此证明接运遗体和土葬", .duty⟩
theorem rule_4793a41b5594_21 (e : Evidence) :
    review check_4793a41b5594_21 e = outcome check_4793a41b5594_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4793a41b5594_21.context = .yes ∧ e.party check_4793a41b5594_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4793a41b5594_21.action = .yes ∧ qualification check_4793a41b5594_21 e = .yes :=
  review_iff check_4793a41b5594_21 e
example : tests check_4793a41b5594_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十条（节选）　纳入国土空间规划的消防用地，任何单位和个人不得侵占或者擅自改变用地性质。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c90de807578_10 : Rule :=
  ⟨"纳入国土空间规划的消防用地", "任何单位和个人", "", "侵占或者擅自改变用地性质", .ban⟩
theorem rule_7c90de807578_10 (e : Evidence) :
    review check_7c90de807578_10 e = outcome check_7c90de807578_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c90de807578_10.context = .yes ∧ e.party check_7c90de807578_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c90de807578_10.action = .yes ∧ qualification check_7c90de807578_10 e = .yes :=
  review_iff check_7c90de807578_10 e
example : tests check_7c90de807578_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十三条（节选）　任何单位和个人发现燃气设施、器具泄漏或损坏等故障，应当立即通知燃气企业；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c436ee3d9097_43 : Rule :=
  ⟨"任何单位和个人发现燃气设施、器具泄漏或损坏等故障，", "本分句依上下文确定的适用主体", "立即", "通知燃气企业", .duty⟩
theorem rule_c436ee3d9097_43 (e : Evidence) :
    review check_c436ee3d9097_43 e = outcome check_c436ee3d9097_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c436ee3d9097_43.context = .yes ∧ e.party check_c436ee3d9097_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c436ee3d9097_43.action = .yes ∧ qualification check_c436ee3d9097_43 e = .yes :=
  review_iff check_c436ee3d9097_43 e
example : tests check_c436ee3d9097_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十五条（节选）　发生重大燃气事故，燃气企业应当在事故发生之时起，停止事故涉及范围内的供气。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c436ee3d9097_45 : Rule :=
  ⟨"发生重大燃气事故", "燃气企业", "", "在事故发生之时起，停止事故涉及范围内的供气", .duty⟩
theorem rule_c436ee3d9097_45 (e : Evidence) :
    review check_c436ee3d9097_45 e = outcome check_c436ee3d9097_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_c436ee3d9097_45.context = .yes ∧ e.party check_c436ee3d9097_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c436ee3d9097_45.action = .yes ∧ qualification check_c436ee3d9097_45 e = .yes :=
  review_iff check_c436ee3d9097_45 e
example : tests check_c436ee3d9097_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十五条（节选）　筹备组应当自成立之日起六十日内组织召开首次业主大会会议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b41c2e8766ba_15 : Rule :=
  ⟨"筹备组", "本分句依上下文确定的适用主体", "", "自成立之日起六十日内组织召开首次业主大会会议", .duty⟩
theorem rule_b41c2e8766ba_15 (e : Evidence) :
    review check_b41c2e8766ba_15 e = outcome check_b41c2e8766ba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_15.context = .yes ∧ e.party check_b41c2e8766ba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_15.action = .yes ∧ qualification check_b41c2e8766ba_15 e = .yes :=
  review_iff check_b41c2e8766ba_15 e
example : tests check_b41c2e8766ba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十七条（节选）　业主大会会议可以采用集体讨论或者书面征求意见的形式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b41c2e8766ba_17 : Rule :=
  ⟨"业主大会会议", "业主大会会议", "", "采用集体讨论或者书面征求意见的形式", .choice⟩
theorem rule_b41c2e8766ba_17 (e : Evidence) :
    review check_b41c2e8766ba_17 e = outcome check_b41c2e8766ba_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_17.context = .yes ∧ e.party check_b41c2e8766ba_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_17.action = .yes ∧ qualification check_b41c2e8766ba_17 e = .yes :=
  review_iff check_b41c2e8766ba_17 e
example : tests check_b41c2e8766ba_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十六条（节选）　业主、物业使用人、物业服务人应当遵守法律、法规和规章的规定以及管理规约的约定，按照规划用途合理、安全使用物业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b41c2e8766ba_46 : Rule :=
  ⟨"业主、物业使用人、物业服务人", "本分句依上下文确定的适用主体", "", "遵守法律、法规和规章的规定以及管理规约的约定，按照规划用途合理、安全使用物业", .duty⟩
theorem rule_b41c2e8766ba_46 (e : Evidence) :
    review check_b41c2e8766ba_46 e = outcome check_b41c2e8766ba_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_46.context = .yes ∧ e.party check_b41c2e8766ba_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_46.action = .yes ∧ qualification check_b41c2e8766ba_46 e = .yes :=
  review_iff check_b41c2e8766ba_46 e
example : tests check_b41c2e8766ba_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十条（节选）　新建物业服务区域内的供电、供水、供热、供气、通信、有线电视等专业经营设施设备及其安装，应当符合国家技术标准和专业技术规范；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b41c2e8766ba_50 : Rule :=
  ⟨"新建物业服务区域内的供电、供水、供热、供气、通信、有线电视等专业经营设施设备及其安装，", "本分句依上下文确定的适用主体", "", "符合国家技术标准和专业技术规范", .duty⟩
theorem rule_b41c2e8766ba_50 (e : Evidence) :
    review check_b41c2e8766ba_50 e = outcome check_b41c2e8766ba_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_50.context = .yes ∧ e.party check_b41c2e8766ba_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_50.action = .yes ∧ qualification check_b41c2e8766ba_50 e = .yes :=
  review_iff check_b41c2e8766ba_50 e
example : tests check_b41c2e8766ba_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六十条（节选）　城市管理、园林绿化、应急管理、消防救援机构等相关部门和单位，应当建立物业管理行政执法片区责任制度和行政执法移交衔接机制，在物业服务区域内显著位置公布执法事项和联系方式，依法查处物业服务区域内的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b41c2e8766ba_60 : Rule :=
  ⟨"城市管理、园林绿化、应急管理、消防救援机构等相关部门和单位，", "本分句依上下文确定的适用主体", "", "建立物业管理行政执法片区责任制度和行政执法移交衔接机制，在物业服务区域内显著位置公布执法事项和联系方式，依法查处物业服务区域内的违法行为", .duty⟩
theorem rule_b41c2e8766ba_60 (e : Evidence) :
    review check_b41c2e8766ba_60 e = outcome check_b41c2e8766ba_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_60.context = .yes ∧ e.party check_b41c2e8766ba_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_60.action = .yes ∧ qualification check_b41c2e8766ba_60 e = .yes :=
  review_iff check_b41c2e8766ba_60 e
example : tests check_b41c2e8766ba_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十二条（节选）　管护责任人应当按照市林业行政主管部门制定的生态林管护规范，做好林木管护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffd240a1b87f_22 : Rule :=
  ⟨"管护责任人", "管护责任人", "", "按照市林业行政主管部门制定的生态林管护规范，做好林木管护工作", .duty⟩
theorem rule_ffd240a1b87f_22 (e : Evidence) :
    review check_ffd240a1b87f_22 e = outcome check_ffd240a1b87f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffd240a1b87f_22.context = .yes ∧ e.party check_ffd240a1b87f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffd240a1b87f_22.action = .yes ∧ qualification check_ffd240a1b87f_22 e = .yes :=
  review_iff check_ffd240a1b87f_22 e
example : tests check_ffd240a1b87f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十三条（节选）　科技成果通过鉴定后，在确保技术秘密的前提下，应当以多种形式向公众进行科普宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ed205d25778_33 : Rule :=
  ⟨"科技成果通过鉴定后，在确保技术秘密的前提下，", "本分句依上下文确定的适用主体", "", "以多种形式向公众进行科普宣传", .duty⟩
theorem rule_0ed205d25778_33 (e : Evidence) :
    review check_0ed205d25778_33 e = outcome check_0ed205d25778_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ed205d25778_33.context = .yes ∧ e.party check_0ed205d25778_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ed205d25778_33.action = .yes ∧ qualification check_0ed205d25778_33 e = .yes :=
  review_iff check_0ed205d25778_33 e
example : tests check_0ed205d25778_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第六条（节选）　广播、电视、报刊等新闻媒体应当大力宣传节约用水的法律、法规、规章、政策，宣传节约用水先进典型和先进经验，对浪费用水的行为予以披露，普及节约用水知识，增强全民的节水意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93431f97273a_6 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体", "本分句依上下文确定的适用主体", "", "大力宣传节约用水的法律、法规、规章、政策，宣传节约用水先进典型和先进经验，对浪费用水的行为予以披露，普及节约用水知识，增强全民的节水意识", .duty⟩
theorem rule_93431f97273a_6 (e : Evidence) :
    review check_93431f97273a_6 e = outcome check_93431f97273a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_93431f97273a_6.context = .yes ∧ e.party check_93431f97273a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93431f97273a_6.action = .yes ∧ qualification check_93431f97273a_6 e = .yes :=
  review_iff check_93431f97273a_6 e
example : tests check_93431f97273a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第七条（节选）　市交通运输行政主管部门、公安机关交通管理部门应当重点检查铁路车站、飞机场、长途客运站、地铁站、医院、高等院校、商业中心、宾馆周边等人员密集场所，加强巡查，查处非法客运行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_655318b15074_7 : Rule :=
  ⟨"市交通运输行政主管部门、公安机关交通管理部门", "市交通运输行政主管部门、公安机关交通管理部门", "", "重点检查铁路车站、飞机场、长途客运站、地铁站、医院、高等院校、商业中心、宾馆周边等人员密集场所，加强巡查，查处非法客运行为", .duty⟩
theorem rule_655318b15074_7 (e : Evidence) :
    review check_655318b15074_7 e = outcome check_655318b15074_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_655318b15074_7.context = .yes ∧ e.party check_655318b15074_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655318b15074_7.action = .yes ∧ qualification check_655318b15074_7 e = .yes :=
  review_iff check_655318b15074_7 e
example : tests check_655318b15074_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第八条（节选）　市交通运输行政主管部门、公安机关依法收集的录音、录像等视听资料和证人证言、检查笔录等，可以作为认定非法客运行为的证据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_655318b15074_8 : Rule :=
  ⟨"市交通运输行政主管部门、公安机关依法收集的录音、录像等视听资料和证人证言、检查笔录等，", "本分句依上下文确定的适用主体", "", "作为认定非法客运行为的证据", .choice⟩
theorem rule_655318b15074_8 (e : Evidence) :
    review check_655318b15074_8 e = outcome check_655318b15074_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_655318b15074_8.context = .yes ∧ e.party check_655318b15074_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655318b15074_8.action = .yes ∧ qualification check_655318b15074_8 e = .yes :=
  review_iff check_655318b15074_8 e
example : tests check_655318b15074_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十六条（节选）　市、贾鲁河流域县级人民政府应当根据城镇发展实际，统筹规划建设城镇污水收集和处理设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_630ed554cab9_36 : Rule :=
  ⟨"市、贾鲁河流域县级人民政府", "市、贾鲁河流域县级人民政府", "", "根据城镇发展实际，统筹规划建设城镇污水收集和处理设施", .duty⟩
theorem rule_630ed554cab9_36 (e : Evidence) :
    review check_630ed554cab9_36 e = outcome check_630ed554cab9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_630ed554cab9_36.context = .yes ∧ e.party check_630ed554cab9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_630ed554cab9_36.action = .yes ∧ qualification check_630ed554cab9_36 e = .yes :=
  review_iff check_630ed554cab9_36 e
example : tests check_630ed554cab9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十一条（节选）　利用郑韩故城遗址拍摄电影、电视等影像资料以及举办大型活动的，拍摄单位或者举办者应当制定文物保护方案，依法履行报批手续，并采取相应防护措施，确保郑韩故城遗址安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfe2488d6c84_31 : Rule :=
  ⟨"利用郑韩故城遗址拍摄电影、电视等影像资料以及举办大型活动的，拍摄单位或者举办者", "本分句依上下文确定的适用主体", "", "制定文物保护方案，依法履行报批手续，并采取相应防护措施，确保郑韩故城遗址安全", .duty⟩
theorem rule_bfe2488d6c84_31 (e : Evidence) :
    review check_bfe2488d6c84_31 e = outcome check_bfe2488d6c84_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfe2488d6c84_31.context = .yes ∧ e.party check_bfe2488d6c84_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfe2488d6c84_31.action = .yes ∧ qualification check_bfe2488d6c84_31 e = .yes :=
  review_iff check_bfe2488d6c84_31 e
example : tests check_bfe2488d6c84_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十一条（节选）　对依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7acf1d803c0b_21 : Rule :=
  ⟨"对依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_7acf1d803c0b_21 (e : Evidence) :
    review check_7acf1d803c0b_21 e = outcome check_7acf1d803c0b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7acf1d803c0b_21.context = .yes ∧ e.party check_7acf1d803c0b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7acf1d803c0b_21.action = .yes ∧ qualification check_7acf1d803c0b_21 e = .yes :=
  review_iff check_7acf1d803c0b_21 e
example : tests check_7acf1d803c0b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第四条（节选）　预防职务犯罪工作应当纳入经济社会发展的总体规划，建立专门机关指导督促、有关职能部门配合、单位各负其责、社会各界共同参与的工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16219c7d61df_4 : Rule :=
  ⟨"预防职务犯罪工作", "预防职务犯罪工作", "", "纳入经济社会发展的总体规划，建立专门机关指导督促、有关职能部门配合、单位各负其责、社会各界共同参与的工作机制", .duty⟩
theorem rule_16219c7d61df_4 (e : Evidence) :
    review check_16219c7d61df_4 e = outcome check_16219c7d61df_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_16219c7d61df_4.context = .yes ∧ e.party check_16219c7d61df_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16219c7d61df_4.action = .yes ∧ qualification check_16219c7d61df_4 e = .yes :=
  review_iff check_16219c7d61df_4 e
example : tests check_16219c7d61df_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
