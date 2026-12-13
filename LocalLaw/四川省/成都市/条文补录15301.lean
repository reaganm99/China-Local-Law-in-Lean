import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第九条（节选）　渔业行政主管部门及其所属的渔政监督管理机构，应当与水务、市场监管、公安、生态环境、卫生健康、交通运输等部门相互协作，督促检查渔业法律、法规的实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10943c2a2fd2_9 : Rule :=
  ⟨"渔业行政主管部门及其所属的渔政监督管理机构，", "本分句依上下文确定的适用主体", "", "与水务、市场监管、公安、生态环境、卫生健康、交通运输等部门相互协作，督促检查渔业法律、法规的实施", .duty⟩
theorem rule_10943c2a2fd2_9 (e : Evidence) :
    review check_10943c2a2fd2_9 e = outcome check_10943c2a2fd2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_10943c2a2fd2_9.context = .yes ∧ e.party check_10943c2a2fd2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10943c2a2fd2_9.action = .yes ∧ qualification check_10943c2a2fd2_9 e = .yes :=
  review_iff check_10943c2a2fd2_9 e
example : tests check_10943c2a2fd2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十一条（节选）　市和区（市）县人民政府鼓励单位和个人充分利用确定养殖的水域、滩涂发展养殖业，对有利于渔业生产的建设项目和养殖新技术、新品种的推广应用，应当在资金、物资、技术等方面给予支持和扶持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10943c2a2fd2_11 : Rule :=
  ⟨"市和区（市）县人民政府鼓励单位和个人充分利用确定养殖的水域、滩涂发展养殖业，对有利于渔业生产的建设项目和养殖新技术、新品种的推广应用，", "本分句依上下文确定的适用主体", "", "在资金、物资、技术等方面给予支持和扶持", .duty⟩
theorem rule_10943c2a2fd2_11 (e : Evidence) :
    review check_10943c2a2fd2_11 e = outcome check_10943c2a2fd2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_10943c2a2fd2_11.context = .yes ∧ e.party check_10943c2a2fd2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10943c2a2fd2_11.action = .yes ∧ qualification check_10943c2a2fd2_11 e = .yes :=
  review_iff check_10943c2a2fd2_11 e
example : tests check_10943c2a2fd2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十条（节选）　区（市）县渔业行政主管部门批准发放的捕捞许可证，不得超过市渔业行政主管部门下达的控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10943c2a2fd2_20 : Rule :=
  ⟨"区（市）县渔业行政主管部门批准发放的捕捞许可证，", "本分句依上下文确定的适用主体", "", "超过市渔业行政主管部门下达的控制指标", .ban⟩
theorem rule_10943c2a2fd2_20 (e : Evidence) :
    review check_10943c2a2fd2_20 e = outcome check_10943c2a2fd2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_10943c2a2fd2_20.context = .yes ∧ e.party check_10943c2a2fd2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10943c2a2fd2_20.action = .yes ∧ qualification check_10943c2a2fd2_20 e = .yes :=
  review_iff check_10943c2a2fd2_20 e
example : tests check_10943c2a2fd2_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十三条（节选）　因养殖或者其它特殊需要，在本市天然水域采捕国家、省重点保护濒危水生物种及其产品，以及有重要经济价值水生动物卵、苗种、怀卵亲体的，应当按有关规定办理审批手续，在指定区域和时间内，按照限额采集捕捞。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10943c2a2fd2_23 : Rule :=
  ⟨"因养殖或者其它特殊需要，在本市天然水域采捕国家、省重点保护濒危水生物种及其产品，以及有重要经济价值水生动物卵、苗种、怀卵亲体的，", "本分句依上下文确定的适用主体", "", "按有关规定办理审批手续，在指定区域和时间内，按照限额采集捕捞", .duty⟩
theorem rule_10943c2a2fd2_23 (e : Evidence) :
    review check_10943c2a2fd2_23 e = outcome check_10943c2a2fd2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_10943c2a2fd2_23.context = .yes ∧ e.party check_10943c2a2fd2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10943c2a2fd2_23.action = .yes ∧ qualification check_10943c2a2fd2_23 e = .yes :=
  review_iff check_10943c2a2fd2_23 e
example : tests check_10943c2a2fd2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第十五条（节选）　医疗机构应当倡导自身储血、自体输血。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6da7749e7e3_15 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "倡导自身储血、自体输血", .duty⟩
theorem rule_a6da7749e7e3_15 (e : Evidence) :
    review check_a6da7749e7e3_15 e = outcome check_a6da7749e7e3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6da7749e7e3_15.context = .yes ∧ e.party check_a6da7749e7e3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6da7749e7e3_15.action = .yes ∧ qualification check_a6da7749e7e3_15 e = .yes :=
  review_iff check_a6da7749e7e3_15 e
example : tests check_a6da7749e7e3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十三条（节选）　管委会应当加强绿化控制带内湖泊湿地和湖岸线保护，在湖滨带设置生物多样性保护、水质净化、水土保持与护岸等功能区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd93cda3a578_23 : Rule :=
  ⟨"管委会", "本分句依上下文确定的适用主体", "", "加强绿化控制带内湖泊湿地和湖岸线保护，在湖滨带设置生物多样性保护、水质净化、水土保持与护岸等功能区", .duty⟩
theorem rule_fd93cda3a578_23 (e : Evidence) :
    review check_fd93cda3a578_23 e = outcome check_fd93cda3a578_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd93cda3a578_23.context = .yes ∧ e.party check_fd93cda3a578_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd93cda3a578_23.action = .yes ∧ qualification check_fd93cda3a578_23 e = .yes :=
  review_iff check_fd93cda3a578_23 e
example : tests check_fd93cda3a578_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二条（节选）　在本市行政区域内从事产品生产、销售的，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c9af649edd1_2 : Rule :=
  ⟨"在本市行政区域内从事产品生产、销售的，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_6c9af649edd1_2 (e : Evidence) :
    review check_6c9af649edd1_2 e = outcome check_6c9af649edd1_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_2.context = .yes ∧ e.party check_6c9af649edd1_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_2.action = .yes ∧ qualification check_6c9af649edd1_2 e = .yes :=
  review_iff check_6c9af649edd1_2 e
example : tests check_6c9af649edd1_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第八条（节选）　生产者和销售者应当对其生产、销售的产品质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c9af649edd1_8 : Rule :=
  ⟨"生产者和销售者", "本分句依上下文确定的适用主体", "", "对其生产、销售的产品质量负责", .duty⟩
theorem rule_6c9af649edd1_8 (e : Evidence) :
    review check_6c9af649edd1_8 e = outcome check_6c9af649edd1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_8.context = .yes ∧ e.party check_6c9af649edd1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_8.action = .yes ∧ qualification check_6c9af649edd1_8 e = .yes :=
  review_iff check_6c9af649edd1_8 e
example : tests check_6c9af649edd1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十六条（节选）　产品质量监督部门、工商行政管理部门或者其他国家机关、具有行政管理职能的组织以及产品质量检验机构不得向社会推荐生产者的产品；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c9af649edd1_16 : Rule :=
  ⟨"产品质量监督部门、工商行政管理部门或者其他国家机关、具有行政管理职能的组织以及产品质量检验机构", "产品质量监督部门、工商行政管理部门或者其他国家机关、具有行政管理职能的组织以及产品质量检验机构", "", "向社会推荐生产者的产品", .ban⟩
