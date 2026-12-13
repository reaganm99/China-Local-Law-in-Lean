import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十一条（节选）　集会、游行、示威遇到下列情形之一的，主管机关可以变更集会、游行、示威的日期、起止时间、地点、路线：（一）与重大节日、重要外事活动或者全市性的大型活动相冲突的；（二）发生地震、洪水等严重的自然灾害；
按引导语核对前两项的归属
-/
def check_833d1365f39a_11 : Rule :=
  ⟨"集会、游行、示威遇到下列情形之一的，主管机关可以变更集会、游行、示威的日期、起止时间、地点、路线", .member, "与重大节日、重要外事活动或者全市性的大型活动相冲突的", "发生地震、洪水等严重的自然灾害"⟩
theorem rule_833d1365f39a_11 (e : Evidence) (i : Position) :
    review check_833d1365f39a_11 e i = .listed ↔
    e.applies check_833d1365f39a_11 i (words check_833d1365f39a_11 i) = .yes ∧
    e.fact check_833d1365f39a_11 i (words check_833d1365f39a_11 i) = .yes :=
  positive_iff check_833d1365f39a_11 e i
example : tests check_833d1365f39a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十四条（节选）　违反本条例规定，有下列行为之一的，由公安机关处五百元罚款；情节严重的，没收犬只，并处二千元罚款；对他人造成伤害的，依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）犬只伤害他人的；（二）犬只致人重伤或者死亡的；
按引导语核对前两项的归属
-/
def check_8d9d6755b5dc_54 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由公安机关处五百元罚款；情节严重的，没收犬只，并处二千元罚款；对他人造成伤害的，依法承担民事责任；构成犯罪的，依法追究刑事责任", .member, "犬只伤害他人的", "犬只致人重伤或者死亡的"⟩
theorem rule_8d9d6755b5dc_54 (e : Evidence) (i : Position) :
    review check_8d9d6755b5dc_54 e i = .listed ↔
    e.applies check_8d9d6755b5dc_54 i (words check_8d9d6755b5dc_54 i) = .yes ∧
    e.fact check_8d9d6755b5dc_54 i (words check_8d9d6755b5dc_54 i) = .yes :=
  positive_iff check_8d9d6755b5dc_54 e i
example : tests check_8d9d6755b5dc_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十八条（节选）　违反本条例规定，在农村自建房监督管理工作中依法履行公职的人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的建房人的宅基地审批、规划许可、开工登记、竣工资料建档拒不受理或者未按照规定办理的；（二）未按照规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故、财产损失的；
按引导语核对前两项的归属
-/
def check_76cfd516c917_58 : Rule :=
  ⟨"违反本条例规定，在农村自建房监督管理工作中依法履行公职的人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合条件的建房人的宅基地审批、规划许可、开工登记、竣工资料建档拒不受理或者未按照规定办理的", "未按照规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故、财产损失的"⟩
theorem rule_76cfd516c917_58 (e : Evidence) (i : Position) :
    review check_76cfd516c917_58 e i = .listed ↔
    e.applies check_76cfd516c917_58 i (words check_76cfd516c917_58 i) = .yes ∧
    e.fact check_76cfd516c917_58 i (words check_76cfd516c917_58 i) = .yes :=
  positive_iff check_76cfd516c917_58 e i
example : tests check_76cfd516c917_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第五十条（节选）　本条例中下列用语的含义是：（一）历史文化名镇、名村，是指经国家有关部门或者省人民政府核定公布的，保存文物和历史建筑特别丰富并且具有重大历史价值或者革命纪念意义，能较完整地反映一定历史时期的传统风貌和地方民族特色的城镇和村庄。（二）传统村落，是指经国家有关部门或者省人民政府核定公布的，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值的村落。
按引导语核对前两项的归属
-/
def check_0484d56bea63_50 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "历史文化名镇、名村，是指经国家有关部门或者省人民政府核定公布的，保存文物和历史建筑特别丰富并且具有重大历史价值或者革命纪念意义，能较完整地反映一定历史时期的传统风貌和地方民族特色的城镇和村庄", "传统村落，是指经国家有关部门或者省人民政府核定公布的，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值的村落"⟩
theorem rule_0484d56bea63_50 (e : Evidence) (i : Position) :
    review check_0484d56bea63_50 e i = .listed ↔
    e.applies check_0484d56bea63_50 i (words check_0484d56bea63_50 i) = .yes ∧
    e.fact check_0484d56bea63_50 i (words check_0484d56bea63_50 i) = .yes :=
  positive_iff check_0484d56bea63_50 e i
