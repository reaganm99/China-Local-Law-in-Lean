import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第十一条（节选）　个人所有或使用的园林，应当落实保护措施，接受园林主管部门指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86ca08137400_11 : Rule :=
  ⟨"个人所有或使用的园林，", "本分句依上下文确定的适用主体", "", "落实保护措施，接受园林主管部门指导", .duty⟩
theorem rule_86ca08137400_11 (e : Evidence) :
    review check_86ca08137400_11 e = outcome check_86ca08137400_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_86ca08137400_11.context = .yes ∧ e.party check_86ca08137400_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86ca08137400_11.action = .yes ∧ qualification check_86ca08137400_11 e = .yes :=
  review_iff check_86ca08137400_11 e
example : tests check_86ca08137400_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十三条（节选）　贯通历史城区内部河道以及内部河道与外围水系，保护历史城区“三纵三横一环”的骨干水系，合理恢复重要历史河道，不得填堵现有河道。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0485f73fb01_23 : Rule :=
  ⟨"贯通历史城区内部河道以及内部河道与外围水系，保护历史城区“三纵三横一环”的骨干水系，合理恢复重要历史河道，", "本分句依上下文确定的适用主体", "", "填堵现有河道", .ban⟩
theorem rule_f0485f73fb01_23 (e : Evidence) :
    review check_f0485f73fb01_23 e = outcome check_f0485f73fb01_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0485f73fb01_23.context = .yes ∧ e.party check_f0485f73fb01_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0485f73fb01_23.action = .yes ∧ qualification check_f0485f73fb01_23 e = .yes :=
  review_iff check_f0485f73fb01_23 e
example : tests check_f0485f73fb01_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十条（节选）　本条例施行后的两年内，市公安、住房和城乡建设、城乡规划、市容市政（城市管理）、交通运输、水利（水务）、文化（文物）、教育、园林和绿化等主管部门，应当协助姑苏区人民政府制定适应历史城区保护要求的城市安全和相关基础设施建设、管理和保障的特殊技术规范，报市人民政府批准后公布实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0485f73fb01_30 : Rule :=
  ⟨"本条例施行后的两年内，市公安、住房和城乡建设、城乡规划、市容市政（城市管理）、交通运输、水利（水务）、文化（文物）、教育、园林和绿化等主管部门，", "本分句依上下文确定的适用主体", "", "协助姑苏区人民政府制定适应历史城区保护要求的城市安全和相关基础设施建设、管理和保障的特殊技术规范，报市人民政府批准后公布实施", .duty⟩
theorem rule_f0485f73fb01_30 (e : Evidence) :
    review check_f0485f73fb01_30 e = outcome check_f0485f73fb01_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0485f73fb01_30.context = .yes ∧ e.party check_f0485f73fb01_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0485f73fb01_30.action = .yes ∧ qualification check_f0485f73fb01_30 e = .yes :=
  review_iff check_f0485f73fb01_30 e
example : tests check_f0485f73fb01_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十七条（节选）　学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年业余体校等校外教育机构中的学生伤害事故的预防与处理，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a34320c337fa_37 : Rule :=
  ⟨"学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年业余体校等校外教育机构中的学生伤害事故的预防与处理，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_a34320c337fa_37 (e : Evidence) :
    review check_a34320c337fa_37 e = outcome check_a34320c337fa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34320c337fa_37.context = .yes ∧ e.party check_a34320c337fa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34320c337fa_37.action = .yes ∧ qualification check_a34320c337fa_37 e = .yes :=
  review_iff check_a34320c337fa_37 e
example : tests check_a34320c337fa_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第十七条（节选）　公安机关发现学生身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当及时处置，并将相关情况及时告知学生父母或者其他监护人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc0418839e1d_17 : Rule :=
  ⟨"公安机关发现学生身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "本分句依上下文确定的适用主体", "及时", "处置，并将相关情况及时告知学生父母或者其他监护人", .duty⟩
