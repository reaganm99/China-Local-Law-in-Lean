import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十二条（节选）　农贸市场开办者应当履行下列市容和环境卫生管理责任：（一）建立卫生管理制度，配备专（兼）职卫生监督员；（二）及时清扫市场场地，并达到国家规定的环境卫生质量标准；
按引导语核对前两项义务
-/
def check_738bdd90df0a_22 : Rule :=
  ⟨"农贸市场开办者应当履行下列市容和环境卫生管理责任", .must, "建立卫生管理制度，配备专（兼）职卫生监督员", "及时清扫市场场地，并达到国家规定的环境卫生质量标准"⟩
theorem rule_738bdd90df0a_22 (e : Evidence) (i : Position) :
    review check_738bdd90df0a_22 e i = .fulfilled ↔
    e.applies check_738bdd90df0a_22 i (words check_738bdd90df0a_22 i) = .yes ∧
    e.fact check_738bdd90df0a_22 i (words check_738bdd90df0a_22 i) = .yes :=
  positive_iff check_738bdd90df0a_22 e i
example : tests check_738bdd90df0a_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十七条（节选）　违反本条例规定，在禁止使用粘土砖的城市规划区内使用粘土砖的，由新型墙体材料管理机构按照下列规定分别进行处罚：（一）建设单位强令设计单位设计使用粘土砖的，或者设计单位违反国家和本省的建筑设计标准设计使用粘土砖的，责令改正，并对责任单位按合同约定设计费一倍以上二倍以下处以罚款。（二）建设单位强令施工单位使用粘土砖的，责令限期改正；逾期不改正的，按粘土砖用量，对责任单位处以每立方米二百元以上四百元以下处罚。
按引导语核对前两项的归属
-/
def check_7bbd16edca40_17 : Rule :=
  ⟨"违反本条例规定，在禁止使用粘土砖的城市规划区内使用粘土砖的，由新型墙体材料管理机构按照下列规定分别进行处罚", .member, "建设单位强令设计单位设计使用粘土砖的，或者设计单位违反国家和本省的建筑设计标准设计使用粘土砖的，责令改正，并对责任单位按合同约定设计费一倍以上二倍以下处以罚款", "建设单位强令施工单位使用粘土砖的，责令限期改正；逾期不改正的，按粘土砖用量，对责任单位处以每立方米二百元以上四百元以下处罚"⟩
theorem rule_7bbd16edca40_17 (e : Evidence) (i : Position) :
    review check_7bbd16edca40_17 e i = .listed ↔
    e.applies check_7bbd16edca40_17 i (words check_7bbd16edca40_17 i) = .yes ∧
    e.fact check_7bbd16edca40_17 i (words check_7bbd16edca40_17 i) = .yes :=
  positive_iff check_7bbd16edca40_17 e i
example : tests check_7bbd16edca40_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五十二条（节选）　公安机关或者其他有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予行政处分；涉嫌犯罪的，移送司法机关处理:（一）为不符合条件的养犬人办理养犬登记等手续的；（二）对符合条件的养犬人，不予办理或者拖延办理养犬登记等手续的；
按引导语核对前两项的归属
-/
def check_9646b249413f_52 : Rule :=
  ⟨"公安机关或者其他有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予行政处分；涉嫌犯罪的，移送司法机关处理", .member, "为不符合条件的养犬人办理养犬登记等手续的", "对符合条件的养犬人，不予办理或者拖延办理养犬登记等手续的"⟩
theorem rule_9646b249413f_52 (e : Evidence) (i : Position) :
    review check_9646b249413f_52 e i = .listed ↔
    e.applies check_9646b249413f_52 i (words check_9646b249413f_52 i) = .yes ∧
    e.fact check_9646b249413f_52 i (words check_9646b249413f_52 i) = .yes :=
  positive_iff check_9646b249413f_52 e i
example : tests check_9646b249413f_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十二条（节选）　未确定公布为历史文化街区，符合以下条件之一，面积达到一公顷以上的区域，市、县人民政府可以确定公布为历史风貌区：（一）具有比较完整的传统格局和历史风貌的区域；（二）具有典型性和鲜明性，能够反映一定历史时期的地方特色的区域；
按引导语核对前两项的归属
-/
def check_1b54e1fab548_12 : Rule :=
  ⟨"未确定公布为历史文化街区，符合以下条件之一，面积达到一公顷以上的区域，市、县人民政府可以确定公布为历史风貌区", .member, "具有比较完整的传统格局和历史风貌的区域", "具有典型性和鲜明性，能够反映一定历史时期的地方特色的区域"⟩
