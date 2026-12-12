import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五条（节选）　街道办事处（镇人民政府）应当依法建立综合执法工作机制，
行动合法性核对
-/
def check_80715d826da0_5 : Rule := ⟨"街道办事处（镇人民政府）", .lawful, "依法", "建立综合执法工作机制"⟩
theorem rule_80715d826da0_5 (e : Evidence) :
    review check_80715d826da0_5 e = .met ↔ fulfilled check_80715d826da0_5 e :=
  met_iff check_80715d826da0_5 e
example : tests check_80715d826da0_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第四条（节选）　市、县（市）、区人民政府应当按照权限加强停车场规划、建设、使用和管理的组织领导，
行动与明示依据核对
-/
def check_afc6089e8fc8_4 : Rule := ⟨"市、县（市）、区人民政府", .reference, "按照权限", "加强停车场规划、建设、使用和管理的组织领导"⟩
theorem rule_afc6089e8fc8_4 (e : Evidence) :
    review check_afc6089e8fc8_4 e = .met ↔ fulfilled check_afc6089e8fc8_4 e :=
  met_iff check_afc6089e8fc8_4 e
example : tests check_afc6089e8fc8_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十四条（节选）　市、县(市)、区人民政府应当按照权限组织行政执法监督部门对停车场规划、建设、使用和管理进行监督检查。
行动与明示依据核对
-/
def check_afc6089e8fc8_34 : Rule := ⟨"市、县(市)、区人民政府", .reference, "按照权限", "组织行政执法监督部门对停车场规划、建设、使用和管理进行监督检查"⟩
theorem rule_afc6089e8fc8_34 (e : Evidence) :
    review check_afc6089e8fc8_34 e = .met ↔ fulfilled check_afc6089e8fc8_34 e :=
  met_iff check_afc6089e8fc8_34 e
example : tests check_afc6089e8fc8_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三十四条（节选）　网约车平台公司应当合理确定计价规则和收入分配规则，
办理程度核对
-/
def check_c6581baf50d3_34 : Rule := ⟨"网约车平台公司", .quality, "合理", "确定计价规则和收入分配规则"⟩
theorem rule_c6581baf50d3_34 (e : Evidence) :
    review check_c6581baf50d3_34 e = .met ↔ fulfilled check_c6581baf50d3_34 e :=
  met_iff check_c6581baf50d3_34 e
example : tests check_c6581baf50d3_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十二条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_c2deb917b3d7_12 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_c2deb917b3d7_12 (e : Evidence) :
    review check_c2deb917b3d7_12 e = .met ↔ fulfilled check_c2deb917b3d7_12 e :=
  met_iff check_c2deb917b3d7_12 e
example : tests check_c2deb917b3d7_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十六条（节选）　历史建筑修缮应当严格遵守国家和地方相关技术规范、质量标准和保护图则的要求。
办理程度核对
-/
def check_ce53811ab09c_26 : Rule := ⟨"历史建筑修缮", .quality, "严格", "遵守国家和地方相关技术规范、质量标准和保护图则的要求"⟩
theorem rule_ce53811ab09c_26 (e : Evidence) :
    review check_ce53811ab09c_26 e = .met ↔ fulfilled check_ce53811ab09c_26 e :=
  met_iff check_ce53811ab09c_26 e
example : tests check_ce53811ab09c_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第七条（节选）　市、县人民政府及其有关部门应当依法制定供水应急预案，
行动合法性核对
-/
def check_150bbff7aa16_7 : Rule := ⟨"市、县人民政府及其有关部门", .lawful, "依法", "制定供水应急预案"⟩
theorem rule_150bbff7aa16_7 (e : Evidence) :
    review check_150bbff7aa16_7 e = .met ↔ fulfilled check_150bbff7aa16_7 e :=
  met_iff check_150bbff7aa16_7 e