example : tests check_0484d56bea63_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第六条（节选）　有下列见义勇为行为之一的,给予奖励:（一）在国家利益和人民生命财产安全受到违法犯罪分子侵害时,挺身而出,同违法犯罪分子作斗争的;（二）积极协助公安司法机关和保卫部门抓获在逃犯或其他刑事犯罪分子的;
按引导语核对前两项的归属
-/
def check_86a89776543f_6 : Rule :=
  ⟨"有下列见义勇为行为之一的,给予奖励", .member, "在国家利益和人民生命财产安全受到违法犯罪分子侵害时,挺身而出,同违法犯罪分子作斗争的", "积极协助公安司法机关和保卫部门抓获在逃犯或其他刑事犯罪分子的"⟩
theorem rule_86a89776543f_6 (e : Evidence) (i : Position) :
    review check_86a89776543f_6 e i = .listed ↔
    e.applies check_86a89776543f_6 i (words check_86a89776543f_6 i) = .yes ∧
    e.fact check_86a89776543f_6 i (words check_86a89776543f_6 i) = .yes :=
  positive_iff check_86a89776543f_6 e i
example : tests check_86a89776543f_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十三条（节选）　市、县（市、区）人民政府其他相关部门和机构应当根据各自职责，做好下列学校安全工作：（一）司法行政部门应当组织法律援助机构依法为符合条件的学校安全事故受伤害者提供法律援助，指导有关法律服务机构为学校安全事故受伤害者提供法律服务，指导有关人民调解委员会依法做好学校安全事故调解工作；（二）住房和城乡建设部门应当依法对取得施工许可的学校工程类建设项目在建过程进行质量安全监督管理；
按引导语核对前两项义务
-/
def check_be0e44880a10_13 : Rule :=
  ⟨"市、县（市、区）人民政府其他相关部门和机构应当根据各自职责，做好下列学校安全工作", .must, "司法行政部门应当组织法律援助机构依法为符合条件的学校安全事故受伤害者提供法律援助，指导有关法律服务机构为学校安全事故受伤害者提供法律服务，指导有关人民调解委员会依法做好学校安全事故调解工作", "住房和城乡建设部门应当依法对取得施工许可的学校工程类建设项目在建过程进行质量安全监督管理"⟩
theorem rule_be0e44880a10_13 (e : Evidence) (i : Position) :
    review check_be0e44880a10_13 e i = .fulfilled ↔
    e.applies check_be0e44880a10_13 i (words check_be0e44880a10_13 i) = .yes ∧
    e.fact check_be0e44880a10_13 i (words check_be0e44880a10_13 i) = .yes :=
  positive_iff check_be0e44880a10_13 e i
example : tests check_be0e44880a10_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第二十六条（节选）　乘客有下列情形之一的，客运出租汽车驾驶员有权拒绝或者终止服务；终止服务前的营运费用，乘客应当按计价器显示金额支付；损坏车内设施的，乘客应当予以赔偿：（一）在禁止停车的路段内拦车的；（二）醉酒者、无民事行为能力人乘车无人陪同的；
按引导语核对前两项的归属
-/
def check_3d90e3285a65_26 : Rule :=
  ⟨"乘客有下列情形之一的，客运出租汽车驾驶员有权拒绝或者终止服务；终止服务前的营运费用，乘客应当按计价器显示金额支付；损坏车内设施的，乘客应当予以赔偿", .member, "在禁止停车的路段内拦车的", "醉酒者、无民事行为能力人乘车无人陪同的"⟩
theorem rule_3d90e3285a65_26 (e : Evidence) (i : Position) :
    review check_3d90e3285a65_26 e i = .listed ↔
    e.applies check_3d90e3285a65_26 i (words check_3d90e3285a65_26 i) = .yes ∧
    e.fact check_3d90e3285a65_26 i (words check_3d90e3285a65_26 i) = .yes :=
  positive_iff check_3d90e3285a65_26 e i
example : tests check_3d90e3285a65_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第五条（节选）　国有博物馆、纪念馆、文物研究机构、文物保护单位的事业性收入，应当用于下列用途：（一）文物的保管、修复、陈列、征集；（二）考古调查、勘探、发掘；
按引导语核对前两项的归属
-/
def check_b305528cc6c1_5 : Rule :=
  ⟨"国有博物馆、纪念馆、文物研究机构、文物保护单位的事业性收入，应当用于下列用途", .member, "文物的保管、修复、陈列、征集", "考古调查、勘探、发掘"⟩
theorem rule_b305528cc6c1_5 (e : Evidence) (i : Position) :
    review check_b305528cc6c1_5 e i = .listed ↔
    e.applies check_b305528cc6c1_5 i (words check_b305528cc6c1_5 i) = .yes ∧
    e.fact check_b305528cc6c1_5 i (words check_b305528cc6c1_5 i) = .yes :=
  positive_iff check_b305528cc6c1_5 e i
