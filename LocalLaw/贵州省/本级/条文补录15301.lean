import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十九条（节选）　在评审科学技术奖励、技术创新奖励等奖励项目时，有关部门应当将专利创造和运用情况作为评审的重要条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51601a62dbff_39 : Rule :=
  ⟨"在评审科学技术奖励、技术创新奖励等奖励项目时", "有关部门", "", "将专利创造和运用情况作为评审的重要条件", .duty⟩
theorem rule_51601a62dbff_39 (e : Evidence) :
    review check_51601a62dbff_39 e = outcome check_51601a62dbff_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_51601a62dbff_39.context = .yes ∧ e.party check_51601a62dbff_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51601a62dbff_39.action = .yes ∧ qualification check_51601a62dbff_39 e = .yes :=
  review_iff check_51601a62dbff_39 e
example : tests check_51601a62dbff_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，实行中西医并重的方针，坚持传承精华、守正创新，保持和发挥本省中医药特色和优势，传承和发展以苗族医药、布依族医药、侗族医药等为代表的本省民族医药特色和优势，促进中医药事业高质量发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4702428dd60a_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，实行中西医并重的方针，坚持传承精华、守正创新，保持和发挥本省中医药特色和优势，传承和发展以苗族医药、布依族医药、侗族医药等为代表的本省民族医药特色和优势，促进中医药事业高质量发展", .duty⟩
theorem rule_4702428dd60a_3 (e : Evidence) :
    review check_4702428dd60a_3 e = outcome check_4702428dd60a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_3.context = .yes ∧ e.party check_4702428dd60a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_3.action = .yes ∧ qualification check_4702428dd60a_3 e = .yes :=
  review_iff check_4702428dd60a_3 e
example : tests check_4702428dd60a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第十七条（节选）　发布中医医疗广告，应当经省人民政府中医药主管部门审查批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4702428dd60a_17 : Rule :=
  ⟨"发布中医医疗广告，", "本分句依上下文确定的适用主体", "", "经省人民政府中医药主管部门审查批准", .duty⟩
theorem rule_4702428dd60a_17 (e : Evidence) :
    review check_4702428dd60a_17 e = outcome check_4702428dd60a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_17.context = .yes ∧ e.party check_4702428dd60a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_17.action = .yes ∧ qualification check_4702428dd60a_17 e = .yes :=
  review_iff check_4702428dd60a_17 e
example : tests check_4702428dd60a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第二十三条（节选）　中药材的采集、贮存、初加工和中药饮片炮制等应当符合有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4702428dd60a_23 : Rule :=
  ⟨"中药材的采集、贮存、初加工和中药饮片炮制等", "本分句依上下文确定的适用主体", "", "符合有关技术规范、标准和管理规定", .duty⟩
theorem rule_4702428dd60a_23 (e : Evidence) :
    review check_4702428dd60a_23 e = outcome check_4702428dd60a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_23.context = .yes ∧ e.party check_4702428dd60a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_23.action = .yes ∧ qualification check_4702428dd60a_23 e = .yes :=
  review_iff check_4702428dd60a_23 e
example : tests check_4702428dd60a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第三十四条（节选）　县级以上人民政府有关部门应当加强中医药科技成果转化和推广，支持开展中医药基础理论、诊疗规律、作用机理研究及运用现代科技手段开展中医药技术、装备创新和产品研发。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4702428dd60a_34 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "加强中医药科技成果转化和推广，支持开展中医药基础理论、诊疗规律、作用机理研究及运用现代科技手段开展中医药技术、装备创新和产品研发", .duty⟩
theorem rule_4702428dd60a_34 (e : Evidence) :
    review check_4702428dd60a_34 e = outcome check_4702428dd60a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_34.context = .yes ∧ e.party check_4702428dd60a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_34.action = .yes ∧ qualification check_4702428dd60a_34 e = .yes :=
  review_iff check_4702428dd60a_34 e
example : tests check_4702428dd60a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第五十一条（节选）　对于无内设养老机构，具有养老服务需求的中医医疗机构，中医药主管部门应当指导其与养老机构建立协作机制，开展一体化的健康和养老服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4702428dd60a_51 : Rule :=
  ⟨"对于无内设养老机构，具有养老服务需求的中医医疗机构", "中医药主管部门", "", "指导其与养老机构建立协作机制，开展一体化的健康和养老服务", .duty⟩
theorem rule_4702428dd60a_51 (e : Evidence) :
    review check_4702428dd60a_51 e = outcome check_4702428dd60a_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_51.context = .yes ∧ e.party check_4702428dd60a_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_51.action = .yes ∧ qualification check_4702428dd60a_51 e = .yes :=
  review_iff check_4702428dd60a_51 e
example : tests check_4702428dd60a_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七十六条（节选）　省人民政府对乌江保护工作不力、问题突出、群众反映集中的地区，可以约谈所在地区市州、县级人民政府及其有关部门主要负责人，要求其采取措施及时整改。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_560d0390d2af_76 : Rule :=
  ⟨"省人民政府对乌江保护工作不力、问题突出、群众反映集中的地区，", "本分句依上下文确定的适用主体", "", "约谈所在地区市州、县级人民政府及其有关部门主要负责人，要求其采取措施及时整改", .choice⟩
theorem rule_560d0390d2af_76 (e : Evidence) :
    review check_560d0390d2af_76 e = outcome check_560d0390d2af_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_560d0390d2af_76.context = .yes ∧ e.party check_560d0390d2af_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_560d0390d2af_76.action = .yes ∧ qualification check_560d0390d2af_76 e = .yes :=
  review_iff check_560d0390d2af_76 e
example : tests check_560d0390d2af_76 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十四条（节选）　施工单位主要负责人、项目负责人和专职安全生产管理人员应当依法取得安全生产考核合格证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847767d81c15_34 : Rule :=
  ⟨"施工单位主要负责人、项目负责人和专职安全生产管理人员", "施工单位主要负责人、项目负责人和专职安全生产管理人员", "依法", "取得安全生产考核合格证书", .duty⟩
theorem rule_847767d81c15_34 (e : Evidence) :
    review check_847767d81c15_34 e = outcome check_847767d81c15_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_847767d81c15_34.context = .yes ∧ e.party check_847767d81c15_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847767d81c15_34.action = .yes ∧ qualification check_847767d81c15_34 e = .yes :=
  review_iff check_847767d81c15_34 e
example : tests check_847767d81c15_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十八条（节选）　施工单位法定代表人应当依法保证安全生产条件所需资金的投入，项目负责人依法确保安全生产费用的有效使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847767d81c15_38 : Rule :=
  ⟨"施工单位法定代表人", "本分句依上下文确定的适用主体", "依法", "保证安全生产条件所需资金的投入，项目负责人依法确保安全生产费用的有效使用", .duty⟩
theorem rule_847767d81c15_38 (e : Evidence) :
    review check_847767d81c15_38 e = outcome check_847767d81c15_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_847767d81c15_38.context = .yes ∧ e.party check_847767d81c15_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847767d81c15_38.action = .yes ∧ qualification check_847767d81c15_38 e = .yes :=
  review_iff check_847767d81c15_38 e
example : tests check_847767d81c15_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十七条（节选）　空中交通管理部门接到申请后，应当及时作出决定并通知申请人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee558237ce8d_17 : Rule :=
  ⟨"空中交通管理部门接到申请后，", "本分句依上下文确定的适用主体", "及时", "作出决定并通知申请人", .duty⟩
theorem rule_ee558237ce8d_17 (e : Evidence) :
    review check_ee558237ce8d_17 e = outcome check_ee558237ce8d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee558237ce8d_17.context = .yes ∧ e.party check_ee558237ce8d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee558237ce8d_17.action = .yes ∧ qualification check_ee558237ce8d_17 e = .yes :=
  review_iff check_ee558237ce8d_17 e
example : tests check_ee558237ce8d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十四条（节选）　运输应当使用专用车辆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee558237ce8d_24 : Rule :=
  ⟨"运输", "本分句依上下文确定的适用主体", "", "使用专用车辆", .duty⟩
theorem rule_ee558237ce8d_24 (e : Evidence) :
    review check_ee558237ce8d_24 e = outcome check_ee558237ce8d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee558237ce8d_24.context = .yes ∧ e.party check_ee558237ce8d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee558237ce8d_24.action = .yes ∧ qualification check_ee558237ce8d_24 e = .yes :=
  review_iff check_ee558237ce8d_24 e
example : tests check_ee558237ce8d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十三条（节选）　拟提请省人大常委会会议审议的有关重大事项议案，应当在省人大常委会会议举行的20日前提出；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4ac14d3c07d_13 : Rule :=
  ⟨"拟提请省人大常委会会议审议的有关重大事项议案，", "本分句依上下文确定的适用主体", "", "在省人大常委会会议举行的20日前提出", .duty⟩
theorem rule_a4ac14d3c07d_13 (e : Evidence) :
    review check_a4ac14d3c07d_13 e = outcome check_a4ac14d3c07d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4ac14d3c07d_13.context = .yes ∧ e.party check_a4ac14d3c07d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4ac14d3c07d_13.action = .yes ∧ qualification check_a4ac14d3c07d_13 e = .yes :=
  review_iff check_a4ac14d3c07d_13 e
example : tests check_a4ac14d3c07d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十三条（节选）　人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的，公安、司法行政等有关部门以及人民调解委员会应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b073536c1d8f_23 : Rule :=
  ⟨"人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的", "公安、司法行政等有关部门以及人民调解委员会", "依法", "予以保护", .duty⟩
theorem rule_b073536c1d8f_23 (e : Evidence) :
    review check_b073536c1d8f_23 e = outcome check_b073536c1d8f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b073536c1d8f_23.context = .yes ∧ e.party check_b073536c1d8f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b073536c1d8f_23.action = .yes ∧ qualification check_b073536c1d8f_23 e = .yes :=
  review_iff check_b073536c1d8f_23 e