theorem rule_6c9af649edd1_16 (e : Evidence) :
    review check_6c9af649edd1_16 e = outcome check_6c9af649edd1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_16.context = .yes ∧ e.party check_6c9af649edd1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_16.action = .yes ∧ qualification check_6c9af649edd1_16 e = .yes :=
  review_iff check_6c9af649edd1_16 e
example : tests check_6c9af649edd1_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二十四条（节选）　行政执法人员对生产者、销售者的技术秘密和商业秘密应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c9af649edd1_24 : Rule :=
  ⟨"行政执法人员对生产者、销售者的技术秘密和商业秘密", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_6c9af649edd1_24 (e : Evidence) :
    review check_6c9af649edd1_24 e = outcome check_6c9af649edd1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_24.context = .yes ∧ e.party check_6c9af649edd1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_24.action = .yes ∧ qualification check_6c9af649edd1_24 e = .yes :=
  review_iff check_6c9af649edd1_24 e
example : tests check_6c9af649edd1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，践行“有需必应、无事不扰”服务理念，尊重市场主体地位，以市场主体需求为导向，以政府职能转变为核心，以智慧蓉城建设为支撑，对标国际国内先进水平，创新体制机制，强化协同联动，完善法治保障，降低制度性交易成本，为各类市场主体营造稳定、公平、透明、可预期的营商环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aafa900937ca_3 : Rule :=
  ⟨"优化营商环境", "本分句依上下文确定的适用主体", "", "坚持市场化、法治化、国际化原则，践行“有需必应、无事不扰”服务理念，尊重市场主体地位，以市场主体需求为导向，以政府职能转变为核心，以智慧蓉城建设为支撑，对标国际国内先进水平，创新体制机制，强化协同联动，完善法治保障，降低制度性交易成本，为各类市场主体营造稳定、公平、透明、可预期的营商环境", .duty⟩
theorem rule_aafa900937ca_3 (e : Evidence) :
    review check_aafa900937ca_3 e = outcome check_aafa900937ca_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_aafa900937ca_3.context = .yes ∧ e.party check_aafa900937ca_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aafa900937ca_3.action = .yes ∧ qualification check_aafa900937ca_3 e = .yes :=
  review_iff check_aafa900937ca_3 e
example : tests check_aafa900937ca_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第四十一条（节选）　市和区（市）县人民政府及其有关部门应当在政务服务中积极推广使用电子证照、电子印章、电子签名、电子档案，推动企业电子印章与电子营业执照同步免费发放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aafa900937ca_41 : Rule :=
  ⟨"市和区（市）县人民政府及其有关部门", "市和区（市）县人民政府及其有关部门", "", "在政务服务中积极推广使用电子证照、电子印章、电子签名、电子档案，推动企业电子印章与电子营业执照同步免费发放", .duty⟩
theorem rule_aafa900937ca_41 (e : Evidence) :
    review check_aafa900937ca_41 e = outcome check_aafa900937ca_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_aafa900937ca_41.context = .yes ∧ e.party check_aafa900937ca_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aafa900937ca_41.action = .yes ∧ qualification check_aafa900937ca_41 e = .yes :=
  review_iff check_aafa900937ca_41 e
example : tests check_aafa900937ca_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第九条（节选）　市和县（市、区）人民政府应当加强律师人才队伍建设，将律师人才的培养和引进纳入本市人才规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec88b77a0d40_9 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "", "加强律师人才队伍建设，将律师人才的培养和引进纳入本市人才规划", .duty⟩
theorem rule_ec88b77a0d40_9 (e : Evidence) :
    review check_ec88b77a0d40_9 e = outcome check_ec88b77a0d40_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec88b77a0d40_9.context = .yes ∧ e.party check_ec88b77a0d40_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec88b77a0d40_9.action = .yes ∧ qualification check_ec88b77a0d40_9 e = .yes :=
  review_iff check_ec88b77a0d40_9 e
example : tests check_ec88b77a0d40_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第七条（节选）　市级相关部门和县（市、区）人民政府可以委托符合条件的社会组织实施犬只收容、无害化处理等养犬管理的具体事务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee8c05b55d4d_7 : Rule :=
  ⟨"市级相关部门和县（市、区）人民政府", "市级相关部门和县（市、区）人民政府", "", "委托符合条件的社会组织实施犬只收容、无害化处理等养犬管理的具体事务", .choice⟩
theorem rule_ee8c05b55d4d_7 (e : Evidence) :
    review check_ee8c05b55d4d_7 e = outcome check_ee8c05b55d4d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_7.context = .yes ∧ e.party check_ee8c05b55d4d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_7.action = .yes ∧ qualification check_ee8c05b55d4d_7 e = .yes :=
  review_iff check_ee8c05b55d4d_7 e
example : tests check_ee8c05b55d4d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十一条（节选）　市和县（市、区）人民政府公安机关应当会同农业农村、城市管理等部门建立养犬管理电子档案，实现犬只管理信息共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee8c05b55d4d_21 : Rule :=
  ⟨"市和县（市、区）人民政府公安机关", "市和县（市、区）人民政府公安机关", "", "会同农业农村、城市管理等部门建立养犬管理电子档案，实现犬只管理信息共享", .duty⟩
theorem rule_ee8c05b55d4d_21 (e : Evidence) :
    review check_ee8c05b55d4d_21 e = outcome check_ee8c05b55d4d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_21.context = .yes ∧ e.party check_ee8c05b55d4d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_21.action = .yes ∧ qualification check_ee8c05b55d4d_21 e = .yes :=
  review_iff check_ee8c05b55d4d_21 e
example : tests check_ee8c05b55d4d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十三条（节选）　对确认患有狂犬病和死亡的犬只，应当依法采取无害化处理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee8c05b55d4d_33 : Rule :=
  ⟨"对确认患有狂犬病和死亡的犬只，", "本分句依上下文确定的适用主体", "依法", "采取无害化处理措施", .duty⟩
theorem rule_ee8c05b55d4d_33 (e : Evidence) :
    review check_ee8c05b55d4d_33 e = outcome check_ee8c05b55d4d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_33.context = .yes ∧ e.party check_ee8c05b55d4d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_33.action = .yes ∧ qualification check_ee8c05b55d4d_33 e = .yes :=
  review_iff check_ee8c05b55d4d_33 e
example : tests check_ee8c05b55d4d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第四十条（节选）　危险犬只以及其他伤人犬只被依法没收后，不得再以领养等任何方式进入社会。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee8c05b55d4d_40 : Rule :=
  ⟨"危险犬只以及其他伤人犬只被依法没收后，", "本分句依上下文确定的适用主体", "", "再以领养等任何方式进入社会", .ban⟩
theorem rule_ee8c05b55d4d_40 (e : Evidence) :
    review check_ee8c05b55d4d_40 e = outcome check_ee8c05b55d4d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_40.context = .yes ∧ e.party check_ee8c05b55d4d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_40.action = .yes ∧ qualification check_ee8c05b55d4d_40 e = .yes :=
  review_iff check_ee8c05b55d4d_40 e