theorem rule_fc0418839e1d_17 (e : Evidence) :
    review check_fc0418839e1d_17 e = outcome check_fc0418839e1d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc0418839e1d_17.context = .yes ∧ e.party check_fc0418839e1d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc0418839e1d_17.action = .yes ∧ qualification check_fc0418839e1d_17 e = .yes :=
  review_iff check_fc0418839e1d_17 e
example : tests check_fc0418839e1d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十九条（节选）　市、县级市（区）人民政府应当建立由住房和城乡建设、城市管理、公安、市场监督管理、生态环境、卫生健康、自然资源和规划、园林和绿化、应急管理、消防救援等部门和机构为主体的执法工作责任区制度和违法行为投诉登记制度，加强物业管理区域内执法联动，依法查处违法行为，并在物业管理区域内显著位置公示执法主体相关联系信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe2ad679a073_69 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "建立由住房和城乡建设、城市管理、公安、市场监督管理、生态环境、卫生健康、自然资源和规划、园林和绿化、应急管理、消防救援等部门和机构为主体的执法工作责任区制度和违法行为投诉登记制度，加强物业管理区域内执法联动，依法查处违法行为，并在物业管理区域内显著位置公示执法主体相关联系信息", .duty⟩
theorem rule_fe2ad679a073_69 (e : Evidence) :
    review check_fe2ad679a073_69 e = outcome check_fe2ad679a073_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe2ad679a073_69.context = .yes ∧ e.party check_fe2ad679a073_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe2ad679a073_69.action = .yes ∧ qualification check_fe2ad679a073_69 e = .yes :=
  review_iff check_fe2ad679a073_69 e
example : tests check_fe2ad679a073_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十二条（节选）　经营者请求公安机关提供第一款第三项和第二款第二项、第三项规定信息的，公安机关应当予以支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b348a4d7de94_32 : Rule :=
  ⟨"经营者请求公安机关提供第一款第三项和第二款第二项、第三项规定信息的", "公安机关", "", "予以支持", .duty⟩
theorem rule_b348a4d7de94_32 (e : Evidence) :
    review check_b348a4d7de94_32 e = outcome check_b348a4d7de94_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b348a4d7de94_32.context = .yes ∧ e.party check_b348a4d7de94_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b348a4d7de94_32.action = .yes ∧ qualification check_b348a4d7de94_32 e = .yes :=
  review_iff check_b348a4d7de94_32 e
example : tests check_b348a4d7de94_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十六条（节选）　市、县级市（区）人民政府应当按照实际需要建设犬只收容所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62377885dc7e_26 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "按照实际需要建设犬只收容所", .duty⟩
theorem rule_62377885dc7e_26 (e : Evidence) :
    review check_62377885dc7e_26 e = outcome check_62377885dc7e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_62377885dc7e_26.context = .yes ∧ e.party check_62377885dc7e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62377885dc7e_26.action = .yes ∧ qualification check_62377885dc7e_26 e = .yes :=
  review_iff check_62377885dc7e_26 e
example : tests check_62377885dc7e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十八条（节选）　公安机关可以通过购买服务等形式，委托犬只收留场所代为收留、领养犬只。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62377885dc7e_28 : Rule :=
  ⟨"公安机关", "公安机关", "", "通过购买服务等形式，委托犬只收留场所代为收留、领养犬只", .choice⟩
theorem rule_62377885dc7e_28 (e : Evidence) :
    review check_62377885dc7e_28 e = outcome check_62377885dc7e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_62377885dc7e_28.context = .yes ∧ e.party check_62377885dc7e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62377885dc7e_28.action = .yes ∧ qualification check_62377885dc7e_28 e = .yes :=
  review_iff check_62377885dc7e_28 e
