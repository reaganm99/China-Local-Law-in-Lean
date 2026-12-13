import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十三条（节选）　新闻出版、公安、工商行政管理、食品药品监管、卫生、城管等部门应当按照各自职责对学校周边有关经营场所和流动商贩进行监督管理，依法查处出售非法出版物、假冒伪劣产品、不符合安全标准的食品和无证经营、占道经营等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7833e3d77cd0_13 : Rule :=
  ⟨"新闻出版、公安、工商行政管理、食品药品监管、卫生、城管等部门", "新闻出版、公安、工商行政管理、食品药品监管、卫生、城管等部门", "", "按照各自职责对学校周边有关经营场所和流动商贩进行监督管理，依法查处出售非法出版物、假冒伪劣产品、不符合安全标准的食品和无证经营、占道经营等违法行为", .duty⟩
theorem rule_7833e3d77cd0_13 (e : Evidence) :
    review check_7833e3d77cd0_13 e = outcome check_7833e3d77cd0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7833e3d77cd0_13.context = .yes ∧ e.party check_7833e3d77cd0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7833e3d77cd0_13.action = .yes ∧ qualification check_7833e3d77cd0_13 e = .yes :=
  review_iff check_7833e3d77cd0_13 e
example : tests check_7833e3d77cd0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十五条（节选）　为学生提供住宿的学校，应当制定住宿安全制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7833e3d77cd0_15 : Rule :=
  ⟨"为学生提供住宿的学校，", "本分句依上下文确定的适用主体", "", "制定住宿安全制度", .duty⟩
theorem rule_7833e3d77cd0_15 (e : Evidence) :
    review check_7833e3d77cd0_15 e = outcome check_7833e3d77cd0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7833e3d77cd0_15.context = .yes ∧ e.party check_7833e3d77cd0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7833e3d77cd0_15.action = .yes ∧ qualification check_7833e3d77cd0_15 e = .yes :=
  review_iff check_7833e3d77cd0_15 e
example : tests check_7833e3d77cd0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三十二条（节选）　对经医疗机构确认患有疾病，可能影响学校安全的教职员工，学校应当采取离岗治疗、调整工作岗位等必要措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7833e3d77cd0_32 : Rule :=
  ⟨"对经医疗机构确认患有疾病，可能影响学校安全的教职员工", "学校", "", "采取离岗治疗、调整工作岗位等必要措施", .duty⟩
theorem rule_7833e3d77cd0_32 (e : Evidence) :
    review check_7833e3d77cd0_32 e = outcome check_7833e3d77cd0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7833e3d77cd0_32.context = .yes ∧ e.party check_7833e3d77cd0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7833e3d77cd0_32.action = .yes ∧ qualification check_7833e3d77cd0_32 e = .yes :=
  review_iff check_7833e3d77cd0_32 e
example : tests check_7833e3d77cd0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第八条（节选）　市人民政府、市人民代表大会专门委员会组织起草地方性法规草案应当确定起草工作负责人，落实起草工作人员，并根据制定地方性法规计划的要求，作出起草进度安排；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5f148387d01_8 : Rule :=
  ⟨"市人民政府、市人民代表大会专门委员会组织起草地方性法规草案", "市人民政府、市人民代表大会专门委员会组织起草地方性法规草案", "", "确定起草工作负责人，落实起草工作人员，并根据制定地方性法规计划的要求，作出起草进度安排", .duty⟩
theorem rule_e5f148387d01_8 (e : Evidence) :
    review check_e5f148387d01_8 e = outcome check_e5f148387d01_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f148387d01_8.context = .yes ∧ e.party check_e5f148387d01_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f148387d01_8.action = .yes ∧ qualification check_e5f148387d01_8 e = .yes :=
  review_iff check_e5f148387d01_8 e
example : tests check_e5f148387d01_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十条（节选）　市、区人民政府及其有关部门应当依托“12345”政务服务热线、企业维权服务平台、政务服务“好差评”“双评议”平台等渠道，受理社会公众对损害企业和企业经营者合法权益行为的投诉、举报，并及时回应和处置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eea03cf3f952_30 : Rule :=
  ⟨"市、区人民政府及其有关部门", "市、区人民政府及其有关部门", "", "依托“12345”政务服务热线、企业维权服务平台、政务服务“好差评”“双评议”平台等渠道，受理社会公众对损害企业和企业经营者合法权益行为的投诉、举报，并及时回应和处置", .duty⟩
theorem rule_eea03cf3f952_30 (e : Evidence) :
    review check_eea03cf3f952_30 e = outcome check_eea03cf3f952_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_eea03cf3f952_30.context = .yes ∧ e.party check_eea03cf3f952_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eea03cf3f952_30.action = .yes ∧ qualification check_eea03cf3f952_30 e = .yes :=
  review_iff check_eea03cf3f952_30 e
example : tests check_eea03cf3f952_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十一条（节选）　房屋所有权人或者使用权人、住房租赁企业、房地产经纪机构等在互联网信息服务平台上发布房源信息、推荐房源，应当真实，并向互联网信息服务平台经营者提供证明房源真实的材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d3113ccfabc_31 : Rule :=
  ⟨"房屋所有权人或者使用权人、住房租赁企业、房地产经纪机构等在互联网信息服务平台上发布房源信息、推荐房源，", "本分句依上下文确定的适用主体", "", "真实，并向互联网信息服务平台经营者提供证明房源真实的材料", .duty⟩
theorem rule_6d3113ccfabc_31 (e : Evidence) :
    review check_6d3113ccfabc_31 e = outcome check_6d3113ccfabc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d3113ccfabc_31.context = .yes ∧ e.party check_6d3113ccfabc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d3113ccfabc_31.action = .yes ∧ qualification check_6d3113ccfabc_31 e = .yes :=
  review_iff check_6d3113ccfabc_31 e
example : tests check_6d3113ccfabc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三十六条（节选）　发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，导致交通中断或者交通被管制的，市、区人民政府及相关部门应当为供水单位生产物资供应、车辆通行、供水设施抢修等开辟绿色通道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91bbf04d9f30_36 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，导致交通中断或者交通被管制的", "市、区人民政府及相关部门", "", "为供水单位生产物资供应、车辆通行、供水设施抢修等开辟绿色通道", .duty⟩
theorem rule_91bbf04d9f30_36 (e : Evidence) :
    review check_91bbf04d9f30_36 e = outcome check_91bbf04d9f30_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_91bbf04d9f30_36.context = .yes ∧ e.party check_91bbf04d9f30_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91bbf04d9f30_36.action = .yes ∧ qualification check_91bbf04d9f30_36 e = .yes :=
  review_iff check_91bbf04d9f30_36 e
example : tests check_91bbf04d9f30_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第十三条（节选）　发展改革、财政、交通运输、教育、文化等部门，应当按照各自职责做好养犬管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6901a439bd2_13 : Rule :=
  ⟨"发展改革、财政、交通运输、教育、文化等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好养犬管理相关工作", .duty⟩
theorem rule_c6901a439bd2_13 (e : Evidence) :
    review check_c6901a439bd2_13 e = outcome check_c6901a439bd2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6901a439bd2_13.context = .yes ∧ e.party check_c6901a439bd2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6901a439bd2_13.action = .yes ∧ qualification check_c6901a439bd2_13 e = .yes :=
  review_iff check_c6901a439bd2_13 e