example : tests check_ee8c05b55d4d_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二十五条（节选）　对于影响、危害古树名木正常生长的生产、经营、生活设施或者建筑物，古树名木主管部门应当责令所有权人或者日常养护责任人限期采取措施，消除影响和危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_986f4c53a5f9_25 : Rule :=
  ⟨"对于影响、危害古树名木正常生长的生产、经营、生活设施或者建筑物", "古树名木主管部门", "", "责令所有权人或者日常养护责任人限期采取措施，消除影响和危害", .duty⟩
theorem rule_986f4c53a5f9_25 (e : Evidence) :
    review check_986f4c53a5f9_25 e = outcome check_986f4c53a5f9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_986f4c53a5f9_25.context = .yes ∧ e.party check_986f4c53a5f9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986f4c53a5f9_25.action = .yes ∧ qualification check_986f4c53a5f9_25 e = .yes :=
  review_iff check_986f4c53a5f9_25 e
example : tests check_986f4c53a5f9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第三条（节选）　园林绿化应当坚持生态、景观、文化统一协调和节约资源的原则，保护和利用原有水体、地形地貌、植被和历史文化遗址等自然、人文资源，形成以遮荫乔木为主体、多种植物合理配置的种植结构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09c8087cfe6e_3 : Rule :=
  ⟨"园林绿化", "本分句依上下文确定的适用主体", "", "坚持生态、景观、文化统一协调和节约资源的原则，保护和利用原有水体、地形地貌、植被和历史文化遗址等自然、人文资源，形成以遮荫乔木为主体、多种植物合理配置的种植结构", .duty⟩
theorem rule_09c8087cfe6e_3 (e : Evidence) :
    review check_09c8087cfe6e_3 e = outcome check_09c8087cfe6e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_09c8087cfe6e_3.context = .yes ∧ e.party check_09c8087cfe6e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09c8087cfe6e_3.action = .yes ∧ qualification check_09c8087cfe6e_3 e = .yes :=
  review_iff check_09c8087cfe6e_3 e
example : tests check_09c8087cfe6e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十六条（节选）　已经制定综合管廊规划的区域，应当集中敷设电信电缆、电力电缆、给水管道等管线。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b453f2f8185_16 : Rule :=
  ⟨"已经制定综合管廊规划的区域，", "本分句依上下文确定的适用主体", "", "集中敷设电信电缆、电力电缆、给水管道等管线", .duty⟩
theorem rule_0b453f2f8185_16 (e : Evidence) :
    review check_0b453f2f8185_16 e = outcome check_0b453f2f8185_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b453f2f8185_16.context = .yes ∧ e.party check_0b453f2f8185_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b453f2f8185_16.action = .yes ∧ qualification check_0b453f2f8185_16 e = .yes :=
  review_iff check_0b453f2f8185_16 e
example : tests check_0b453f2f8185_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十八条（节选）　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，市或者区（市）县人民政府可以责成有关部门依法采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8fa2328d344_78 : Rule :=
  ⟨"城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "市或者区（市）县人民政府", "", "责成有关部门依法采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_e8fa2328d344_78 (e : Evidence) :
    review check_e8fa2328d344_78 e = outcome check_e8fa2328d344_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8fa2328d344_78.context = .yes ∧ e.party check_e8fa2328d344_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8fa2328d344_78.action = .yes ∧ qualification check_e8fa2328d344_78 e = .yes :=
  review_iff check_e8fa2328d344_78 e
example : tests check_e8fa2328d344_78 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第三十条（节选）　劝阻、制止无效的，运营企业可以拒绝为其提供客运服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcffcea8d02f_30 : Rule :=
  ⟨"劝阻、制止无效的", "运营企业", "", "拒绝为其提供客运服务", .choice⟩
theorem rule_dcffcea8d02f_30 (e : Evidence) :
    review check_dcffcea8d02f_30 e = outcome check_dcffcea8d02f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcffcea8d02f_30.context = .yes ∧ e.party check_dcffcea8d02f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcffcea8d02f_30.action = .yes ∧ qualification check_dcffcea8d02f_30 e = .yes :=
  review_iff check_dcffcea8d02f_30 e
example : tests check_dcffcea8d02f_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十六条（节选）　水务、林业等主管部门应当会同有关部门，对锦江、沙河、江安河等河流、湖泊、水库、湿地划定保护范围，并在河流水系专项规划中明确水体保护范围内的保护要求和控制指标，严格保护水体自然风貌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bd4cf5abcf3_26 : Rule :=
  ⟨"水务、林业等主管部门", "水务、林业等主管部门", "", "会同有关部门，对锦江、沙河、江安河等河流、湖泊、水库、湿地划定保护范围，并在河流水系专项规划中明确水体保护范围内的保护要求和控制指标，严格保护水体自然风貌", .duty⟩
theorem rule_9bd4cf5abcf3_26 (e : Evidence) :
    review check_9bd4cf5abcf3_26 e = outcome check_9bd4cf5abcf3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bd4cf5abcf3_26.context = .yes ∧ e.party check_9bd4cf5abcf3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bd4cf5abcf3_26.action = .yes ∧ qualification check_9bd4cf5abcf3_26 e = .yes :=
  review_iff check_9bd4cf5abcf3_26 e
example : tests check_9bd4cf5abcf3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十七条（节选）　鼓励城市轨道交通车站、通道与周边建（构）筑物之间互连互通，相邻的连接通道应当按照便利共享的原则合理利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41d7b33bcc53_17 : Rule :=
  ⟨"鼓励城市轨道交通车站、通道与周边建（构）筑物之间互连互通，相邻的连接通道", "本分句依上下文确定的适用主体", "", "按照便利共享的原则合理利用", .duty⟩
theorem rule_41d7b33bcc53_17 (e : Evidence) :
    review check_41d7b33bcc53_17 e = outcome check_41d7b33bcc53_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_41d7b33bcc53_17.context = .yes ∧ e.party check_41d7b33bcc53_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41d7b33bcc53_17.action = .yes ∧ qualification check_41d7b33bcc53_17 e = .yes :=
  review_iff check_41d7b33bcc53_17 e
example : tests check_41d7b33bcc53_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十一条（节选）　城市轨道交通建设工程开工前，公安机关应当会同住建、交通运输、城市管理等部门和城市轨道交通建设单位编制交通组织方案，避免或者减少工程施工对城市道路交通的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41d7b33bcc53_21 : Rule :=
  ⟨"城市轨道交通建设工程开工前", "公安机关", "", "会同住建、交通运输、城市管理等部门和城市轨道交通建设单位编制交通组织方案，避免或者减少工程施工对城市道路交通的影响", .duty⟩
theorem rule_41d7b33bcc53_21 (e : Evidence) :
    review check_41d7b33bcc53_21 e = outcome check_41d7b33bcc53_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_41d7b33bcc53_21.context = .yes ∧ e.party check_41d7b33bcc53_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41d7b33bcc53_21.action = .yes ∧ qualification check_41d7b33bcc53_21 e = .yes :=
  review_iff check_41d7b33bcc53_21 e