theorem rule_1b54e1fab548_12 (e : Evidence) (i : Position) :
    review check_1b54e1fab548_12 e i = .listed ↔
    e.applies check_1b54e1fab548_12 i (words check_1b54e1fab548_12 i) = .yes ∧
    e.fact check_1b54e1fab548_12 i (words check_1b54e1fab548_12 i) = .yes :=
  positive_iff check_1b54e1fab548_12 e i
example : tests check_1b54e1fab548_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十八条（节选）　历史建筑的保护责任人按照以下规定确定：（一）国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人。（二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明、无法与所有权人取得联系或者房屋权属不清晰的，代管人为保护责任人，没有代管人的，房屋使用权人为保护责任人。
按引导语核对前两项的归属
-/
def check_1b54e1fab548_28 : Rule :=
  ⟨"历史建筑的保护责任人按照以下规定确定", .member, "国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人", "非国有历史建筑，其所有权人为保护责任人；所有权人下落不明、无法与所有权人取得联系或者房屋权属不清晰的，代管人为保护责任人，没有代管人的，房屋使用权人为保护责任人"⟩
theorem rule_1b54e1fab548_28 (e : Evidence) (i : Position) :
    review check_1b54e1fab548_28 e i = .listed ↔
    e.applies check_1b54e1fab548_28 i (words check_1b54e1fab548_28 i) = .yes ∧
    e.fact check_1b54e1fab548_28 i (words check_1b54e1fab548_28 i) = .yes :=
  positive_iff check_1b54e1fab548_28 e i
example : tests check_1b54e1fab548_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第三十五条（节选）　任何单位和个人不得实施以下影响地下管线安全运行的行为：（一）损毁、占用、迁移地下管线；（二）擅自压占地下管线进行建设；
按引导语核对前两项禁止事项
-/
def check_34d68d0bc6cb_35 : Rule :=
  ⟨"任何单位和个人不得实施以下影响地下管线安全运行的行为", .ban, "损毁、占用、迁移地下管线", "擅自压占地下管线进行建设"⟩
theorem rule_34d68d0bc6cb_35 (e : Evidence) (i : Position) :
    review check_34d68d0bc6cb_35 e i = .prohibited ↔
    e.applies check_34d68d0bc6cb_35 i (words check_34d68d0bc6cb_35 i) = .yes ∧
    e.fact check_34d68d0bc6cb_35 i (words check_34d68d0bc6cb_35 i) = .yes :=
  positive_iff check_34d68d0bc6cb_35 e i
example : tests check_34d68d0bc6cb_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十四条（节选）　绿化、城乡规划等行政主管部门违反本规定有下列为之一的，对单位主管人员和其他直接责任人员依法给予行政处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）擅自变更城市绿化规划、城市绿地系统规划的；（二）违反本规定第十二条规定的标准批准工程建设项目的；
按引导语核对前两项的归属
-/
def check_a6ecceefda9d_44 : Rule :=
  ⟨"绿化、城乡规划等行政主管部门违反本规定有下列为之一的，对单位主管人员和其他直接责任人员依法给予行政处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "擅自变更城市绿化规划、城市绿地系统规划的", "违反本规定第十二条规定的标准批准工程建设项目的"⟩
theorem rule_a6ecceefda9d_44 (e : Evidence) (i : Position) :
    review check_a6ecceefda9d_44 e i = .listed ↔
    e.applies check_a6ecceefda9d_44 i (words check_a6ecceefda9d_44 i) = .yes ∧
    e.fact check_a6ecceefda9d_44 i (words check_a6ecceefda9d_44 i) = .yes :=
  positive_iff check_a6ecceefda9d_44 e i
example : tests check_a6ecceefda9d_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十条（节选）　经批准挖掘城市道路，应当遵守以下规定：（一）施工现场应当围挡作业，设置警示标志，夜间应当设置施工标志灯或者反光围挡；（二）在施工现场的明显位置设置标示牌，注明工程名称、施工单位、竣工日期、工程负责人、道路挖掘许可证号等；
按引导语核对前两项义务
-/
def check_40c423ded152_30 : Rule :=
  ⟨"经批准挖掘城市道路，应当遵守以下规定", .must, "施工现场应当围挡作业，设置警示标志，夜间应当设置施工标志灯或者反光围挡", "在施工现场的明显位置设置标示牌，注明工程名称、施工单位、竣工日期、工程负责人、道路挖掘许可证号等"⟩
theorem rule_40c423ded152_30 (e : Evidence) (i : Position) :
    review check_40c423ded152_30 e i = .fulfilled ↔
    e.applies check_40c423ded152_30 i (words check_40c423ded152_30 i) = .yes ∧
    e.fact check_40c423ded152_30 i (words check_40c423ded152_30 i) = .yes :=
  positive_iff check_40c423ded152_30 e i