example : tests check_150bbff7aa16_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十一条（节选）　城乡供水水源开发应当优先利用地表水，
行动优先性核对
-/
def check_150bbff7aa16_11 : Rule := ⟨"城乡供水水源开发", .priority, "优先", "利用地表水"⟩
theorem rule_150bbff7aa16_11 (e : Evidence) :
    review check_150bbff7aa16_11 e = .met ↔ fulfilled check_150bbff7aa16_11 e :=
  met_iff check_150bbff7aa16_11 e
example : tests check_150bbff7aa16_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十五条（节选）　居民住宅二次供水泵房应当优先设置在室外。
行动优先性核对
-/
def check_150bbff7aa16_15 : Rule := ⟨"居民住宅二次供水泵房", .priority, "优先", "设置在室外"⟩
theorem rule_150bbff7aa16_15 (e : Evidence) :
    review check_150bbff7aa16_15 e = .met ↔ fulfilled check_150bbff7aa16_15 e :=
  met_iff check_150bbff7aa16_15 e
example : tests check_150bbff7aa16_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十八条（节选）　城乡规划的实施应当优先安排基础设施、公共服务设施。
行动优先性核对
-/
def check_759c76a728db_18 : Rule := ⟨"城乡规划的实施", .priority, "优先", "安排基础设施、公共服务设施"⟩
theorem rule_759c76a728db_18 (e : Evidence) :
    review check_759c76a728db_18 e = .met ↔ fulfilled check_759c76a728db_18 e :=
  met_iff check_759c76a728db_18 e
example : tests check_759c76a728db_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十七条（节选）　自然资源和规划主管部门在城市地下空间使用权出让前应当依法确定城市地下空间的规划条件。
行动合法性核对
-/
def check_54790fd5b64a_27 : Rule := ⟨"自然资源和规划主管部门在城市地下空间使用权出让前", .lawful, "依法", "确定城市地下空间的规划条件"⟩
theorem rule_54790fd5b64a_27 (e : Evidence) :
    review check_54790fd5b64a_27 e = .met ↔ fulfilled check_54790fd5b64a_27 e :=
  met_iff check_54790fd5b64a_27 e
example : tests check_54790fd5b64a_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十一条（节选）　建设单位必须按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_8d4a2f4ec2d1_11 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_8d4a2f4ec2d1_11 (e : Evidence) :
    review check_8d4a2f4ec2d1_11 e = .met ↔ fulfilled check_8d4a2f4ec2d1_11 e :=
  met_iff check_8d4a2f4ec2d1_11 e
example : tests check_8d4a2f4ec2d1_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第五条（节选）　养护单位应当按照城市绿地养护标准进行养护。
行动与明示依据核对
-/
def check_5cc5a206a9e2_5 : Rule := ⟨"养护单位", .reference, "按照城市绿地养护标准", "进行养护"⟩
theorem rule_5cc5a206a9e2_5 (e : Evidence) :
    review check_5cc5a206a9e2_5 e = .met ↔ fulfilled check_5cc5a206a9e2_5 e :=
  met_iff check_5cc5a206a9e2_5 e
example : tests check_5cc5a206a9e2_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十五条（节选）　造成损失的，施工方、装修人应当依法承担侵权责任。
行动合法性核对
-/
def check_b363c780c26b_25 : Rule := ⟨"造成损失的，施工方、装修人", .lawful, "依法", "承担侵权责任"⟩
theorem rule_b363c780c26b_25 (e : Evidence) :
    review check_b363c780c26b_25 e = .met ↔ fulfilled check_b363c780c26b_25 e :=
  met_iff check_b363c780c26b_25 e
example : tests check_b363c780c26b_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十一条（节选）　经营快递业务的企业应当依法保障快递从业人员劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、职业发展等方面的合法权益。
行动合法性核对
-/
def check_6d93102ff9e3_41 : Rule := ⟨"经营快递业务的企业", .lawful, "依法", "保障快递从业人员劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、职业发展等方面的合法权益"⟩
theorem rule_6d93102ff9e3_41 (e : Evidence) :
    review check_6d93102ff9e3_41 e = .met ↔ fulfilled check_6d93102ff9e3_41 e :=
  met_iff check_6d93102ff9e3_41 e