example : tests check_41d7b33bcc53_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十二条（节选）　无民事行为能力人，应当在陪护下进站乘车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41d7b33bcc53_42 : Rule :=
  ⟨"无民事行为能力人，", "本分句依上下文确定的适用主体", "", "在陪护下进站乘车", .duty⟩
theorem rule_41d7b33bcc53_42 (e : Evidence) :
    review check_41d7b33bcc53_42 e = outcome check_41d7b33bcc53_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_41d7b33bcc53_42.context = .yes ∧ e.party check_41d7b33bcc53_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41d7b33bcc53_42.action = .yes ∧ qualification check_41d7b33bcc53_42 e = .yes :=
  review_iff check_41d7b33bcc53_42 e
example : tests check_41d7b33bcc53_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十五条（节选）　城市轨道交通特别保护区内，除必需的市政、公路水运、园林、环卫、人防、城市轨道交通工程、与城市轨道交通工程相连接的通道工程、轨道交通场站综合开发工程，以及已经规划批准的或者对现有建（构）筑物进行改（扩）建并已经取得许可手续的建设工程外，不得进行其他建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41d7b33bcc53_55 : Rule :=
  ⟨"城市轨道交通特别保护区内，除必需的市政、公路水运、园林、环卫、人防、城市轨道交通工程、与城市轨道交通工程相连接的通道工程、轨道交通场站综合开发工程，以及已经规划批准的或者对现有建（构）筑物进行改（扩）建并已经取得许可手续的建设工程外，", "本分句依上下文确定的适用主体", "", "进行其他建设活动", .ban⟩
theorem rule_41d7b33bcc53_55 (e : Evidence) :
    review check_41d7b33bcc53_55 e = outcome check_41d7b33bcc53_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_41d7b33bcc53_55.context = .yes ∧ e.party check_41d7b33bcc53_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41d7b33bcc53_55.action = .yes ∧ qualification check_41d7b33bcc53_55 e = .yes :=
  review_iff check_41d7b33bcc53_55 e
example : tests check_41d7b33bcc53_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十六条（节选）　在大遗址建设控制地带内进行建设工程，应当与大遗址的历史文化风貌相协调，并按照文物保护法律、法规规定的程序报批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0dc2fec6ae05_16 : Rule :=
  ⟨"在大遗址建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "与大遗址的历史文化风貌相协调，并按照文物保护法律、法规规定的程序报批", .duty⟩
theorem rule_0dc2fec6ae05_16 (e : Evidence) :
    review check_0dc2fec6ae05_16 e = outcome check_0dc2fec6ae05_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc2fec6ae05_16.context = .yes ∧ e.party check_0dc2fec6ae05_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc2fec6ae05_16.action = .yes ∧ qualification check_0dc2fec6ae05_16 e = .yes :=
  review_iff check_0dc2fec6ae05_16 e
example : tests check_0dc2fec6ae05_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第十三条（节选）　举行集会、游行、示威时，负责人应当佩戴明显标志，负责维持秩序，并指定不少于参加集会、游行、示威人数五分之一的人员佩戴统一标志，协助执勤的人民警察维持秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d86a13c6cdcb_13 : Rule :=
  ⟨"举行集会、游行、示威时", "负责人", "", "佩戴明显标志，负责维持秩序，并指定不少于参加集会、游行、示威人数五分之一的人员佩戴统一标志，协助执勤的人民警察维持秩序", .duty⟩
theorem rule_d86a13c6cdcb_13 (e : Evidence) :
    review check_d86a13c6cdcb_13 e = outcome check_d86a13c6cdcb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d86a13c6cdcb_13.context = .yes ∧ e.party check_d86a13c6cdcb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d86a13c6cdcb_13.action = .yes ∧ qualification check_d86a13c6cdcb_13 e = .yes :=
  review_iff check_d86a13c6cdcb_13 e
example : tests check_d86a13c6cdcb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第五十四条（节选）　公安、市场监管等部门发现经营者、驾驶员和车辆有不再符合本条例规定的许可条件或者存在可能影响正常营运情形的，应当及时将相关信息通报交通运输主管部门依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_113683b3c590_54 : Rule :=
  ⟨"公安、市场监管等部门发现经营者、驾驶员和车辆有不再符合本条例规定的许可条件或者存在可能影响正常营运情形的，", "本分句依上下文确定的适用主体", "及时", "将相关信息通报交通运输主管部门依法处理", .duty⟩
theorem rule_113683b3c590_54 (e : Evidence) :
    review check_113683b3c590_54 e = outcome check_113683b3c590_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_113683b3c590_54.context = .yes ∧ e.party check_113683b3c590_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113683b3c590_54.action = .yes ∧ qualification check_113683b3c590_54 e = .yes :=
  review_iff check_113683b3c590_54 e
example : tests check_113683b3c590_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十六条（节选）　超高、超重、超长、超宽车辆或者履带车、铁轮车通过城市道路的，应当征得市政工程设施主管部门同意，采取必要的防护措施，悬挂明显标志，按照公安机关指定的时间、路线、时速行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d62371b0773_26 : Rule :=
  ⟨"超高、超重、超长、超宽车辆或者履带车、铁轮车通过城市道路的，", "本分句依上下文确定的适用主体", "", "征得市政工程设施主管部门同意，采取必要的防护措施，悬挂明显标志，按照公安机关指定的时间、路线、时速行驶", .duty⟩
theorem rule_9d62371b0773_26 (e : Evidence) :
    review check_9d62371b0773_26 e = outcome check_9d62371b0773_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d62371b0773_26.context = .yes ∧ e.party check_9d62371b0773_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d62371b0773_26.action = .yes ∧ qualification check_9d62371b0773_26 e = .yes :=
  review_iff check_9d62371b0773_26 e
example : tests check_9d62371b0773_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十四条（节选）　施工单位应当按照规定办理建设施工现场安全监督手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d299359a93b4_14 : Rule :=
  ⟨"施工单位", "施工单位", "", "按照规定办理建设施工现场安全监督手续", .duty⟩
theorem rule_d299359a93b4_14 (e : Evidence) :
    review check_d299359a93b4_14 e = outcome check_d299359a93b4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d299359a93b4_14.context = .yes ∧ e.party check_d299359a93b4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d299359a93b4_14.action = .yes ∧ qualification check_d299359a93b4_14 e = .yes :=
  review_iff check_d299359a93b4_14 e
example : tests check_d299359a93b4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十五条（节选）　防护网应当保持整洁、牢固、无破损。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d299359a93b4_25 : Rule :=
  ⟨"防护网", "本分句依上下文确定的适用主体", "", "保持整洁、牢固、无破损", .duty⟩
theorem rule_d299359a93b4_25 (e : Evidence) :
    review check_d299359a93b4_25 e = outcome check_d299359a93b4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d299359a93b4_25.context = .yes ∧ e.party check_d299359a93b4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d299359a93b4_25.action = .yes ∧ qualification check_d299359a93b4_25 e = .yes :=
  review_iff check_d299359a93b4_25 e
example : tests check_d299359a93b4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十五条（节选）　教育、卫生健康、体育、交通运输、文广旅、商务等行政主管部门应当组织专业力量定期检查学校、医院、场馆、车站、商场等公共建筑的房屋使用安全状况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdf4e9e1e583_15 : Rule :=
  ⟨"教育、卫生健康、体育、交通运输、文广旅、商务等行政主管部门", "教育、卫生健康、体育、交通运输、文广旅、商务等行政主管部门", "", "组织专业力量定期检查学校、医院、场馆、车站、商场等公共建筑的房屋使用安全状况", .duty⟩
