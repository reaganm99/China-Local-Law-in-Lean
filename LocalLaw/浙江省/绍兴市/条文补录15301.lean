import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十八条（节选）　市、县（市、区）人民政府引进急需紧缺人才、具有突破性技术的顶尖人才或者团队等，可以在引进程序和支持政策等方面一事一议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfb2d66d102a_18 : Rule :=
  ⟨"市、县（市、区）人民政府引进急需紧缺人才、具有突破性技术的顶尖人才或者团队等，", "本分句依上下文确定的适用主体", "", "在引进程序和支持政策等方面一事一议", .choice⟩
theorem rule_cfb2d66d102a_18 (e : Evidence) :
    review check_cfb2d66d102a_18 e = outcome check_cfb2d66d102a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfb2d66d102a_18.context = .yes ∧ e.party check_cfb2d66d102a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfb2d66d102a_18.action = .yes ∧ qualification check_cfb2d66d102a_18 e = .yes :=
  review_iff check_cfb2d66d102a_18 e
example : tests check_cfb2d66d102a_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当通过数字赋能推进多跨协同，深化“绍兴人才码”场景应用，综合集成政策兑现、创业扶持、医疗保健、安居保障等线上服务，推动人才服务多源数据共享集成。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfb2d66d102a_44 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "通过数字赋能推进多跨协同，深化“绍兴人才码”场景应用，综合集成政策兑现、创业扶持、医疗保健、安居保障等线上服务，推动人才服务多源数据共享集成", .duty⟩
theorem rule_cfb2d66d102a_44 (e : Evidence) :
    review check_cfb2d66d102a_44 e = outcome check_cfb2d66d102a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfb2d66d102a_44.context = .yes ∧ e.party check_cfb2d66d102a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfb2d66d102a_44.action = .yes ∧ qualification check_cfb2d66d102a_44 e = .yes :=
  review_iff check_cfb2d66d102a_44 e
example : tests check_cfb2d66d102a_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十条（节选）　过水段轨道交通结构控制保护区内不得进行采砂、抛锚或者拖锚等水下作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cd8e404c84f_20 : Rule :=
  ⟨"过水段轨道交通结构控制保护区内", "本分句依上下文确定的适用主体", "", "进行采砂、抛锚或者拖锚等水下作业", .ban⟩
theorem rule_1cd8e404c84f_20 (e : Evidence) :
    review check_1cd8e404c84f_20 e = outcome check_1cd8e404c84f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd8e404c84f_20.context = .yes ∧ e.party check_1cd8e404c84f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd8e404c84f_20.action = .yes ∧ qualification check_1cd8e404c84f_20 e = .yes :=
  review_iff check_1cd8e404c84f_20 e
example : tests check_1cd8e404c84f_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第三十七条（节选）　发现携带本条第一款第一项规定的违禁品、管制物品的，运营单位应当予以扣留，并立即报告公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cd8e404c84f_37 : Rule :=
  ⟨"发现携带本条第一款第一项规定的违禁品、管制物品的", "运营单位", "", "予以扣留，并立即报告公安机关", .duty⟩
theorem rule_1cd8e404c84f_37 (e : Evidence) :
    review check_1cd8e404c84f_37 e = outcome check_1cd8e404c84f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd8e404c84f_37.context = .yes ∧ e.party check_1cd8e404c84f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd8e404c84f_37.action = .yes ∧ qualification check_1cd8e404c84f_37 e = .yes :=
  review_iff check_1cd8e404c84f_37 e
example : tests check_1cd8e404c84f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十一条（节选）　卫生健康部门应当增强基层老年人医疗资源的配置，完善基层医疗卫生机构老年健康服务体系，指导并督促基层医疗卫生机构为老年人提供健康管理、建立健康档案等基本公共卫生服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_289913d1a614_21 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "增强基层老年人医疗资源的配置，完善基层医疗卫生机构老年健康服务体系，指导并督促基层医疗卫生机构为老年人提供健康管理、建立健康档案等基本公共卫生服务", .duty⟩
theorem rule_289913d1a614_21 (e : Evidence) :
    review check_289913d1a614_21 e = outcome check_289913d1a614_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_289913d1a614_21.context = .yes ∧ e.party check_289913d1a614_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_289913d1a614_21.action = .yes ∧ qualification check_289913d1a614_21 e = .yes :=
  review_iff check_289913d1a614_21 e
example : tests check_289913d1a614_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十八条（节选）　国家机关、企事业单位、社会团体和基层群众性自治组织对于其工作场所、营业场所或服务区域内的不文明行为，应当予以劝阻；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77715e9478cf_28 : Rule :=
  ⟨"国家机关、企事业单位、社会团体和基层群众性自治组织对于其工作场所、营业场所或服务区域内的不文明行为，", "本分句依上下文确定的适用主体", "", "予以劝阻", .duty⟩
