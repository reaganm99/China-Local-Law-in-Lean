import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十四条（节选）　自贸试验区片区应当依法建立集中统一的综合行政执法体系，
行动合法性核对
-/
def check_15853e7aa7af_64 : Rule := ⟨"自贸试验区片区", .lawful, "依法", "建立集中统一的综合行政执法体系"⟩
theorem rule_15853e7aa7af_64 (e : Evidence) :
    review check_15853e7aa7af_64 e = .met ↔ fulfilled check_15853e7aa7af_64 e :=
  met_iff check_15853e7aa7af_64 e
example : tests check_15853e7aa7af_64 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十三条（节选）　人才评价应当科学设置评价考核周期，
办理程度核对
-/
def check_e065a9c9c60c_33 : Rule := ⟨"人才评价", .quality, "科学", "设置评价考核周期"⟩
theorem rule_e065a9c9c60c_33 (e : Evidence) :
    review check_e065a9c9c60c_33 e = .met ↔ fulfilled check_e065a9c9c60c_33 e :=
  met_iff check_e065a9c9c60c_33 e
example : tests check_e065a9c9c60c_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十六条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_b244498400a5_16 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_b244498400a5_16 (e : Evidence) :
    review check_b244498400a5_16 e = .met ↔ fulfilled check_b244498400a5_16 e :=
  met_iff check_b244498400a5_16 e
example : tests check_b244498400a5_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十一条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_716516e12e56_21 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_716516e12e56_21 (e : Evidence) :
    review check_716516e12e56_21 e = .met ↔ fulfilled check_716516e12e56_21 e :=
  met_iff check_716516e12e56_21 e
example : tests check_716516e12e56_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十九条（节选）　各级人民政府及其部门应当依法维护正常的市场经营秩序，
行动合法性核对
-/
def check_ee848b5b04cf_29 : Rule := ⟨"各级人民政府及其部门", .lawful, "依法", "维护正常的市场经营秩序"⟩
theorem rule_ee848b5b04cf_29 (e : Evidence) :
    review check_ee848b5b04cf_29 e = .met ↔ fulfilled check_ee848b5b04cf_29 e :=
  met_iff check_ee848b5b04cf_29 e
example : tests check_ee848b5b04cf_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第四条（节选）　中小企业应当依法履行义务，
行动合法性核对
-/
def check_319a5831a2b3_4 : Rule := ⟨"中小企业", .lawful, "依法", "履行义务"⟩
theorem rule_319a5831a2b3_4 (e : Evidence) :
    review check_319a5831a2b3_4 e = .met ↔ fulfilled check_319a5831a2b3_4 e :=
  met_iff check_319a5831a2b3_4 e
example : tests check_319a5831a2b3_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十三条（节选）　省人民政府及其生态环境、林业等部门应当优先将民族地区纳入生态补偿范围，
行动优先性核对
-/
def check_f9501bf9e19b_23 : Rule := ⟨"省人民政府及其生态环境、林业等部门", .priority, "优先", "将民族地区纳入生态补偿范围"⟩
theorem rule_f9501bf9e19b_23 (e : Evidence) :
    review check_f9501bf9e19b_23 e = .met ↔ fulfilled check_f9501bf9e19b_23 e :=
  met_iff check_f9501bf9e19b_23 e
example : tests check_f9501bf9e19b_23 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第三十条（节选）　轨道交通建设、运营、代建、勘察、设计、施工、监理、检测、监测等单位应当主动接受、配合监督检查，
办理程度核对
-/
def check_aa3c24ee55fb_30 : Rule := ⟨"轨道交通建设、运营、代建、勘察、设计、施工、监理、检测、监测等单位", .quality, "主动", "接受、配合监督检查"⟩
theorem rule_aa3c24ee55fb_30 (e : Evidence) :
    review check_aa3c24ee55fb_30 e = .met ↔ fulfilled check_aa3c24ee55fb_30 e :=
  met_iff check_aa3c24ee55fb_30 e
example : tests check_aa3c24ee55fb_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十一条（节选）　搜救力量到达现场后，应当按照现场指挥的要求开展海上搜救行动，
行动与明示依据核对
-/
def check_336f6937fc80_11 : Rule := ⟨"搜救力量到达现场后，", .reference, "按照现场指挥的要求", "开展海上搜救行动"⟩
theorem rule_336f6937fc80_11 (e : Evidence) :
    review check_336f6937fc80_11 e = .met ↔ fulfilled check_336f6937fc80_11 e :=
  met_iff check_336f6937fc80_11 e