theorem rule_fdf4e9e1e583_15 (e : Evidence) :
    review check_fdf4e9e1e583_15 e = outcome check_fdf4e9e1e583_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdf4e9e1e583_15.context = .yes ∧ e.party check_fdf4e9e1e583_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdf4e9e1e583_15.action = .yes ∧ qualification check_fdf4e9e1e583_15 e = .yes :=
  review_iff check_fdf4e9e1e583_15 e
example : tests check_fdf4e9e1e583_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三十九条（节选）　履行个人信息保护和数据安全管理职责的部门应当建立数据监管相关的投诉、举报制度，收到投诉、举报后及时依法处理，并对相关信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d102e837a934_39 : Rule :=
  ⟨"履行个人信息保护和数据安全管理职责的部门", "履行个人信息保护和数据安全管理职责的部门", "", "建立数据监管相关的投诉、举报制度，收到投诉、举报后及时依法处理，并对相关信息予以保密", .duty⟩
theorem rule_d102e837a934_39 (e : Evidence) :
    review check_d102e837a934_39 e = outcome check_d102e837a934_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d102e837a934_39.context = .yes ∧ e.party check_d102e837a934_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d102e837a934_39.action = .yes ∧ qualification check_d102e837a934_39 e = .yes :=
  review_iff check_d102e837a934_39 e
example : tests check_d102e837a934_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十九条（节选）　市和县（市、区）人民政府及有关部门应当畅通市场主体和社会公众参与智慧蓉城建设的渠道，建立健全城市机会清单发布机制和多元化的资金筹措机制，及时公开智慧蓉城建设需求，充分调动社会各方参与智慧蓉城建设的积极性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebf144c54044_19 : Rule :=
  ⟨"市和县（市、区）人民政府及有关部门", "市和县（市、区）人民政府及有关部门", "", "畅通市场主体和社会公众参与智慧蓉城建设的渠道，建立健全城市机会清单发布机制和多元化的资金筹措机制，及时公开智慧蓉城建设需求，充分调动社会各方参与智慧蓉城建设的积极性", .duty⟩
theorem rule_ebf144c54044_19 (e : Evidence) :
    review check_ebf144c54044_19 e = outcome check_ebf144c54044_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebf144c54044_19.context = .yes ∧ e.party check_ebf144c54044_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebf144c54044_19.action = .yes ∧ qualification check_ebf144c54044_19 e = .yes :=
  review_iff check_ebf144c54044_19 e
example : tests check_ebf144c54044_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第七条（节选）　父母或者其他监护人应当为未成年人的人身安全提供必要的物质和医疗保健条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_7 : Rule :=
  ⟨"父母或者其他监护人", "本分句依上下文确定的适用主体", "", "为未成年人的人身安全提供必要的物质和医疗保健条件", .duty⟩
theorem rule_999769ae7558_7 (e : Evidence) :
    review check_999769ae7558_7 e = outcome check_999769ae7558_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_7.context = .yes ∧ e.party check_999769ae7558_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_7.action = .yes ∧ qualification check_999769ae7558_7 e = .yes :=
  review_iff check_999769ae7558_7 e
example : tests check_999769ae7558_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第十三条（节选）　监护人和家庭中其他成年人应当确保家用电路、煤气和农药等可能危及未成年人安全的设施、器具、物品的安装、使用、放置符合有关安全规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_13 : Rule :=
  ⟨"监护人和家庭中其他成年人", "本分句依上下文确定的适用主体", "", "确保家用电路、煤气和农药等可能危及未成年人安全的设施、器具、物品的安装、使用、放置符合有关安全规定", .duty⟩
theorem rule_999769ae7558_13 (e : Evidence) :
    review check_999769ae7558_13 e = outcome check_999769ae7558_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_13.context = .yes ∧ e.party check_999769ae7558_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_13.action = .yes ∧ qualification check_999769ae7558_13 e = .yes :=
  review_iff check_999769ae7558_13 e
example : tests check_999769ae7558_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十九条（节选）　学校不得使用可能危及未成年人安全的建筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_29 : Rule :=
  ⟨"学校", "学校", "", "使用可能危及未成年人安全的建筑物", .ban⟩
theorem rule_999769ae7558_29 (e : Evidence) :
    review check_999769ae7558_29 e = outcome check_999769ae7558_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_29.context = .yes ∧ e.party check_999769ae7558_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_29.action = .yes ∧ qualification check_999769ae7558_29 e = .yes :=
  review_iff check_999769ae7558_29 e
example : tests check_999769ae7558_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十四条（节选）　上实验课前，教师应当有针对性地对学生进行安全教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_34 : Rule :=
  ⟨"上实验课前，教师", "本分句依上下文确定的适用主体", "", "有针对性地对学生进行安全教育", .duty⟩
theorem rule_999769ae7558_34 (e : Evidence) :
    review check_999769ae7558_34 e = outcome check_999769ae7558_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_34.context = .yes ∧ e.party check_999769ae7558_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_34.action = .yes ∧ qualification check_999769ae7558_34 e = .yes :=
  review_iff check_999769ae7558_34 e
example : tests check_999769ae7558_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十七条（节选）　学校组织学生参加校外活动，应当确保交通安全、活动安全、食品卫生安全等，配备必要的救护药品、器具和救护人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_37 : Rule :=
  ⟨"学校组织学生参加校外活动，", "本分句依上下文确定的适用主体", "", "确保交通安全、活动安全、食品卫生安全等，配备必要的救护药品、器具和救护人员", .duty⟩
theorem rule_999769ae7558_37 (e : Evidence) :
    review check_999769ae7558_37 e = outcome check_999769ae7558_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_37.context = .yes ∧ e.party check_999769ae7558_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_37.action = .yes ∧ qualification check_999769ae7558_37 e = .yes :=
  review_iff check_999769ae7558_37 e
example : tests check_999769ae7558_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十条（节选）　学生伤害事件发生后，学校应当及时采取救护措施，防止损害后果扩大。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_40 : Rule :=
  ⟨"学生伤害事件发生后", "学校", "及时", "采取救护措施，防止损害后果扩大", .duty⟩
theorem rule_999769ae7558_40 (e : Evidence) :
    review check_999769ae7558_40 e = outcome check_999769ae7558_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_40.context = .yes ∧ e.party check_999769ae7558_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_40.action = .yes ∧ qualification check_999769ae7558_40 e = .yes :=
  review_iff check_999769ae7558_40 e
example : tests check_999769ae7558_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十条（节选）　他人留宿未成年人的，应当征得其父母或者其他监护人的同意，在二十四小时内及时通知其父母或者其他监护人、所在学校或者及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_999769ae7558_50 : Rule :=
  ⟨"他人留宿未成年人的，", "本分句依上下文确定的适用主体", "", "征得其父母或者其他监护人的同意，在二十四小时内及时通知其父母或者其他监护人、所在学校或者及时向公安机关报告", .duty⟩
