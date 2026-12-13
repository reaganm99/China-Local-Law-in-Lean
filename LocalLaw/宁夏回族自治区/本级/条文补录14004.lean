import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十七条（节选）　绿色建筑发展应当坚持因地制宜、被动优先、主动优化的技术路线，推广应用自然通风、自然采光、雨水利用、保温遮阳、余热利用以及太阳能、浅层地温能、空气源热能、污水源热能等可再生能源利用技术。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_27 : Rule :=
  ⟨"绿色建筑发展", ["坚持因地制宜、被动优先、主动优化的技术路线", "推广应用自然通风、自然采光、雨水利用、保温遮阳、余热利用以及太阳能、浅层地温能、空气源热能、污水源热能等可再生能源利用技术"]⟩
theorem rule_91cf92da8b5d_27 (e : Evidence) :
    complete check_91cf92da8b5d_27 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_27.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_27.actions, documented check_91cf92da8b5d_27 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_27.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_27 e a = true :=
  complete_iff check_91cf92da8b5d_27 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十条（节选）　绿色建筑应当按照国家规定使用预制砂浆、预拌混凝土、高强钢材和新型墙体材料，推广应用高性能建筑材料，鼓励使用再生建筑材料。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_30 : Rule :=
  ⟨"绿色建筑", ["按照国家规定使用预制砂浆、预拌混凝土、高强钢材和新型墙体材料", "推广应用高性能建筑材料", "鼓励使用再生建筑材料"]⟩
theorem rule_91cf92da8b5d_30 (e : Evidence) :
    complete check_91cf92da8b5d_30 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_30.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_30.actions, documented check_91cf92da8b5d_30 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_30.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_30 e a = true :=
  complete_iff check_91cf92da8b5d_30 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十二条（节选）　自治区人民政府住房城乡建设主管部门应当建立绿色建筑技术、产品、材料的评价、推广制度，定期发布绿色建筑技术公告、绿色建材目录和新型墙体材料目录。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_32 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", ["建立绿色建筑技术、产品、材料的评价、推广制度", "定期发布绿色建筑技术公告、绿色建材目录和新型墙体材料目录"]⟩
theorem rule_91cf92da8b5d_32 (e : Evidence) :
    complete check_91cf92da8b5d_32 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_32.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_32.actions, documented check_91cf92da8b5d_32 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_32.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_32 e a = true :=
  complete_iff check_91cf92da8b5d_32 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三条（节选）　老年人应当遵纪守法，遵守社会公德，履行法律规定的义务。
同一义务下的连续要求记录
-/
def check_3a8c87355fcf_3 : Rule :=
  ⟨"老年人", ["遵纪守法", "遵守社会公德", "履行法律规定的义务"]⟩
theorem rule_3a8c87355fcf_3 (e : Evidence) :
    complete check_3a8c87355fcf_3 e = true ↔ e.sameCase = true ∧ e.context check_3a8c87355fcf_3.subject = .yes ∧
      (∃ a ∈ check_3a8c87355fcf_3.actions, documented check_3a8c87355fcf_3 e a = true) ∧
      ∀ a ∈ check_3a8c87355fcf_3.actions, e.applicable a = .no ∨ documented check_3a8c87355fcf_3 e a = true :=
  complete_iff check_3a8c87355fcf_3 e
set_option maxRecDepth 4096 in
example : tests check_3a8c87355fcf_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十六条（节选）　新建、改建、扩建的工业集聚区应当统筹建设供水、排水、废水处理及循环利用设施，推动企业间串联用水、分质用水，实现一水多用和循环利用。
同一义务下的连续要求记录
-/
def check_fb7cbc8ec7c5_26 : Rule :=
  ⟨"新建、改建、扩建的工业集聚区", ["统筹建设供水、排水、废水处理及循环利用设施", "推动企业间串联用水、分质用水", "实现一水多用和循环利用"]⟩
