import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第三十七条（节选）　县级以上人民政府节能主管部门应当对重点用能单位的能源利用状况报告进行审查；
层级履行核对
-/
def check_c8c53797ea94_37 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "节能主管部门"), false, .duty, "对重点用能单位的能源利用状况报告进行审查"⟩
theorem rule_c8c53797ea94_37 (e : Evidence) :
    review check_c8c53797ea94_37 e = .differentLevel ↔
    (e check_c8c53797ea94_37).area = .yes ∧ ∃ k, (e check_c8c53797ea94_37).category = some k ∧
      k ∉ check_c8c53797ea94_37.named := other_level_iff check_c8c53797ea94_37 e
example : tests check_c8c53797ea94_37 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第四条（节选）　县级以上人民政府民族事务行政主管部门负责本行政区域内的少数民族工作，其他有关部门按照各自职责做好少数民族工作。
层级职责核对
-/
def check_adda88e9c657_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "民族事务行政主管部门"), false, .assignment, "本行政区域内的少数民族工作，其他有关部门按照各自职责做好少数民族工作"⟩
theorem rule_adda88e9c657_4 (e : Evidence) :
    review check_adda88e9c657_4 e = .differentLevel ↔
    (e check_adda88e9c657_4).area = .yes ∧ ∃ k, (e check_adda88e9c657_4).category = some k ∧
      k ∉ check_adda88e9c657_4.named := other_level_iff check_adda88e9c657_4 e
example : tests check_adda88e9c657_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第三条（节选）　省、设区的市人民政府应当将机动车排气污染防治纳入生态环境保护规划和生态环境保护目标责任制，制定相关政策措施，健全工作协调机制，加强对机动车排气污染防治工作落实情况的监督。
层级履行核对
-/
def check_77ad534b25e0_3 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "将机动车排气污染防治纳入生态环境保护规划和生态环境保护目标责任制，制定相关政策措施，健全工作协调机制，加强对机动车排气污染防治工作落实情况的监督"⟩
theorem rule_77ad534b25e0_3 (e : Evidence) :
    review check_77ad534b25e0_3 e = .differentLevel ↔
    (e check_77ad534b25e0_3).area = .yes ∧ ∃ k, (e check_77ad534b25e0_3).category = some k ∧
      k ∉ check_77ad534b25e0_3.named := other_level_iff check_77ad534b25e0_3 e
example : tests check_77ad534b25e0_3 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十二条（节选）　市、县人民政府应当采取划定限制或者禁止通行区域、经济补偿等措施加快淘汰高排放机动车。
层级履行核对
-/
def check_77ad534b25e0_12 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "采取划定限制或者禁止通行区域、经济补偿等措施加快淘汰高排放机动车"⟩
theorem rule_77ad534b25e0_12 (e : Evidence) :
    review check_77ad534b25e0_12 e = .differentLevel ↔
    (e check_77ad534b25e0_12).area = .yes ∧ ∃ k, (e check_77ad534b25e0_12).category = some k ∧
      k ∉ check_77ad534b25e0_12.named := other_level_iff check_77ad534b25e0_12 e
example : tests check_77ad534b25e0_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十五条（节选）　省、设区的市人民政府应当因地制宜制定民用航空产业发展政策，支持航空运输、航空制造、航空服务等相关产业发展，完善民用航空市场主体梯度培育体系，打造现代化航空产业集群，发展民用航空领域新质生产力。
层级履行核对
-/
def check_a1ecc1898a52_35 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "因地制宜制定民用航空产业发展政策，支持航空运输、航空制造、航空服务等相关产业发展，完善民用航空市场主体梯度培育体系，打造现代化航空产业集群，发展民用航空领域新质生产力"⟩
theorem rule_a1ecc1898a52_35 (e : Evidence) :
    review check_a1ecc1898a52_35 e = .differentLevel ↔
    (e check_a1ecc1898a52_35).area = .yes ∧ ∃ k, (e check_a1ecc1898a52_35).category = some k ∧
      k ∉ check_a1ecc1898a52_35.named := other_level_iff check_a1ecc1898a52_35 e
example : tests check_a1ecc1898a52_35 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第五条（节选）　县级以上人民政府经济和信息化主管部门负责组织实施民营企业发展促进政策，综合协调民营企业发展促进工作，按照职责做好对民营企业的服务指导。
层级职责核对
-/
def check_e1daa62f07b2_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "经济和信息化主管部门"), false, .assignment, "组织实施民营企业发展促进政策，综合协调民营企业发展促进工作，按照职责做好对民营企业的服务指导"⟩
theorem rule_e1daa62f07b2_5 (e : Evidence) :
    review check_e1daa62f07b2_5 e = .differentLevel ↔
    (e check_e1daa62f07b2_5).area = .yes ∧ ∃ k, (e check_e1daa62f07b2_5).category = some k ∧
      k ∉ check_e1daa62f07b2_5.named := other_level_iff check_e1daa62f07b2_5 e