theorem rule_999769ae7558_50 (e : Evidence) :
    review check_999769ae7558_50 e = outcome check_999769ae7558_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_50.context = .yes ∧ e.party check_999769ae7558_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_50.action = .yes ∧ qualification check_999769ae7558_50 e = .yes :=
  review_iff check_999769ae7558_50 e
example : tests check_999769ae7558_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十九条（节选）　重大节假日、重大赛事和活动等期间，景区、活动场所等周边停车场所无法满足停车需求时，公安机关可以在道路范围内依法确定临时停车区域或者对原道路临时停车泊位进行临时扩充调整，以显著标志明确停车时段、范围等内容，并向社会公告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ec8d810156a_39 : Rule :=
  ⟨"重大节假日、重大赛事和活动等期间，景区、活动场所等周边停车场所无法满足停车需求时", "公安机关", "", "在道路范围内依法确定临时停车区域或者对原道路临时停车泊位进行临时扩充调整，以显著标志明确停车时段、范围等内容，并向社会公告", .choice⟩
theorem rule_7ec8d810156a_39 (e : Evidence) :
    review check_7ec8d810156a_39 e = outcome check_7ec8d810156a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec8d810156a_39.context = .yes ∧ e.party check_7ec8d810156a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec8d810156a_39.action = .yes ∧ qualification check_7ec8d810156a_39 e = .yes :=
  review_iff check_7ec8d810156a_39 e
example : tests check_7ec8d810156a_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第四十四条（节选）　交通客运换乘场站、医院、学校和其他客流集中的公共场所周边道路有条件的，公安机关可以设置临停快走区域，标明临时停放时间，及时提醒和清理临停快走区域超时停放的机动车。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ec8d810156a_44 : Rule :=
  ⟨"交通客运换乘场站、医院、学校和其他客流集中的公共场所周边道路有条件的", "公安机关", "", "设置临停快走区域，标明临时停放时间，及时提醒和清理临停快走区域超时停放的机动车", .choice⟩
theorem rule_7ec8d810156a_44 (e : Evidence) :
    review check_7ec8d810156a_44 e = outcome check_7ec8d810156a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec8d810156a_44.context = .yes ∧ e.party check_7ec8d810156a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec8d810156a_44.action = .yes ∧ qualification check_7ec8d810156a_44 e = .yes :=
  review_iff check_7ec8d810156a_44 e
example : tests check_7ec8d810156a_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第二十九条（节选）　市和区（市）县人民政府应当组织农业农村、生态环境等主管部门按照养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_709a0cf85ff7_29 : Rule :=
  ⟨"市和区（市）县人民政府", "市和区（市）县人民政府", "", "组织农业农村、生态环境等主管部门按照养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度", .duty⟩
theorem rule_709a0cf85ff7_29 (e : Evidence) :
    review check_709a0cf85ff7_29 e = outcome check_709a0cf85ff7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_709a0cf85ff7_29.context = .yes ∧ e.party check_709a0cf85ff7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709a0cf85ff7_29.action = .yes ∧ qualification check_709a0cf85ff7_29 e = .yes :=
  review_iff check_709a0cf85ff7_29 e
example : tests check_709a0cf85ff7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第十九条（节选）　在河、渠、湖、库等水域从事养殖、旅游、水上运动、餐饮等活动所产生的垃圾和废弃物，应当集中处置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0564e1806c3_19 : Rule :=
  ⟨"在河、渠、湖、库等水域从事养殖、旅游、水上运动、餐饮等活动所产生的垃圾和废弃物，", "本分句依上下文确定的适用主体", "", "集中处置", .duty⟩
theorem rule_a0564e1806c3_19 (e : Evidence) :
    review check_a0564e1806c3_19 e = outcome check_a0564e1806c3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0564e1806c3_19.context = .yes ∧ e.party check_a0564e1806c3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0564e1806c3_19.action = .yes ∧ qualification check_a0564e1806c3_19 e = .yes :=
  review_iff check_a0564e1806c3_19 e
example : tests check_a0564e1806c3_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第二十条（节选）　河流生态修复应当采取生态护岸、合理配置水生生物等综合措施，改善河流水质，提高水体自然净化和修复能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0564e1806c3_20 : Rule :=
  ⟨"河流生态修复", "本分句依上下文确定的适用主体", "", "采取生态护岸、合理配置水生生物等综合措施，改善河流水质，提高水体自然净化和修复能力", .duty⟩
theorem rule_a0564e1806c3_20 (e : Evidence) :
    review check_a0564e1806c3_20 e = outcome check_a0564e1806c3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0564e1806c3_20.context = .yes ∧ e.party check_a0564e1806c3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0564e1806c3_20.action = .yes ∧ qualification check_a0564e1806c3_20 e = .yes :=
  review_iff check_a0564e1806c3_20 e
example : tests check_a0564e1806c3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十六条（节选）　通知法律帮助公函应当载明犯罪嫌疑人或者被告人的姓名、涉嫌的罪名、羁押场所或者住所、请求帮助的事项、办案机关联系人姓名和联系方式等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05f22fa19209_36 : Rule :=
  ⟨"通知法律帮助公函", "本分句依上下文确定的适用主体", "", "载明犯罪嫌疑人或者被告人的姓名、涉嫌的罪名、羁押场所或者住所、请求帮助的事项、办案机关联系人姓名和联系方式等内容", .duty⟩
theorem rule_05f22fa19209_36 (e : Evidence) :
    review check_05f22fa19209_36 e = outcome check_05f22fa19209_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_05f22fa19209_36.context = .yes ∧ e.party check_05f22fa19209_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05f22fa19209_36.action = .yes ∧ qualification check_05f22fa19209_36 e = .yes :=
  review_iff check_05f22fa19209_36 e
example : tests check_05f22fa19209_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十条（节选）　住宅区的业主、使用人应当对专有部分消防安全负责，对共有部分的消防安全共同负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fe73089caaf_10 : Rule :=
  ⟨"住宅区的业主、使用人", "本分句依上下文确定的适用主体", "", "对专有部分消防安全负责，对共有部分的消防安全共同负责", .duty⟩
theorem rule_1fe73089caaf_10 (e : Evidence) :
    review check_1fe73089caaf_10 e = outcome check_1fe73089caaf_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe73089caaf_10.context = .yes ∧ e.party check_1fe73089caaf_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe73089caaf_10.action = .yes ∧ qualification check_1fe73089caaf_10 e = .yes :=
  review_iff check_1fe73089caaf_10 e
example : tests check_1fe73089caaf_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十条（节选）　地下轨道交通站点、地下商场、地下停车场等地下空间建筑物合建、连接的，应当签署消防安全协议，明确消防安全责任，建立应急协调机制，采取防火分隔措施，定期开展联合消防安全演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fe73089caaf_20 : Rule :=
  ⟨"地下轨道交通站点、地下商场、地下停车场等地下空间建筑物合建、连接的，", "本分句依上下文确定的适用主体", "", "签署消防安全协议，明确消防安全责任，建立应急协调机制，采取防火分隔措施，定期开展联合消防安全演练", .duty⟩