example : tests check_b073536c1d8f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十八条（节选）　人民调解委员会对不符合受理条件的纠纷，应当告知当事人依法通过其他法定途径处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b073536c1d8f_28 : Rule :=
  ⟨"人民调解委员会对不符合受理条件的纠纷，", "本分句依上下文确定的适用主体", "", "告知当事人依法通过其他法定途径处理", .duty⟩
theorem rule_b073536c1d8f_28 (e : Evidence) :
    review check_b073536c1d8f_28 e = outcome check_b073536c1d8f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b073536c1d8f_28.context = .yes ∧ e.party check_b073536c1d8f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b073536c1d8f_28.action = .yes ∧ qualification check_b073536c1d8f_28 e = .yes :=
  review_iff check_b073536c1d8f_28 e
example : tests check_b073536c1d8f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第十八条（节选）　双方协商确定的劳动定额标准，应当是90%以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b1ba96c0783_18 : Rule :=
  ⟨"双方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是90%以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_4b1ba96c0783_18 (e : Evidence) :
    review check_4b1ba96c0783_18 e = outcome check_4b1ba96c0783_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b1ba96c0783_18.context = .yes ∧ e.party check_4b1ba96c0783_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b1ba96c0783_18.action = .yes ∧ qualification check_4b1ba96c0783_18 e = .yes :=
  review_iff check_4b1ba96c0783_18 e
example : tests check_4b1ba96c0783_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第五十七条（节选）　经营高危险性体育项目或者举办高危险性体育赛事活动，应当依法向体育部门提出申请，并按照国家有关规定管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c455b91e5b79_57 : Rule :=
  ⟨"经营高危险性体育项目或者举办高危险性体育赛事活动，", "本分句依上下文确定的适用主体", "依法", "向体育部门提出申请，并按照国家有关规定管理", .duty⟩
theorem rule_c455b91e5b79_57 (e : Evidence) :
    review check_c455b91e5b79_57 e = outcome check_c455b91e5b79_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_c455b91e5b79_57.context = .yes ∧ e.party check_c455b91e5b79_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c455b91e5b79_57.action = .yes ∧ qualification check_c455b91e5b79_57 e = .yes :=
  review_iff check_c455b91e5b79_57 e
example : tests check_c455b91e5b79_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十八条（节选）　各级人民政府应当支持符合条件的供销合作社依法从事种子、农机具、成品油等商品经营和各种技术服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cb4a4378733_28 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "支持符合条件的供销合作社依法从事种子、农机具、成品油等商品经营和各种技术服务", .duty⟩
theorem rule_8cb4a4378733_28 (e : Evidence) :
    review check_8cb4a4378733_28 e = outcome check_8cb4a4378733_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cb4a4378733_28.context = .yes ∧ e.party check_8cb4a4378733_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cb4a4378733_28.action = .yes ∧ qualification check_8cb4a4378733_28 e = .yes :=
  review_iff check_8cb4a4378733_28 e
example : tests check_8cb4a4378733_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十八条（节选）　辅警招聘由县级以上人民政府公安机关会同人力资源社会保障部门组织实施，招聘简章应当向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0eed7c43ff5b_18 : Rule :=
  ⟨"辅警招聘由县级以上人民政府公安机关会同人力资源社会保障部门组织实施，招聘简章", "本分句依上下文确定的适用主体", "", "向社会公布", .duty⟩
theorem rule_0eed7c43ff5b_18 (e : Evidence) :
    review check_0eed7c43ff5b_18 e = outcome check_0eed7c43ff5b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_18.context = .yes ∧ e.party check_0eed7c43ff5b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_18.action = .yes ∧ qualification check_0eed7c43ff5b_18 e = .yes :=
  review_iff check_0eed7c43ff5b_18 e
example : tests check_0eed7c43ff5b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第二十三条（节选）　对拟聘用的辅警，县级以上人民政府公安机关应当按照招聘岗位依法建立劳动关系并签订劳动合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0eed7c43ff5b_23 : Rule :=
  ⟨"对拟聘用的辅警", "县级以上人民政府公安机关", "", "按照招聘岗位依法建立劳动关系并签订劳动合同", .duty⟩
theorem rule_0eed7c43ff5b_23 (e : Evidence) :
    review check_0eed7c43ff5b_23 e = outcome check_0eed7c43ff5b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_23.context = .yes ∧ e.party check_0eed7c43ff5b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_23.action = .yes ∧ qualification check_0eed7c43ff5b_23 e = .yes :=
  review_iff check_0eed7c43ff5b_23 e
example : tests check_0eed7c43ff5b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十六条（节选）　公安机关赔偿损失后，对履行职责时有故意或者重大过失的辅警，应当责令其依法承担部分或者全部赔偿费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0eed7c43ff5b_46 : Rule :=
  ⟨"公安机关赔偿损失后，对履行职责时有故意或者重大过失的辅警，", "本分句依上下文确定的适用主体", "", "责令其依法承担部分或者全部赔偿费用", .duty⟩
theorem rule_0eed7c43ff5b_46 (e : Evidence) :
    review check_0eed7c43ff5b_46 e = outcome check_0eed7c43ff5b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_46.context = .yes ∧ e.party check_0eed7c43ff5b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_46.action = .yes ∧ qualification check_0eed7c43ff5b_46 e = .yes :=
  review_iff check_0eed7c43ff5b_46 e
example : tests check_0eed7c43ff5b_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第九条（节选）　债权人请求公证机构赋予债权文书强制执行效力的期间为2年，自债务人应当履行义务的期限届满之次日起计算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9b8c7ab3dbf_9 : Rule :=
  ⟨"债权人请求公证机构赋予债权文书强制执行效力的期间为2年，自债务人", "本分句依上下文确定的适用主体", "", "履行义务的期限届满之次日起计算", .duty⟩
theorem rule_a9b8c7ab3dbf_9 (e : Evidence) :
    review check_a9b8c7ab3dbf_9 e = outcome check_a9b8c7ab3dbf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b8c7ab3dbf_9.context = .yes ∧ e.party check_a9b8c7ab3dbf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b8c7ab3dbf_9.action = .yes ∧ qualification check_a9b8c7ab3dbf_9 e = .yes :=
  review_iff check_a9b8c7ab3dbf_9 e
example : tests check_a9b8c7ab3dbf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十二条（节选）　公路交付使用后，对存在交通安全隐患、交通事故频发等特定公路路段，需要设置限速标志的，由公安机关交通管理部门作出决定，公路管理机构、公路经营者应当根据公安机关交通管理部门的决定完善相关限速标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe13ece2359a_32 : Rule :=
  ⟨"公路交付使用后，对存在交通安全隐患、交通事故频发等特定公路路段，需要设置限速标志的，由公安机关交通管理部门作出决定", "公路管理机构、公路经营者", "", "根据公安机关交通管理部门的决定完善相关限速标志", .duty⟩
theorem rule_fe13ece2359a_32 (e : Evidence) :
    review check_fe13ece2359a_32 e = outcome check_fe13ece2359a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe13ece2359a_32.context = .yes ∧ e.party check_fe13ece2359a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe13ece2359a_32.action = .yes ∧ qualification check_fe13ece2359a_32 e = .yes :=
  review_iff check_fe13ece2359a_32 e
example : tests check_fe13ece2359a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十条（节选）　农村公路建设项目验收合格后，县级人民政府应当组织交通运输、公安、安监等相关部门对开通客运条件进行综合评估，评估合格后按照相关规定开通客运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe13ece2359a_50 : Rule :=
  ⟨"农村公路建设项目验收合格后", "县级人民政府", "", "组织交通运输、公安、安监等相关部门对开通客运条件进行综合评估，评估合格后按照相关规定开通客运", .duty⟩
theorem rule_fe13ece2359a_50 (e : Evidence) :
    review check_fe13ece2359a_50 e = outcome check_fe13ece2359a_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe13ece2359a_50.context = .yes ∧ e.party check_fe13ece2359a_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe13ece2359a_50.action = .yes ∧ qualification check_fe13ece2359a_50 e = .yes :=
  review_iff check_fe13ece2359a_50 e
example : tests check_fe13ece2359a_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十四条（节选）　农产品经营者应当对其经营的农产品质量安全负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e277fbdb6ae_24 : Rule :=
  ⟨"农产品经营者", "农产品经营者", "", "对其经营的农产品质量安全负责", .duty⟩
theorem rule_3e277fbdb6ae_24 (e : Evidence) :
    review check_3e277fbdb6ae_24 e = outcome check_3e277fbdb6ae_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e277fbdb6ae_24.context = .yes ∧ e.party check_3e277fbdb6ae_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e277fbdb6ae_24.action = .yes ∧ qualification check_3e277fbdb6ae_24 e = .yes :=
  review_iff check_3e277fbdb6ae_24 e
example : tests check_3e277fbdb6ae_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十八条（节选）　县级以上人民政府农业行政主管部门依法进行农产品质量安全监督抽查检测时，被抽查方应当配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e277fbdb6ae_28 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门依法进行农产品质量安全监督抽查检测时，被抽查方", "本分句依上下文确定的适用主体", "", "配合", .duty⟩
theorem rule_3e277fbdb6ae_28 (e : Evidence) :
    review check_3e277fbdb6ae_28 e = outcome check_3e277fbdb6ae_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e277fbdb6ae_28.context = .yes ∧ e.party check_3e277fbdb6ae_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e277fbdb6ae_28.action = .yes ∧ qualification check_3e277fbdb6ae_28 e = .yes :=
  review_iff check_3e277fbdb6ae_28 e
example : tests check_3e277fbdb6ae_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十七条（节选）　属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者应当报省人民政府农业农村主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2202d0dd9e2_17 : Rule :=
  ⟨"属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者", "本分句依上下文确定的适用主体", "", "报省人民政府农业农村主管部门备案", .duty⟩