example : tests check_c6901a439bd2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十一条（节选）　养犬人应当配合有关部门依法进行处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6901a439bd2_31 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "配合有关部门依法进行处置", .duty⟩
theorem rule_c6901a439bd2_31 (e : Evidence) :
    review check_c6901a439bd2_31 e = outcome check_c6901a439bd2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6901a439bd2_31.context = .yes ∧ e.party check_c6901a439bd2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6901a439bd2_31.action = .yes ∧ qualification check_c6901a439bd2_31 e = .yes :=
  review_iff check_c6901a439bd2_31 e
example : tests check_c6901a439bd2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十条（节选）　发现疑似患有精神障碍的老年人，养老机构应当按照有关精神卫生的法律、法规规定处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44df46b30abd_40 : Rule :=
  ⟨"发现疑似患有精神障碍的老年人", "养老机构", "", "按照有关精神卫生的法律、法规规定处理", .duty⟩
theorem rule_44df46b30abd_40 (e : Evidence) :
    review check_44df46b30abd_40 e = outcome check_44df46b30abd_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_44df46b30abd_40.context = .yes ∧ e.party check_44df46b30abd_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44df46b30abd_40.action = .yes ∧ qualification check_44df46b30abd_40 e = .yes :=
  review_iff check_44df46b30abd_40 e
example : tests check_44df46b30abd_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十条（节选）　公安、民政、金融、市场监督管理等部门应当按照各自职责对养老服务领域违法行为风险进行监测、分析和预警，依法查处非法集资、诈骗等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44df46b30abd_70 : Rule :=
  ⟨"公安、民政、金融、市场监督管理等部门", "公安、民政、金融、市场监督管理等部门", "", "按照各自职责对养老服务领域违法行为风险进行监测、分析和预警，依法查处非法集资、诈骗等违法行为", .duty⟩
theorem rule_44df46b30abd_70 (e : Evidence) :
    review check_44df46b30abd_70 e = outcome check_44df46b30abd_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_44df46b30abd_70.context = .yes ∧ e.party check_44df46b30abd_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44df46b30abd_70.action = .yes ∧ qualification check_44df46b30abd_70 e = .yes :=
  review_iff check_44df46b30abd_70 e
example : tests check_44df46b30abd_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十八条（节选）　运输再生资源的专用车辆应当按照公安交通管理部门规定的路线和时间行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_365204189779_18 : Rule :=
  ⟨"运输再生资源的专用车辆", "本分句依上下文确定的适用主体", "", "按照公安交通管理部门规定的路线和时间行驶", .duty⟩
theorem rule_365204189779_18 (e : Evidence) :
    review check_365204189779_18 e = outcome check_365204189779_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_365204189779_18.context = .yes ∧ e.party check_365204189779_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_365204189779_18.action = .yes ∧ qualification check_365204189779_18 e = .yes :=
  review_iff check_365204189779_18 e
example : tests check_365204189779_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十三条（节选）　公安、工商、环保、质监等主管部门，应当采取措施加强对再生资源回收涉及的社会治安、市场秩序、环境保护和计量等方面的指导和服务，为经营者创造良好的经营环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_365204189779_23 : Rule :=
  ⟨"公安、工商、环保、质监等主管部门，", "本分句依上下文确定的适用主体", "", "采取措施加强对再生资源回收涉及的社会治安、市场秩序、环境保护和计量等方面的指导和服务，为经营者创造良好的经营环境", .duty⟩
theorem rule_365204189779_23 (e : Evidence) :
    review check_365204189779_23 e = outcome check_365204189779_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_365204189779_23.context = .yes ∧ e.party check_365204189779_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_365204189779_23.action = .yes ∧ qualification check_365204189779_23 e = .yes :=
  review_iff check_365204189779_23 e
example : tests check_365204189779_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第十条（节选）　街道办事处和区国家机关派驻街道工作机构召开重要会议，应当邀请人大街道工委专职主任或者专职副主任参加，听取其意见和建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e756dbbe1a81_10 : Rule :=
  ⟨"街道办事处和区国家机关派驻街道工作机构召开重要会议，", "本分句依上下文确定的适用主体", "", "邀请人大街道工委专职主任或者专职副主任参加，听取其意见和建议", .duty⟩
theorem rule_e756dbbe1a81_10 (e : Evidence) :
    review check_e756dbbe1a81_10 e = outcome check_e756dbbe1a81_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e756dbbe1a81_10.context = .yes ∧ e.party check_e756dbbe1a81_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e756dbbe1a81_10.action = .yes ∧ qualification check_e756dbbe1a81_10 e = .yes :=
  review_iff check_e756dbbe1a81_10 e
example : tests check_e756dbbe1a81_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第四十条（节选）　优秀历史建筑所有权人、使用人应当按照消防安全制度的要求落实消防安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8199ea501d2_40 : Rule :=
  ⟨"优秀历史建筑所有权人、使用人", "本分句依上下文确定的适用主体", "", "按照消防安全制度的要求落实消防安全措施", .duty⟩
theorem rule_a8199ea501d2_40 (e : Evidence) :
    review check_a8199ea501d2_40 e = outcome check_a8199ea501d2_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8199ea501d2_40.context = .yes ∧ e.party check_a8199ea501d2_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8199ea501d2_40.action = .yes ∧ qualification check_a8199ea501d2_40 e = .yes :=
  review_iff check_a8199ea501d2_40 e
example : tests check_a8199ea501d2_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第四十二条（节选）　建设单位和施工单位应当在房屋主管部门的指导下采取有效措施，避免对优秀历史建筑造成损害；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8199ea501d2_42 : Rule :=
  ⟨"建设单位和施工单位", "建设单位和施工单位", "", "在房屋主管部门的指导下采取有效措施，避免对优秀历史建筑造成损害", .duty⟩
theorem rule_a8199ea501d2_42 (e : Evidence) :
    review check_a8199ea501d2_42 e = outcome check_a8199ea501d2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8199ea501d2_42.context = .yes ∧ e.party check_a8199ea501d2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8199ea501d2_42.action = .yes ∧ qualification check_a8199ea501d2_42 e = .yes :=
  review_iff check_a8199ea501d2_42 e
example : tests check_a8199ea501d2_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十九条（节选）　编制涉及地质灾害易发区的国土空间规划和相关专项规划，应当对规划区进行地质灾害危险性评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1a445aef35f_19 : Rule :=
  ⟨"编制涉及地质灾害易发区的国土空间规划和相关专项规划，", "本分句依上下文确定的适用主体", "", "对规划区进行地质灾害危险性评估", .duty⟩
theorem rule_e1a445aef35f_19 (e : Evidence) :
    review check_e1a445aef35f_19 e = outcome check_e1a445aef35f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a445aef35f_19.context = .yes ∧ e.party check_e1a445aef35f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a445aef35f_19.action = .yes ∧ qualification check_e1a445aef35f_19 e = .yes :=
  review_iff check_e1a445aef35f_19 e
example : tests check_e1a445aef35f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十七条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，区人民政府应当及时划定为地质灾害危险区，予以公告，并在地质灾害危险区的边界设置明显警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1a445aef35f_27 : Rule :=
  ⟨"对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段", "区人民政府", "及时", "划定为地质灾害危险区，予以公告，并在地质灾害危险区的边界设置明显警示标志", .duty⟩
theorem rule_e1a445aef35f_27 (e : Evidence) :
    review check_e1a445aef35f_27 e = outcome check_e1a445aef35f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a445aef35f_27.context = .yes ∧ e.party check_e1a445aef35f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a445aef35f_27.action = .yes ∧ qualification check_e1a445aef35f_27 e = .yes :=
  review_iff check_e1a445aef35f_27 e