theorem rule_1fe73089caaf_20 (e : Evidence) :
    review check_1fe73089caaf_20 e = outcome check_1fe73089caaf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe73089caaf_20.context = .yes ∧ e.party check_1fe73089caaf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe73089caaf_20.action = .yes ∧ qualification check_1fe73089caaf_20 e = .yes :=
  review_iff check_1fe73089caaf_20 e
example : tests check_1fe73089caaf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十条（节选）　市和县（市、区）人民政府应当构建以国家综合性消防救援队、政府专职消防队为主体，单位专职消防队、志愿消防队为补充的消防救援组织体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fe73089caaf_30 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "", "构建以国家综合性消防救援队、政府专职消防队为主体，单位专职消防队、志愿消防队为补充的消防救援组织体系", .duty⟩
theorem rule_1fe73089caaf_30 (e : Evidence) :
    review check_1fe73089caaf_30 e = outcome check_1fe73089caaf_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe73089caaf_30.context = .yes ∧ e.party check_1fe73089caaf_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe73089caaf_30.action = .yes ∧ qualification check_1fe73089caaf_30 e = .yes :=
  review_iff check_1fe73089caaf_30 e
example : tests check_1fe73089caaf_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第三条（节选）　凡在本市行政区域内从事清真食品生产、经营活动的企业和个体工商户（以下简称经营者），应当遵守本规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9deddc531d50_3 : Rule :=
  ⟨"凡在本市行政区域内从事清真食品生产、经营活动的企业和个体工商户（以下简称经营者），", "本分句依上下文确定的适用主体", "", "遵守本规定", .duty⟩
theorem rule_9deddc531d50_3 (e : Evidence) :
    review check_9deddc531d50_3 e = outcome check_9deddc531d50_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9deddc531d50_3.context = .yes ∧ e.party check_9deddc531d50_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9deddc531d50_3.action = .yes ∧ qualification check_9deddc531d50_3 e = .yes :=
  review_iff check_9deddc531d50_3 e
example : tests check_9deddc531d50_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第十条（节选）　报刊、广播、电视、新闻网站等媒体应当采用多种形式对卫生、健康、防病知识进行宣传报道，制作、刊登、播出维护和改善卫生环境、预防和减少疾病的公益广告，促进卫生防病工作的有效开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5860e7b2867_10 : Rule :=
  ⟨"报刊、广播、电视、新闻网站等媒体", "本分句依上下文确定的适用主体", "", "采用多种形式对卫生、健康、防病知识进行宣传报道，制作、刊登、播出维护和改善卫生环境、预防和减少疾病的公益广告，促进卫生防病工作的有效开展", .duty⟩
theorem rule_d5860e7b2867_10 (e : Evidence) :
    review check_d5860e7b2867_10 e = outcome check_d5860e7b2867_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5860e7b2867_10.context = .yes ∧ e.party check_d5860e7b2867_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5860e7b2867_10.action = .yes ∧ qualification check_d5860e7b2867_10 e = .yes :=
  review_iff check_d5860e7b2867_10 e
example : tests check_d5860e7b2867_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第十一条（节选）　国家机关、企业事业单位应当对本单位职工进行健康教育与健康促进、组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5860e7b2867_11 : Rule :=
  ⟨"国家机关、企业事业单位", "国家机关、企业事业单位", "", "对本单位职工进行健康教育与健康促进、组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生", .duty⟩
theorem rule_d5860e7b2867_11 (e : Evidence) :
    review check_d5860e7b2867_11 e = outcome check_d5860e7b2867_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5860e7b2867_11.context = .yes ∧ e.party check_d5860e7b2867_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5860e7b2867_11.action = .yes ∧ qualification check_d5860e7b2867_11 e = .yes :=
  review_iff check_d5860e7b2867_11 e
example : tests check_d5860e7b2867_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第十三条（节选）　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物场所的经营管理人，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5860e7b2867_13 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物场所的经营管理人，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作", .duty⟩
theorem rule_d5860e7b2867_13 (e : Evidence) :
    review check_d5860e7b2867_13 e = outcome check_d5860e7b2867_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5860e7b2867_13.context = .yes ∧ e.party check_d5860e7b2867_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5860e7b2867_13.action = .yes ∧ qualification check_d5860e7b2867_13 e = .yes :=
  review_iff check_d5860e7b2867_13 e
example : tests check_d5860e7b2867_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十五条（节选）　本市应当围绕居民生产、生活安全，加强源头治理和系统治理，健全网格化管理机制，解决社区安全稳定问题，排除风险隐患，建设平安和谐社区，促进社区综合治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67152250d4cb_25 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "围绕居民生产、生活安全，加强源头治理和系统治理，健全网格化管理机制，解决社区安全稳定问题，排除风险隐患，建设平安和谐社区，促进社区综合治理", .duty⟩
theorem rule_67152250d4cb_25 (e : Evidence) :
    review check_67152250d4cb_25 e = outcome check_67152250d4cb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_67152250d4cb_25.context = .yes ∧ e.party check_67152250d4cb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67152250d4cb_25.action = .yes ∧ qualification check_67152250d4cb_25 e = .yes :=
  review_iff check_67152250d4cb_25 e
example : tests check_67152250d4cb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十四条（节选）　企业可以采取联合开发、委托研发等多种形式与其他企业、高等院校、科学技术研究开发机构建立技术创新协同机制，共同开发新技术、新产品、新工艺。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc9e860d555c_14 : Rule :=
  ⟨"企业", "企业", "", "采取联合开发、委托研发等多种形式与其他企业、高等院校、科学技术研究开发机构建立技术创新协同机制，共同开发新技术、新产品、新工艺", .choice⟩
theorem rule_dc9e860d555c_14 (e : Evidence) :
    review check_dc9e860d555c_14 e = outcome check_dc9e860d555c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc9e860d555c_14.context = .yes ∧ e.party check_dc9e860d555c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc9e860d555c_14.action = .yes ∧ qualification check_dc9e860d555c_14 e = .yes :=
  review_iff check_dc9e860d555c_14 e
example : tests check_dc9e860d555c_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第二十条（节选）　公园绿地和附属绿地所有权人应当按照绿化养护技术标准进行管理养护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_959632bbfd68_20 : Rule :=
  ⟨"公园绿地和附属绿地所有权人", "公园绿地和附属绿地所有权人", "", "按照绿化养护技术标准进行管理养护", .duty⟩
theorem rule_959632bbfd68_20 (e : Evidence) :
    review check_959632bbfd68_20 e = outcome check_959632bbfd68_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_959632bbfd68_20.context = .yes ∧ e.party check_959632bbfd68_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_959632bbfd68_20.action = .yes ∧ qualification check_959632bbfd68_20 e = .yes :=
  review_iff check_959632bbfd68_20 e
example : tests check_959632bbfd68_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第四十四条（节选）　市和区（市）县人民政府应当制定绿色技术引导政策，构建绿色技术体系，实施重大绿色技术研发与示范工程，建设绿色技术创新综合示范区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_959632bbfd68_44 : Rule :=
  ⟨"市和区（市）县人民政府", "市和区（市）县人民政府", "", "制定绿色技术引导政策，构建绿色技术体系，实施重大绿色技术研发与示范工程，建设绿色技术创新综合示范区", .duty⟩