example : tests check_336f6937fc80_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十二条（节选）　本省船舶参与港澳水域海上搜救行动的，省海上搜救中心应当按照港澳搜救机构的要求提供参与海上搜救行动的船舶信息。
行动与明示依据核对
-/
def check_336f6937fc80_12 : Rule := ⟨"本省船舶参与港澳水域海上搜救行动的，省海上搜救中心", .reference, "按照港澳搜救机构的要求", "提供参与海上搜救行动的船舶信息"⟩
theorem rule_336f6937fc80_12 (e : Evidence) :
    review check_336f6937fc80_12 e = .met ↔ fulfilled check_336f6937fc80_12 e :=
  met_iff check_336f6937fc80_12 e
example : tests check_336f6937fc80_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十八条（节选）　农村公路的建设应当按照相关公路工程技术标准设置交通安全、防护、排水、运营等交通工程及沿线设施，
行动与明示依据核对
-/
def check_03304b9e1c24_18 : Rule := ⟨"农村公路的建设", .reference, "按照相关公路工程技术标准", "设置交通安全、防护、排水、运营等交通工程及沿线设施"⟩
theorem rule_03304b9e1c24_18 (e : Evidence) :
    review check_03304b9e1c24_18 e = .met ↔ fulfilled check_03304b9e1c24_18 e :=
  met_iff check_03304b9e1c24_18 e
example : tests check_03304b9e1c24_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十条（节选）　县道、乡道建设项目应当依法办理施工许可，
行动合法性核对
-/
def check_03304b9e1c24_20 : Rule := ⟨"县道、乡道建设项目", .lawful, "依法", "办理施工许可"⟩
theorem rule_03304b9e1c24_20 (e : Evidence) :
    review check_03304b9e1c24_20 e = .met ↔ fulfilled check_03304b9e1c24_20 e :=
  met_iff check_03304b9e1c24_20 e
example : tests check_03304b9e1c24_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十一条（节选）　农村公路养护作业用地、砂石料场以及因养护需要挖砂、采石、取土、取水的，应当依法办理相关手续，
行动合法性核对
-/
def check_03304b9e1c24_31 : Rule := ⟨"农村公路养护作业用地、砂石料场以及因养护需要挖砂、采石、取土、取水的，", .lawful, "依法", "办理相关手续"⟩
theorem rule_03304b9e1c24_31 (e : Evidence) :
    review check_03304b9e1c24_31 e = .met ↔ fulfilled check_03304b9e1c24_31 e :=
  met_iff check_03304b9e1c24_31 e
example : tests check_03304b9e1c24_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十条（节选）　农村集体经济组织应当严格执行有关财务会计制度规定，
办理程度核对
-/
def check_4726bd58a5b3_20 : Rule := ⟨"农村集体经济组织", .quality, "严格", "执行有关财务会计制度规定"⟩
theorem rule_4726bd58a5b3_20 (e : Evidence) :
    review check_4726bd58a5b3_20 e = .met ↔ fulfilled check_4726bd58a5b3_20 e :=
  met_iff check_4726bd58a5b3_20 e
example : tests check_4726bd58a5b3_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十条（节选）　司法鉴定机构、司法鉴定人应当按照要求使用省人民政府司法行政部门规定的信息系统签发电子鉴定意见书。
行动与明示依据核对
-/
def check_30a0141263f9_40 : Rule := ⟨"司法鉴定机构、司法鉴定人", .reference, "按照要求", "使用省人民政府司法行政部门规定的信息系统签发电子鉴定意见书"⟩
theorem rule_30a0141263f9_40 (e : Evidence) :
    review check_30a0141263f9_40 e = .met ↔ fulfilled check_30a0141263f9_40 e :=
  met_iff check_30a0141263f9_40 e
example : tests check_30a0141263f9_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十一条（节选）　县级以上人民代表大会专门委员会、常务委员会工作机构应当依法加强对报送备案的规范性文件进行主动审查，
行动合法性核对
-/
def check_b392c501fc4c_21 : Rule := ⟨"县级以上人民代表大会专门委员会、常务委员会工作机构", .lawful, "依法", "加强对报送备案的规范性文件进行主动审查"⟩
theorem rule_b392c501fc4c_21 (e : Evidence) :
    review check_b392c501fc4c_21 e = .met ↔ fulfilled check_b392c501fc4c_21 e :=
  met_iff check_b392c501fc4c_21 e