example : tests check_e1a445aef35f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十五条（节选）　鼓励社会资本参与地质灾害治理，可以与生态修复、文化旅游项目开发、康养设施建设、田园综合体及市政基础设施建设相结合，开展综合治理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1a445aef35f_35 : Rule :=
  ⟨"鼓励社会资本参与地质灾害治理，", "本分句依上下文确定的适用主体", "", "与生态修复、文化旅游项目开发、康养设施建设、田园综合体及市政基础设施建设相结合，开展综合治理", .choice⟩
theorem rule_e1a445aef35f_35 (e : Evidence) :
    review check_e1a445aef35f_35 e = outcome check_e1a445aef35f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a445aef35f_35.context = .yes ∧ e.party check_e1a445aef35f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a445aef35f_35.action = .yes ∧ qualification check_e1a445aef35f_35 e = .yes :=
  review_iff check_e1a445aef35f_35 e
example : tests check_e1a445aef35f_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二十二条（节选）　遇有抢险救灾、突发事件等特殊情况时，经营者应当服从市城市公共客运交通管理机构和公安交通管理等部门的调度和指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1af9c50b099a_22 : Rule :=
  ⟨"遇有抢险救灾、突发事件等特殊情况时", "经营者", "", "服从市城市公共客运交通管理机构和公安交通管理等部门的调度和指挥", .duty⟩
theorem rule_1af9c50b099a_22 (e : Evidence) :
    review check_1af9c50b099a_22 e = outcome check_1af9c50b099a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1af9c50b099a_22.context = .yes ∧ e.party check_1af9c50b099a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1af9c50b099a_22.action = .yes ∧ qualification check_1af9c50b099a_22 e = .yes :=
  review_iff check_1af9c50b099a_22 e
example : tests check_1af9c50b099a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十二条（节选）　在不改变用地主体、不增加计容建筑规模的条件下，城市更新项目符合经批准的城市更新项目实施方案以及国家、省、市支持的产业政策，可以实行五年过渡期政策，在过渡期内继续按照原用途和土地权利类型使用土地。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88e8154fb0b1_42 : Rule :=
  ⟨"在不改变用地主体、不增加计容建筑规模的条件下，城市更新项目符合经批准的城市更新项目实施方案以及国家、省、市支持的产业政策，", "本分句依上下文确定的适用主体", "", "实行五年过渡期政策，在过渡期内继续按照原用途和土地权利类型使用土地", .choice⟩
theorem rule_88e8154fb0b1_42 (e : Evidence) :
    review check_88e8154fb0b1_42 e = outcome check_88e8154fb0b1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_88e8154fb0b1_42.context = .yes ∧ e.party check_88e8154fb0b1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88e8154fb0b1_42.action = .yes ∧ qualification check_88e8154fb0b1_42 e = .yes :=
  review_iff check_88e8154fb0b1_42 e
example : tests check_88e8154fb0b1_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十七条（节选）　履带车、铁轮车或者超重、超高、超长车辆确需通行城市桥梁、隧道的，应当事先征得城市管理执法部门同意，采取安全措施，并按照公安机关交通管理部门指定的时间、路线行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bfa5491c2b0_17 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆确需通行城市桥梁、隧道的，", "本分句依上下文确定的适用主体", "事先", "征得城市管理执法部门同意，采取安全措施，并按照公安机关交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_3bfa5491c2b0_17 (e : Evidence) :
    review check_3bfa5491c2b0_17 e = outcome check_3bfa5491c2b0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bfa5491c2b0_17.context = .yes ∧ e.party check_3bfa5491c2b0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bfa5491c2b0_17.action = .yes ∧ qualification check_3bfa5491c2b0_17 e = .yes :=
  review_iff check_3bfa5491c2b0_17 e
example : tests check_3bfa5491c2b0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十六条（节选）　违法停放机动车的，由公安机关交通管理部门按照《中华人民共和国道路交通安全法》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的规定予以查处，其中，妨碍其他车辆、行人通行的，可以将该机动车依法拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3af3303b7a9b_66 : Rule :=
  ⟨"违法停放机动车的，由公安机关交通管理部门按照《中华人民共和国道路交通安全法》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的规定予以查处，其中，妨碍其他车辆、行人通行的，", "本分句依上下文确定的适用主体", "", "将该机动车依法拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放", .choice⟩
theorem rule_3af3303b7a9b_66 (e : Evidence) :
    review check_3af3303b7a9b_66 e = outcome check_3af3303b7a9b_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_3af3303b7a9b_66.context = .yes ∧ e.party check_3af3303b7a9b_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3af3303b7a9b_66.action = .yes ∧ qualification check_3af3303b7a9b_66 e = .yes :=
  review_iff check_3af3303b7a9b_66 e
example : tests check_3af3303b7a9b_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十一条（节选）　绿地养护管理责任人应当建立绿地养护管理档案，按照绿化养护相关技术标准和规范进行养护，制定防火防灾应急预案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_141d63126827_31 : Rule :=
  ⟨"绿地养护管理责任人", "绿地养护管理责任人", "", "建立绿地养护管理档案，按照绿化养护相关技术标准和规范进行养护，制定防火防灾应急预案", .duty⟩
theorem rule_141d63126827_31 (e : Evidence) :
    review check_141d63126827_31 e = outcome check_141d63126827_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_141d63126827_31.context = .yes ∧ e.party check_141d63126827_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_141d63126827_31.action = .yes ∧ qualification check_141d63126827_31 e = .yes :=
  review_iff check_141d63126827_31 e
example : tests check_141d63126827_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十四条（节选）　公园、绿道等生态项目建设应当注重生态优先，加强对原有山体、水体、植被等生态资源的保护，按照适地适树、保护生物多样性的要求，优化林木结构，突出自然景观和生态功能，拓展城乡居民休闲空间，满足城乡居民休闲、游憩、观赏、健身等需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d0221cc7fc0_24 : Rule :=
  ⟨"公园、绿道等生态项目建设", "公园、绿道等生态项目建设", "", "注重生态优先，加强对原有山体、水体、植被等生态资源的保护，按照适地适树、保护生物多样性的要求，优化林木结构，突出自然景观和生态功能，拓展城乡居民休闲空间，满足城乡居民休闲、游憩、观赏、健身等需求", .duty⟩
theorem rule_2d0221cc7fc0_24 (e : Evidence) :
    review check_2d0221cc7fc0_24 e = outcome check_2d0221cc7fc0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d0221cc7fc0_24.context = .yes ∧ e.party check_2d0221cc7fc0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d0221cc7fc0_24.action = .yes ∧ qualification check_2d0221cc7fc0_24 e = .yes :=
  review_iff check_2d0221cc7fc0_24 e
example : tests check_2d0221cc7fc0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十四条（节选）　以给付为内容的和解协议、调解协议，当事人可以共同向公证机构申请办理具有强制执行效力的债权文书公证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a15f76180be2_34 : Rule :=
  ⟨"以给付为内容的和解协议、调解协议", "当事人", "共同", "向公证机构申请办理具有强制执行效力的债权文书公证", .choice⟩
theorem rule_a15f76180be2_34 (e : Evidence) :
    review check_a15f76180be2_34 e = outcome check_a15f76180be2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15f76180be2_34.context = .yes ∧ e.party check_a15f76180be2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15f76180be2_34.action = .yes ∧ qualification check_a15f76180be2_34 e = .yes :=
  review_iff check_a15f76180be2_34 e