theorem rule_959632bbfd68_44 (e : Evidence) :
    review check_959632bbfd68_44 e = outcome check_959632bbfd68_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_959632bbfd68_44.context = .yes ∧ e.party check_959632bbfd68_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_959632bbfd68_44.action = .yes ∧ qualification check_959632bbfd68_44 e = .yes :=
  review_iff check_959632bbfd68_44 e
example : tests check_959632bbfd68_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十条（节选）　职业院校应当建立和完善应急预案，定期组织师生开展学校突发事件应急培训和应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76cf1a8fa0d1_30 : Rule :=
  ⟨"职业院校", "本分句依上下文确定的适用主体", "", "建立和完善应急预案，定期组织师生开展学校突发事件应急培训和应急演练", .duty⟩
theorem rule_76cf1a8fa0d1_30 (e : Evidence) :
    review check_76cf1a8fa0d1_30 e = outcome check_76cf1a8fa0d1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cf1a8fa0d1_30.context = .yes ∧ e.party check_76cf1a8fa0d1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cf1a8fa0d1_30.action = .yes ∧ qualification check_76cf1a8fa0d1_30 e = .yes :=
  review_iff check_76cf1a8fa0d1_30 e
example : tests check_76cf1a8fa0d1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十条（节选）　查处机关作出的限期自行拆除违法建设的决定，应当告知当事人申请行政复议或者提起行政诉讼的途径和期限。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f71d83d87f9e_20 : Rule :=
  ⟨"查处机关作出的限期自行拆除违法建设的决定，", "本分句依上下文确定的适用主体", "", "告知当事人申请行政复议或者提起行政诉讼的途径和期限", .duty⟩
theorem rule_f71d83d87f9e_20 (e : Evidence) :
    review check_f71d83d87f9e_20 e = outcome check_f71d83d87f9e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f71d83d87f9e_20.context = .yes ∧ e.party check_f71d83d87f9e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f71d83d87f9e_20.action = .yes ∧ qualification check_f71d83d87f9e_20 e = .yes :=
  review_iff check_f71d83d87f9e_20 e
example : tests check_f71d83d87f9e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第二十一条（节选）　发现存在重大安全隐患及可能涉及危害国家安全等违法犯罪情形的，应当及时向有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a05e978f9e4b_21 : Rule :=
  ⟨"发现存在重大安全隐患及可能涉及危害国家安全等违法犯罪情形的，", "本分句依上下文确定的适用主体", "及时", "向有关部门报告", .duty⟩
theorem rule_a05e978f9e4b_21 (e : Evidence) :
    review check_a05e978f9e4b_21 e = outcome check_a05e978f9e4b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a05e978f9e4b_21.context = .yes ∧ e.party check_a05e978f9e4b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a05e978f9e4b_21.action = .yes ∧ qualification check_a05e978f9e4b_21 e = .yes :=
  review_iff check_a05e978f9e4b_21 e
example : tests check_a05e978f9e4b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第二十三条（节选）　邮政企业、快递企业及其从业人员对用户交寄的邮件、快件，负有保密和保护的责任，不得出售、泄露或者违法提供用户使用邮政服务或者快递服务的信息及用户个人身份信息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a05e978f9e4b_23 : Rule :=
  ⟨"邮政企业、快递企业及其从业人员对用户交寄的邮件、快件，负有保密和保护的责任，", "本分句依上下文确定的适用主体", "", "出售、泄露或者违法提供用户使用邮政服务或者快递服务的信息及用户个人身份信息", .ban⟩
theorem rule_a05e978f9e4b_23 (e : Evidence) :
    review check_a05e978f9e4b_23 e = outcome check_a05e978f9e4b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a05e978f9e4b_23.context = .yes ∧ e.party check_a05e978f9e4b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a05e978f9e4b_23.action = .yes ∧ qualification check_a05e978f9e4b_23 e = .yes :=
  review_iff check_a05e978f9e4b_23 e
example : tests check_a05e978f9e4b_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第八条（节选）　市和区（市）县城乡规划、国土资源主管部门以及其他相关主管部门编制涉及灌区的城乡规划、土地利用总体规划、生态环境保护规划，以及湿地保护规划、蓝线规划、绿线规划等专项（业）规划，应当与都江堰灌区总体规划协调，各类规划相关内容有效衔接，严格划定生态保护红线、永久基本农田和城镇开发边界，明确河道、渠道管理范围，突出河道与水利工程保护、农田保护、川西林盘保护和生态环境保护，注重耕地、林地、湿地及水资源的严格保护和高效利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54ccddac04ca_8 : Rule :=
  ⟨"市和区（市）县城乡规划、国土资源主管部门以及其他相关主管部门编制涉及灌区的城乡规划、土地利用总体规划、生态环境保护规划，以及湿地保护规划、蓝线规划、绿线规划等专项（业）规划，", "本分句依上下文确定的适用主体", "", "与都江堰灌区总体规划协调，各类规划相关内容有效衔接，严格划定生态保护红线、永久基本农田和城镇开发边界，明确河道、渠道管理范围，突出河道与水利工程保护、农田保护、川西林盘保护和生态环境保护，注重耕地、林地、湿地及水资源的严格保护和高效利用", .duty⟩
theorem rule_54ccddac04ca_8 (e : Evidence) :
    review check_54ccddac04ca_8 e = outcome check_54ccddac04ca_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_54ccddac04ca_8.context = .yes ∧ e.party check_54ccddac04ca_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54ccddac04ca_8.action = .yes ∧ qualification check_54ccddac04ca_8 e = .yes :=
  review_iff check_54ccddac04ca_8 e
example : tests check_54ccddac04ca_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十四条（节选）　食用农产品在分等分级、分割、包装、保鲜、贮存、运输中所使用的保鲜、防腐和添加剂等材料和容器，应当符合国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c42001855f0_14 : Rule :=
  ⟨"食用农产品在分等分级、分割、包装、保鲜、贮存、运输中所使用的保鲜、防腐和添加剂等材料和容器，", "本分句依上下文确定的适用主体", "", "符合国家有关规定", .duty⟩
theorem rule_1c42001855f0_14 (e : Evidence) :
    review check_1c42001855f0_14 e = outcome check_1c42001855f0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c42001855f0_14.context = .yes ∧ e.party check_1c42001855f0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c42001855f0_14.action = .yes ∧ qualification check_1c42001855f0_14 e = .yes :=
  review_iff check_1c42001855f0_14 e
example : tests check_1c42001855f0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十条（节选）　在地下水饮用水水源准保护区内从事地下勘探、兴建地下工程设施等活动的，应当采取防护性措施，防止破坏和污染地下水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_316db6803b46_20 : Rule :=
  ⟨"在地下水饮用水水源准保护区内从事地下勘探、兴建地下工程设施等活动的，", "本分句依上下文确定的适用主体", "", "采取防护性措施，防止破坏和污染地下水", .duty⟩
theorem rule_316db6803b46_20 (e : Evidence) :
    review check_316db6803b46_20 e = outcome check_316db6803b46_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_316db6803b46_20.context = .yes ∧ e.party check_316db6803b46_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_316db6803b46_20.action = .yes ∧ qualification check_316db6803b46_20 e = .yes :=
  review_iff check_316db6803b46_20 e
example : tests check_316db6803b46_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