example : tests check_62377885dc7e_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十四条（节选）　混合产业用地的主导功能、混合比例、工业用地规模、分割转让限制等要求应当在规划条件中予以明确。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58fa8103b34b_34 : Rule :=
  ⟨"混合产业用地的主导功能、混合比例、工业用地规模、分割转让限制等要求", "混合产业用地的主导功能、混合比例、工业用地规模、分割转让限制等要求", "", "在规划条件中予以明确", .duty⟩
theorem rule_58fa8103b34b_34 (e : Evidence) :
    review check_58fa8103b34b_34 e = outcome check_58fa8103b34b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_58fa8103b34b_34.context = .yes ∧ e.party check_58fa8103b34b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58fa8103b34b_34.action = .yes ∧ qualification check_58fa8103b34b_34 e = .yes :=
  review_iff check_58fa8103b34b_34 e
example : tests check_58fa8103b34b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当坚持和发展新时代“枫桥经验”，健全党组织领导的自治、法治、德治相结合的城乡基层治理体系，完善共建共治共享的社会治理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1b40d7d1d8a_20 : Rule :=
  ⟨"县级市、区人民政府及其有关部门", "以及镇人民政府、街道办事处", "", "坚持和发展新时代“枫桥经验”，健全党组织领导的自治、法治、德治相结合的城乡基层治理体系，完善共建共治共享的社会治理制度", .duty⟩
theorem rule_e1b40d7d1d8a_20 (e : Evidence) :
    review check_e1b40d7d1d8a_20 e = outcome check_e1b40d7d1d8a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1b40d7d1d8a_20.context = .yes ∧ e.party check_e1b40d7d1d8a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1b40d7d1d8a_20.action = .yes ∧ qualification check_e1b40d7d1d8a_20 e = .yes :=
  review_iff check_e1b40d7d1d8a_20 e
example : tests check_e1b40d7d1d8a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十九条（节选）　实施安全生产责任追究，应当依法依规、实事求是、客观公正，根据岗位职责、履职情况、履职条件等因素合理确定相应责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9176b608e05_49 : Rule :=
  ⟨"实施安全生产责任追究，", "本分句依上下文确定的适用主体", "依法", "依规、实事求是、客观公正，根据岗位职责、履职情况、履职条件等因素合理确定相应责任", .duty⟩
theorem rule_a9176b608e05_49 (e : Evidence) :
    review check_a9176b608e05_49 e = outcome check_a9176b608e05_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9176b608e05_49.context = .yes ∧ e.party check_a9176b608e05_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9176b608e05_49.action = .yes ∧ qualification check_a9176b608e05_49 e = .yes :=
  review_iff check_a9176b608e05_49 e
example : tests check_a9176b608e05_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十三条（节选）　网约车经营者和网约车聚合平台不得凭借用户数量、行业控制能力、市场依赖程度、资本优势，或者利用数据和算法、技术以及平台规则等，滥用市场支配地位，排除、限制竞争，侵害乘客、驾驶员的合法权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b777bb285ffe_23 : Rule :=
  ⟨"网约车经营者和网约车聚合平台", "本分句依上下文确定的适用主体", "", "凭借用户数量、行业控制能力、市场依赖程度、资本优势，或者利用数据和算法、技术以及平台规则等，滥用市场支配地位，排除、限制竞争，侵害乘客、驾驶员的合法权益", .ban⟩
theorem rule_b777bb285ffe_23 (e : Evidence) :
    review check_b777bb285ffe_23 e = outcome check_b777bb285ffe_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b777bb285ffe_23.context = .yes ∧ e.party check_b777bb285ffe_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b777bb285ffe_23.action = .yes ∧ qualification check_b777bb285ffe_23 e = .yes :=
  review_iff check_b777bb285ffe_23 e
example : tests check_b777bb285ffe_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第十五条（节选）　在日间照料中心内按照标准开设护理站的，应当给予开办补贴，并纳入医保定点范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1eea07e43284_15 : Rule :=
  ⟨"在日间照料中心内按照标准开设护理站的，", "本分句依上下文确定的适用主体", "", "给予开办补贴，并纳入医保定点范围", .duty⟩