example : tests check_b392c501fc4c_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十六条（节选）　地名的命名、更名应当按照规定的程序进行申报与许可，
行动与明示依据核对
-/
def check_de589094c9ee_16 : Rule := ⟨"地名的命名、更名", .reference, "按照规定的程序", "进行申报与许可"⟩
theorem rule_de589094c9ee_16 (e : Evidence) :
    review check_de589094c9ee_16 e = .met ↔ fulfilled check_de589094c9ee_16 e :=
  met_iff check_de589094c9ee_16 e
example : tests check_de589094c9ee_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十三条（节选）　省人民代表大会有关的专门委员会、常务委员会有关工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_a9ef6a47ad76_23 : Rule := ⟨"省人民代表大会有关的专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_a9ef6a47ad76_23 (e : Evidence) :
    review check_a9ef6a47ad76_23 e = .met ↔ fulfilled check_a9ef6a47ad76_23 e :=
  met_iff check_a9ef6a47ad76_23 e
example : tests check_a9ef6a47ad76_23 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第七条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_f58a6e422c0b_7 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_f58a6e422c0b_7 (e : Evidence) :
    review check_f58a6e422c0b_7 e = .met ↔ fulfilled check_f58a6e422c0b_7 e :=
  met_iff check_f58a6e422c0b_7 e
example : tests check_f58a6e422c0b_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十九条（节选）　在学生集会、集中上下课等人员拥挤时段，中小学校应当合理安排学生疏散时间和楼道上下顺序，
办理程度核对
-/
def check_1f6be3fb7d81_19 : Rule := ⟨"在学生集会、集中上下课等人员拥挤时段，中小学校", .quality, "合理", "安排学生疏散时间和楼道上下顺序"⟩
theorem rule_1f6be3fb7d81_19 (e : Evidence) :
    review check_1f6be3fb7d81_19 e = .met ↔ fulfilled check_1f6be3fb7d81_19 e :=
  met_iff check_1f6be3fb7d81_19 e
example : tests check_1f6be3fb7d81_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第六条（节选）　工会应当依法组织职工参与本单位安全生产工作的民主管理和民主监督，
行动合法性核对
-/
def check_030df7071791_6 : Rule := ⟨"工会", .lawful, "依法", "组织职工参与本单位安全生产工作的民主管理和民主监督"⟩
theorem rule_030df7071791_6 (e : Evidence) :
    review check_030df7071791_6 e = .met ↔ fulfilled check_030df7071791_6 e :=
  met_iff check_030df7071791_6 e
example : tests check_030df7071791_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十一条（节选）　从事建设项目施工的单位应当按照安全设施的设计图纸和施工技术标准进行施工。
行动与明示依据核对
-/
def check_030df7071791_21 : Rule := ⟨"从事建设项目施工的单位", .reference, "按照安全设施的设计图纸和施工技术标准", "进行施工"⟩
theorem rule_030df7071791_21 (e : Evidence) :
    review check_030df7071791_21 e = .met ↔ fulfilled check_030df7071791_21 e :=
  met_iff check_030df7071791_21 e
example : tests check_030df7071791_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十七条（节选）　制定、调整政府指导价、政府定价，应当充分考虑低收入群体的利益，
办理程度核对
-/
def check_a286ee24b324_17 : Rule := ⟨"制定、调整政府指导价、政府定价，", .quality, "充分", "考虑低收入群体的利益"⟩
theorem rule_a286ee24b324_17 (e : Evidence) :
    review check_a286ee24b324_17 e = .met ↔ fulfilled check_a286ee24b324_17 e :=
  met_iff check_a286ee24b324_17 e
example : tests check_a286ee24b324_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十五条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，
办理程度核对
-/
def check_50cc24033005_15 : Rule := ⟨"有关机关、组织", .quality, "认真", "研究办理代表建议、批评和意见"⟩
theorem rule_50cc24033005_15 (e : Evidence) :
    review check_50cc24033005_15 e = .met ↔ fulfilled check_50cc24033005_15 e :=
  met_iff check_50cc24033005_15 e
example : tests check_50cc24033005_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第七条（节选）　各级妇女联合会应当依法履行反家庭暴力职责，
行动合法性核对
-/
def check_ba712d508c39_7 : Rule := ⟨"各级妇女联合会", .lawful, "依法", "履行反家庭暴力职责"⟩
theorem rule_ba712d508c39_7 (e : Evidence) :
    review check_ba712d508c39_7 e = .met ↔ fulfilled check_ba712d508c39_7 e :=
  met_iff check_ba712d508c39_7 e