theorem rule_b2202d0dd9e2_17 (e : Evidence) :
    review check_b2202d0dd9e2_17 e = outcome check_b2202d0dd9e2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2202d0dd9e2_17.context = .yes ∧ e.party check_b2202d0dd9e2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2202d0dd9e2_17.action = .yes ∧ qualification check_b2202d0dd9e2_17 e = .yes :=
  review_iff check_b2202d0dd9e2_17 e
example : tests check_b2202d0dd9e2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第五十二条（节选）　市州人民政府农业农村主管部门可以建设南繁基地，并明确相应的管理机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2202d0dd9e2_52 : Rule :=
  ⟨"市州人民政府农业农村主管部门", "市州人民政府农业农村主管部门", "", "建设南繁基地，并明确相应的管理机构", .choice⟩
theorem rule_b2202d0dd9e2_52 (e : Evidence) :
    review check_b2202d0dd9e2_52 e = outcome check_b2202d0dd9e2_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2202d0dd9e2_52.context = .yes ∧ e.party check_b2202d0dd9e2_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2202d0dd9e2_52.action = .yes ∧ qualification check_b2202d0dd9e2_52 e = .yes :=
  review_iff check_b2202d0dd9e2_52 e
example : tests check_b2202d0dd9e2_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第二十七条（节选）　农村供水工程应当划定工程管理和保护范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d1bfafba0a0_27 : Rule :=
  ⟨"农村供水工程", "本分句依上下文确定的适用主体", "", "划定工程管理和保护范围", .duty⟩
theorem rule_3d1bfafba0a0_27 (e : Evidence) :
    review check_3d1bfafba0a0_27 e = outcome check_3d1bfafba0a0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1bfafba0a0_27.context = .yes ∧ e.party check_3d1bfafba0a0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1bfafba0a0_27.action = .yes ∧ qualification check_3d1bfafba0a0_27 e = .yes :=
  review_iff check_3d1bfafba0a0_27 e
example : tests check_3d1bfafba0a0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十四条（节选）　跨省通过道路运输动物的，应当经省人民政府设立的指定通道入省境或者过省境，并向指定通道所在地依法设立的检查站申报检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77cfc6987009_24 : Rule :=
  ⟨"跨省通过道路运输动物的，", "本分句依上下文确定的适用主体", "", "经省人民政府设立的指定通道入省境或者过省境，并向指定通道所在地依法设立的检查站申报检查", .duty⟩
theorem rule_77cfc6987009_24 (e : Evidence) :
    review check_77cfc6987009_24 e = outcome check_77cfc6987009_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_77cfc6987009_24.context = .yes ∧ e.party check_77cfc6987009_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77cfc6987009_24.action = .yes ∧ qualification check_77cfc6987009_24 e = .yes :=
  review_iff check_77cfc6987009_24 e
example : tests check_77cfc6987009_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十五条（节选）　来本省创新创业、符合本省经济社会发展需要、符合各级人才项目引进条件的华侨，可以同等享受人才项目的优惠政策待遇，获得相应的工作待遇和生活条件保障。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e438a91b81e_25 : Rule :=
  ⟨"来本省创新创业、符合本省经济社会发展需要、符合各级人才项目引进条件的华侨，", "本分句依上下文确定的适用主体", "", "同等享受人才项目的优惠政策待遇，获得相应的工作待遇和生活条件保障", .choice⟩
theorem rule_4e438a91b81e_25 (e : Evidence) :
    review check_4e438a91b81e_25 e = outcome check_4e438a91b81e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e438a91b81e_25.context = .yes ∧ e.party check_4e438a91b81e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e438a91b81e_25.action = .yes ∧ qualification check_4e438a91b81e_25 e = .yes :=
  review_iff check_4e438a91b81e_25 e
example : tests check_4e438a91b81e_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十三条（节选）　经营者不得实施法律规定的侵犯商业秘密的行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_023d3308a771_13 : Rule :=
  ⟨"经营者", "经营者", "", "实施法律规定的侵犯商业秘密的行为", .ban⟩
theorem rule_023d3308a771_13 (e : Evidence) :
    review check_023d3308a771_13 e = outcome check_023d3308a771_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_023d3308a771_13.context = .yes ∧ e.party check_023d3308a771_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_023d3308a771_13.action = .yes ∧ qualification check_023d3308a771_13 e = .yes :=
  review_iff check_023d3308a771_13 e
example : tests check_023d3308a771_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十三条（节选）　因窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电的用户还应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2774958a63df_23 : Rule :=
  ⟨"因窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电的用户还", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_2774958a63df_23 (e : Evidence) :
    review check_2774958a63df_23 e = outcome check_2774958a63df_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2774958a63df_23.context = .yes ∧ e.party check_2774958a63df_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2774958a63df_23.action = .yes ∧ qualification check_2774958a63df_23 e = .yes :=
  review_iff check_2774958a63df_23 e
example : tests check_2774958a63df_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十六条（节选）　古茶树原则上实行原地保护，不得移植。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ef9cc845d8f_16 : Rule :=
  ⟨"古茶树原则上实行原地保护，", "本分句依上下文确定的适用主体", "", "移植", .ban⟩
theorem rule_6ef9cc845d8f_16 (e : Evidence) :
    review check_6ef9cc845d8f_16 e = outcome check_6ef9cc845d8f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ef9cc845d8f_16.context = .yes ∧ e.party check_6ef9cc845d8f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ef9cc845d8f_16.action = .yes ∧ qualification check_6ef9cc845d8f_16 e = .yes :=
  review_iff check_6ef9cc845d8f_16 e
example : tests check_6ef9cc845d8f_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十五条（节选）　各级人大常委会代表资格审查委员会主任委员、副主任委员和委员的任免，各级人民法院和贵阳铁路运输法院庭长、副庭长、审判员的任免，各级人民检察院、省第一地区人民检察院和贵阳市筑城地区人民检察院检察员的任免，县级人大常委会街道工作委员会组成人员的任免，采用无记名投票或者按电子表决器方式合并表决，根据情况也可以逐人表决。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9cd7689d1c35_25 : Rule :=
  ⟨"各级人大常委会代表资格审查委员会主任委员、副主任委员和委员的任免，各级人民法院和贵阳铁路运输法院庭长、副庭长、审判员的任免，各级人民检察院、省第一地区人民检察院和贵阳市筑城地区人民检察院检察员的任免，县级人大常委会街道工作委员会组成人员的任免，采用无记名投票或者按电子表决器方式合并表决，根据情况也", "本分句依上下文确定的适用主体", "", "逐人表决", .choice⟩
theorem rule_9cd7689d1c35_25 (e : Evidence) :
    review check_9cd7689d1c35_25 e = outcome check_9cd7689d1c35_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cd7689d1c35_25.context = .yes ∧ e.party check_9cd7689d1c35_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cd7689d1c35_25.action = .yes ∧ qualification check_9cd7689d1c35_25 e = .yes :=
  review_iff check_9cd7689d1c35_25 e
example : tests check_9cd7689d1c35_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第五十三条（节选）　医疗废物实行全过程信息化监管及可追溯的制度，医疗卫生机构应当充分利用大数据、物联网等信息化手段，按照卫生健康、生态环境主管部门要求自建或者购买服务等方式建设医疗废物追踪管理系统，实现医疗废物可追溯管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8be41f09ca4b_53 : Rule :=
  ⟨"医疗废物实行全过程信息化监管及可追溯的制度", "医疗卫生机构", "", "充分利用大数据、物联网等信息化手段，按照卫生健康、生态环境主管部门要求自建或者购买服务等方式建设医疗废物追踪管理系统，实现医疗废物可追溯管理", .duty⟩
theorem rule_8be41f09ca4b_53 (e : Evidence) :
    review check_8be41f09ca4b_53 e = outcome check_8be41f09ca4b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_8be41f09ca4b_53.context = .yes ∧ e.party check_8be41f09ca4b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8be41f09ca4b_53.action = .yes ∧ qualification check_8be41f09ca4b_53 e = .yes :=
  review_iff check_8be41f09ca4b_53 e
example : tests check_8be41f09ca4b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十二条（节选）　公务员和参照公务员法管理的机关（单位）工作人员，编辑、记者、校对和文字录入人员，学校、幼儿园和其他教育机构中的教师，普通高等学校学生，广告业从业人员，中文字幕制作人员以及誊印、牌匾制作人员等的汉字应用水平，应当分别达到国家规定标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16e2b46b2076_12 : Rule :=
  ⟨"公务员和参照公务员法管理的机关（单位）工作人员，编辑、记者、校对和文字录入人员，学校、幼儿园和其他教育机构中的教师，普通高等学校学生，广告业从业人员，中文字幕制作人员以及誊印、牌匾制作人员等的汉字应用水平，", "本分句依上下文确定的适用主体", "分别", "达到国家规定标准", .duty⟩
theorem rule_16e2b46b2076_12 (e : Evidence) :
    review check_16e2b46b2076_12 e = outcome check_16e2b46b2076_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e2b46b2076_12.context = .yes ∧ e.party check_16e2b46b2076_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e2b46b2076_12.action = .yes ∧ qualification check_16e2b46b2076_12 e = .yes :=
  review_iff check_16e2b46b2076_12 e
example : tests check_16e2b46b2076_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十三条（节选）　国土空间规划确定为工业、商业等经营性用途，且已依法办理土地所有权登记的集体经营性建设用地，土地所有权人可以依法采取自行开发，或者委托具备条件的企业、单位开展用地调查、土地评估、方案编制等前期工作，使集体经营性建设用地具备出让、出租等基本条件。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8fb18be3bb51_43 : Rule :=
  ⟨"国土空间规划确定为工业、商业等经营性用途，且已依法办理土地所有权登记的集体经营性建设用地", "土地所有权人", "依法", "采取自行开发，或者委托具备条件的企业、单位开展用地调查、土地评估、方案编制等前期工作，使集体经营性建设用地具备出让、出租等基本条件", .choice⟩