example : tests check_b305528cc6c1_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十一条（节选）　市、县（市、区）、乡（镇）人民政府和国有林区管理机构应当根据森林防火实际需要，采取下列措施，加强森林防火基础设施建设：（一）健全通讯网络，保障森林火灾防控信息畅通；（二）根据地形、地貌特点，因地制宜设置若干火情瞭望台；
按引导语核对前两项义务
-/
def check_79e935a19015_31 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府和国有林区管理机构应当根据森林防火实际需要，采取下列措施，加强森林防火基础设施建设", .must, "健全通讯网络，保障森林火灾防控信息畅通", "根据地形、地貌特点，因地制宜设置若干火情瞭望台"⟩
theorem rule_79e935a19015_31 (e : Evidence) (i : Position) :
    review check_79e935a19015_31 e i = .fulfilled ↔
    e.applies check_79e935a19015_31 i (words check_79e935a19015_31 i) = .yes ∧
    e.fact check_79e935a19015_31 i (words check_79e935a19015_31 i) = .yes :=
  positive_iff check_79e935a19015_31 e i
example : tests check_79e935a19015_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十二条（节选）　法律援助的范围：（一）请求刑事辩护、代理及其他法律帮助；（二）请求国家赔偿；
按引导语核对前两项的归属
-/
def check_7b021c09fea8_12 : Rule :=
  ⟨"法律援助的范围", .member, "请求刑事辩护、代理及其他法律帮助", "请求国家赔偿"⟩
theorem rule_7b021c09fea8_12 (e : Evidence) (i : Position) :
    review check_7b021c09fea8_12 e i = .listed ↔
    e.applies check_7b021c09fea8_12 i (words check_7b021c09fea8_12 i) = .yes ∧
    e.fact check_7b021c09fea8_12 i (words check_7b021c09fea8_12 i) = .yes :=
  positive_iff check_7b021c09fea8_12 e i
example : tests check_7b021c09fea8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十八条（节选）　公民申请法律援助，按照下列规定提出：（一）属于咨询事项的，可以向本市所有法律援助机构或者法律援助工作站（室、点）提出；（二）属于诉讼事项的，向有管辖权的人民法院所在地的同级法律援助机构提出；
按引导语核对前两项的归属
-/
def check_7b021c09fea8_18 : Rule :=
  ⟨"公民申请法律援助，按照下列规定提出", .member, "属于咨询事项的，可以向本市所有法律援助机构或者法律援助工作站（室、点）提出", "属于诉讼事项的，向有管辖权的人民法院所在地的同级法律援助机构提出"⟩
theorem rule_7b021c09fea8_18 (e : Evidence) (i : Position) :
    review check_7b021c09fea8_18 e i = .listed ↔
    e.applies check_7b021c09fea8_18 i (words check_7b021c09fea8_18 i) = .yes ∧
    e.fact check_7b021c09fea8_18 i (words check_7b021c09fea8_18 i) = .yes :=
  positive_iff check_7b021c09fea8_18 e i
example : tests check_7b021c09fea8_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十七条（节选）　法律援助专项资金的来源：（一）市、县（市、区）财政专项拨款；（二）社会捐助；
按引导语核对前两项的归属
-/
def check_7b021c09fea8_37 : Rule :=
  ⟨"法律援助专项资金的来源", .member, "市、县（市、区）财政专项拨款", "社会捐助"⟩
theorem rule_7b021c09fea8_37 (e : Evidence) (i : Position) :
    review check_7b021c09fea8_37 e i = .listed ↔
    e.applies check_7b021c09fea8_37 i (words check_7b021c09fea8_37 i) = .yes ∧
    e.fact check_7b021c09fea8_37 i (words check_7b021c09fea8_37 i) = .yes :=
  positive_iff check_7b021c09fea8_37 e i
example : tests check_7b021c09fea8_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第四十条（节选）　公安机关和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对主要负责人和有关责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）拖延办理有关手续、故意刁难申请人的；（二）收受他人财物或者谋取其他利益的；
按引导语核对前两项的归属
-/
def check_66864027d765_40 : Rule :=
  ⟨"公安机关和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对主要负责人和有关责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "拖延办理有关手续、故意刁难申请人的", "收受他人财物或者谋取其他利益的"⟩
theorem rule_66864027d765_40 (e : Evidence) (i : Position) :
    review check_66864027d765_40 e i = .listed ↔
    e.applies check_66864027d765_40 i (words check_66864027d765_40 i) = .yes ∧
    e.fact check_66864027d765_40 i (words check_66864027d765_40 i) = .yes :=
  positive_iff check_66864027d765_40 e i