theorem rule_1eea07e43284_15 (e : Evidence) :
    review check_1eea07e43284_15 e = outcome check_1eea07e43284_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1eea07e43284_15.context = .yes ∧ e.party check_1eea07e43284_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1eea07e43284_15.action = .yes ∧ qualification check_1eea07e43284_15 e = .yes :=
  review_iff check_1eea07e43284_15 e
example : tests check_1eea07e43284_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第八条（节选）　市、县级市（区）、镇（街道）、村（社区）社会治安综合治理中心，作为整合社会治理资源、创新社会治理方式的重要工作平台，应当按照建设与管理规范进行标准化建设和规范化管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dab65973c46_8 : Rule :=
  ⟨"市、县级市（区）、镇（街道）、村（社区）社会治安综合治理中心，作为整合社会治理资源、创新社会治理方式的重要工作平台，", "本分句依上下文确定的适用主体", "", "按照建设与管理规范进行标准化建设和规范化管理", .duty⟩
theorem rule_9dab65973c46_8 (e : Evidence) :
    review check_9dab65973c46_8 e = outcome check_9dab65973c46_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_8.context = .yes ∧ e.party check_9dab65973c46_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_8.action = .yes ∧ qualification check_9dab65973c46_8 e = .yes :=
  review_iff check_9dab65973c46_8 e
example : tests check_9dab65973c46_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十八条（节选）　市、县级市（区）人民政府应当健全多部门联合巡防机制，全面整合警务人员、网格员、保安员、志愿者等常态化防控力量，提高社会治安整体防控能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dab65973c46_18 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "健全多部门联合巡防机制，全面整合警务人员、网格员、保安员、志愿者等常态化防控力量，提高社会治安整体防控能力", .duty⟩
theorem rule_9dab65973c46_18 (e : Evidence) :
    review check_9dab65973c46_18 e = outcome check_9dab65973c46_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_18.context = .yes ∧ e.party check_9dab65973c46_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_18.action = .yes ∧ qualification check_9dab65973c46_18 e = .yes :=
  review_iff check_9dab65973c46_18 e
example : tests check_9dab65973c46_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十一条（节选）　危险物品的生产、储存、运输、销售、使用、处置等相关单位应当严格执行安全管理制度，并配合有关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dab65973c46_21 : Rule :=
  ⟨"危险物品的生产、储存、运输、销售、使用、处置等相关单位", "危险物品的生产、储存、运输、销售、使用、处置等相关单位", "", "严格执行安全管理制度，并配合有关部门的监督检查", .duty⟩
theorem rule_9dab65973c46_21 (e : Evidence) :
    review check_9dab65973c46_21 e = outcome check_9dab65973c46_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_21.context = .yes ∧ e.party check_9dab65973c46_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_21.action = .yes ∧ qualification check_9dab65973c46_21 e = .yes :=
  review_iff check_9dab65973c46_21 e
example : tests check_9dab65973c46_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十六条（节选）　公安机关、国家安全机关以及有关部门应当维护意识形态安全，落实意识形态工作责任制，加强阵地建设和管理，防范化解意识形态领域风险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dab65973c46_26 : Rule :=
  ⟨"公安机关、国家安全机关以及有关部门", "公安机关、国家安全机关以及有关部门", "", "维护意识形态安全，落实意识形态工作责任制，加强阵地建设和管理，防范化解意识形态领域风险", .duty⟩
theorem rule_9dab65973c46_26 (e : Evidence) :
    review check_9dab65973c46_26 e = outcome check_9dab65973c46_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_26.context = .yes ∧ e.party check_9dab65973c46_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_26.action = .yes ∧ qualification check_9dab65973c46_26 e = .yes :=
  review_iff check_9dab65973c46_26 e