theorem rule_8fb18be3bb51_43 (e : Evidence) :
    review check_8fb18be3bb51_43 e = outcome check_8fb18be3bb51_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fb18be3bb51_43.context = .yes ∧ e.party check_8fb18be3bb51_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fb18be3bb51_43.action = .yes ∧ qualification check_8fb18be3bb51_43 e = .yes :=
  review_iff check_8fb18be3bb51_43 e
example : tests check_8fb18be3bb51_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十七条（节选）　工程建设应当避开地质遗迹保护区和地质公园。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fcf593e694bf_27 : Rule :=
  ⟨"工程建设", "工程建设", "", "避开地质遗迹保护区和地质公园", .duty⟩
theorem rule_fcf593e694bf_27 (e : Evidence) :
    review check_fcf593e694bf_27 e = outcome check_fcf593e694bf_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcf593e694bf_27.context = .yes ∧ e.party check_fcf593e694bf_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcf593e694bf_27.action = .yes ∧ qualification check_fcf593e694bf_27 e = .yes :=
  review_iff check_fcf593e694bf_27 e
example : tests check_fcf593e694bf_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十三条（节选）　城市总体规划、镇总体规划的规划期限一般为二十年，城市总体规划还应当对城市更长远的发展做出预测性安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92bb440979f4_13 : Rule :=
  ⟨"城市总体规划、镇总体规划的规划期限一般为二十年，城市总体规划还", "本分句依上下文确定的适用主体", "", "对城市更长远的发展做出预测性安排", .duty⟩
theorem rule_92bb440979f4_13 (e : Evidence) :
    review check_92bb440979f4_13 e = outcome check_92bb440979f4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_92bb440979f4_13.context = .yes ∧ e.party check_92bb440979f4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92bb440979f4_13.action = .yes ∧ qualification check_92bb440979f4_13 e = .yes :=
  review_iff check_92bb440979f4_13 e
example : tests check_92bb440979f4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十四条（节选）　经公安机关交通管理部门同意，符合条件的单行道可以允许公共汽车双向通行；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92abd2f60118_14 : Rule :=
  ⟨"经公安机关交通管理部门同意，符合条件的单行道", "本分句依上下文确定的适用主体", "", "允许公共汽车双向通行", .choice⟩
theorem rule_92abd2f60118_14 (e : Evidence) :
    review check_92abd2f60118_14 e = outcome check_92abd2f60118_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_92abd2f60118_14.context = .yes ∧ e.party check_92abd2f60118_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92abd2f60118_14.action = .yes ∧ qualification check_92abd2f60118_14 e = .yes :=
  review_iff check_92abd2f60118_14 e
example : tests check_92abd2f60118_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十五条（节选）　中心选举会场和投票站应当设立选票发放处、秘密写票处、选票代写处和投票处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b702b7d787b_25 : Rule :=
  ⟨"中心选举会场和投票站", "本分句依上下文确定的适用主体", "", "设立选票发放处、秘密写票处、选票代写处和投票处", .duty⟩
theorem rule_4b702b7d787b_25 (e : Evidence) :
    review check_4b702b7d787b_25 e = outcome check_4b702b7d787b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b702b7d787b_25.context = .yes ∧ e.party check_4b702b7d787b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b702b7d787b_25.action = .yes ∧ qualification check_4b702b7d787b_25 e = .yes :=
  review_iff check_4b702b7d787b_25 e
example : tests check_4b702b7d787b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第二十三条（节选）　城市环境卫生应当达到国家和省的环境卫生质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e072db017af_23 : Rule :=
  ⟨"城市环境卫生", "本分句依上下文确定的适用主体", "", "达到国家和省的环境卫生质量标准", .duty⟩
theorem rule_6e072db017af_23 (e : Evidence) :
    review check_6e072db017af_23 e = outcome check_6e072db017af_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e072db017af_23.context = .yes ∧ e.party check_6e072db017af_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e072db017af_23.action = .yes ∧ qualification check_6e072db017af_23 e = .yes :=
  review_iff check_6e072db017af_23 e
example : tests check_6e072db017af_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十六条（节选）　基本农田保护区经依法划定后，任何单位和个人不得擅自改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5f4787c5811_16 : Rule :=
  ⟨"基本农田保护区经依法划定后", "任何单位和个人", "擅自", "改变或者占用", .ban⟩
theorem rule_a5f4787c5811_16 (e : Evidence) :
    review check_a5f4787c5811_16 e = outcome check_a5f4787c5811_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5f4787c5811_16.context = .yes ∧ e.party check_a5f4787c5811_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5f4787c5811_16.action = .yes ∧ qualification check_a5f4787c5811_16 e = .yes :=
  review_iff check_a5f4787c5811_16 e
example : tests check_a5f4787c5811_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十条（节选）　符合条件的，可以授予相应荣誉称号；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbfe4831ebdb_70 : Rule :=
  ⟨"符合条件的，", "本分句依上下文确定的适用主体", "", "授予相应荣誉称号", .choice⟩
theorem rule_fbfe4831ebdb_70 (e : Evidence) :
    review check_fbfe4831ebdb_70 e = outcome check_fbfe4831ebdb_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbfe4831ebdb_70.context = .yes ∧ e.party check_fbfe4831ebdb_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbfe4831ebdb_70.action = .yes ∧ qualification check_fbfe4831ebdb_70 e = .yes :=
  review_iff check_fbfe4831ebdb_70 e
example : tests check_fbfe4831ebdb_70 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十四条（节选）　大数据安全责任人是个人的（以下简称个人大数据安全责任人），应当依法采取安全管理措施，妥善存储、保管，合理使用，保障大数据安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_14 : Rule :=
  ⟨"大数据安全责任人是个人的（以下简称个人大数据安全责任人），", "本分句依上下文确定的适用主体", "依法", "采取安全管理措施，妥善存储、保管，合理使用，保障大数据安全", .duty⟩
theorem rule_a29264758ec6_14 (e : Evidence) :
    review check_a29264758ec6_14 e = outcome check_a29264758ec6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_14.context = .yes ∧ e.party check_a29264758ec6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_14.action = .yes ∧ qualification check_a29264758ec6_14 e = .yes :=
  review_iff check_a29264758ec6_14 e
example : tests check_a29264758ec6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十九条（节选）　传输数据应当合理选择传输渠道，采取必要的安全措施，防止数据被窃取、泄露、篡改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_19 : Rule :=
  ⟨"传输数据", "本分句依上下文确定的适用主体", "", "合理选择传输渠道，采取必要的安全措施，防止数据被窃取、泄露、篡改", .duty⟩
theorem rule_a29264758ec6_19 (e : Evidence) :
    review check_a29264758ec6_19 e = outcome check_a29264758ec6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_19.context = .yes ∧ e.party check_a29264758ec6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_19.action = .yes ∧ qualification check_a29264758ec6_19 e = .yes :=
  review_iff check_a29264758ec6_19 e
example : tests check_a29264758ec6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十七条（节选）　银行、保险、房地产、航空、铁路、公路、供电、供水、供气、邮政、通信、快递、电子商务、旅游服务等经营者和学校、医疗机构、社保、户籍管理、车辆登记、公积金、社会信用管理等单位，应当加强内部管理，建立数据接触、访问审查等制度，明确数据提供、调用、分析、处理等权限。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_27 : Rule :=
  ⟨"银行、保险、房地产、航空、铁路、公路、供电、供水、供气、邮政、通信、快递、电子商务、旅游服务等经营者和学校、医疗机构、社保、户籍管理、车辆登记、公积金、社会信用管理等单位，", "本分句依上下文确定的适用主体", "", "加强内部管理，建立数据接触、访问审查等制度，明确数据提供、调用、分析、处理等权限", .duty⟩
theorem rule_a29264758ec6_27 (e : Evidence) :
    review check_a29264758ec6_27 e = outcome check_a29264758ec6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_27.context = .yes ∧ e.party check_a29264758ec6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_27.action = .yes ∧ qualification check_a29264758ec6_27 e = .yes :=
  review_iff check_a29264758ec6_27 e
example : tests check_a29264758ec6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十三条（节选）　县级以上公安机关应当加强大数据安全风险分析、预测、评估，收集相关信息；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_33 : Rule :=
  ⟨"县级以上公安机关", "县级以上公安机关", "", "加强大数据安全风险分析、预测、评估，收集相关信息", .duty⟩
theorem rule_a29264758ec6_33 (e : Evidence) :
    review check_a29264758ec6_33 e = outcome check_a29264758ec6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_33.context = .yes ∧ e.party check_a29264758ec6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_33.action = .yes ∧ qualification check_a29264758ec6_33 e = .yes :=
  review_iff check_a29264758ec6_33 e
example : tests check_a29264758ec6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十四条（节选）　行业主管部门、关键信息基础设施和重要信息系统运营单位发现本行业、本单位大数据安全事件发生的风险增大时，应当加强监测，及时收集相关信息，开展安全风险分析评估，发布风险预警，并采取避免、减轻危害的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_34 : Rule :=
  ⟨"行业主管部门、关键信息基础设施和重要信息系统运营单位发现本行业、本单位大数据安全事件发生的风险增大时，", "本分句依上下文确定的适用主体", "", "加强监测，及时收集相关信息，开展安全风险分析评估，发布风险预警，并采取避免、减轻危害的措施", .duty⟩
theorem rule_a29264758ec6_34 (e : Evidence) :
    review check_a29264758ec6_34 e = outcome check_a29264758ec6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_34.context = .yes ∧ e.party check_a29264758ec6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_34.action = .yes ∧ qualification check_a29264758ec6_34 e = .yes :=
  review_iff check_a29264758ec6_34 e