example : tests check_a15f76180be2_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十四条（节选）　残疾人的配偶、子女需要到城镇落户，且符合规定条件的，公安机关应当优先办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_088f7da97324_14 : Rule :=
  ⟨"残疾人的配偶、子女需要到城镇落户，且符合规定条件的", "公安机关", "", "优先办理", .duty⟩
theorem rule_088f7da97324_14 (e : Evidence) :
    review check_088f7da97324_14 e = outcome check_088f7da97324_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_088f7da97324_14.context = .yes ∧ e.party check_088f7da97324_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_088f7da97324_14.action = .yes ∧ qualification check_088f7da97324_14 e = .yes :=
  review_iff check_088f7da97324_14 e
example : tests check_088f7da97324_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十二条（节选）　有关部门应当落实和完善残疾人医疗保障有关政府补贴政策，支持符合条件的残疾人医疗康复项目申请纳入湖北省基本医疗保险诊疗项目目录范围；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_088f7da97324_22 : Rule :=
  ⟨"有关部门", "有关部门", "", "落实和完善残疾人医疗保障有关政府补贴政策，支持符合条件的残疾人医疗康复项目申请纳入湖北省基本医疗保险诊疗项目目录范围", .duty⟩
theorem rule_088f7da97324_22 (e : Evidence) :
    review check_088f7da97324_22 e = outcome check_088f7da97324_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_088f7da97324_22.context = .yes ∧ e.party check_088f7da97324_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_088f7da97324_22.action = .yes ∧ qualification check_088f7da97324_22 e = .yes :=
  review_iff check_088f7da97324_22 e
example : tests check_088f7da97324_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十八条（节选）　公安交管部门在办理机动车相关登记、核发机动车检验合格标志时，发现该机动车有尚未处理的交通安全违法行为或者交通事故的，应当按照国家有关规定一并予以处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d85bf6baa2_18 : Rule :=
  ⟨"公安交管部门在办理机动车相关登记、核发机动车检验合格标志时，发现该机动车有尚未处理的交通安全违法行为或者交通事故的，", "本分句依上下文确定的适用主体", "", "按照国家有关规定一并予以处理", .duty⟩
theorem rule_d0d85bf6baa2_18 (e : Evidence) :
    review check_d0d85bf6baa2_18 e = outcome check_d0d85bf6baa2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_18.context = .yes ∧ e.party check_d0d85bf6baa2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_18.action = .yes ∧ qualification check_d0d85bf6baa2_18 e = .yes :=
  review_iff check_d0d85bf6baa2_18 e
example : tests check_d0d85bf6baa2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十九条（节选）　公安交管部门应当通过互联网等信息平台发布信息，便于市民查询机动车及驾驶证使用状态、交通违法情况，下载有关表格；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d85bf6baa2_19 : Rule :=
  ⟨"公安交管部门", "公安交管部门", "", "通过互联网等信息平台发布信息，便于市民查询机动车及驾驶证使用状态、交通违法情况，下载有关表格", .duty⟩
theorem rule_d0d85bf6baa2_19 (e : Evidence) :
    review check_d0d85bf6baa2_19 e = outcome check_d0d85bf6baa2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_19.context = .yes ∧ e.party check_d0d85bf6baa2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_19.action = .yes ∧ qualification check_d0d85bf6baa2_19 e = .yes :=
  review_iff check_d0d85bf6baa2_19 e
example : tests check_d0d85bf6baa2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第四十六条（节选）　区人民政府应当组织交通运输、城市管理执法、公安机关交通管理等部门开展联合执法，建立日常巡查机制，加强对机场、火车站、长途客运汽车站、旅游景点等地客运出租汽车营运秩序的监督检查，依法查处未取得车辆营运许可证件，使用失效、伪造、变造、被注销等无效车辆营运许可证件或者使用伪造、变造的汽车号牌从事客运出租汽车营运，以及超区域营运、无正当理由拒绝载客、未经乘客同意强行搭载其他人员等行为，维护营运秩序和行业稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4def67cc9945_46 : Rule :=
  ⟨"区人民政府", "区人民政府", "", "组织交通运输、城市管理执法、公安机关交通管理等部门开展联合执法，建立日常巡查机制，加强对机场、火车站、长途客运汽车站、旅游景点等地客运出租汽车营运秩序的监督检查，依法查处未取得车辆营运许可证件，使用失效、伪造、变造、被注销等无效车辆营运许可证件或者使用伪造、变造的汽车号牌从事客运出租汽车营运，以及超区域营运、无正当理由拒绝载客、未经乘客同意强行搭载其他人员等行为，维护营运秩序和行业稳定", .duty⟩
theorem rule_4def67cc9945_46 (e : Evidence) :
    review check_4def67cc9945_46 e = outcome check_4def67cc9945_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_4def67cc9945_46.context = .yes ∧ e.party check_4def67cc9945_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4def67cc9945_46.action = .yes ∧ qualification check_4def67cc9945_46 e = .yes :=
  review_iff check_4def67cc9945_46 e
example : tests check_4def67cc9945_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十三条（节选）　工会应当参加职工因工伤亡事故或者职业病危害事故的调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_045fd4103b9f_23 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "参加职工因工伤亡事故或者职业病危害事故的调查处理", .duty⟩
theorem rule_045fd4103b9f_23 (e : Evidence) :
    review check_045fd4103b9f_23 e = outcome check_045fd4103b9f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_045fd4103b9f_23.context = .yes ∧ e.party check_045fd4103b9f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_045fd4103b9f_23.action = .yes ∧ qualification check_045fd4103b9f_23 e = .yes :=
  review_iff check_045fd4103b9f_23 e
example : tests check_045fd4103b9f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十三条（节选）　建设主管部门或者其委托的工程质量监督机构，应当对建设单位报送的建筑工程竣工验收报告和有关材料进行建筑节能工程专项审查，对达不到建筑节能标准的项目，责令其限期改正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b048b017f6_23 : Rule :=
  ⟨"建设主管部门或者其委托的工程质量监督机构，", "本分句依上下文确定的适用主体", "", "对建设单位报送的建筑工程竣工验收报告和有关材料进行建筑节能工程专项审查，对达不到建筑节能标准的项目，责令其限期改正", .duty⟩
theorem rule_72b048b017f6_23 (e : Evidence) :
    review check_72b048b017f6_23 e = outcome check_72b048b017f6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b048b017f6_23.context = .yes ∧ e.party check_72b048b017f6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b048b017f6_23.action = .yes ∧ qualification check_72b048b017f6_23 e = .yes :=
  review_iff check_72b048b017f6_23 e
example : tests check_72b048b017f6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十九条（节选）　因灾害、事故导致一定区域内大量房屋受损的，市、区人民政府及其房屋主管部门应当组织鉴定单位对受损房屋进行鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de65460be91e_19 : Rule :=
  ⟨"因灾害、事故导致一定区域内大量房屋受损的", "市、区人民政府及其房屋主管部门", "", "组织鉴定单位对受损房屋进行鉴定", .duty⟩
theorem rule_de65460be91e_19 (e : Evidence) :
    review check_de65460be91e_19 e = outcome check_de65460be91e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_de65460be91e_19.context = .yes ∧ e.party check_de65460be91e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de65460be91e_19.action = .yes ∧ qualification check_de65460be91e_19 e = .yes :=
  review_iff check_de65460be91e_19 e