example : tests check_ba712d508c39_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第三条（节选）　台湾同胞投资者的人身权、财产权及其他合法权益依法受保护，各级人民政府应当切实维护台湾同胞投资者的合法权益。
办理程度核对
-/
def check_96c1fcec6903_3 : Rule := ⟨"台湾同胞投资者的人身权、财产权及其他合法权益依法受保护，各级人民政府", .quality, "切实", "维护台湾同胞投资者的合法权益"⟩
theorem rule_96c1fcec6903_3 (e : Evidence) :
    review check_96c1fcec6903_3 e = .met ↔ fulfilled check_96c1fcec6903_3 e :=
  met_iff check_96c1fcec6903_3 e
example : tests check_96c1fcec6903_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十三条（节选）　台湾同胞投资企业符合本办法第八条规定的，应当优先提供配套的生活设施用地，
行动优先性核对
-/
def check_96c1fcec6903_13 : Rule := ⟨"台湾同胞投资企业符合本办法第八条规定的，", .priority, "优先", "提供配套的生活设施用地"⟩
theorem rule_96c1fcec6903_13 (e : Evidence) :
    review check_96c1fcec6903_13 e = .met ↔ fulfilled check_96c1fcec6903_13 e :=
  met_iff check_96c1fcec6903_13 e
example : tests check_96c1fcec6903_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十五条（节选）　台湾同胞投资者需将原投资农业开发项目的土地用于非农业项目，必须依法办理非农业建设用地手续。
行动合法性核对
-/
def check_96c1fcec6903_15 : Rule := ⟨"台湾同胞投资者需将原投资农业开发项目的土地用于非农业项目，", .lawful, "依法", "办理非农业建设用地手续"⟩
theorem rule_96c1fcec6903_15 (e : Evidence) :
    review check_96c1fcec6903_15 e = .met ↔ fulfilled check_96c1fcec6903_15 e :=
  met_iff check_96c1fcec6903_15 e
example : tests check_96c1fcec6903_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第六条（节选）　工业和信息化、财政、人力资源社会保障等部门应当按照各自职责推进产业工人队伍建设，
行动与明示依据核对
-/
def check_9aa041a76dfb_6 : Rule := ⟨"工业和信息化、财政、人力资源社会保障等部门", .reference, "按照各自职责", "推进产业工人队伍建设"⟩
theorem rule_9aa041a76dfb_6 (e : Evidence) :
    review check_9aa041a76dfb_6 e = .met ↔ fulfilled check_9aa041a76dfb_6 e :=
  met_iff check_9aa041a76dfb_6 e
example : tests check_9aa041a76dfb_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十七条（节选）　律师事务所应当按照规定建立健全档案管理制度，
行动与明示依据核对
-/
def check_3f7309f9e04f_17 : Rule := ⟨"律师事务所", .reference, "按照规定", "建立健全档案管理制度"⟩
theorem rule_3f7309f9e04f_17 (e : Evidence) :
    review check_3f7309f9e04f_17 e = .met ↔ fulfilled check_3f7309f9e04f_17 e :=
  met_iff check_3f7309f9e04f_17 e
example : tests check_3f7309f9e04f_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十六条（节选）　看守所应当充分保障犯罪嫌疑人、被告人的权利，
办理程度核对
-/
def check_3f7309f9e04f_26 : Rule := ⟨"看守所", .quality, "充分", "保障犯罪嫌疑人、被告人的权利"⟩
theorem rule_3f7309f9e04f_26 (e : Evidence) :
    review check_3f7309f9e04f_26 e = .met ↔ fulfilled check_3f7309f9e04f_26 e :=
  met_iff check_3f7309f9e04f_26 e
example : tests check_3f7309f9e04f_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十条（节选）　已建成的开发区、工业园区、产业基地等园（区）应当按照循环经济的要求进行循环化改造。
行动与明示依据核对
-/
def check_c16cb11b4deb_30 : Rule := ⟨"已建成的开发区、工业园区、产业基地等园（区）", .reference, "按照循环经济的要求", "进行循环化改造"⟩
theorem rule_c16cb11b4deb_30 (e : Evidence) :
    review check_c16cb11b4deb_30 e = .met ↔ fulfilled check_c16cb11b4deb_30 e :=
  met_iff check_c16cb11b4deb_30 e