example : tests check_a29264758ec6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十五条（节选）　关键信息基础设施运营者、公共数据平台、企业数据中心等集中式大数据存储中心以及其他重要单位大数据安全责任人的应急预案，应当报行业主管部门和县级以上公安机关备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a29264758ec6_35 : Rule :=
  ⟨"关键信息基础设施运营者、公共数据平台、企业数据中心等集中式大数据存储中心以及其他重要单位大数据安全责任人的应急预案，", "本分句依上下文确定的适用主体", "", "报行业主管部门和县级以上公安机关备案", .duty⟩
theorem rule_a29264758ec6_35 (e : Evidence) :
    review check_a29264758ec6_35 e = outcome check_a29264758ec6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_35.context = .yes ∧ e.party check_a29264758ec6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_35.action = .yes ∧ qualification check_a29264758ec6_35 e = .yes :=
  review_iff check_a29264758ec6_35 e
example : tests check_a29264758ec6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十一条（节选）　新建煤矿必须同步配套建设煤炭洗选设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af8aece8f9ad_41 : Rule :=
  ⟨"新建煤矿", "本分句依上下文确定的适用主体", "同步", "配套建设煤炭洗选设施", .duty⟩
theorem rule_af8aece8f9ad_41 (e : Evidence) :
    review check_af8aece8f9ad_41 e = outcome check_af8aece8f9ad_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_af8aece8f9ad_41.context = .yes ∧ e.party check_af8aece8f9ad_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af8aece8f9ad_41.action = .yes ∧ qualification check_af8aece8f9ad_41 e = .yes :=
  review_iff check_af8aece8f9ad_41 e
example : tests check_af8aece8f9ad_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十五条（节选）　幼儿园发现学前儿童受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即采取保护措施，并向公安、教育等有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a8eee119388_25 : Rule :=
  ⟨"幼儿园发现学前儿童受到侵害、疑似受到侵害或者面临其他危险情形的，", "本分句依上下文确定的适用主体", "立即", "采取保护措施，并向公安、教育等有关部门报告", .duty⟩
theorem rule_6a8eee119388_25 (e : Evidence) :
    review check_6a8eee119388_25 e = outcome check_6a8eee119388_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a8eee119388_25.context = .yes ∧ e.party check_6a8eee119388_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a8eee119388_25.action = .yes ∧ qualification check_6a8eee119388_25 e = .yes :=
  review_iff check_6a8eee119388_25 e
example : tests check_6a8eee119388_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十条（节选）　公安、交通运输等有关部门、乡镇人民政府应当根据各自职责加强对载运学生车辆、船舶及其他交通工具的安全管理，依法取缔无牌无证、不符合安全标准的车辆、船舶及其他交通工具，及时制止和查处超速、超载等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df810be7c986_10 : Rule :=
  ⟨"公安、交通运输等有关部门、乡镇人民政府", "公安、交通运输等有关部门、乡镇人民政府", "", "根据各自职责加强对载运学生车辆、船舶及其他交通工具的安全管理，依法取缔无牌无证、不符合安全标准的车辆、船舶及其他交通工具，及时制止和查处超速、超载等违法行为", .duty⟩
theorem rule_df810be7c986_10 (e : Evidence) :
    review check_df810be7c986_10 e = outcome check_df810be7c986_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_10.context = .yes ∧ e.party check_df810be7c986_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_10.action = .yes ∧ qualification check_df810be7c986_10 e = .yes :=
  review_iff check_df810be7c986_10 e
example : tests check_df810be7c986_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十九条（节选）　学生人身伤害赔偿的范围，应当根据人身伤害事故的具体情况依法确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df810be7c986_39 : Rule :=
  ⟨"学生人身伤害赔偿的范围，", "本分句依上下文确定的适用主体", "", "根据人身伤害事故的具体情况依法确定", .duty⟩
theorem rule_df810be7c986_39 (e : Evidence) :
    review check_df810be7c986_39 e = outcome check_df810be7c986_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_39.context = .yes ∧ e.party check_df810be7c986_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_39.action = .yes ∧ qualification check_df810be7c986_39 e = .yes :=
  review_iff check_df810be7c986_39 e
example : tests check_df810be7c986_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第四条（节选）　生产经营单位必须按照法律、法规和国家标准、行业标准或者地方标准加强安全生产管理，承担安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件，加强安全生产标准化、信息化建设，构建安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保生产安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_440172a91365_4 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照法律、法规和国家标准、行业标准或者地方标准加强安全生产管理，承担安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件，加强安全生产标准化、信息化建设，构建安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保生产安全", .duty⟩
theorem rule_440172a91365_4 (e : Evidence) :
    review check_440172a91365_4 e = outcome check_440172a91365_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_4.context = .yes ∧ e.party check_440172a91365_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_4.action = .yes ∧ qualification check_440172a91365_4 e = .yes :=
  review_iff check_440172a91365_4 e
example : tests check_440172a91365_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十九条（节选）　任何单位或者个人不得占用、锁闭、封堵生产经营场所或者员工宿舍的出口、疏散通道。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_440172a91365_19 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "占用、锁闭、封堵生产经营场所或者员工宿舍的出口、疏散通道", .ban⟩
theorem rule_440172a91365_19 (e : Evidence) :
    review check_440172a91365_19 e = outcome check_440172a91365_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_19.context = .yes ∧ e.party check_440172a91365_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_19.action = .yes ∧ qualification check_440172a91365_19 e = .yes :=
  review_iff check_440172a91365_19 e
example : tests check_440172a91365_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十八条（节选）　管道建设的选线应当避开活动断层和容易发生洪灾、地质灾害的区域，与建筑物、构筑物、铁路、公路等设施保持安全距离。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_440172a91365_28 : Rule :=
  ⟨"管道建设的选线", "本分句依上下文确定的适用主体", "", "避开活动断层和容易发生洪灾、地质灾害的区域，与建筑物、构筑物、铁路、公路等设施保持安全距离", .duty⟩
theorem rule_440172a91365_28 (e : Evidence) :
    review check_440172a91365_28 e = outcome check_440172a91365_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_28.context = .yes ∧ e.party check_440172a91365_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_28.action = .yes ∧ qualification check_440172a91365_28 e = .yes :=
  review_iff check_440172a91365_28 e
example : tests check_440172a91365_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十六条（节选）　纳入保密范围的安顺屯堡传统工艺、制作技艺和艺术表现方法以及其他技艺，应当依照法律、法规规定的方式、途径进行传播、传授和转让。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0a9db752601_26 : Rule :=
  ⟨"纳入保密范围的安顺屯堡传统工艺、制作技艺和艺术表现方法以及其他技艺，", "本分句依上下文确定的适用主体", "", "依照法律、法规规定的方式、途径进行传播、传授和转让", .duty⟩
theorem rule_f0a9db752601_26 (e : Evidence) :
    review check_f0a9db752601_26 e = outcome check_f0a9db752601_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0a9db752601_26.context = .yes ∧ e.party check_f0a9db752601_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0a9db752601_26.action = .yes ∧ qualification check_f0a9db752601_26 e = .yes :=
  review_iff check_f0a9db752601_26 e
example : tests check_f0a9db752601_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ca8e990f689_4 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_5ca8e990f689_4 (e : Evidence) :
    review check_5ca8e990f689_4 e = outcome check_5ca8e990f689_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ca8e990f689_4.context = .yes ∧ e.party check_5ca8e990f689_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ca8e990f689_4.action = .yes ∧ qualification check_5ca8e990f689_4 e = .yes :=
  review_iff check_5ca8e990f689_4 e
example : tests check_5ca8e990f689_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十二条（节选）　妇女享有与男子平等的财产权利，不得以风俗习惯、婚姻状况等为由，侵害妇女依法享有的财产权利。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c87335f528a_32 : Rule :=
  ⟨"妇女享有与男子平等的财产权利，", "本分句依上下文确定的适用主体", "", "以风俗习惯、婚姻状况等为由，侵害妇女依法享有的财产权利", .ban⟩
theorem rule_8c87335f528a_32 (e : Evidence) :
    review check_8c87335f528a_32 e = outcome check_8c87335f528a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c87335f528a_32.context = .yes ∧ e.party check_8c87335f528a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c87335f528a_32.action = .yes ∧ qualification check_8c87335f528a_32 e = .yes :=
  review_iff check_8c87335f528a_32 e
example : tests check_8c87335f528a_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第三十二条（节选）　上级国家机关应当帮助民族自治地方发展医疗卫生事业，加大对民族自治地方公共卫生体系建设的资金投入以及技术支持，建立并完善农村卫生服务体系、新型农村合作医疗制度和医疗救助制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c5c2a096c79_32 : Rule :=
  ⟨"上级国家机关", "上级国家机关", "", "帮助民族自治地方发展医疗卫生事业，加大对民族自治地方公共卫生体系建设的资金投入以及技术支持，建立并完善农村卫生服务体系、新型农村合作医疗制度和医疗救助制度", .duty⟩
theorem rule_3c5c2a096c79_32 (e : Evidence) :
    review check_3c5c2a096c79_32 e = outcome check_3c5c2a096c79_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c5c2a096c79_32.context = .yes ∧ e.party check_3c5c2a096c79_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c5c2a096c79_32.action = .yes ∧ qualification check_3c5c2a096c79_32 e = .yes :=
  review_iff check_3c5c2a096c79_32 e
example : tests check_3c5c2a096c79_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十四条（节选）　取得烟草专卖零售许可证的企业或者个人，利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，发证机关可以责令持证人暂停烟草专卖业务、进行整顿，直至依法取消其从事烟草专卖业务的资格。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed63417f03ac_24 : Rule :=
  ⟨"取得烟草专卖零售许可证的企业或者个人，利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的", "发证机关", "", "责令持证人暂停烟草专卖业务、进行整顿，直至依法取消其从事烟草专卖业务的资格", .choice⟩