example : tests check_6d93102ff9e3_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十三条（节选）　经营快递业务的企业应当依法建立工会组织。
行动合法性核对
-/
def check_6d93102ff9e3_43 : Rule := ⟨"经营快递业务的企业", .lawful, "依法", "建立工会组织"⟩
theorem rule_6d93102ff9e3_43 (e : Evidence) :
    review check_6d93102ff9e3_43 e = .met ↔ fulfilled check_6d93102ff9e3_43 e :=
  met_iff check_6d93102ff9e3_43 e
example : tests check_6d93102ff9e3_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体以及其他组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_ff3fe3fcde9a_8 : Rule := ⟨"国家机关、企业事业单位、人民团体以及其他组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_ff3fe3fcde9a_8 (e : Evidence) :
    review check_ff3fe3fcde9a_8 e = .met ↔ fulfilled check_ff3fe3fcde9a_8 e :=
  met_iff check_ff3fe3fcde9a_8 e
example : tests check_ff3fe3fcde9a_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十二条（节选）　旅游景区应当按照国家、行业标准设置停车场、无障碍设施、医疗、紧急救援、游客中心等配套服务和辅助设施；
行动与明示依据核对
-/
def check_fd78f67ece92_32 : Rule := ⟨"旅游景区", .reference, "按照国家、行业标准", "设置停车场、无障碍设施、医疗、紧急救援、游客中心等配套服务和辅助设施"⟩
theorem rule_fd78f67ece92_32 (e : Evidence) :
    review check_fd78f67ece92_32 e = .met ↔ fulfilled check_fd78f67ece92_32 e :=
  met_iff check_fd78f67ece92_32 e
example : tests check_fd78f67ece92_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第十条（节选）　工会、妇联、共青团应当积极参与献血的动员工作。
办理程度核对
-/
def check_5990905d99be_10 : Rule := ⟨"工会、妇联、共青团", .quality, "积极", "参与献血的动员工作"⟩
theorem rule_5990905d99be_10 (e : Evidence) :
    review check_5990905d99be_10 e = .met ↔ fulfilled check_5990905d99be_10 e :=
  met_iff check_5990905d99be_10 e
example : tests check_5990905d99be_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第五条（节选）　村集体经济组织应当按照规定设置会计科目，
行动与明示依据核对
-/
def check_430f518651dd_5 : Rule := ⟨"村集体经济组织", .reference, "按照规定", "设置会计科目"⟩
theorem rule_430f518651dd_5 (e : Evidence) :
    review check_430f518651dd_5 e = .met ↔ fulfilled check_430f518651dd_5 e :=
  met_iff check_430f518651dd_5 e
example : tests check_430f518651dd_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十二条（节选）　市、县（市）、区、镇人民政府应当按照标准健全完善三级联网联动的农村产权流转交易市场。
行动与明示依据核对
-/
def check_430f518651dd_22 : Rule := ⟨"市、县（市）、区、镇人民政府", .reference, "按照标准", "健全完善三级联网联动的农村产权流转交易市场"⟩
theorem rule_430f518651dd_22 (e : Evidence) :
    review check_430f518651dd_22 e = .met ↔ fulfilled check_430f518651dd_22 e :=
  met_iff check_430f518651dd_22 e
example : tests check_430f518651dd_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第八条（节选）　从事港口危险货物作业的项目建设单位应当依法办理安全条件审查、安全设施设计审查，
行动合法性核对
-/
def check_ce61188afabf_8 : Rule := ⟨"从事港口危险货物作业的项目建设单位", .lawful, "依法", "办理安全条件审查、安全设施设计审查"⟩
theorem rule_ce61188afabf_8 (e : Evidence) :
    review check_ce61188afabf_8 e = .met ↔ fulfilled check_ce61188afabf_8 e :=
  met_iff check_ce61188afabf_8 e