example : tests check_c16cb11b4deb_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十五条（节选）　财政、审计部门应当依法加强对残疾人就业保障金征收、使用和管理情况的监督检查和审计监督。
行动合法性核对
-/
def check_effc2d126e0f_35 : Rule := ⟨"财政、审计部门", .lawful, "依法", "加强对残疾人就业保障金征收、使用和管理情况的监督检查和审计监督"⟩
theorem rule_effc2d126e0f_35 (e : Evidence) :
    review check_effc2d126e0f_35 e = .met ↔ fulfilled check_effc2d126e0f_35 e :=
  met_iff check_effc2d126e0f_35 e
example : tests check_effc2d126e0f_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十二条（节选）　用于贸易结算、安全防护、医疗卫生、环境监测方面的列入强制检定目录的工作计量器具应当逐步实行免费检定，
办理程度核对
-/
def check_ee598fe0c04e_22 : Rule := ⟨"用于贸易结算、安全防护、医疗卫生、环境监测方面的列入强制检定目录的工作计量器具", .quality, "逐步", "实行免费检定"⟩
theorem rule_ee598fe0c04e_22 (e : Evidence) :
    review check_ee598fe0c04e_22 e = .met ↔ fulfilled check_ee598fe0c04e_22 e :=
  met_iff check_ee598fe0c04e_22 e
example : tests check_ee598fe0c04e_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十八条（节选）　办理伤残退休手续的工伤职工应当按照规定参加职工基本医疗保险。
行动与明示依据核对
-/
def check_bc79c915c2e6_28 : Rule := ⟨"办理伤残退休手续的工伤职工", .reference, "按照规定", "参加职工基本医疗保险"⟩
theorem rule_bc79c915c2e6_28 (e : Evidence) :
    review check_bc79c915c2e6_28 e = .met ↔ fulfilled check_bc79c915c2e6_28 e :=
  met_iff check_bc79c915c2e6_28 e
example : tests check_bc79c915c2e6_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十五条（节选）　监管部门、市场主体应当主动接受媒体监督，
办理程度核对
-/
def check_4dc9ee201108_65 : Rule := ⟨"监管部门、市场主体", .quality, "主动", "接受媒体监督"⟩
theorem rule_4dc9ee201108_65 (e : Evidence) :
    review check_4dc9ee201108_65 e = .met ↔ fulfilled check_4dc9ee201108_65 e :=
  met_iff check_4dc9ee201108_65 e
example : tests check_4dc9ee201108_65 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十七条（节选）　志愿服务发展基金使用和管理应当依法接受有关部门和社会监督。
行动合法性核对
-/
def check_2965f1952397_27 : Rule := ⟨"志愿服务发展基金使用和管理", .lawful, "依法", "接受有关部门和社会监督"⟩
theorem rule_2965f1952397_27 (e : Evidence) :
    review check_2965f1952397_27 e = .met ↔ fulfilled check_2965f1952397_27 e :=
  met_iff check_2965f1952397_27 e
example : tests check_2965f1952397_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十五条（节选）　成品油批发、仓储和零售经营企业应当依法开展经营，
行动合法性核对
-/
def check_c1cb9277218b_15 : Rule := ⟨"成品油批发、仓储和零售经营企业", .lawful, "依法", "开展经营"⟩
theorem rule_c1cb9277218b_15 (e : Evidence) :
    review check_c1cb9277218b_15 e = .met ↔ fulfilled check_c1cb9277218b_15 e :=
  met_iff check_c1cb9277218b_15 e
example : tests check_c1cb9277218b_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十八条（节选）　文化行政主管部门、公共文化设施管理单位应当充分发挥公共文化设施的功能，
办理程度核对
-/
def check_296539ecca20_18 : Rule := ⟨"文化行政主管部门、公共文化设施管理单位", .quality, "充分", "发挥公共文化设施的功能"⟩
theorem rule_296539ecca20_18 (e : Evidence) :
    review check_296539ecca20_18 e = .met ↔ fulfilled check_296539ecca20_18 e :=
  met_iff check_296539ecca20_18 e
example : tests check_296539ecca20_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第八条（节选）　全省无线电频谱资源规划应当优先保障公共安全和公共利益的频率使用需求。
行动优先性核对
-/
def check_ef99b9ac4dbb_8 : Rule := ⟨"全省无线电频谱资源规划", .priority, "优先", "保障公共安全和公共利益的频率使用需求"⟩
theorem rule_ef99b9ac4dbb_8 (e : Evidence) :
    review check_ef99b9ac4dbb_8 e = .met ↔ fulfilled check_ef99b9ac4dbb_8 e :=
  met_iff check_ef99b9ac4dbb_8 e