theorem rule_fb7cbc8ec7c5_26 (e : Evidence) :
    complete check_fb7cbc8ec7c5_26 e = true ↔ e.sameCase = true ∧ e.context check_fb7cbc8ec7c5_26.subject = .yes ∧
      (∃ a ∈ check_fb7cbc8ec7c5_26.actions, documented check_fb7cbc8ec7c5_26 e a = true) ∧
      ∀ a ∈ check_fb7cbc8ec7c5_26.actions, e.applicable a = .no ∨ documented check_fb7cbc8ec7c5_26 e a = true :=
  complete_iff check_fb7cbc8ec7c5_26 e
set_option maxRecDepth 4096 in
example : tests check_fb7cbc8ec7c5_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第五条（节选）　行政执法监督应当坚持党的领导、人大监督、政府负责、分级实施，坚持合法公正、程序正当、违法必纠，保证法律、法规、规章实施。
同一义务下的连续要求记录
-/
def check_59a581020a34_5 : Rule :=
  ⟨"行政执法监督", ["坚持党的领导、人大监督、政府负责、分级实施", "坚持合法公正、程序正当、违法必纠", "保证法律、法规、规章实施"]⟩
theorem rule_59a581020a34_5 (e : Evidence) :
    complete check_59a581020a34_5 e = true ↔ e.sameCase = true ∧ e.context check_59a581020a34_5.subject = .yes ∧
      (∃ a ∈ check_59a581020a34_5.actions, documented check_59a581020a34_5 e a = true) ∧
      ∀ a ∈ check_59a581020a34_5.actions, e.applicable a = .no ∨ documented check_59a581020a34_5 e a = true :=
  complete_iff check_59a581020a34_5 e
set_option maxRecDepth 4096 in
example : tests check_59a581020a34_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十一条（节选）　见义勇为工作经费应当专款专用，并接受同级财政、审计部门的监督。
同一义务下的连续要求记录
-/
def check_d13b2347e786_31 : Rule :=
  ⟨"见义勇为工作经费", ["专款专用", "并接受同级财政、审计部门的监督"]⟩
theorem rule_d13b2347e786_31 (e : Evidence) :
    complete check_d13b2347e786_31 e = true ↔ e.sameCase = true ∧ e.context check_d13b2347e786_31.subject = .yes ∧
      (∃ a ∈ check_d13b2347e786_31.actions, documented check_d13b2347e786_31 e a = true) ∧
      ∀ a ∈ check_d13b2347e786_31.actions, e.applicable a = .no ∨ documented check_d13b2347e786_31 e a = true :=
  complete_iff check_d13b2347e786_31 e
set_option maxRecDepth 4096 in
example : tests check_d13b2347e786_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第三条（节选）　财政监督应当遵循客观、公正、公开的原则，坚持日常监督和专项监督相结合、源头监管和过程监督相结合。
同一义务下的连续要求记录
-/
def check_19302e142b0f_3 : Rule :=
  ⟨"财政监督", ["遵循客观、公正、公开的原则", "坚持日常监督和专项监督相结合、源头监管和过程监督相结合"]⟩
theorem rule_19302e142b0f_3 (e : Evidence) :
    complete check_19302e142b0f_3 e = true ↔ e.sameCase = true ∧ e.context check_19302e142b0f_3.subject = .yes ∧
      (∃ a ∈ check_19302e142b0f_3.actions, documented check_19302e142b0f_3 e a = true) ∧
      ∀ a ∈ check_19302e142b0f_3.actions, e.applicable a = .no ∨ documented check_19302e142b0f_3 e a = true :=
  complete_iff check_19302e142b0f_3 e
set_option maxRecDepth 4096 in
example : tests check_19302e142b0f_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第七条（节选）　自治区邮政管理部门应当根据国民经济和社会发展规划、城乡规划，按照统筹规划、合理布局、方便用邮的原则和邮政建设要求，组织编制邮政业发展规划。
同一义务下的连续要求记录
-/
def check_4014c059d9c5_7 : Rule :=
  ⟨"自治区邮政管理部门", ["根据国民经济和社会发展规划、城乡规划", "按照统筹规划、合理布局、方便用邮的原则和邮政建设要求", "组织编制邮政业发展规划"]⟩
