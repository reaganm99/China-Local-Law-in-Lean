import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十条（节选）　市和柯桥区、诸暨市、嵊州市林业行政主管部门应当在本规定施行后一年内完成古榧树资源调查、鉴定和认定工作，对树龄一百年以上榧树，按照国家和省有关古树名木保护规定编制分级保护目录并向社会公布。
并列公开核对
-/
def check_f2245953167f_10 : Rule := ⟨"市和柯桥区、诸暨市、嵊州市林业行政主管部门", "在本规定施行后一年内完成古榧树资源调查、鉴定和认定工作，对树龄一百年以上榧树，按照国家和省有关古树名木保护规定编制分级保护目录", .audience "向社会", "公布"⟩
theorem rule_f2245953167f_10 (e : Evidence) :
    review check_f2245953167f_10 e = .met ↔ fulfilled check_f2245953167f_10 e :=
  met_iff check_f2245953167f_10 e
example : tests check_f2245953167f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第十八条（节选）　统筹规划古城与外围区域的建设，古城周边应当划定建设控制地带和环境协调区，具体范围由市人民政府在历史文化名城保护规划中确定并予以公布。
并列行为核对
-/
def check_d94837381a7b_18 : Rule := ⟨"统筹规划古城与外围区域的建设，古城周边", "划定建设控制地带和环境协调区，具体范围由市人民政府在历史文化名城保护规划中确定", .none, "予以公布"⟩
theorem rule_d94837381a7b_18 (e : Evidence) :
    review check_d94837381a7b_18 e = .met ↔ fulfilled check_d94837381a7b_18 e :=
  met_iff check_d94837381a7b_18 e
example : tests check_d94837381a7b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十三条（节选）　市文化旅游、教育、自然资源和规划、住房城乡建设、档案、地方志等有关部门和单位应当对列入名录的名人文化资源进行记录、整理、建档，并运用现代信息技术对相关资料进行数字化保护、管理与展示，
并列行为核对
-/
def check_2a953d9968cd_13 : Rule := ⟨"市文化旅游、教育、自然资源和规划、住房城乡建设、档案、地方志等有关部门和单位", "对列入名录的名人文化资源进行记录、整理、建档", .none, "运用现代信息技术对相关资料进行数字化保护、管理与展示"⟩
theorem rule_2a953d9968cd_13 (e : Evidence) :
    review check_2a953d9968cd_13 e = .met ↔ fulfilled check_2a953d9968cd_13 e :=
  met_iff check_2a953d9968cd_13 e
example : tests check_2a953d9968cd_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第四十三条（节选）　市和县（市、区）人民政府以及有关部门、单位应当启动相应级别应急预案并组织实施。
并列行为核对
-/
def check_1cd8e404c84f_43 : Rule := ⟨"市和县（市、区）人民政府以及有关部门、单位", "启动相应级别应急预案", .none, "组织实施"⟩
theorem rule_1cd8e404c84f_43 (e : Evidence) :
    review check_1cd8e404c84f_43 e = .met ↔ fulfilled check_1cd8e404c84f_43 e :=
  met_iff check_1cd8e404c84f_43 e
example : tests check_1cd8e404c84f_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十四条（节选）　市和区、县（市）人民政府应当按照本行政区域煤炭消费总量控制年度目标，制定燃煤削减和清洁能源改造计划并组织实施。
并列行为核对
-/
def check_94a8a79196ed_14 : Rule := ⟨"市和区、县（市）人民政府", "按照本行政区域煤炭消费总量控制年度目标，制定燃煤削减和清洁能源改造计划", .none, "组织实施"⟩
theorem rule_94a8a79196ed_14 (e : Evidence) :
    review check_94a8a79196ed_14 e = .met ↔ fulfilled check_94a8a79196ed_14 e :=
  met_iff check_94a8a79196ed_14 e
example : tests check_94a8a79196ed_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十五条（节选）　市和区、县(市)人民政府应当依照有关规定，对见义勇为人员予以表彰、奖励并给予相关保障待遇。
并列行为核对
-/
def check_77715e9478cf_15 : Rule := ⟨"市和区、县(市)人民政府", "依照有关规定，对见义勇为人员予以表彰、奖励", .none, "给予相关保障待遇"⟩
theorem rule_77715e9478cf_15 (e : Evidence) :
    review check_77715e9478cf_15 e = .met ↔ fulfilled check_77715e9478cf_15 e :=
  met_iff check_77715e9478cf_15 e
example : tests check_77715e9478cf_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十三条（节选）　传统村落所在地的乡镇人民政府、街道办事处应当在传统村落名录公布后一年内组织编制完成传统村落保护发展规划，并将其纳入村庄规划。
并列行为核对
-/
def check_bdb1d17e94fa_13 : Rule := ⟨"传统村落所在地的乡镇人民政府、街道办事处", "在传统村落名录公布后一年内组织编制完成传统村落保护发展规划", .none, "将其纳入村庄规划"⟩
theorem rule_bdb1d17e94fa_13 (e : Evidence) :
    review check_bdb1d17e94fa_13 e = .met ↔ fulfilled check_bdb1d17e94fa_13 e :=
  met_iff check_bdb1d17e94fa_13 e
example : tests check_bdb1d17e94fa_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第六条（节选）　实施电梯安装、使用管理、维护保养、修理改造、安全评估、检验检测等行为的单位，应当按照规定将电梯安全相关数据上传电梯安全管理信息化系统，并对信息的真实性和完整性负责。
并列行为核对
-/
def check_34aa106691ef_6 : Rule := ⟨"实施电梯安装、使用管理、维护保养、修理改造、安全评估、检验检测等行为的单位，", "按照规定将电梯安全相关数据上传电梯安全管理信息化系统", .none, "对信息的真实性和完整性负责"⟩
theorem rule_34aa106691ef_6 (e : Evidence) :
    review check_34aa106691ef_6 e = .met ↔ fulfilled check_34aa106691ef_6 e :=
  met_iff check_34aa106691ef_6 e
example : tests check_34aa106691ef_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第六条（节选）　地理标志产品绍兴酒应当以优质糯米、小麦和鉴湖水为主要原料，并符合地理标志产品绍兴酒国家标准的相关要求。
并列行为核对
-/
def check_6d4f9e0783da_6 : Rule := ⟨"地理标志产品绍兴酒", "以优质糯米、小麦和鉴湖水为主要原料", .none, "符合地理标志产品绍兴酒国家标准的相关要求"⟩
theorem rule_6d4f9e0783da_6 (e : Evidence) :
    review check_6d4f9e0783da_6 e = .met ↔ fulfilled check_6d4f9e0783da_6 e :=
  met_iff check_6d4f9e0783da_6 e
example : tests check_6d4f9e0783da_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第九条（节选）　依法取得地理标志专用标志使用权的地理标志产品绍兴酒生产企业，应当按照相应标准和管理规范组织生产，并在其产品上规范标示地理标志专用标志。
并列行为核对
-/
def check_6d4f9e0783da_9 : Rule := ⟨"依法取得地理标志专用标志使用权的地理标志产品绍兴酒生产企业，", "按照相应标准和管理规范组织生产", .none, "在其产品上规范标示地理标志专用标志"⟩
theorem rule_6d4f9e0783da_9 (e : Evidence) :
    review check_6d4f9e0783da_9 e = .met ↔ fulfilled check_6d4f9e0783da_9 e :=
  met_iff check_6d4f9e0783da_9 e
example : tests check_6d4f9e0783da_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