example : tests check_ef99b9ac4dbb_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十七条（节选）　各级人民政府教育行政部门应当合理配置教育资源，
办理程度核对
-/
def check_a2efe1393b67_37 : Rule := ⟨"各级人民政府教育行政部门", .quality, "合理", "配置教育资源"⟩
theorem rule_a2efe1393b67_37 (e : Evidence) :
    review check_a2efe1393b67_37 e = .met ↔ fulfilled check_a2efe1393b67_37 e :=
  met_iff check_a2efe1393b67_37 e
example : tests check_a2efe1393b67_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十九条（节选）　对无民事行为能力人和限制民事行为能力人负有监护责任的组织和个人，应当依法履行监护职责，
行动合法性核对
-/
def check_c93d9065b1c4_29 : Rule := ⟨"对无民事行为能力人和限制民事行为能力人负有监护责任的组织和个人，", .lawful, "依法", "履行监护职责"⟩
theorem rule_c93d9065b1c4_29 (e : Evidence) :
    review check_c93d9065b1c4_29 e = .met ↔ fulfilled check_c93d9065b1c4_29 e :=
  met_iff check_c93d9065b1c4_29 e
example : tests check_c93d9065b1c4_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三十条（节选）　在有条件的地区，应当逐步推进初期雨水调蓄处理和利用，
办理程度核对
-/
def check_fa0ffd2b5a0f_30 : Rule := ⟨"在有条件的地区，", .quality, "逐步", "推进初期雨水调蓄处理和利用"⟩
theorem rule_fa0ffd2b5a0f_30 (e : Evidence) :
    review check_fa0ffd2b5a0f_30 e = .met ↔ fulfilled check_fa0ffd2b5a0f_30 e :=
  met_iff check_fa0ffd2b5a0f_30 e
example : tests check_fa0ffd2b5a0f_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十二条（节选）　合作区应当按照以人为本、公平正义、协商民主、多方参与的原则加强社会治理，
行动与明示依据核对
-/
def check_4b047e1ff6a9_32 : Rule := ⟨"合作区", .reference, "按照以人为本、公平正义、协商民主、多方参与的原则", "加强社会治理"⟩
theorem rule_4b047e1ff6a9_32 (e : Evidence) :
    review check_4b047e1ff6a9_32 e = .met ↔ fulfilled check_4b047e1ff6a9_32 e :=
  met_iff check_4b047e1ff6a9_32 e
example : tests check_4b047e1ff6a9_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十三条（节选）　从事港口经营，应当依法办理港口经营许可和工商登记。
行动合法性核对
-/
def check_5cb5fa1f73a2_13 : Rule := ⟨"从事港口经营，", .lawful, "依法", "办理港口经营许可和工商登记"⟩
theorem rule_5cb5fa1f73a2_13 (e : Evidence) :
    review check_5cb5fa1f73a2_13 e = .met ↔ fulfilled check_5cb5fa1f73a2_13 e :=
  met_iff check_5cb5fa1f73a2_13 e
example : tests check_5cb5fa1f73a2_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十四条（节选）　广告经营者、发布者对涉及知识产权的广告应当按照有关法律、行政法规规定查验知识产权证明文件。
行动与明示依据核对
-/
def check_8e1f04055e97_34 : Rule := ⟨"广告经营者、发布者对涉及知识产权的广告", .reference, "按照有关法律、行政法规规定", "查验知识产权证明文件"⟩
theorem rule_8e1f04055e97_34 (e : Evidence) :
    review check_8e1f04055e97_34 e = .met ↔ fulfilled check_8e1f04055e97_34 e :=
  met_iff check_8e1f04055e97_34 e
example : tests check_8e1f04055e97_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十七条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，应当按照公共信用信息目录以及相关标准规范要求记录、存储公共信用信息，
行动与明示依据核对
-/
def check_f33edbcd2fa9_17 : Rule := ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，", .reference, "按照公共信用信息目录以及相关标准", "规范要求记录、存储公共信用信息"⟩
theorem rule_f33edbcd2fa9_17 (e : Evidence) :
    review check_f33edbcd2fa9_17 e = .met ↔ fulfilled check_f33edbcd2fa9_17 e :=
  met_iff check_f33edbcd2fa9_17 e