theorem rule_ed63417f03ac_24 (e : Evidence) :
    review check_ed63417f03ac_24 e = outcome check_ed63417f03ac_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed63417f03ac_24.context = .yes ∧ e.party check_ed63417f03ac_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed63417f03ac_24.action = .yes ∧ qualification check_ed63417f03ac_24 e = .yes :=
  review_iff check_ed63417f03ac_24 e
example : tests check_ed63417f03ac_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第七条（节选）　举行集会、游行、示威，必须依照本办法规定，向主管公安机关提出书面申请并获得许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e270f298d61e_7 : Rule :=
  ⟨"举行集会、游行、示威，", "本分句依上下文确定的适用主体", "", "依照本办法规定，向主管公安机关提出书面申请并获得许可", .duty⟩
theorem rule_e270f298d61e_7 (e : Evidence) :
    review check_e270f298d61e_7 e = outcome check_e270f298d61e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e270f298d61e_7.context = .yes ∧ e.party check_e270f298d61e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e270f298d61e_7.action = .yes ∧ qualification check_e270f298d61e_7 e = .yes :=
  review_iff check_e270f298d61e_7 e
example : tests check_e270f298d61e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第十六条（节选）　依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序，保障其顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e270f298d61e_16 : Rule :=
  ⟨"依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序，保障其顺利进行", .duty⟩
theorem rule_e270f298d61e_16 (e : Evidence) :
    review check_e270f298d61e_16 e = outcome check_e270f298d61e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e270f298d61e_16.context = .yes ∧ e.party check_e270f298d61e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e270f298d61e_16.action = .yes ∧ qualification check_e270f298d61e_16 e = .yes :=
  review_iff check_e270f298d61e_16 e
example : tests check_e270f298d61e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十五条（节选）　广播电视台（站）制作、播放的各类广播电视节目必须健康、文明、有益；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_375899f30040_25 : Rule :=
  ⟨"广播电视台（站）制作、播放的各类广播电视节目", "本分句依上下文确定的适用主体", "", "健康、文明、有益", .duty⟩
theorem rule_375899f30040_25 (e : Evidence) :
    review check_375899f30040_25 e = outcome check_375899f30040_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_375899f30040_25.context = .yes ∧ e.party check_375899f30040_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375899f30040_25.action = .yes ∧ qualification check_375899f30040_25 e = .yes :=
  review_iff check_375899f30040_25 e
example : tests check_375899f30040_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十七条（节选）　有形建筑市场应当妥善保存建设工程交易活动的有关备案资料、原始记录等，并制定相应的查询和保密等管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_314e16b7b217_27 : Rule :=
  ⟨"有形建筑市场", "本分句依上下文确定的适用主体", "", "妥善保存建设工程交易活动的有关备案资料、原始记录等，并制定相应的查询和保密等管理措施", .duty⟩
theorem rule_314e16b7b217_27 (e : Evidence) :
    review check_314e16b7b217_27 e = outcome check_314e16b7b217_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_314e16b7b217_27.context = .yes ∧ e.party check_314e16b7b217_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314e16b7b217_27.action = .yes ∧ qualification check_314e16b7b217_27 e = .yes :=
  review_iff check_314e16b7b217_27 e
example : tests check_314e16b7b217_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十条（节选）　开发区管理委员会除主要负责人和少数工作人员外，其他人员可以实行聘用制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a3fa4418af9_10 : Rule :=
  ⟨"开发区管理委员会除主要负责人和少数工作人员外", "其他人员", "", "实行聘用制", .choice⟩
theorem rule_0a3fa4418af9_10 (e : Evidence) :
    review check_0a3fa4418af9_10 e = outcome check_0a3fa4418af9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3fa4418af9_10.context = .yes ∧ e.party check_0a3fa4418af9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3fa4418af9_10.action = .yes ∧ qualification check_0a3fa4418af9_10 e = .yes :=
  review_iff check_0a3fa4418af9_10 e
example : tests check_0a3fa4418af9_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第七条（节选）　机关、团体、企业事业组织和乡镇人民政府以及街道办事处，应当根据县级人民政府的安排和要求，办理本单位、本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26decd41d314_7 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县级人民政府的安排和要求，办理本单位、本行政区域的征兵工作", .duty⟩
theorem rule_26decd41d314_7 (e : Evidence) :
    review check_26decd41d314_7 e = outcome check_26decd41d314_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_26decd41d314_7.context = .yes ∧ e.party check_26decd41d314_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26decd41d314_7.action = .yes ∧ qualification check_26decd41d314_7 e = .yes :=
  review_iff check_26decd41d314_7 e
example : tests check_26decd41d314_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十条（节选）　县级以上人民政府兵役机关应当会同宣传部门，协调组织网信、教育、文化等部门，开展征兵宣传工作，鼓励公民积极应征，营造服役光荣的良好社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26decd41d314_10 : Rule :=
  ⟨"县级以上人民政府兵役机关", "县级以上人民政府兵役机关", "", "会同宣传部门，协调组织网信、教育、文化等部门，开展征兵宣传工作，鼓励公民积极应征，营造服役光荣的良好社会氛围", .duty⟩
theorem rule_26decd41d314_10 (e : Evidence) :
    review check_26decd41d314_10 e = outcome check_26decd41d314_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_26decd41d314_10.context = .yes ∧ e.party check_26decd41d314_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26decd41d314_10.action = .yes ∧ qualification check_26decd41d314_10 e = .yes :=
  review_iff check_26decd41d314_10 e
example : tests check_26decd41d314_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十五条（节选）　预定征集的应征公民所在机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26decd41d314_15 : Rule :=
  ⟨"预定征集的应征公民所在机关、团体、企业事业组织", "预定征集的应征公民所在机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_26decd41d314_15 (e : Evidence) :
    review check_26decd41d314_15 e = outcome check_26decd41d314_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_26decd41d314_15.context = .yes ∧ e.party check_26decd41d314_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26decd41d314_15.action = .yes ∧ qualification check_26decd41d314_15 e = .yes :=
  review_iff check_26decd41d314_15 e
example : tests check_26decd41d314_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十一条（节选）　涉及国家安全、国家秘密不适宜进行招标的项目，招标人应当向项目审批、核准部门提交国家安全、国家保密规定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c80488bb5b_11 : Rule :=
  ⟨"涉及国家安全、国家秘密不适宜进行招标的项目，招标人", "本分句依上下文确定的适用主体", "", "向项目审批、核准部门提交国家安全、国家保密规定", .duty⟩
theorem rule_f3c80488bb5b_11 (e : Evidence) :
    review check_f3c80488bb5b_11 e = outcome check_f3c80488bb5b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_11.context = .yes ∧ e.party check_f3c80488bb5b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_11.action = .yes ∧ qualification check_f3c80488bb5b_11 e = .yes :=
  review_iff check_f3c80488bb5b_11 e
example : tests check_f3c80488bb5b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十三条（节选）　评标委员会成员名单和评标过程在中标结果确定前应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c80488bb5b_33 : Rule :=
  ⟨"评标委员会成员名单和评标过程在中标结果确定前", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_f3c80488bb5b_33 (e : Evidence) :
    review check_f3c80488bb5b_33 e = outcome check_f3c80488bb5b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_33.context = .yes ∧ e.party check_f3c80488bb5b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_33.action = .yes ∧ qualification check_f3c80488bb5b_33 e = .yes :=
  review_iff check_f3c80488bb5b_33 e
example : tests check_f3c80488bb5b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第四十六条（节选）　必要时，行政监督部门可以责令暂停招标投标活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c80488bb5b_46 : Rule :=
  ⟨"必要时", "行政监督部门", "", "责令暂停招标投标活动", .choice⟩
theorem rule_f3c80488bb5b_46 (e : Evidence) :
    review check_f3c80488bb5b_46 e = outcome check_f3c80488bb5b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_46.context = .yes ∧ e.party check_f3c80488bb5b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_46.action = .yes ∧ qualification check_f3c80488bb5b_46 e = .yes :=
  review_iff check_f3c80488bb5b_46 e
example : tests check_f3c80488bb5b_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十一条（节选）　省级政务服务机构应当按照办事指南编制标准,组织编制本行业本系统政务服务事项办事指南示范文本。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c04426c8c57_11 : Rule :=
  ⟨"省级政务服务机构", "省级政务服务机构", "", "按照办事指南编制标准,组织编制本行业本系统政务服务事项办事指南示范文本", .duty⟩
theorem rule_8c04426c8c57_11 (e : Evidence) :
    review check_8c04426c8c57_11 e = outcome check_8c04426c8c57_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c04426c8c57_11.context = .yes ∧ e.party check_8c04426c8c57_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c04426c8c57_11.action = .yes ∧ qualification check_8c04426c8c57_11 e = .yes :=
  review_iff check_8c04426c8c57_11 e
example : tests check_8c04426c8c57_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十五条（节选）　按照国家规定已经开展土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全性、气候可行性等区域性统一评估评价的,政务服务机构不得再要求申请人另行提供该区域内有关项目的单项评估评价文件。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c04426c8c57_35 : Rule :=
  ⟨"按照国家规定已经开展土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全性、气候可行性等区域性统一评估评价的,政务服务机构", "按照国家规定已经开展土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全性、气候可行性等区域性统一评估评价的,政务服务机构", "", "再要求申请人另行提供该区域内有关项目的单项评估评价文件", .ban⟩
theorem rule_8c04426c8c57_35 (e : Evidence) :
    review check_8c04426c8c57_35 e = outcome check_8c04426c8c57_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c04426c8c57_35.context = .yes ∧ e.party check_8c04426c8c57_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c04426c8c57_35.action = .yes ∧ qualification check_8c04426c8c57_35 e = .yes :=
  review_iff check_8c04426c8c57_35 e