theorem rule_4014c059d9c5_7 (e : Evidence) :
    complete check_4014c059d9c5_7 e = true ↔ e.sameCase = true ∧ e.context check_4014c059d9c5_7.subject = .yes ∧
      (∃ a ∈ check_4014c059d9c5_7.actions, documented check_4014c059d9c5_7 e a = true) ∧
      ∀ a ∈ check_4014c059d9c5_7.actions, e.applicable a = .no ∨ documented check_4014c059d9c5_7 e a = true :=
  complete_iff check_4014c059d9c5_7 e
set_option maxRecDepth 4096 in
example : tests check_4014c059d9c5_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十四条（节选）　长城保护维修应当遵守不改变原状、最低程度干预和预防为主原则，充分尊重传统工艺，合理运用现代技术，保证长城结构的安全，保护长城的历史风貌。
同一义务下的连续要求记录
-/
def check_0653c7d0b8f3_24 : Rule :=
  ⟨"长城保护维修", ["遵守不改变原状、最低程度干预和预防为主原则", "充分尊重传统工艺", "合理运用现代技术", "保证长城结构的安全", "保护长城的历史风貌"]⟩
theorem rule_0653c7d0b8f3_24 (e : Evidence) :
    complete check_0653c7d0b8f3_24 e = true ↔ e.sameCase = true ∧ e.context check_0653c7d0b8f3_24.subject = .yes ∧
      (∃ a ∈ check_0653c7d0b8f3_24.actions, documented check_0653c7d0b8f3_24 e a = true) ∧
      ∀ a ∈ check_0653c7d0b8f3_24.actions, e.applicable a = .no ∨ documented check_0653c7d0b8f3_24 e a = true :=
  complete_iff check_0653c7d0b8f3_24 e
set_option maxRecDepth 4096 in
example : tests check_0653c7d0b8f3_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十三条（节选）　长城所在地县级人民政府文物主管部门应当制定长城执法巡查工作方案并组织实施，定期巡查本行政区域内的长城点段，对长城保护机构、长城保护员工作进行经常性检查。
同一义务下的连续要求记录
-/
def check_0653c7d0b8f3_33 : Rule :=
  ⟨"长城所在地县级人民政府文物主管部门", ["制定长城执法巡查工作方案并组织实施", "定期巡查本行政区域内的长城点段", "对长城保护机构、长城保护员工作进行经常性检查"]⟩
theorem rule_0653c7d0b8f3_33 (e : Evidence) :
    complete check_0653c7d0b8f3_33 e = true ↔ e.sameCase = true ∧ e.context check_0653c7d0b8f3_33.subject = .yes ∧
      (∃ a ∈ check_0653c7d0b8f3_33.actions, documented check_0653c7d0b8f3_33 e a = true) ∧
      ∀ a ∈ check_0653c7d0b8f3_33.actions, e.applicable a = .no ∨ documented check_0653c7d0b8f3_33 e a = true :=
  complete_iff check_0653c7d0b8f3_33 e
set_option maxRecDepth 4096 in
example : tests check_0653c7d0b8f3_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十二条（节选）　自治区人民政府应当根据国家地震烈度速报系统建设规划，加强本行政区域地震烈度速报系统建设，为快速判定地震致灾范围和程度、指挥抗震救灾提供技术支持。
同一义务下的连续要求记录
-/
def check_32d46db29ecb_12 : Rule :=
  ⟨"自治区人民政府", ["根据国家地震烈度速报系统建设规划", "加强本行政区域地震烈度速报系统建设", "为快速判定地震致灾范围和程度、指挥抗震救灾提供技术支持"]⟩