example : tests check_40c423ded152_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十四条（节选）　依法举行的集会、游行、示威，主管机关应当派出人民警察采取以下措施，保障其顺利进行：（一）指定人民警察现场负责人，随时同集会、游行、示威负责人保持联系；（二）疏导车辆、行人，维持交通秩序；
按引导语核对前两项义务
-/
def check_372f3d8903c5_14 : Rule :=
  ⟨"依法举行的集会、游行、示威，主管机关应当派出人民警察采取以下措施，保障其顺利进行", .must, "指定人民警察现场负责人，随时同集会、游行、示威负责人保持联系", "疏导车辆、行人，维持交通秩序"⟩
theorem rule_372f3d8903c5_14 (e : Evidence) (i : Position) :
    review check_372f3d8903c5_14 e i = .fulfilled ↔
    e.applies check_372f3d8903c5_14 i (words check_372f3d8903c5_14 i) = .yes ∧
    e.fact check_372f3d8903c5_14 i (words check_372f3d8903c5_14 i) = .yes :=
  positive_iff check_372f3d8903c5_14 e i
example : tests check_372f3d8903c5_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十七条（节选）　本条例下列用语的含义：（一）居家养老服务机构，是指为居家老年人提供服务的机构，包含公益性和经营性服务机构。（二）养老服务时间银行，是指志愿者通过为他人提供居家养老服务储存时间，当本人或者直系亲属需要帮助时可以兑换相应居家养老服务的志愿服务激励形式。
按引导语核对前两项的归属
-/
def check_4883b5fc2504_47 : Rule :=
  ⟨"本条例下列用语的含义", .member, "居家养老服务机构，是指为居家老年人提供服务的机构，包含公益性和经营性服务机构", "养老服务时间银行，是指志愿者通过为他人提供居家养老服务储存时间，当本人或者直系亲属需要帮助时可以兑换相应居家养老服务的志愿服务激励形式"⟩
theorem rule_4883b5fc2504_47 (e : Evidence) (i : Position) :
    review check_4883b5fc2504_47 e i = .listed ↔
    e.applies check_4883b5fc2504_47 i (words check_4883b5fc2504_47 i) = .yes ∧
    e.fact check_4883b5fc2504_47 i (words check_4883b5fc2504_47 i) = .yes :=
  positive_iff check_4883b5fc2504_47 e i
example : tests check_4883b5fc2504_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第四十九条（节选）　本条例下列用词的含义：（一）房屋使用安全管理，是指为保障房屋使用安全所进行的管理活动，包括房屋装修安全管理、建筑幕墙安全管理、房屋白蚁防治管理、房屋安全鉴定管理、危险房屋治理等。（二）房屋装修是指房屋竣工验收并交付使用后，对其空间功能或者空间布局进行调整，涉及建筑主体或者承重结构、建筑荷载的建筑施工活动。
按引导语核对前两项的归属
-/
def check_b95c3b1f5bf4_49 : Rule :=
  ⟨"本条例下列用词的含义", .member, "房屋使用安全管理，是指为保障房屋使用安全所进行的管理活动，包括房屋装修安全管理、建筑幕墙安全管理、房屋白蚁防治管理、房屋安全鉴定管理、危险房屋治理等", "房屋装修是指房屋竣工验收并交付使用后，对其空间功能或者空间布局进行调整，涉及建筑主体或者承重结构、建筑荷载的建筑施工活动"⟩
theorem rule_b95c3b1f5bf4_49 (e : Evidence) (i : Position) :
    review check_b95c3b1f5bf4_49 e i = .listed ↔
    e.applies check_b95c3b1f5bf4_49 i (words check_b95c3b1f5bf4_49 i) = .yes ∧
    e.fact check_b95c3b1f5bf4_49 i (words check_b95c3b1f5bf4_49 i) = .yes :=
  positive_iff check_b95c3b1f5bf4_49 e i
example : tests check_b95c3b1f5bf4_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第十五条（节选）　公民应当文明生活,禁止实施下列行为:（一）违反规定搭建建筑物、构筑物；（二）擅自占用物业管理区域内道路、场地；
按引导语核对前两项的归属
-/
def check_ba6bf778f9ca_15 : Rule :=
  ⟨"公民应当文明生活,禁止实施下列行为", .member, "违反规定搭建建筑物、构筑物", "擅自占用物业管理区域内道路、场地"⟩
theorem rule_ba6bf778f9ca_15 (e : Evidence) (i : Position) :
    review check_ba6bf778f9ca_15 e i = .listed ↔
    e.applies check_ba6bf778f9ca_15 i (words check_ba6bf778f9ca_15 i) = .yes ∧
    e.fact check_ba6bf778f9ca_15 i (words check_ba6bf778f9ca_15 i) = .yes :=
  positive_iff check_ba6bf778f9ca_15 e i