example : tests check_8c04426c8c57_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十条（节选）　行政机关通过政府数据共享平台提供的文书类、证照类等政府数据，加盖行政机关数据共享电子印章后，与纸质文书原件具有同等效力，可以作为其他行政机关履行行政管理职责的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edf5d9e01731_20 : Rule :=
  ⟨"行政机关通过政府数据共享平台提供的文书类、证照类等政府数据，加盖行政机关数据共享电子印章后，与纸质文书原件具有同等效力，", "本分句依上下文确定的适用主体", "", "作为其他行政机关履行行政管理职责的依据", .choice⟩
theorem rule_edf5d9e01731_20 (e : Evidence) :
    review check_edf5d9e01731_20 e = outcome check_edf5d9e01731_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_edf5d9e01731_20.context = .yes ∧ e.party check_edf5d9e01731_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edf5d9e01731_20.action = .yes ∧ qualification check_edf5d9e01731_20 e = .yes :=
  review_iff check_edf5d9e01731_20 e
example : tests check_edf5d9e01731_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十一条（节选）　对实施见义勇为行为的公民，除按照规定予以表彰奖励外，生活仍有困难的，县级以上人民政府应当予以救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7bbd2bd614_31 : Rule :=
  ⟨"对实施见义勇为行为的公民，除按照规定予以表彰奖励外，生活仍有困难的", "县级以上人民政府", "", "予以救助", .duty⟩
theorem rule_0b7bbd2bd614_31 (e : Evidence) :
    review check_0b7bbd2bd614_31 e = outcome check_0b7bbd2bd614_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bbd2bd614_31.context = .yes ∧ e.party check_0b7bbd2bd614_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bbd2bd614_31.action = .yes ∧ qualification check_0b7bbd2bd614_31 e = .yes :=
  review_iff check_0b7bbd2bd614_31 e
example : tests check_0b7bbd2bd614_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十三条（节选）　机场、火车站、汽车站、客运码头、医疗机构、大型商场等公共场所和女职工比较多的用人单位，应当按照规定配置母婴室等设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7bbd2bd614_43 : Rule :=
  ⟨"机场、火车站、汽车站、客运码头、医疗机构、大型商场等公共场所和女职工比较多的用人单位，", "本分句依上下文确定的适用主体", "", "按照规定配置母婴室等设施", .duty⟩
theorem rule_0b7bbd2bd614_43 (e : Evidence) :
    review check_0b7bbd2bd614_43 e = outcome check_0b7bbd2bd614_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bbd2bd614_43.context = .yes ∧ e.party check_0b7bbd2bd614_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bbd2bd614_43.action = .yes ∧ qualification check_0b7bbd2bd614_43 e = .yes :=
  review_iff check_0b7bbd2bd614_43 e
example : tests check_0b7bbd2bd614_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十九条（节选）　经营高空、高速、水上、潜水、探险等高风险旅游项目，应当按照国家有关规定取得经营许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c368abf7ef45_59 : Rule :=
  ⟨"经营高空、高速、水上、潜水、探险等高风险旅游项目，", "本分句依上下文确定的适用主体", "", "按照国家有关规定取得经营许可", .duty⟩
theorem rule_c368abf7ef45_59 (e : Evidence) :
    review check_c368abf7ef45_59 e = outcome check_c368abf7ef45_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_c368abf7ef45_59.context = .yes ∧ e.party check_c368abf7ef45_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c368abf7ef45_59.action = .yes ∧ qualification check_c368abf7ef45_59 e = .yes :=
  review_iff check_c368abf7ef45_59 e
example : tests check_c368abf7ef45_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二条（节选）　在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，保护500米口径球面射电望远镜（以下简称射电望远镜）电磁环境，建设和保护无线电管理技术设施，实施无线电安全保障以及相关监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d5c4b7697_2 : Rule :=
  ⟨"在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，保护500米口径球面射电望远镜（以下简称射电望远镜）电磁环境，建设和保护无线电管理技术设施，实施无线电安全保障以及相关监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_930d5c4b7697_2 (e : Evidence) :
    review check_930d5c4b7697_2 e = outcome check_930d5c4b7697_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d5c4b7697_2.context = .yes ∧ e.party check_930d5c4b7697_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d5c4b7697_2.action = .yes ∧ qualification check_930d5c4b7697_2 e = .yes :=
  review_iff check_930d5c4b7697_2 e
example : tests check_930d5c4b7697_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第四条（节选）　县级人民政府应当确定管理部门，协助省人民政府无线电主管部门及其派出机构做好本行政区域内无线电管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d5c4b7697_4 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "确定管理部门，协助省人民政府无线电主管部门及其派出机构做好本行政区域内无线电管理工作", .duty⟩
theorem rule_930d5c4b7697_4 (e : Evidence) :
    review check_930d5c4b7697_4 e = outcome check_930d5c4b7697_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d5c4b7697_4.context = .yes ∧ e.party check_930d5c4b7697_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d5c4b7697_4.action = .yes ∧ qualification check_930d5c4b7697_4 e = .yes :=
  review_iff check_930d5c4b7697_4 e
example : tests check_930d5c4b7697_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第五条（节选）　无线电管理工作应当服务保障大数据战略行动，鼓励支持对无线电频谱资源的科学技术研究和先进技术的推广应用，提高无线电频谱资源的利用效率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d5c4b7697_5 : Rule :=
  ⟨"无线电管理工作", "无线电管理工作", "", "服务保障大数据战略行动，鼓励支持对无线电频谱资源的科学技术研究和先进技术的推广应用，提高无线电频谱资源的利用效率", .duty⟩
theorem rule_930d5c4b7697_5 (e : Evidence) :
    review check_930d5c4b7697_5 e = outcome check_930d5c4b7697_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d5c4b7697_5.context = .yes ∧ e.party check_930d5c4b7697_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d5c4b7697_5.action = .yes ∧ qualification check_930d5c4b7697_5 e = .yes :=
  review_iff check_930d5c4b7697_5 e
example : tests check_930d5c4b7697_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十二条（节选）　无关车辆不得进入核心区。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d5c4b7697_22 : Rule :=
  ⟨"无关车辆", "本分句依上下文确定的适用主体", "", "进入核心区", .ban⟩
theorem rule_930d5c4b7697_22 (e : Evidence) :
    review check_930d5c4b7697_22 e = outcome check_930d5c4b7697_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d5c4b7697_22.context = .yes ∧ e.party check_930d5c4b7697_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d5c4b7697_22.action = .yes ∧ qualification check_930d5c4b7697_22 e = .yes :=
  review_iff check_930d5c4b7697_22 e
example : tests check_930d5c4b7697_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十六条（节选）　学校、幼儿园及其教职员工不得组织未成年人参加商业活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89d8fa268aac_26 : Rule :=
  ⟨"学校、幼儿园及其教职员工", "本分句依上下文确定的适用主体", "", "组织未成年人参加商业活动", .ban⟩
theorem rule_89d8fa268aac_26 (e : Evidence) :
    review check_89d8fa268aac_26 e = outcome check_89d8fa268aac_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_26.context = .yes ∧ e.party check_89d8fa268aac_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_26.action = .yes ∧ qualification check_89d8fa268aac_26 e = .yes :=
  review_iff check_89d8fa268aac_26 e
example : tests check_89d8fa268aac_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十四条（节选）　中心选举会场和投票站应当设立选票发放处、秘密写票处、选票代写处和投票处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62ffca8ef43f_24 : Rule :=
  ⟨"中心选举会场和投票站", "本分句依上下文确定的适用主体", "", "设立选票发放处、秘密写票处、选票代写处和投票处", .duty⟩
theorem rule_62ffca8ef43f_24 (e : Evidence) :
    review check_62ffca8ef43f_24 e = outcome check_62ffca8ef43f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_62ffca8ef43f_24.context = .yes ∧ e.party check_62ffca8ef43f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62ffca8ef43f_24.action = .yes ∧ qualification check_62ffca8ef43f_24 e = .yes :=
  review_iff check_62ffca8ef43f_24 e
example : tests check_62ffca8ef43f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十二条（节选）　经营者应当对经营设施等进行定期检查维修，及时消除事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3449659e2555_32 : Rule :=
  ⟨"经营者", "经营者", "", "对经营设施等进行定期检查维修，及时消除事故隐患", .duty⟩
theorem rule_3449659e2555_32 (e : Evidence) :
    review check_3449659e2555_32 e = outcome check_3449659e2555_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3449659e2555_32.context = .yes ∧ e.party check_3449659e2555_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3449659e2555_32.action = .yes ∧ qualification check_3449659e2555_32 e = .yes :=
  review_iff check_3449659e2555_32 e
example : tests check_3449659e2555_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十二条（节选）　各级人民政府应当组织有关部门建立健全森林防火组织，编制防火预案，设置和完善防火设施，制定森林防火措施，组织群众预防和扑救森林火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2061f3dfb25_12 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织有关部门建立健全森林防火组织，编制防火预案，设置和完善防火设施，制定森林防火措施，组织群众预防和扑救森林火灾", .duty⟩
theorem rule_b2061f3dfb25_12 (e : Evidence) :
    review check_b2061f3dfb25_12 e = outcome check_b2061f3dfb25_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2061f3dfb25_12.context = .yes ∧ e.party check_b2061f3dfb25_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2061f3dfb25_12.action = .yes ∧ qualification check_b2061f3dfb25_12 e = .yes :=
  review_iff check_b2061f3dfb25_12 e
example : tests check_b2061f3dfb25_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十八条（节选）　有森林防火任务的乡镇人民政府、街道办事处、村（居）民委员会和森林林木林地经营单位应当配备专职或者兼职护林员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac5a545a3520_18 : Rule :=
  ⟨"有森林防火任务的乡镇人民政府、街道办事处、村（居）民委员会和森林林木林地经营单位", "有森林防火任务的乡镇人民政府、街道办事处、村（居）民委员会和森林林木林地经营单位", "", "配备专职或者兼职护林员", .duty⟩