example : tests check_e1daa62f07b2_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第十二条（节选）　县级以上人民政府知识产权主管部门应当依托省知识产权数字化应用系统，对专利公开实施进行指导、服务和监督。
层级履行核对
-/
def check_d649c9985651_12 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "知识产权主管部门"), false, .duty, "依托省知识产权数字化应用系统，对专利公开实施进行指导、服务和监督"⟩
theorem rule_d649c9985651_12 (e : Evidence) :
    review check_d649c9985651_12 e = .differentLevel ↔
    (e check_d649c9985651_12).area = .yes ∧ ∃ k, (e check_d649c9985651_12).category = some k ∧
      k ∉ check_d649c9985651_12.named := other_level_iff check_d649c9985651_12 e
example : tests check_d649c9985651_12 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第四条（节选）　县级以上人民政府计量主管部门负责本行政区域内的计量监督管理工作，其他有关部门在各自职责范围内协同做好计量监督管理工作。
层级职责核对
-/
def check_1bc26374fed5_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "计量主管部门"), false, .assignment, "本行政区域内的计量监督管理工作，其他有关部门在各自职责范围内协同做好计量监督管理工作"⟩
theorem rule_1bc26374fed5_4 (e : Evidence) :
    review check_1bc26374fed5_4 e = .differentLevel ↔
    (e check_1bc26374fed5_4).area = .yes ∧ ∃ k, (e check_1bc26374fed5_4).category = some k ∧
      k ∉ check_1bc26374fed5_4.named := other_level_iff check_1bc26374fed5_4 e
example : tests check_1bc26374fed5_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十二条（节选）　乡（镇）人民政府应当在年初召开的乡（镇）人民代表大会会议举行的十五日前，将本级预算草案初步方案及上一年预算执行情况，送交乡（镇）人民代表大会主席团征求意见。
层级履行核对
-/
def check_010f64d20836_12 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "在年初召开的乡（镇）人民代表大会会议举行的十五日前，将本级预算草案初步方案及上一年预算执行情况，送交乡（镇）人民代表大会主席团征求意见"⟩
theorem rule_010f64d20836_12 (e : Evidence) :
    review check_010f64d20836_12 e = .differentLevel ↔
    (e check_010f64d20836_12).area = .yes ∧ ∃ k, (e check_010f64d20836_12).category = some k ∧
      k ∉ check_010f64d20836_12.named := other_level_iff check_010f64d20836_12 e
example : tests check_010f64d20836_12 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十四条（节选）　乡（镇）人民政府应当在乡（镇）人民代表大会举行会议审查和批准本级决算草案的十五日前，将上一年度本级决算草案送交乡（镇）人民代表大会主席团征求意见。
层级履行核对
-/
def check_010f64d20836_34 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "在乡（镇）人民代表大会举行会议审查和批准本级决算草案的十五日前，将上一年度本级决算草案送交乡（镇）人民代表大会主席团征求意见"⟩
theorem rule_010f64d20836_34 (e : Evidence) :
    review check_010f64d20836_34 e = .differentLevel ↔
    (e check_010f64d20836_34).area = .yes ∧ ∃ k, (e check_010f64d20836_34).category = some k ∧
      k ∉ check_010f64d20836_34.named := other_level_iff check_010f64d20836_34 e
example : tests check_010f64d20836_34 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十四条（节选）　县级以上人民政府及有关部门应当将历史文化保护融入城乡建设，对历史文化名城名镇名村、历史街区、历史地段、传统村落以及不可移动文物、历史建筑、民族村寨、千年古道实施整体保护和合理利用。
层级履行核对
-/
def check_968e59c30dc9_54 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "将历史文化保护融入城乡建设，对历史文化名城名镇名村、历史街区、历史地段、传统村落以及不可移动文物、历史建筑、民族村寨、千年古道实施整体保护和合理利用"⟩
theorem rule_968e59c30dc9_54 (e : Evidence) :
    review check_968e59c30dc9_54 e = .differentLevel ↔
    (e check_968e59c30dc9_54).area = .yes ∧ ∃ k, (e check_968e59c30dc9_54).category = some k ∧
      k ∉ check_968e59c30dc9_54.named := other_level_iff check_968e59c30dc9_54 e
example : tests check_968e59c30dc9_54 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