example : tests check_9dab65973c46_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十六条（节选）　公安、教育、民政、司法行政、人力资源和社会保障、住房和城乡建设、卫生健康、医疗保障等部门，应当按照职责分工做好流动人口的治安管理、子女入学、社会救助、法律援助、劳动就业、住房保障、医疗保障、信息采集和居住证申领等服务管理工作，依法保障流动人口合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dab65973c46_36 : Rule :=
  ⟨"公安、教育、民政、司法行政、人力资源和社会保障、住房和城乡建设、卫生健康、医疗保障等部门，", "本分句依上下文确定的适用主体", "", "按照职责分工做好流动人口的治安管理、子女入学、社会救助、法律援助、劳动就业、住房保障、医疗保障、信息采集和居住证申领等服务管理工作，依法保障流动人口合法权益", .duty⟩
theorem rule_9dab65973c46_36 (e : Evidence) :
    review check_9dab65973c46_36 e = outcome check_9dab65973c46_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_36.context = .yes ∧ e.party check_9dab65973c46_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_36.action = .yes ∧ qualification check_9dab65973c46_36 e = .yes :=
  review_iff check_9dab65973c46_36 e
example : tests check_9dab65973c46_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十一条（节选）　因工程建设造成房屋损坏的，建设单位应当承担治理修复、赔偿等民事责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d58f81c4c83_31 : Rule :=
  ⟨"因工程建设造成房屋损坏的", "建设单位", "", "承担治理修复、赔偿等民事责任", .duty⟩
theorem rule_5d58f81c4c83_31 (e : Evidence) :
    review check_5d58f81c4c83_31 e = outcome check_5d58f81c4c83_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f81c4c83_31.context = .yes ∧ e.party check_5d58f81c4c83_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f81c4c83_31.action = .yes ∧ qualification check_5d58f81c4c83_31 e = .yes :=
  review_iff check_5d58f81c4c83_31 e
example : tests check_5d58f81c4c83_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十四条（节选）　经鉴定属于停止使用的危险房屋不得用于居住、出租或者作为生产经营场所。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d58f81c4c83_34 : Rule :=
  ⟨"经鉴定属于停止使用的危险房屋", "本分句依上下文确定的适用主体", "", "用于居住、出租或者作为生产经营场所", .ban⟩
theorem rule_5d58f81c4c83_34 (e : Evidence) :
    review check_5d58f81c4c83_34 e = outcome check_5d58f81c4c83_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f81c4c83_34.context = .yes ∧ e.party check_5d58f81c4c83_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f81c4c83_34.action = .yes ∧ qualification check_5d58f81c4c83_34 e = .yes :=
  review_iff check_5d58f81c4c83_34 e
example : tests check_5d58f81c4c83_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二十四条（节选）　排水行政主管部门应当对公共排水设施设置保护标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6104692c48a8_24 : Rule :=
  ⟨"排水行政主管部门", "排水行政主管部门", "", "对公共排水设施设置保护标识", .duty⟩
theorem rule_6104692c48a8_24 (e : Evidence) :
    review check_6104692c48a8_24 e = outcome check_6104692c48a8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6104692c48a8_24.context = .yes ∧ e.party check_6104692c48a8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6104692c48a8_24.action = .yes ∧ qualification check_6104692c48a8_24 e = .yes :=
  review_iff check_6104692c48a8_24 e
example : tests check_6104692c48a8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第九条（节选）　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92cac1c3cecb_9 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_92cac1c3cecb_9 (e : Evidence) :
    review check_92cac1c3cecb_9 e = outcome check_92cac1c3cecb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_92cac1c3cecb_9.context = .yes ∧ e.party check_92cac1c3cecb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92cac1c3cecb_9.action = .yes ∧ qualification check_92cac1c3cecb_9 e = .yes :=
  review_iff check_92cac1c3cecb_9 e