example : tests check_de65460be91e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十七条（节选）　高等学校、科研院所、医疗卫生机构等单位根据创新工作需要，可以按照规定设置特设岗位或者流动岗位，用于引进高层次紧缺人才。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a33ebb02b22_27 : Rule :=
  ⟨"高等学校、科研院所、医疗卫生机构等单位根据创新工作需要，", "本分句依上下文确定的适用主体", "", "按照规定设置特设岗位或者流动岗位，用于引进高层次紧缺人才", .choice⟩
theorem rule_0a33ebb02b22_27 (e : Evidence) :
    review check_0a33ebb02b22_27 e = outcome check_0a33ebb02b22_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a33ebb02b22_27.context = .yes ∧ e.party check_0a33ebb02b22_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a33ebb02b22_27.action = .yes ∧ qualification check_0a33ebb02b22_27 e = .yes :=
  review_iff check_0a33ebb02b22_27 e
example : tests check_0a33ebb02b22_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第四条（节选）　文化市场的经营，必须坚持四项基本原则，坚持为人民服务、为社会主义服务的方向，认真执行“百花齐放、推陈出新”的方针，以有利于培养有理想、有道德、有文化、有纪律的社会主义公民为宗旨，把社会效益放在首位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ec5836c191b_4 : Rule :=
  ⟨"文化市场的经营，", "本分句依上下文确定的适用主体", "", "坚持四项基本原则，坚持为人民服务、为社会主义服务的方向，认真执行“百花齐放、推陈出新”的方针，以有利于培养有理想、有道德、有文化、有纪律的社会主义公民为宗旨，把社会效益放在首位", .duty⟩
theorem rule_1ec5836c191b_4 (e : Evidence) :
    review check_1ec5836c191b_4 e = outcome check_1ec5836c191b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ec5836c191b_4.context = .yes ∧ e.party check_1ec5836c191b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ec5836c191b_4.action = .yes ∧ qualification check_1ec5836c191b_4 e = .yes :=
  review_iff check_1ec5836c191b_4 e
example : tests check_1ec5836c191b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十一条（节选）　本办法第十二条第二款规定不准个人经营的项目，任何单位不得交由个人承包经营；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ec5836c191b_21 : Rule :=
  ⟨"本办法第十二条第二款规定不准个人经营的项目", "任何单位", "", "交由个人承包经营", .ban⟩
theorem rule_1ec5836c191b_21 (e : Evidence) :
    review check_1ec5836c191b_21 e = outcome check_1ec5836c191b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ec5836c191b_21.context = .yes ∧ e.party check_1ec5836c191b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ec5836c191b_21.action = .yes ∧ qualification check_1ec5836c191b_21 e = .yes :=
  review_iff check_1ec5836c191b_21 e
example : tests check_1ec5836c191b_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十四条（节选）　对发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的旅游区域，市旅游主管部门应当依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ae7d6606ffe_44 : Rule :=
  ⟨"对发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的旅游区域", "市旅游主管部门", "", "依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息", .duty⟩
theorem rule_8ae7d6606ffe_44 (e : Evidence) :
    review check_8ae7d6606ffe_44 e = outcome check_8ae7d6606ffe_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ae7d6606ffe_44.context = .yes ∧ e.party check_8ae7d6606ffe_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ae7d6606ffe_44.action = .yes ∧ qualification check_8ae7d6606ffe_44 e = .yes :=
  review_iff check_8ae7d6606ffe_44 e
example : tests check_8ae7d6606ffe_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十八条（节选）　智能网联汽车车载设备、路侧设备、监管平台等记录车辆运行状态和周边环境的客观信息，经公安机关交通管理部门调查核实无误后，可以作为认定交通违法行为和事故责任的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b436d893e56e_38 : Rule :=
  ⟨"智能网联汽车车载设备、路侧设备、监管平台等记录车辆运行状态和周边环境的客观信息，经公安机关交通管理部门调查核实无误后，", "本分句依上下文确定的适用主体", "", "作为认定交通违法行为和事故责任的依据", .choice⟩
theorem rule_b436d893e56e_38 (e : Evidence) :
    review check_b436d893e56e_38 e = outcome check_b436d893e56e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b436d893e56e_38.context = .yes ∧ e.party check_b436d893e56e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b436d893e56e_38.action = .yes ∧ qualification check_b436d893e56e_38 e = .yes :=
  review_iff check_b436d893e56e_38 e
example : tests check_b436d893e56e_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十条（节选）　学校、幼儿园应当落实安全工作制度，加强对校舍、校车、校服、食品药品、饮用水、宿舍用品及其他设施设备的安全管理，并向家长、学生和教职员工公开相关安全信息，保障其知情权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486b456528a5_20 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "落实安全工作制度，加强对校舍、校车、校服、食品药品、饮用水、宿舍用品及其他设施设备的安全管理，并向家长、学生和教职员工公开相关安全信息，保障其知情权", .duty⟩
theorem rule_486b456528a5_20 (e : Evidence) :
    review check_486b456528a5_20 e = outcome check_486b456528a5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_20.context = .yes ∧ e.party check_486b456528a5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_20.action = .yes ∧ qualification check_486b456528a5_20 e = .yes :=
  review_iff check_486b456528a5_20 e
example : tests check_486b456528a5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十四条（节选）　文化、工商、公安等部门应当加强对各类社会文化场所的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486b456528a5_34 : Rule :=
  ⟨"文化、工商、公安等部门", "文化、工商、公安等部门", "", "加强对各类社会文化场所的监督管理", .duty⟩
theorem rule_486b456528a5_34 (e : Evidence) :
    review check_486b456528a5_34 e = outcome check_486b456528a5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_34.context = .yes ∧ e.party check_486b456528a5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_34.action = .yes ∧ qualification check_486b456528a5_34 e = .yes :=
  review_iff check_486b456528a5_34 e
example : tests check_486b456528a5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十六条（节选）　公安机关、人民检察院、人民法院办理涉及未成年人的案件，应当采取适应未成年人生理、心理特点和健康成长需要的工作方式，依法保护未成年人的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486b456528a5_36 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理涉及未成年人的案件，", "本分句依上下文确定的适用主体", "", "采取适应未成年人生理、心理特点和健康成长需要的工作方式，依法保护未成年人的合法权益", .duty⟩
theorem rule_486b456528a5_36 (e : Evidence) :
    review check_486b456528a5_36 e = outcome check_486b456528a5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_36.context = .yes ∧ e.party check_486b456528a5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_36.action = .yes ∧ qualification check_486b456528a5_36 e = .yes :=
  review_iff check_486b456528a5_36 e
example : tests check_486b456528a5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十九条（节选）　社区矫正机构对未成年人实施社区矫正，应当与成年人分开进行，并根据其生理、心理特点，采取有益于其身心健康发展的监督管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486b456528a5_39 : Rule :=
  ⟨"社区矫正机构对未成年人实施社区矫正，", "本分句依上下文确定的适用主体", "", "与成年人分开进行，并根据其生理、心理特点，采取有益于其身心健康发展的监督管理措施", .duty⟩
theorem rule_486b456528a5_39 (e : Evidence) :
    review check_486b456528a5_39 e = outcome check_486b456528a5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_39.context = .yes ∧ e.party check_486b456528a5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_39.action = .yes ∧ qualification check_486b456528a5_39 e = .yes :=
  review_iff check_486b456528a5_39 e
example : tests check_486b456528a5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十七条（节选）　学校周边二百米范围内不得开设互联网上网服务营业场所、营业性娱乐场所等不适宜未成年人活动的场所；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486b456528a5_47 : Rule :=
  ⟨"学校周边二百米范围内", "本分句依上下文确定的适用主体", "", "开设互联网上网服务营业场所、营业性娱乐场所等不适宜未成年人活动的场所", .ban⟩