theorem rule_ac5a545a3520_18 (e : Evidence) :
    review check_ac5a545a3520_18 e = outcome check_ac5a545a3520_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac5a545a3520_18.context = .yes ∧ e.party check_ac5a545a3520_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac5a545a3520_18.action = .yes ∧ qualification check_ac5a545a3520_18 e = .yes :=
  review_iff check_ac5a545a3520_18 e
example : tests check_ac5a545a3520_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第十五条（节选）　县级以上人民政府有关部门、残疾人联合会应当组织、指导城乡社区服务组织开展社区残疾筛查，了解社区残疾人康复需求，建立康复服务档案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cb752a9e8f6_15 : Rule :=
  ⟨"县级以上人民政府有关部门、残疾人联合会", "本分句依上下文确定的适用主体", "", "组织、指导城乡社区服务组织开展社区残疾筛查，了解社区残疾人康复需求，建立康复服务档案", .duty⟩
theorem rule_0cb752a9e8f6_15 (e : Evidence) :
    review check_0cb752a9e8f6_15 e = outcome check_0cb752a9e8f6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cb752a9e8f6_15.context = .yes ∧ e.party check_0cb752a9e8f6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cb752a9e8f6_15.action = .yes ∧ qualification check_0cb752a9e8f6_15 e = .yes :=
  review_iff check_0cb752a9e8f6_15 e
example : tests check_0cb752a9e8f6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十条（节选）　运送、火化遗体，必须提交医疗卫生机构出具的死亡医学证明或者所在地公安派出所出具的死亡证明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2ece5196b79_10 : Rule :=
  ⟨"运送、火化遗体，", "本分句依上下文确定的适用主体", "", "提交医疗卫生机构出具的死亡医学证明或者所在地公安派出所出具的死亡证明", .duty⟩
theorem rule_d2ece5196b79_10 (e : Evidence) :
    review check_d2ece5196b79_10 e = outcome check_d2ece5196b79_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2ece5196b79_10.context = .yes ∧ e.party check_d2ece5196b79_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2ece5196b79_10.action = .yes ∧ qualification check_d2ece5196b79_10 e = .yes :=
  review_iff check_d2ece5196b79_10 e
example : tests check_d2ece5196b79_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十九条（节选）　医疗保健机构和教育行政部门应当按照本条例及有关规定，定期对托儿所、幼儿园的卫生保健工作进行指导、监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2cdefc8ea881_19 : Rule :=
  ⟨"医疗保健机构和教育行政部门", "医疗保健机构和教育行政部门", "", "按照本条例及有关规定，定期对托儿所、幼儿园的卫生保健工作进行指导、监测", .duty⟩
theorem rule_2cdefc8ea881_19 (e : Evidence) :
    review check_2cdefc8ea881_19 e = outcome check_2cdefc8ea881_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cdefc8ea881_19.context = .yes ∧ e.party check_2cdefc8ea881_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cdefc8ea881_19.action = .yes ∧ qualification check_2cdefc8ea881_19 e = .yes :=
  review_iff check_2cdefc8ea881_19 e
example : tests check_2cdefc8ea881_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十六条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，为当事人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2cdefc8ea881_26 : Rule :=
  ⟨"从事母婴保健工作的人员", "从事母婴保健工作的人员", "", "严格遵守职业道德，为当事人保密", .duty⟩
theorem rule_2cdefc8ea881_26 (e : Evidence) :
    review check_2cdefc8ea881_26 e = outcome check_2cdefc8ea881_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cdefc8ea881_26.context = .yes ∧ e.party check_2cdefc8ea881_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cdefc8ea881_26.action = .yes ∧ qualification check_2cdefc8ea881_26 e = .yes :=
  review_iff check_2cdefc8ea881_26 e
example : tests check_2cdefc8ea881_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三条（节选）　民用运输机场（以下简称机场）是公共基础设施，其经营和管理应当体现、发挥公益职能，促进经济社会发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c16980c9bd82_3 : Rule :=
  ⟨"民用运输机场（以下简称机场）是公共基础设施", "其经营和管理", "", "体现、发挥公益职能，促进经济社会发展", .duty⟩
theorem rule_c16980c9bd82_3 (e : Evidence) :
    review check_c16980c9bd82_3 e = outcome check_c16980c9bd82_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16980c9bd82_3.context = .yes ∧ e.party check_c16980c9bd82_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16980c9bd82_3.action = .yes ∧ qualification check_c16980c9bd82_3 e = .yes :=
  review_iff check_c16980c9bd82_3 e
example : tests check_c16980c9bd82_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二十七条（节选）　从事防雷装置检测的单位应当取得省级以上气象主管机构颁发的资质证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f284913e1242_27 : Rule :=
  ⟨"从事防雷装置检测的单位", "从事防雷装置检测的单位", "", "取得省级以上气象主管机构颁发的资质证", .duty⟩
theorem rule_f284913e1242_27 (e : Evidence) :
    review check_f284913e1242_27 e = outcome check_f284913e1242_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f284913e1242_27.context = .yes ∧ e.party check_f284913e1242_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f284913e1242_27.action = .yes ∧ qualification check_f284913e1242_27 e = .yes :=
  review_iff check_f284913e1242_27 e
example : tests check_f284913e1242_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第二十条（节选）　水利工程所有者、管理者或者经营者应当在堤顶、坝顶及水闸工作桥上设置禁行标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a1225cc6167_20 : Rule :=
  ⟨"水利工程所有者、管理者或者经营者", "水利工程所有者、管理者或者经营者", "", "在堤顶、坝顶及水闸工作桥上设置禁行标志", .duty⟩
theorem rule_7a1225cc6167_20 (e : Evidence) :
    review check_7a1225cc6167_20 e = outcome check_7a1225cc6167_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a1225cc6167_20.context = .yes ∧ e.party check_7a1225cc6167_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a1225cc6167_20.action = .yes ∧ qualification check_7a1225cc6167_20 e = .yes :=
  review_iff check_7a1225cc6167_20 e
example : tests check_7a1225cc6167_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十五条（节选）　在五度以上坡地植树造林，种植经济作物、中药材等，可以采取等高、带状等有利于保持水土的种植方式，并布设水平沟、排水沟等水土保持措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fbbf88a4ed3_15 : Rule :=
  ⟨"在五度以上坡地植树造林，种植经济作物、中药材等，", "本分句依上下文确定的适用主体", "", "采取等高、带状等有利于保持水土的种植方式，并布设水平沟、排水沟等水土保持措施", .choice⟩
theorem rule_3fbbf88a4ed3_15 (e : Evidence) :
    review check_3fbbf88a4ed3_15 e = outcome check_3fbbf88a4ed3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fbbf88a4ed3_15.context = .yes ∧ e.party check_3fbbf88a4ed3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fbbf88a4ed3_15.action = .yes ∧ qualification check_3fbbf88a4ed3_15 e = .yes :=
  review_iff check_3fbbf88a4ed3_15 e
example : tests check_3fbbf88a4ed3_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十四条（节选）　负有水污染防治监督管理职责的部门应当公布举报污染水环境行为的联系方式，及时处理举报事项，对举报人的相关信息予以保密，保护举报人的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_065fd24002b8_24 : Rule :=
  ⟨"负有水污染防治监督管理职责的部门", "负有水污染防治监督管理职责的部门", "", "公布举报污染水环境行为的联系方式，及时处理举报事项，对举报人的相关信息予以保密，保护举报人的合法权益", .duty⟩
theorem rule_065fd24002b8_24 (e : Evidence) :
    review check_065fd24002b8_24 e = outcome check_065fd24002b8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_065fd24002b8_24.context = .yes ∧ e.party check_065fd24002b8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065fd24002b8_24.action = .yes ∧ qualification check_065fd24002b8_24 e = .yes :=
  review_iff check_065fd24002b8_24 e
example : tests check_065fd24002b8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十五条（节选）　医疗废水应当按照有关法律、法规的规定处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_065fd24002b8_45 : Rule :=
  ⟨"医疗废水", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定处理", .duty⟩
theorem rule_065fd24002b8_45 (e : Evidence) :
    review check_065fd24002b8_45 e = outcome check_065fd24002b8_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_065fd24002b8_45.context = .yes ∧ e.party check_065fd24002b8_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065fd24002b8_45.action = .yes ∧ qualification check_065fd24002b8_45 e = .yes :=
  review_iff check_065fd24002b8_45 e
example : tests check_065fd24002b8_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第五十三条（节选）　从事畜禽养殖活动和畜禽养殖废弃物处理活动，应当及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_065fd24002b8_53 : Rule :=
  ⟨"从事畜禽养殖活动和畜禽养殖废弃物处理活动，", "本分句依上下文确定的适用主体", "及时", "对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运", .duty⟩
theorem rule_065fd24002b8_53 (e : Evidence) :
    review check_065fd24002b8_53 e = outcome check_065fd24002b8_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_065fd24002b8_53.context = .yes ∧ e.party check_065fd24002b8_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065fd24002b8_53.action = .yes ∧ qualification check_065fd24002b8_53 e = .yes :=
  review_iff check_065fd24002b8_53 e
example : tests check_065fd24002b8_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十四条（节选）　跨行政区域的水污染纠纷，可以由有关人民政府协商处理；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_065fd24002b8_64 : Rule :=
  ⟨"跨行政区域的水污染纠纷，", "本分句依上下文确定的适用主体", "", "由有关人民政府协商处理", .choice⟩
theorem rule_065fd24002b8_64 (e : Evidence) :
    review check_065fd24002b8_64 e = outcome check_065fd24002b8_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_065fd24002b8_64.context = .yes ∧ e.party check_065fd24002b8_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065fd24002b8_64.action = .yes ∧ qualification check_065fd24002b8_64 e = .yes :=
  review_iff check_065fd24002b8_64 e
example : tests check_065fd24002b8_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