example : tests check_92cac1c3cecb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第三条（节选）　昆曲保护应当坚持原真性特色，实行保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32129975602c_3 : Rule :=
  ⟨"昆曲保护", "昆曲保护", "", "坚持原真性特色，实行保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_32129975602c_3 (e : Evidence) :
    review check_32129975602c_3 e = outcome check_32129975602c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_32129975602c_3.context = .yes ∧ e.party check_32129975602c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32129975602c_3.action = .yes ∧ qualification check_32129975602c_3 e = .yes :=
  review_iff check_32129975602c_3 e
example : tests check_32129975602c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三条（节选）　湿地保护应当加强原真性和完整性保护，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，增进湿地惠民，推进可持续发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1a12cb1528a_3 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "加强原真性和完整性保护，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，增进湿地惠民，推进可持续发展", .duty⟩
theorem rule_e1a12cb1528a_3 (e : Evidence) :
    review check_e1a12cb1528a_3 e = outcome check_e1a12cb1528a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a12cb1528a_3.context = .yes ∧ e.party check_e1a12cb1528a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a12cb1528a_3.action = .yes ∧ qualification check_e1a12cb1528a_3 e = .yes :=
  review_iff check_e1a12cb1528a_3 e
example : tests check_e1a12cb1528a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第五条（节选）　教育、科技、公安、司法行政、财政、人力资源和社会保障、住房和城乡建设、自然资源和规划、城市管理、交通运输、文化广电和旅游、园林和绿化管理、审计、市场监督管理等部门应当按照各自职责，协同做好献血工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_5 : Rule :=
  ⟨"教育、科技、公安、司法行政、财政、人力资源和社会保障、住房和城乡建设、自然资源和规划、城市管理、交通运输、文化广电和旅游、园林和绿化管理、审计、市场监督管理等部门", "教育、科技、公安、司法行政、财政、人力资源和社会保障、住房和城乡建设、自然资源和规划、城市管理、交通运输、文化广电和旅游、园林和绿化管理、审计、市场监督管理等部门", "", "按照各自职责，协同做好献血工作", .duty⟩
theorem rule_c99da1dd989b_5 (e : Evidence) :
    review check_c99da1dd989b_5 e = outcome check_c99da1dd989b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_5.context = .yes ∧ e.party check_c99da1dd989b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_5.action = .yes ∧ qualification check_c99da1dd989b_5 e = .yes :=
  review_iff check_c99da1dd989b_5 e
example : tests check_c99da1dd989b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十四条（节选）　国家机关、企业事业单位、社会团体、居民委员会、村民委员会应当按照年度献血计划，动员和组织本单位或者本居住区的适龄健康公民参加献血，并为献血者献血提供必要的便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_14 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、居民委员会、村民委员会", "国家机关、企业事业单位、社会团体、居民委员会、村民委员会", "", "按照年度献血计划，动员和组织本单位或者本居住区的适龄健康公民参加献血，并为献血者献血提供必要的便利", .duty⟩
theorem rule_c99da1dd989b_14 (e : Evidence) :
    review check_c99da1dd989b_14 e = outcome check_c99da1dd989b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_14.context = .yes ∧ e.party check_c99da1dd989b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_14.action = .yes ∧ qualification check_c99da1dd989b_14 e = .yes :=
  review_iff check_c99da1dd989b_14 e
example : tests check_c99da1dd989b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十六条（节选）　在季节性、结构性用血紧张时，卫生健康行政部门应当动员献血应急单位组织本单位适龄健康公民参加献血。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_16 : Rule :=
  ⟨"在季节性、结构性用血紧张时", "卫生健康行政部门", "", "动员献血应急单位组织本单位适龄健康公民参加献血", .duty⟩
theorem rule_c99da1dd989b_16 (e : Evidence) :
    review check_c99da1dd989b_16 e = outcome check_c99da1dd989b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_16.context = .yes ∧ e.party check_c99da1dd989b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_16.action = .yes ∧ qualification check_c99da1dd989b_16 e = .yes :=
  review_iff check_c99da1dd989b_16 e