theorem rule_486b456528a5_47 (e : Evidence) :
    review check_486b456528a5_47 e = outcome check_486b456528a5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_47.context = .yes ∧ e.party check_486b456528a5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_47.action = .yes ∧ qualification check_486b456528a5_47 e = .yes :=
  review_iff check_486b456528a5_47 e
example : tests check_486b456528a5_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十二条（节选）　进行勘察、开采矿藏和各项建设工程，应当不占或者少占林地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5119c85ef7da_12 : Rule :=
  ⟨"进行勘察、开采矿藏和各项建设工程，", "本分句依上下文确定的适用主体", "", "不占或者少占林地", .duty⟩
theorem rule_5119c85ef7da_12 (e : Evidence) :
    review check_5119c85ef7da_12 e = outcome check_5119c85ef7da_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119c85ef7da_12.context = .yes ∧ e.party check_5119c85ef7da_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119c85ef7da_12.action = .yes ∧ qualification check_5119c85ef7da_12 e = .yes :=
  review_iff check_5119c85ef7da_12 e
example : tests check_5119c85ef7da_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十九条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_319b0441d5e1_19 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_319b0441d5e1_19 (e : Evidence) :
    review check_319b0441d5e1_19 e = outcome check_319b0441d5e1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_19.context = .yes ∧ e.party check_319b0441d5e1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_19.action = .yes ∧ qualification check_319b0441d5e1_19 e = .yes :=
  review_iff check_319b0441d5e1_19 e
example : tests check_319b0441d5e1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十六条（节选）　居民（村民）委员会应当利用广播、高音喇叭、显示屏等多种方式，及时将气象灾害预警信号传递给受影响人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_319b0441d5e1_26 : Rule :=
  ⟨"居民（村民）委员会", "居民（村民）委员会", "", "利用广播、高音喇叭、显示屏等多种方式，及时将气象灾害预警信号传递给受影响人员", .duty⟩
theorem rule_319b0441d5e1_26 (e : Evidence) :
    review check_319b0441d5e1_26 e = outcome check_319b0441d5e1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_26.context = .yes ∧ e.party check_319b0441d5e1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_26.action = .yes ∧ qualification check_319b0441d5e1_26 e = .yes :=
  review_iff check_319b0441d5e1_26 e
example : tests check_319b0441d5e1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第八条（节选）　从事营运的船舶，应当按照有关规定配置通讯、消防、救生、应急照明设施和保安器材，配备专职或者兼职治安保卫人员，负责船上治安保卫工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc97f50a3f3_8 : Rule :=
  ⟨"从事营运的船舶，", "本分句依上下文确定的适用主体", "", "按照有关规定配置通讯、消防、救生、应急照明设施和保安器材，配备专职或者兼职治安保卫人员，负责船上治安保卫工作", .duty⟩
theorem rule_8cc97f50a3f3_8 (e : Evidence) :
    review check_8cc97f50a3f3_8 e = outcome check_8cc97f50a3f3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc97f50a3f3_8.context = .yes ∧ e.party check_8cc97f50a3f3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc97f50a3f3_8.action = .yes ∧ qualification check_8cc97f50a3f3_8 e = .yes :=
  review_iff check_8cc97f50a3f3_8 e
example : tests check_8cc97f50a3f3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十九条（节选）　河流生态修复应当综合采用科学、安全的工程措施、生物措施和管理措施，改善河流水质并调节水量，修复河流水生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41e768e84e07_39 : Rule :=
  ⟨"河流生态修复", "本分句依上下文确定的适用主体", "", "综合采用科学、安全的工程措施、生物措施和管理措施，改善河流水质并调节水量，修复河流水生态系统", .duty⟩
theorem rule_41e768e84e07_39 (e : Evidence) :
    review check_41e768e84e07_39 e = outcome check_41e768e84e07_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_41e768e84e07_39.context = .yes ∧ e.party check_41e768e84e07_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41e768e84e07_39.action = .yes ∧ qualification check_41e768e84e07_39 e = .yes :=
  review_iff check_41e768e84e07_39 e
example : tests check_41e768e84e07_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十六条（节选）　本市基础测绘成果和使用财政资金完成的其他测绘成果，用于国家机关决策和社会公益性事业的，应当无偿提供，所需经费列入市财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b34aa2023799_36 : Rule :=
  ⟨"本市基础测绘成果和使用财政资金完成的其他测绘成果，用于国家机关决策和社会公益性事业的，", "本分句依上下文确定的适用主体", "无偿", "提供，所需经费列入市财政预算", .duty⟩
theorem rule_b34aa2023799_36 (e : Evidence) :
    review check_b34aa2023799_36 e = outcome check_b34aa2023799_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b34aa2023799_36.context = .yes ∧ e.party check_b34aa2023799_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b34aa2023799_36.action = .yes ∧ qualification check_b34aa2023799_36 e = .yes :=
  review_iff check_b34aa2023799_36 e
example : tests check_b34aa2023799_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十条（节选）　永久性测量标志受国家保护，未经批准，不得移动、拆除或者覆盖。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b34aa2023799_40 : Rule :=
  ⟨"永久性测量标志受国家保护，未经批准，", "本分句依上下文确定的适用主体", "", "移动、拆除或者覆盖", .ban⟩
theorem rule_b34aa2023799_40 (e : Evidence) :
    review check_b34aa2023799_40 e = outcome check_b34aa2023799_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b34aa2023799_40.context = .yes ∧ e.party check_b34aa2023799_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b34aa2023799_40.action = .yes ∧ qualification check_b34aa2023799_40 e = .yes :=
  review_iff check_b34aa2023799_40 e
example : tests check_b34aa2023799_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十二条（节选）　运输燃气应当遵守国家有关危险货物运输安全的规定，使用符合国家规定的专用车辆船舶，聘用具有从业资格证的驾驶人员、装卸管理人员和押运人员，并取得危险物品运输许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d4f35d209c5_22 : Rule :=
  ⟨"运输燃气", "本分句依上下文确定的适用主体", "", "遵守国家有关危险货物运输安全的规定，使用符合国家规定的专用车辆船舶，聘用具有从业资格证的驾驶人员、装卸管理人员和押运人员，并取得危险物品运输许可", .duty⟩
theorem rule_6d4f35d209c5_22 (e : Evidence) :
    review check_6d4f35d209c5_22 e = outcome check_6d4f35d209c5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d4f35d209c5_22.context = .yes ∧ e.party check_6d4f35d209c5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d4f35d209c5_22.action = .yes ∧ qualification check_6d4f35d209c5_22 e = .yes :=
  review_iff check_6d4f35d209c5_22 e
example : tests check_6d4f35d209c5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十三条（节选）　居民用户管道燃气计量表户内表尾阀、非居民用户计量表，及其之前的管道燃气设施，由管道燃气经营者负责维护、更新和管理，不得向用户收取费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d4f35d209c5_23 : Rule :=
  ⟨"居民用户管道燃气计量表户内表尾阀、非居民用户计量表，及其之前的管道燃气设施，由管道燃气经营者负责维护、更新和管理，", "本分句依上下文确定的适用主体", "", "向用户收取费用", .ban⟩