example : tests check_ba6bf778f9ca_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十九条（节选）　市、县（区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施:（一）道路、桥梁（隧道）、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
按引导语核对前两项的归属
-/
def check_ba6bf778f9ca_29 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施", .member, "道路、桥梁（隧道）、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施"⟩
theorem rule_ba6bf778f9ca_29 (e : Evidence) (i : Position) :
    review check_ba6bf778f9ca_29 e i = .listed ↔
    e.applies check_ba6bf778f9ca_29 i (words check_ba6bf778f9ca_29 i) = .yes ∧
    e.fact check_ba6bf778f9ca_29 i (words check_ba6bf778f9ca_29 i) = .yes :=
  positive_iff check_ba6bf778f9ca_29 e i
example : tests check_ba6bf778f9ca_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十五条（节选）　承担文明行为促进工作职责的有关部门及其工作人员在文明行为促进工作中有下列行为之一的,按照管理权限由其上级主管部门、监察机关或者工作人员所在单位责令改正,通报批评；情节严重的,对直接负责的主管人员和其他直接责任人员依法给予处分:（一）不履行或者怠于履行监督管理职责的；（二）未建立完善日常检查制度的；
按引导语核对前两项的归属
-/
def check_ba6bf778f9ca_45 : Rule :=
  ⟨"承担文明行为促进工作职责的有关部门及其工作人员在文明行为促进工作中有下列行为之一的,按照管理权限由其上级主管部门、监察机关或者工作人员所在单位责令改正,通报批评；情节严重的,对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "不履行或者怠于履行监督管理职责的", "未建立完善日常检查制度的"⟩
theorem rule_ba6bf778f9ca_45 (e : Evidence) (i : Position) :
    review check_ba6bf778f9ca_45 e i = .listed ↔
    e.applies check_ba6bf778f9ca_45 i (words check_ba6bf778f9ca_45 i) = .yes ∧
    e.fact check_ba6bf778f9ca_45 i (words check_ba6bf778f9ca_45 i) = .yes :=
  positive_iff check_ba6bf778f9ca_45 e i
example : tests check_ba6bf778f9ca_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十三条（节选）　燃气用户应当遵守法律、法规的规定和安全用气规则，使用合格的燃气燃烧器具和气瓶，不得有以下行为：（一）初装管道燃气用户未经燃气经营企业同意自行开通点火；（二）将安装有燃气设施的场所改为卧室、浴室或者其他违反安全用气规定的场所；
按引导语核对前两项的归属
-/
def check_dfc427545f59_23 : Rule :=
  ⟨"燃气用户应当遵守法律、法规的规定和安全用气规则，使用合格的燃气燃烧器具和气瓶，不得有以下行为", .member, "初装管道燃气用户未经燃气经营企业同意自行开通点火", "将安装有燃气设施的场所改为卧室、浴室或者其他违反安全用气规定的场所"⟩
theorem rule_dfc427545f59_23 (e : Evidence) (i : Position) :
    review check_dfc427545f59_23 e i = .listed ↔
    e.applies check_dfc427545f59_23 i (words check_dfc427545f59_23 i) = .yes ∧
    e.fact check_dfc427545f59_23 i (words check_dfc427545f59_23 i) = .yes :=
  positive_iff check_dfc427545f59_23 e i
example : tests check_dfc427545f59_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十五条（节选）　任何个人应当尊重他人的健康权益，并遵守下列行为规范：（一）保持个人和家庭卫生，维护公共场所卫生，不随地吐痰、不乱扔垃圾，不在禁止吸烟的场所吸烟；（二）增强节约意识，养成简约适度、绿色低碳的生活方式；
按引导语核对前两项的归属
-/
def check_467c592e8ec3_25 : Rule :=
  ⟨"任何个人应当尊重他人的健康权益，并遵守下列行为规范", .member, "保持个人和家庭卫生，维护公共场所卫生，不随地吐痰、不乱扔垃圾，不在禁止吸烟的场所吸烟", "增强节约意识，养成简约适度、绿色低碳的生活方式"⟩
theorem rule_467c592e8ec3_25 (e : Evidence) (i : Position) :
    review check_467c592e8ec3_25 e i = .listed ↔
    e.applies check_467c592e8ec3_25 i (words check_467c592e8ec3_25 i) = .yes ∧
    e.fact check_467c592e8ec3_25 i (words check_467c592e8ec3_25 i) = .yes :=
  positive_iff check_467c592e8ec3_25 e i
example : tests check_467c592e8ec3_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