example : tests check_c99da1dd989b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第二十条（节选）　血站应当加强献血档案信息化建设和管理，依法记录献血者（含稀有血型献血者）献血时间、献血量等信息，并对献血者个人信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_20 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "加强献血档案信息化建设和管理，依法记录献血者（含稀有血型献血者）献血时间、献血量等信息，并对献血者个人信息予以保密", .duty⟩
theorem rule_c99da1dd989b_20 (e : Evidence) :
    review check_c99da1dd989b_20 e = outcome check_c99da1dd989b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_20.context = .yes ∧ e.party check_c99da1dd989b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_20.action = .yes ∧ qualification check_c99da1dd989b_20 e = .yes :=
  review_iff check_c99da1dd989b_20 e
example : tests check_c99da1dd989b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第二十二条（节选）　血站应当按照国务院卫生健康行政部门制定的《献血者健康检查要求》，对献血者免费进行健康检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_22 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "按照国务院卫生健康行政部门制定的《献血者健康检查要求》，对献血者免费进行健康检查", .duty⟩
theorem rule_c99da1dd989b_22 (e : Evidence) :
    review check_c99da1dd989b_22 e = outcome check_c99da1dd989b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_22.context = .yes ∧ e.party check_c99da1dd989b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_22.action = .yes ∧ qualification check_c99da1dd989b_22 e = .yes :=
  review_iff check_c99da1dd989b_22 e
example : tests check_c99da1dd989b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十七条（节选）　在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民可以凭有效身份证件参加献血，享受本市公民同等的用血待遇。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c99da1dd989b_37 : Rule :=
  ⟨"在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民", "在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民", "", "凭有效身份证件参加献血，享受本市公民同等的用血待遇", .choice⟩
theorem rule_c99da1dd989b_37 (e : Evidence) :
    review check_c99da1dd989b_37 e = outcome check_c99da1dd989b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_37.context = .yes ∧ e.party check_c99da1dd989b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_37.action = .yes ∧ qualification check_c99da1dd989b_37 e = .yes :=
  review_iff check_c99da1dd989b_37 e
example : tests check_c99da1dd989b_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十一条（节选）　对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾，单位和个人应当投放至投放管理责任人指定的堆放收集点，或者通过预约由收运服务单位收集。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf401be61809_21 : Rule :=
  ⟨"对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾", "单位和个人", "", "投放至投放管理责任人指定的堆放收集点，或者通过预约由收运服务单位收集", .duty⟩
theorem rule_bf401be61809_21 (e : Evidence) :
    review check_bf401be61809_21 e = outcome check_bf401be61809_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf401be61809_21.context = .yes ∧ e.party check_bf401be61809_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf401be61809_21.action = .yes ∧ qualification check_bf401be61809_21 e = .yes :=
  review_iff check_bf401be61809_21 e
example : tests check_bf401be61809_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第四条（节选）　市场监督管理部门应当依照法律、法规的规定，加强对陆生野生动物及其制品经营利用行为的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_106e6fd3205b_4 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "依照法律、法规的规定，加强对陆生野生动物及其制品经营利用行为的监督管理", .duty⟩
theorem rule_106e6fd3205b_4 (e : Evidence) :
    review check_106e6fd3205b_4 e = outcome check_106e6fd3205b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_106e6fd3205b_4.context = .yes ∧ e.party check_106e6fd3205b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_106e6fd3205b_4.action = .yes ∧ qualification check_106e6fd3205b_4 e = .yes :=
  review_iff check_106e6fd3205b_4 e
example : tests check_106e6fd3205b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第八条（节选）　调整后的名录应当重新公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_106e6fd3205b_8 : Rule :=
  ⟨"调整后的名录", "调整后的名录", "", "重新公布", .duty⟩
theorem rule_106e6fd3205b_8 (e : Evidence) :
    review check_106e6fd3205b_8 e = outcome check_106e6fd3205b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_106e6fd3205b_8.context = .yes ∧ e.party check_106e6fd3205b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_106e6fd3205b_8.action = .yes ∧ qualification check_106e6fd3205b_8 e = .yes :=
  review_iff check_106e6fd3205b_8 e