theorem rule_6d4f35d209c5_23 (e : Evidence) :
    review check_6d4f35d209c5_23 e = outcome check_6d4f35d209c5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d4f35d209c5_23.context = .yes ∧ e.party check_6d4f35d209c5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d4f35d209c5_23.action = .yes ∧ qualification check_6d4f35d209c5_23 e = .yes :=
  review_iff check_6d4f35d209c5_23 e
example : tests check_6d4f35d209c5_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十条（节选）　相关管理部门、燃气经营者应当立即采取措施防止事故扩大。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d4f35d209c5_40 : Rule :=
  ⟨"相关管理部门、燃气经营者", "相关管理部门、燃气经营者", "立即", "采取措施防止事故扩大", .duty⟩
theorem rule_6d4f35d209c5_40 (e : Evidence) :
    review check_6d4f35d209c5_40 e = outcome check_6d4f35d209c5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d4f35d209c5_40.context = .yes ∧ e.party check_6d4f35d209c5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d4f35d209c5_40.action = .yes ∧ qualification check_6d4f35d209c5_40 e = .yes :=
  review_iff check_6d4f35d209c5_40 e
example : tests check_6d4f35d209c5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十七条（节选）　燃气主管部门、工商行政管理部门、安全生产监督部门、质量技术监督部门和公安、物价等部门应当建立投诉举报处理制度，公布举报投诉电话和电子邮箱，及时受理举报、投诉，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d4f35d209c5_47 : Rule :=
  ⟨"燃气主管部门、工商行政管理部门、安全生产监督部门、质量技术监督部门和公安、物价等部门", "燃气主管部门、工商行政管理部门、安全生产监督部门、质量技术监督部门和公安、物价等部门", "", "建立投诉举报处理制度，公布举报投诉电话和电子邮箱，及时受理举报、投诉，依法查处违法行为", .duty⟩
theorem rule_6d4f35d209c5_47 (e : Evidence) :
    review check_6d4f35d209c5_47 e = outcome check_6d4f35d209c5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d4f35d209c5_47.context = .yes ∧ e.party check_6d4f35d209c5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d4f35d209c5_47.action = .yes ∧ qualification check_6d4f35d209c5_47 e = .yes :=
  review_iff check_6d4f35d209c5_47 e
example : tests check_6d4f35d209c5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十九条（节选）　市、区水务、环保、卫生主管部门应当坚持改善水环境，建立从水源地保护、自来水生产到安全供水的全程监管体系，强化水质检测监测，切实保障饮用水安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb807bda002_19 : Rule :=
  ⟨"市、区水务、环保、卫生主管部门", "市、区水务、环保、卫生主管部门", "", "坚持改善水环境，建立从水源地保护、自来水生产到安全供水的全程监管体系，强化水质检测监测，切实保障饮用水安全", .duty⟩
theorem rule_bdb807bda002_19 (e : Evidence) :
    review check_bdb807bda002_19 e = outcome check_bdb807bda002_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb807bda002_19.context = .yes ∧ e.party check_bdb807bda002_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb807bda002_19.action = .yes ∧ qualification check_bdb807bda002_19 e = .yes :=
  review_iff check_bdb807bda002_19 e
example : tests check_bdb807bda002_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第五十条（节选）　市、区人民政府及其有关部门应当建立健全知识产权人才队伍建设长效机制，加强知识产权人才培育、引进和使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be4e22bd5afe_50 : Rule :=
  ⟨"市、区人民政府及其有关部门", "市、区人民政府及其有关部门", "", "建立健全知识产权人才队伍建设长效机制，加强知识产权人才培育、引进和使用", .duty⟩
theorem rule_be4e22bd5afe_50 (e : Evidence) :
    review check_be4e22bd5afe_50 e = outcome check_be4e22bd5afe_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_be4e22bd5afe_50.context = .yes ∧ e.party check_be4e22bd5afe_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be4e22bd5afe_50.action = .yes ∧ qualification check_be4e22bd5afe_50 e = .yes :=
  review_iff check_be4e22bd5afe_50 e
example : tests check_be4e22bd5afe_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十六条（节选）　医疗机构应当根据精神障碍者的病情，为其提供积极、适当的治疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61745e5b11f8_26 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "根据精神障碍者的病情，为其提供积极、适当的治疗", .duty⟩
theorem rule_61745e5b11f8_26 (e : Evidence) :
    review check_61745e5b11f8_26 e = outcome check_61745e5b11f8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_26.context = .yes ∧ e.party check_61745e5b11f8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_26.action = .yes ∧ qualification check_61745e5b11f8_26 e = .yes :=
  review_iff check_61745e5b11f8_26 e
example : tests check_61745e5b11f8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十三条（节选）　医疗机构应当为住院治疗的精神障碍者提供医疗康复服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61745e5b11f8_33 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "为住院治疗的精神障碍者提供医疗康复服务", .duty⟩
theorem rule_61745e5b11f8_33 (e : Evidence) :
    review check_61745e5b11f8_33 e = outcome check_61745e5b11f8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_33.context = .yes ∧ e.party check_61745e5b11f8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_33.action = .yes ∧ qualification check_61745e5b11f8_33 e = .yes :=
  review_iff check_61745e5b11f8_33 e
example : tests check_61745e5b11f8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十条（节选）　因病情或者治疗需要有必要对其通信、受探视的权利加以限制时，精神科执业医师应当征得精神障碍者或者其监护人的同意，并在其病历中予以记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61745e5b11f8_40 : Rule :=
  ⟨"因病情或者治疗需要有必要对其通信、受探视的权利加以限制时，精神科执业医师", "本分句依上下文确定的适用主体", "", "征得精神障碍者或者其监护人的同意，并在其病历中予以记录", .duty⟩
theorem rule_61745e5b11f8_40 (e : Evidence) :
    review check_61745e5b11f8_40 e = outcome check_61745e5b11f8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_40.context = .yes ∧ e.party check_61745e5b11f8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_40.action = .yes ∧ qualification check_61745e5b11f8_40 e = .yes :=
  review_iff check_61745e5b11f8_40 e
example : tests check_61745e5b11f8_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十四条（节选）　市、区人民政府及有关部门应当为家庭经济困难人员、待业人员、残疾人、困境儿童、老年人、农民、退役军人等群体参加终身学习提供帮助和便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4d256f462ea_14 : Rule :=
  ⟨"市、区人民政府及有关部门", "市、区人民政府及有关部门", "", "为家庭经济困难人员、待业人员、残疾人、困境儿童、老年人、农民、退役军人等群体参加终身学习提供帮助和便利", .duty⟩
theorem rule_f4d256f462ea_14 (e : Evidence) :
    review check_f4d256f462ea_14 e = outcome check_f4d256f462ea_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4d256f462ea_14.context = .yes ∧ e.party check_f4d256f462ea_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4d256f462ea_14.action = .yes ∧ qualification check_f4d256f462ea_14 e = .yes :=
  review_iff check_f4d256f462ea_14 e
example : tests check_f4d256f462ea_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十条（节选）　蔬菜生产者应当严格执行国家有关蔬菜农药安全使用规定，合理使用农药，防止农药危害人体健康和污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_640f15fe7b1d_10 : Rule :=
  ⟨"蔬菜生产者", "本分句依上下文确定的适用主体", "", "严格执行国家有关蔬菜农药安全使用规定，合理使用农药，防止农药危害人体健康和污染环境", .duty⟩
theorem rule_640f15fe7b1d_10 (e : Evidence) :
    review check_640f15fe7b1d_10 e = outcome check_640f15fe7b1d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_640f15fe7b1d_10.context = .yes ∧ e.party check_640f15fe7b1d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640f15fe7b1d_10.action = .yes ∧ qualification check_640f15fe7b1d_10 e = .yes :=
  review_iff check_640f15fe7b1d_10 e