theorem rule_32d46db29ecb_12 (e : Evidence) :
    complete check_32d46db29ecb_12 e = true ↔ e.sameCase = true ∧ e.context check_32d46db29ecb_12.subject = .yes ∧
      (∃ a ∈ check_32d46db29ecb_12.actions, documented check_32d46db29ecb_12 e a = true) ∧
      ∀ a ∈ check_32d46db29ecb_12.actions, e.applicable a = .no ∨ documented check_32d46db29ecb_12 e a = true :=
  complete_iff check_32d46db29ecb_12 e
set_option maxRecDepth 4096 in
example : tests check_32d46db29ecb_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十七条（节选）　自治区人民政府应当建立自治区级传统工艺振兴目录，将传统工艺类的非物质文化遗产代表性项目列入自治区级传统工艺振兴目录。
同一义务下的连续要求记录
-/
def check_a37e4e8b3cfc_47 : Rule :=
  ⟨"自治区人民政府", ["建立自治区级传统工艺振兴目录", "将传统工艺类的非物质文化遗产代表性项目列入自治区级传统工艺振兴目录"]⟩
theorem rule_a37e4e8b3cfc_47 (e : Evidence) :
    complete check_a37e4e8b3cfc_47 e = true ↔ e.sameCase = true ∧ e.context check_a37e4e8b3cfc_47.subject = .yes ∧
      (∃ a ∈ check_a37e4e8b3cfc_47.actions, documented check_a37e4e8b3cfc_47 e a = true) ∧
      ∀ a ∈ check_a37e4e8b3cfc_47.actions, e.applicable a = .no ∨ documented check_a37e4e8b3cfc_47 e a = true :=
  complete_iff check_a37e4e8b3cfc_47 e
set_option maxRecDepth 4096 in
example : tests check_a37e4e8b3cfc_47 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第六条（节选）　县级以上各级人民代表大会及其常务委员会预算审查监督重点应当向支出预算和政策拓展，加强对支出预算总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务等的审查监督。
同一义务下的连续要求记录
-/
def check_8df3b1e7bbc7_6 : Rule :=
  ⟨"县级以上各级人民代表大会及其常务委员会预算审查监督重点", ["向支出预算和政策拓展", "加强对支出预算总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务等的审查监督"]⟩
theorem rule_8df3b1e7bbc7_6 (e : Evidence) :
    complete check_8df3b1e7bbc7_6 e = true ↔ e.sameCase = true ∧ e.context check_8df3b1e7bbc7_6.subject = .yes ∧
      (∃ a ∈ check_8df3b1e7bbc7_6.actions, documented check_8df3b1e7bbc7_6 e a = true) ∧
      ∀ a ∈ check_8df3b1e7bbc7_6.actions, e.applicable a = .no ∨ documented check_8df3b1e7bbc7_6 e a = true :=
  complete_iff check_8df3b1e7bbc7_6 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十七条（节选）　食品小作坊、小经营店和食品小摊点应当对召回的食品采取无害化处理、销毁等措施，并将食品召回和处理情况向经营所在地的县级人民政府食品安全监督管理部门报告。
同一义务下的连续要求记录
-/
def check_a1ca83c44c25_27 : Rule :=
  ⟨"食品小作坊、小经营店和食品小摊点", ["对召回的食品采取无害化处理、销毁等措施", "并将食品召回和处理情况向经营所在地的县级人民政府食品安全监督管理部门报告"]⟩
theorem rule_a1ca83c44c25_27 (e : Evidence) :
    complete check_a1ca83c44c25_27 e = true ↔ e.sameCase = true ∧ e.context check_a1ca83c44c25_27.subject = .yes ∧
      (∃ a ∈ check_a1ca83c44c25_27.actions, documented check_a1ca83c44c25_27 e a = true) ∧
      ∀ a ∈ check_a1ca83c44c25_27.actions, e.applicable a = .no ∨ documented check_a1ca83c44c25_27 e a = true :=
  complete_iff check_a1ca83c44c25_27 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