example : tests check_106e6fd3205b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十五条（节选）　轨道交通工程开工前，公安机关交通管理部门应当会同交通运输等部门和轨道交通经营单位编制交通组织方案，避免或者减少轨道交通工程施工对城市道路交通的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b805f67a0e0e_15 : Rule :=
  ⟨"轨道交通工程开工前", "公安机关交通管理部门", "", "会同交通运输等部门和轨道交通经营单位编制交通组织方案，避免或者减少轨道交通工程施工对城市道路交通的影响", .duty⟩
theorem rule_b805f67a0e0e_15 (e : Evidence) :
    review check_b805f67a0e0e_15 e = outcome check_b805f67a0e0e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b805f67a0e0e_15.context = .yes ∧ e.party check_b805f67a0e0e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b805f67a0e0e_15.action = .yes ∧ qualification check_b805f67a0e0e_15 e = .yes :=
  review_iff check_b805f67a0e0e_15 e
example : tests check_b805f67a0e0e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十二条（节选）　必要时，轨道交通经营单位可以组织对轨道交通设施保护方案进行论证或者安全评估。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b805f67a0e0e_22 : Rule :=
  ⟨"必要时", "轨道交通经营单位", "", "组织对轨道交通设施保护方案进行论证或者安全评估", .choice⟩
theorem rule_b805f67a0e0e_22 (e : Evidence) :
    review check_b805f67a0e0e_22 e = outcome check_b805f67a0e0e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b805f67a0e0e_22.context = .yes ∧ e.party check_b805f67a0e0e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b805f67a0e0e_22.action = .yes ∧ qualification check_b805f67a0e0e_22 e = .yes :=
  review_iff check_b805f67a0e0e_22 e
example : tests check_b805f67a0e0e_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十六条（节选）　在轨道交通建设、运营过程中，轨道交通经营单位发现需要道路交通、供电、供水、排水、通信、绿化、户外广告设施等其他部门和单位处理的安全隐患，应当及时告知有关部门和单位处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b805f67a0e0e_36 : Rule :=
  ⟨"在轨道交通建设、运营过程中，轨道交通经营单位发现需要道路交通、供电、供水、排水、通信、绿化、户外广告设施等其他部门和单位处理的安全隐患，", "本分句依上下文确定的适用主体", "及时", "告知有关部门和单位处理", .duty⟩
theorem rule_b805f67a0e0e_36 (e : Evidence) :
    review check_b805f67a0e0e_36 e = outcome check_b805f67a0e0e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b805f67a0e0e_36.context = .yes ∧ e.party check_b805f67a0e0e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b805f67a0e0e_36.action = .yes ∧ qualification check_b805f67a0e0e_36 e = .yes :=
  review_iff check_b805f67a0e0e_36 e
example : tests check_b805f67a0e0e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十四条（节选）　超市、商场、房地产企业、航空公司、医院等经营单位使用车辆定点、定线免费接送服务对象的，应当取得道路运输经营许可证件，按照营运方式纳入班车客运管理或者包车客运管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03489d847355_14 : Rule :=
  ⟨"超市、商场、房地产企业、航空公司、医院等经营单位使用车辆定点、定线免费接送服务对象的，", "本分句依上下文确定的适用主体", "", "取得道路运输经营许可证件，按照营运方式纳入班车客运管理或者包车客运管理", .duty⟩
theorem rule_03489d847355_14 (e : Evidence) :
    review check_03489d847355_14 e = outcome check_03489d847355_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_03489d847355_14.context = .yes ∧ e.party check_03489d847355_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03489d847355_14.action = .yes ∧ qualification check_03489d847355_14 e = .yes :=
  review_iff check_03489d847355_14 e
example : tests check_03489d847355_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