example : tests check_66864027d765_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十三条（节选）　市、县（市、区）相关部门应当按照各自职责，做好以下工作：（一）发展改革部门负责信用信息的管理和依法制定物业服务收费价格政策，并组织实施；（二）工信部门负责供电企业的监督检查和通讯企业的协调指导；
按引导语核对前两项的归属
-/
def check_a9475638fdb3_53 : Rule :=
  ⟨"市、县（市、区）相关部门应当按照各自职责，做好以下工作", .member, "发展改革部门负责信用信息的管理和依法制定物业服务收费价格政策，并组织实施", "工信部门负责供电企业的监督检查和通讯企业的协调指导"⟩
theorem rule_a9475638fdb3_53 (e : Evidence) (i : Position) :
    review check_a9475638fdb3_53 e i = .listed ↔
    e.applies check_a9475638fdb3_53 i (words check_a9475638fdb3_53 i) = .yes ∧
    e.fact check_a9475638fdb3_53 i (words check_a9475638fdb3_53 i) = .yes :=
  positive_iff check_a9475638fdb3_53 e i
example : tests check_a9475638fdb3_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十三条（节选）　申请使用专项资金的程序：（一）机构或者个人提出申请，并提交可行性研究报告等资料；（二）专项资金管理机构初步审查是否符合专项资金的使用方向、支持重点和项目指南；
按引导语核对前两项的归属
-/
def check_4bca7d91571b_23 : Rule :=
  ⟨"申请使用专项资金的程序", .member, "机构或者个人提出申请，并提交可行性研究报告等资料", "专项资金管理机构初步审查是否符合专项资金的使用方向、支持重点和项目指南"⟩
theorem rule_4bca7d91571b_23 (e : Evidence) (i : Position) :
    review check_4bca7d91571b_23 e i = .listed ↔
    e.applies check_4bca7d91571b_23 i (words check_4bca7d91571b_23 i) = .yes ∧
    e.fact check_4bca7d91571b_23 i (words check_4bca7d91571b_23 i) = .yes :=
  positive_iff check_4bca7d91571b_23 e i
example : tests check_4bca7d91571b_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十五条（节选）　行人应当遵守下列规定：（一）有人行道的在人行道内行走，无人行道的靠路边行走;（二）行人通过路口或者横过道路，应当走人行横道或者过街设施;通过有交通信号灯的人行横道，应当按照交通信号灯指示通行;通过没有交通信号灯、人行横道的路口或者在没有过街设施的路段，应当在确认安全后通过;
按引导语核对前两项义务
-/
def check_58a46af76686_35 : Rule :=
  ⟨"行人应当遵守下列规定", .must, "有人行道的在人行道内行走，无人行道的靠路边行走", "行人通过路口或者横过道路，应当走人行横道或者过街设施;通过有交通信号灯的人行横道，应当按照交通信号灯指示通行;通过没有交通信号灯、人行横道的路口或者在没有过街设施的路段，应当在确认安全后通过"⟩
theorem rule_58a46af76686_35 (e : Evidence) (i : Position) :
    review check_58a46af76686_35 e i = .fulfilled ↔
    e.applies check_58a46af76686_35 i (words check_58a46af76686_35 i) = .yes ∧
    e.fact check_58a46af76686_35 i (words check_58a46af76686_35 i) = .yes :=
  positive_iff check_58a46af76686_35 e i
example : tests check_58a46af76686_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第十二条（节选）　下列建（构）筑物、场所或者设施应当按照国家或者行业规定的技术标准和技术规范安装防雷装置：（一）《建筑物防雷设计规范》规定的一、二、三类防雷建（构）筑物及其附属设施；（二）电力、通信、广播电视、医疗卫生设施，重要的导航场所和设施；
按引导语核对前两项的归属
-/
def check_16545f4b3045_12 : Rule :=
  ⟨"下列建（构）筑物、场所或者设施应当按照国家或者行业规定的技术标准和技术规范安装防雷装置", .member, "《建筑物防雷设计规范》规定的一、二、三类防雷建（构）筑物及其附属设施", "电力、通信、广播电视、医疗卫生设施，重要的导航场所和设施"⟩
theorem rule_16545f4b3045_12 (e : Evidence) (i : Position) :
    review check_16545f4b3045_12 e i = .listed ↔
    e.applies check_16545f4b3045_12 i (words check_16545f4b3045_12 i) = .yes ∧
    e.fact check_16545f4b3045_12 i (words check_16545f4b3045_12 i) = .yes :=
  positive_iff check_16545f4b3045_12 e i
example : tests check_16545f4b3045_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