example : tests check_ce61188afabf_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十二条（节选）　市、县（市）、铜山区、贾汪区人民政府及其交通运输等部门应当充分利用物联网、大数据、云计算、现代通讯等信息技术手段，
办理程度核对
-/
def check_ce61188afabf_42 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府及其交通运输等部门", .quality, "充分", "利用物联网、大数据、云计算、现代通讯等信息技术手段"⟩
theorem rule_ce61188afabf_42 (e : Evidence) :
    review check_ce61188afabf_42 e = .met ↔ fulfilled check_ce61188afabf_42 e :=
  met_iff check_ce61188afabf_42 e
example : tests check_ce61188afabf_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十条（节选）　对存在防洪安全隐患、出现黑臭水体、影响断面水质的河湖，应当优先安排整治。
行动优先性核对
-/
def check_1e49854159e3_20 : Rule := ⟨"对存在防洪安全隐患、出现黑臭水体、影响断面水质的河湖，", .priority, "优先", "安排整治"⟩
theorem rule_1e49854159e3_20 (e : Evidence) :
    review check_1e49854159e3_20 e = .met ↔ fulfilled check_1e49854159e3_20 e :=
  met_iff check_1e49854159e3_20 e
example : tests check_1e49854159e3_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十三条（节选）　化工园区、集中区的国家综合性消防救援队、政府专职消防救援队应当按照相关标准配备特种消防车（艇）等装备和器材。
行动与明示依据核对
-/
def check_87418de26d2b_33 : Rule := ⟨"化工园区、集中区的国家综合性消防救援队、政府专职消防救援队", .reference, "按照相关标准", "配备特种消防车（艇）等装备和器材"⟩
theorem rule_87418de26d2b_33 (e : Evidence) :
    review check_87418de26d2b_33 e = .met ↔ fulfilled check_87418de26d2b_33 e :=
  met_iff check_87418de26d2b_33 e
example : tests check_87418de26d2b_33 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十二条（节选）　市和相关县（市、区）人民代表大会常务委员会应当充分发挥各级人大代表作用，
办理程度核对
-/
def check_735915ceab09_52 : Rule := ⟨"市和相关县（市、区）人民代表大会常务委员会", .quality, "充分", "发挥各级人大代表作用"⟩
theorem rule_735915ceab09_52 (e : Evidence) :
    review check_735915ceab09_52 e = .met ↔ fulfilled check_735915ceab09_52 e :=
  met_iff check_735915ceab09_52 e
example : tests check_735915ceab09_52 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第七条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_ccf36245318f_7 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_ccf36245318f_7 (e : Evidence) :
    review check_ccf36245318f_7 e = .met ↔ fulfilled check_ccf36245318f_7 e :=
  met_iff check_ccf36245318f_7 e
example : tests check_ccf36245318f_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十三条（节选）　轨道交通建设用地使用权应当依法予以登记。
行动合法性核对
-/
def check_9394495c249c_13 : Rule := ⟨"轨道交通建设用地使用权", .lawful, "依法", "予以登记"⟩
theorem rule_9394495c249c_13 (e : Evidence) :
    review check_9394495c249c_13 e = .met ↔ fulfilled check_9394495c249c_13 e :=
  met_iff check_9394495c249c_13 e
example : tests check_9394495c249c_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十六条（节选）　轨道交通经营单位应当依法做好施工造成的道路开挖、管线和绿化迁移等的恢复工作。
行动合法性核对
-/
def check_9394495c249c_16 : Rule := ⟨"轨道交通经营单位", .lawful, "依法", "做好施工造成的道路开挖、管线和绿化迁移等的恢复工作"⟩
theorem rule_9394495c249c_16 (e : Evidence) :
    review check_9394495c249c_16 e = .met ↔ fulfilled check_9394495c249c_16 e :=
  met_iff check_9394495c249c_16 e
example : tests check_9394495c249c_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