example : tests check_f33edbcd2fa9_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十九条（节选）　县级以上人民政府审计机关应当依法对救灾捐赠款物的使用、管理情况进行监督检查，
行动合法性核对
-/
def check_2602c837660d_29 : Rule := ⟨"县级以上人民政府审计机关", .lawful, "依法", "对救灾捐赠款物的使用、管理情况进行监督检查"⟩
theorem rule_2602c837660d_29 (e : Evidence) :
    review check_2602c837660d_29 e = .met ↔ fulfilled check_2602c837660d_29 e :=
  met_iff check_2602c837660d_29 e
example : tests check_2602c837660d_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十四条（节选）　对农村住房救助对象，应当优先纳入当地农村危房改造计划，
行动优先性核对
-/
def check_8df9b92c80c1_44 : Rule := ⟨"对农村住房救助对象，", .priority, "优先", "纳入当地农村危房改造计划"⟩
theorem rule_8df9b92c80c1_44 (e : Evidence) :
    review check_8df9b92c80c1_44 e = .met ↔ fulfilled check_8df9b92c80c1_44 e :=
  met_iff check_8df9b92c80c1_44 e
example : tests check_8df9b92c80c1_44 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十五条（节选）　社会科学普及基地应当充分发挥示范和辐射作用，
办理程度核对
-/
def check_c2e25f8bfe74_15 : Rule := ⟨"社会科学普及基地", .quality, "充分", "发挥示范和辐射作用"⟩
theorem rule_c2e25f8bfe74_15 (e : Evidence) :
    review check_c2e25f8bfe74_15 e = .met ↔ fulfilled check_c2e25f8bfe74_15 e :=
  met_iff check_c2e25f8bfe74_15 e
example : tests check_c2e25f8bfe74_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十六条（节选）　社会科学普及工作应当充分发挥社会科学普及组织和社会科学普及工作者的重要作用。
办理程度核对
-/
def check_c2e25f8bfe74_26 : Rule := ⟨"社会科学普及工作", .quality, "充分", "发挥社会科学普及组织和社会科学普及工作者的重要作用"⟩
theorem rule_c2e25f8bfe74_26 (e : Evidence) :
    review check_c2e25f8bfe74_26 e = .met ↔ fulfilled check_c2e25f8bfe74_26 e :=
  met_iff check_c2e25f8bfe74_26 e
example : tests check_c2e25f8bfe74_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第二十二条（节选）　县级以上人民政府其他各有关部门，应当按照各自职责做好相关领域内的科普工作。
行动与明示依据核对
-/
def check_f0bfc5e30677_22 : Rule := ⟨"县级以上人民政府其他各有关部门，", .reference, "按照各自职责", "做好相关领域内的科普工作"⟩
theorem rule_f0bfc5e30677_22 (e : Evidence) :
    review check_f0bfc5e30677_22 e = .met ↔ fulfilled check_f0bfc5e30677_22 e :=
  met_iff check_f0bfc5e30677_22 e
example : tests check_f0bfc5e30677_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第五条（节选）　各级红十字会应当依法完善内部治理结构，
行动合法性核对
-/
def check_fc2036c8f60a_5 : Rule := ⟨"各级红十字会", .lawful, "依法", "完善内部治理结构"⟩
theorem rule_fc2036c8f60a_5 (e : Evidence) :
    review check_fc2036c8f60a_5 e = .met ↔ fulfilled check_fc2036c8f60a_5 e :=
  met_iff check_fc2036c8f60a_5 e
example : tests check_fc2036c8f60a_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十条（节选）　荔枝及相关产品实行质量安全可追溯制度，荔枝产区县级以上人民政府应当逐步建立荔枝产品追溯与查询体系。
办理程度核对
-/
def check_d7155a6f3d66_20 : Rule := ⟨"荔枝及相关产品实行质量安全可追溯制度，荔枝产区县级以上人民政府", .quality, "逐步", "建立荔枝产品追溯与查询体系"⟩
theorem rule_d7155a6f3d66_20 (e : Evidence) :
    review check_d7155a6f3d66_20 e = .met ↔ fulfilled check_d7155a6f3d66_20 e :=
  met_iff check_d7155a6f3d66_20 e
example : tests check_d7155a6f3d66_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第二十八条（节选）　开展行政执法监督应当充分听取被监督的行政执法主体作出的说明、解释。
办理程度核对
-/
def check_c63a87e21e80_28 : Rule := ⟨"开展行政执法监督", .quality, "充分", "听取被监督的行政执法主体作出的说明、解释"⟩
theorem rule_c63a87e21e80_28 (e : Evidence) :
    review check_c63a87e21e80_28 e = .met ↔ fulfilled check_c63a87e21e80_28 e :=
  met_iff check_c63a87e21e80_28 e