theorem rule_77715e9478cf_28 (e : Evidence) :
    review check_77715e9478cf_28 e = outcome check_77715e9478cf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_77715e9478cf_28.context = .yes ∧ e.party check_77715e9478cf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77715e9478cf_28.action = .yes ∧ qualification check_77715e9478cf_28 e = .yes :=
  review_iff check_77715e9478cf_28 e
example : tests check_77715e9478cf_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三十一条（节选）　负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77715e9478cf_31 : Rule :=
  ⟨"负责处理投诉、举报的部门", "负责处理投诉、举报的部门", "依法及时", "处理、答复，并为投诉、举报人保密", .duty⟩
theorem rule_77715e9478cf_31 (e : Evidence) :
    review check_77715e9478cf_31 e = outcome check_77715e9478cf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_77715e9478cf_31.context = .yes ∧ e.party check_77715e9478cf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77715e9478cf_31.action = .yes ∧ qualification check_77715e9478cf_31 e = .yes :=
  review_iff check_77715e9478cf_31 e
example : tests check_77715e9478cf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第九条（节选）　涉及旧村整治的，村庄规划还应当划定村庄整治范围，明确新村与旧村的空间布局关系，根据建筑质量和风貌要求确定保留、拆除、新建、改造的建筑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb1d17e94fa_9 : Rule :=
  ⟨"涉及旧村整治的，村庄规划还", "本分句依上下文确定的适用主体", "", "划定村庄整治范围，明确新村与旧村的空间布局关系，根据建筑质量和风貌要求确定保留、拆除、新建、改造的建筑", .duty⟩
theorem rule_bdb1d17e94fa_9 (e : Evidence) :
    review check_bdb1d17e94fa_9 e = outcome check_bdb1d17e94fa_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb1d17e94fa_9.context = .yes ∧ e.party check_bdb1d17e94fa_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb1d17e94fa_9.action = .yes ∧ qualification check_bdb1d17e94fa_9 e = .yes :=
  review_iff check_bdb1d17e94fa_9 e
example : tests check_bdb1d17e94fa_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十八条（节选）　市和县（市、区）人民政府应当根据水资源水环境承载能力，划定本行政区域内畜禽养殖禁养区和限养区范围，并向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28af1bb4ab61_18 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "", "根据水资源水环境承载能力，划定本行政区域内畜禽养殖禁养区和限养区范围，并向社会公告", .duty⟩
theorem rule_28af1bb4ab61_18 (e : Evidence) :
    review check_28af1bb4ab61_18 e = outcome check_28af1bb4ab61_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_28af1bb4ab61_18.context = .yes ∧ e.party check_28af1bb4ab61_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28af1bb4ab61_18.action = .yes ∧ qualification check_28af1bb4ab61_18 e = .yes :=
  review_iff check_28af1bb4ab61_18 e
example : tests check_28af1bb4ab61_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十一条（节选）　市和县（市、区）人民政府应当对行政区域内的地下水资源分布状况进行调查评价，编制地下水资源保护与开发利用规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28af1bb4ab61_21 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "", "对行政区域内的地下水资源分布状况进行调查评价，编制地下水资源保护与开发利用规划", .duty⟩
theorem rule_28af1bb4ab61_21 (e : Evidence) :
    review check_28af1bb4ab61_21 e = outcome check_28af1bb4ab61_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_28af1bb4ab61_21.context = .yes ∧ e.party check_28af1bb4ab61_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28af1bb4ab61_21.action = .yes ∧ qualification check_28af1bb4ab61_21 e = .yes :=
  review_iff check_28af1bb4ab61_21 e
example : tests check_28af1bb4ab61_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十三条（节选）　业主、物业使用人应当遵守法律、法规、规章以及管理规约的规定，按照规划用途合理、安全使用物业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c234ef54cf3c_43 : Rule :=
  ⟨"业主、物业使用人", "本分句依上下文确定的适用主体", "", "遵守法律、法规、规章以及管理规约的规定，按照规划用途合理、安全使用物业", .duty⟩
theorem rule_c234ef54cf3c_43 (e : Evidence) :
    review check_c234ef54cf3c_43 e = outcome check_c234ef54cf3c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c234ef54cf3c_43.context = .yes ∧ e.party check_c234ef54cf3c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c234ef54cf3c_43.action = .yes ∧ qualification check_c234ef54cf3c_43 e = .yes :=
  review_iff check_c234ef54cf3c_43 e
example : tests check_c234ef54cf3c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