example : tests check_640f15fe7b1d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十三条（节选）　蔬菜批发市场、集贸市场举办单位和超市等蔬菜经营单位应当将蔬菜农药残留的自检结果当日在本经营场所如实公示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_640f15fe7b1d_13 : Rule :=
  ⟨"蔬菜批发市场、集贸市场举办单位和超市等蔬菜经营单位", "蔬菜批发市场、集贸市场举办单位和超市等蔬菜经营单位", "", "将蔬菜农药残留的自检结果当日在本经营场所如实公示", .duty⟩
theorem rule_640f15fe7b1d_13 (e : Evidence) :
    review check_640f15fe7b1d_13 e = outcome check_640f15fe7b1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_640f15fe7b1d_13.context = .yes ∧ e.party check_640f15fe7b1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640f15fe7b1d_13.action = .yes ∧ qualification check_640f15fe7b1d_13 e = .yes :=
  review_iff check_640f15fe7b1d_13 e
example : tests check_640f15fe7b1d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六十条（节选）　轨道交通建设或者运营发生突发事件，轨道交通建设或者运营单位应当立即启动本单位的应急预案，同时向市人民政府、市公安机关以及市建设或者交通运输主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_172e9ad8f38b_60 : Rule :=
  ⟨"轨道交通建设或者运营发生突发事件", "轨道交通建设或者运营单位", "立即", "启动本单位的应急预案，同时向市人民政府、市公安机关以及市建设或者交通运输主管部门报告", .duty⟩
theorem rule_172e9ad8f38b_60 (e : Evidence) :
    review check_172e9ad8f38b_60 e = outcome check_172e9ad8f38b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_60.context = .yes ∧ e.party check_172e9ad8f38b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_60.action = .yes ∧ qualification check_172e9ad8f38b_60 e = .yes :=
  review_iff check_172e9ad8f38b_60 e
example : tests check_172e9ad8f38b_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六十一条（节选）　因自然灾害、恶劣气象条件或者发生安全事故等突发事件，严重影响轨道交通安全的，轨道交通运营单位可以暂时停止线路运营或者部分路段运营，组织乘客疏散，并向市交通运输主管部门报告，向社会公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_172e9ad8f38b_61 : Rule :=
  ⟨"因自然灾害、恶劣气象条件或者发生安全事故等突发事件，严重影响轨道交通安全的", "轨道交通运营单位", "", "暂时停止线路运营或者部分路段运营，组织乘客疏散，并向市交通运输主管部门报告，向社会公布", .choice⟩
theorem rule_172e9ad8f38b_61 (e : Evidence) :
    review check_172e9ad8f38b_61 e = outcome check_172e9ad8f38b_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_61.context = .yes ∧ e.party check_172e9ad8f38b_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_61.action = .yes ∧ qualification check_172e9ad8f38b_61 e = .yes :=
  review_iff check_172e9ad8f38b_61 e
example : tests check_172e9ad8f38b_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六十二条（节选）　发生人身伤亡事故，轨道交通运营单位应当按照规定及时向有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_172e9ad8f38b_62 : Rule :=
  ⟨"发生人身伤亡事故", "轨道交通运营单位", "", "按照规定及时向有关部门报告", .duty⟩
theorem rule_172e9ad8f38b_62 (e : Evidence) :
    review check_172e9ad8f38b_62 e = outcome check_172e9ad8f38b_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_62.context = .yes ∧ e.party check_172e9ad8f38b_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_62.action = .yes ∧ qualification check_172e9ad8f38b_62 e = .yes :=
  review_iff check_172e9ad8f38b_62 e
example : tests check_172e9ad8f38b_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十三条（节选）　建设堤防、水库、大坝、涵闸、泵站等防洪工程设施，应当严格按照国家有关法律、法规和技术规范、规程、标准进行设计、施工、监督和验收，确保工程质量符合要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c2158b685c1_13 : Rule :=
  ⟨"建设堤防、水库、大坝、涵闸、泵站等防洪工程设施，", "本分句依上下文确定的适用主体", "", "严格按照国家有关法律、法规和技术规范、规程、标准进行设计、施工、监督和验收，确保工程质量符合要求", .duty⟩
theorem rule_2c2158b685c1_13 (e : Evidence) :
    review check_2c2158b685c1_13 e = outcome check_2c2158b685c1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c2158b685c1_13.context = .yes ∧ e.party check_2c2158b685c1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c2158b685c1_13.action = .yes ∧ qualification check_2c2158b685c1_13 e = .yes :=
  review_iff check_2c2158b685c1_13 e
example : tests check_2c2158b685c1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十七条（节选）　台湾同胞投资者、台湾同胞投资企业的台湾籍员工及其随行眷属，从事经贸活动需要多次入出境的，可以按照有关规定向公安机关申请办理一定期限多次有效入出境手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22888001b60e_27 : Rule :=
  ⟨"台湾同胞投资者、台湾同胞投资企业的台湾籍员工及其随行眷属，从事经贸活动需要多次入出境的，", "本分句依上下文确定的适用主体", "", "按照有关规定向公安机关申请办理一定期限多次有效入出境手续", .choice⟩
theorem rule_22888001b60e_27 (e : Evidence) :
    review check_22888001b60e_27 e = outcome check_22888001b60e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_22888001b60e_27.context = .yes ∧ e.party check_22888001b60e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22888001b60e_27.action = .yes ∧ qualification check_22888001b60e_27 e = .yes :=
  review_iff check_22888001b60e_27 e
example : tests check_22888001b60e_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十九条（节选）　台湾同胞在本市居留期间，可以持台湾地区或者其他国家、地区有效机动车驾驶证及证明文件，到公安机关按照相关规定换领机动车驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22888001b60e_29 : Rule :=
  ⟨"台湾同胞在本市居留期间，", "本分句依上下文确定的适用主体", "", "持台湾地区或者其他国家、地区有效机动车驾驶证及证明文件，到公安机关按照相关规定换领机动车驾驶证", .choice⟩
theorem rule_22888001b60e_29 (e : Evidence) :
    review check_22888001b60e_29 e = outcome check_22888001b60e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_22888001b60e_29.context = .yes ∧ e.party check_22888001b60e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22888001b60e_29.action = .yes ∧ qualification check_22888001b60e_29 e = .yes :=
  review_iff check_22888001b60e_29 e
example : tests check_22888001b60e_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十条（节选）　开发区内的企业有权依法独立经营、自主决策，自行制定生产经营计划，筹措、运用资金，采购生产资料，销售产品，自行确定工资标准、工资形式和奖励、津贴制度；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_159c8e3f5e67_20 : Rule :=
  ⟨"开发区内的企业", "开发区内的企业", "依法", "独立经营、自主决策，自行制定生产经营计划，筹措、运用资金，采购生产资料，销售产品，自行确定工资标准、工资形式和奖励、津贴制度", .right⟩
theorem rule_159c8e3f5e67_20 (e : Evidence) :
    review check_159c8e3f5e67_20 e = outcome check_159c8e3f5e67_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_159c8e3f5e67_20.context = .yes ∧ e.party check_159c8e3f5e67_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_159c8e3f5e67_20.action = .yes ∧ qualification check_159c8e3f5e67_20 e = .yes :=
  review_iff check_159c8e3f5e67_20 e
example : tests check_159c8e3f5e67_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

end LocalLaw.Supplement