example : tests check_c63a87e21e80_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十四条（节选）　行政执法主体及其行政执法人员应当依法履行法定职责，
行动合法性核对
-/
def check_42a641fe546f_14 : Rule := ⟨"行政执法主体及其行政执法人员", .lawful, "依法", "履行法定职责"⟩
theorem rule_42a641fe546f_14 (e : Evidence) :
    review check_42a641fe546f_14 e = .met ↔ fulfilled check_42a641fe546f_14 e :=
  met_iff check_42a641fe546f_14 e
example : tests check_42a641fe546f_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十九条（节选）　有关主管部门应当依法履行监督职责，
行动合法性核对
-/
def check_dcb392ab084b_39 : Rule := ⟨"有关主管部门", .lawful, "依法", "履行监督职责"⟩
theorem rule_dcb392ab084b_39 (e : Evidence) :
    review check_dcb392ab084b_39 e = .met ↔ fulfilled check_dcb392ab084b_39 e :=
  met_iff check_dcb392ab084b_39 e
example : tests check_dcb392ab084b_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第八条（节选）　见义勇为专项经费、见义勇为基金会基金的管理和使用情况，应当依法接受财政、审计等部门监督和社会监督。
行动合法性核对
-/
def check_7bee37c14c0c_8 : Rule := ⟨"见义勇为专项经费、见义勇为基金会基金的管理和使用情况，", .lawful, "依法", "接受财政、审计等部门监督和社会监督"⟩
theorem rule_7bee37c14c0c_8 (e : Evidence) :
    review check_7bee37c14c0c_8 e = .met ↔ fulfilled check_7bee37c14c0c_8 e :=
  met_iff check_7bee37c14c0c_8 e
example : tests check_7bee37c14c0c_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十五条（节选）　商品交易市场开办者、市场服务管理机构、电子商务平台经营者应当依法审查、核验入场经营者的经营资格，
行动合法性核对
-/
def check_325032f06bc0_25 : Rule := ⟨"商品交易市场开办者、市场服务管理机构、电子商务平台经营者", .lawful, "依法", "审查、核验入场经营者的经营资格"⟩
theorem rule_325032f06bc0_25 (e : Evidence) :
    review check_325032f06bc0_25 e = .met ↔ fulfilled check_325032f06bc0_25 e :=
  met_iff check_325032f06bc0_25 e
example : tests check_325032f06bc0_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十六条（节选）　县级以上人民政府及其相关主管部门在编制、批准有关专项规划时，应当充分考虑革命遗址保护的实际需要，
办理程度核对
-/
def check_7bb08f1a1c01_16 : Rule := ⟨"县级以上人民政府及其相关主管部门在编制、批准有关专项规划时，", .quality, "充分", "考虑革命遗址保护的实际需要"⟩
theorem rule_7bb08f1a1c01_16 (e : Evidence) :
    review check_7bb08f1a1c01_16 e = .met ↔ fulfilled check_7bb08f1a1c01_16 e :=
  met_iff check_7bb08f1a1c01_16 e
example : tests check_7bb08f1a1c01_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第八条（节选）　县级以上各级人民政府（以下简称各级人民政府）应当依法编制本级总预算草案和本级预算草案，
行动合法性核对
-/
def check_591612901918_8 : Rule := ⟨"县级以上各级人民政府（以下简称各级人民政府）", .lawful, "依法", "编制本级总预算草案和本级预算草案"⟩
theorem rule_591612901918_8 (e : Evidence) :
    review check_591612901918_8 e = .met ↔ fulfilled check_591612901918_8 e :=
  met_iff check_591612901918_8 e
example : tests check_591612901918_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第三十一条（节选）　各地级以上市人民政府应当根据省食品安全风险监测方案组织实施监测。
行动与明示依据核对
-/
def check_963e732d8d37_31 : Rule := ⟨"各地级以上市人民政府", .reference, "根据省食品安全风险监测方案", "组织实施监测"⟩
theorem rule_963e732d8d37_31 (e : Evidence) :
    review check_963e732d8d37_31 e = .met ↔ fulfilled check_963e732d8d37_31 e :=
  met_iff check_963e732d8d37_31 e
example : tests check_963e732d8d37_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
