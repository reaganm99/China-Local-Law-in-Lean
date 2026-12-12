import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十一条（节选）　对列入常务委员会会议议程的议案，提议案的机关或者提案人应当提供有关资料。
同一记录办理事项核对
-/
def check_9873515ea450_21 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关或者提案人应当", false, .actSupply, "有关资料"⟩
theorem rule_9873515ea450_21 (e : Evidence) :
    review check_9873515ea450_21 e = .matched ↔ backed check_9873515ea450_21 e :=
  matched_iff check_9873515ea450_21 e
example : tests check_9873515ea450_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十四条（节选）　市人民代表大会，可以组织关于特定问题的调查委员会。
同一记录可选事项核对
-/
def check_ba56b5dabdff_64 : Rule :=
  ⟨"市人民代表大会，可以", true, .actOrganize, "关于特定问题的调查委员会"⟩
theorem rule_ba56b5dabdff_64 (e : Evidence) :
    review check_ba56b5dabdff_64 e = .matched ↔ backed check_ba56b5dabdff_64 e :=
  matched_iff check_ba56b5dabdff_64 e
example : tests check_ba56b5dabdff_64 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十一条（节选）　验收合格、具备正常运行功能的，建设单位应当组织建管交接，
同一记录办理事项核对
-/
def check_7b8391d0e3f8_11 : Rule :=
  ⟨"验收合格、具备正常运行功能的，建设单位应当", false, .actOrganize, "建管交接"⟩
theorem rule_7b8391d0e3f8_11 (e : Evidence) :
    review check_7b8391d0e3f8_11 e = .matched ↔ backed check_7b8391d0e3f8_11 e :=
  matched_iff check_7b8391d0e3f8_11 e
example : tests check_7b8391d0e3f8_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十条（节选）　市、县（市）人民政府应当编制公共体育设施建设专项规划，
同一记录办理事项核对
-/
def check_a12901c45cbf_10 : Rule :=
  ⟨"市、县（市）人民政府应当", false, .actPrepare, "公共体育设施建设专项规划"⟩
theorem rule_a12901c45cbf_10 (e : Evidence) :
    review check_a12901c45cbf_10 e = .matched ↔ backed check_a12901c45cbf_10 e :=
  matched_iff check_a12901c45cbf_10 e
example : tests check_a12901c45cbf_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十七条（节选）　公众参加全民健身活动，应当遵守健身活动场所的规定，
同一记录办理事项核对
-/
def check_a12901c45cbf_27 : Rule :=
  ⟨"公众参加全民健身活动，应当", false, .actObserve, "健身活动场所的规定"⟩
theorem rule_a12901c45cbf_27 (e : Evidence) :
    review check_a12901c45cbf_27 e = .matched ↔ backed check_a12901c45cbf_27 e :=
  matched_iff check_a12901c45cbf_27 e
example : tests check_a12901c45cbf_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十七条（节选）　推广农业技术应当制定农业技术推广项目，
同一记录办理事项核对
-/
def check_f2cfa542b52f_17 : Rule :=
  ⟨"推广农业技术应当", false, .actMake, "农业技术推广项目"⟩
theorem rule_f2cfa542b52f_17 (e : Evidence) :
    review check_f2cfa542b52f_17 e = .matched ↔ backed check_f2cfa542b52f_17 e :=
  matched_iff check_f2cfa542b52f_17 e
example : tests check_f2cfa542b52f_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十一条（节选）　销售农业机械的单位和个人，应当执行进货检查验收制度，
同一记录办理事项核对
-/
def check_9a302beea501_11 : Rule :=
  ⟨"销售农业机械的单位和个人，应当", false, .actExecute, "进货检查验收制度"⟩
theorem rule_9a302beea501_11 (e : Evidence) :
    review check_9a302beea501_11 e = .matched ↔ backed check_9a302beea501_11 e :=
  matched_iff check_9a302beea501_11 e
example : tests check_9a302beea501_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十条（节选）　畜禽养殖场应当设置污染物处理设施，
同一记录办理事项核对
-/
def check_b66879de6dcf_30 : Rule :=
  ⟨"畜禽养殖场应当", false, .actSetUp, "污染物处理设施"⟩
theorem rule_b66879de6dcf_30 (e : Evidence) :
    review check_b66879de6dcf_30 e = .matched ↔ backed check_b66879de6dcf_30 e :=
  matched_iff check_b66879de6dcf_30 e
example : tests check_b66879de6dcf_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十一条（节选）　专门委员会审议法规案，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_3808b0159140_31 : Rule :=
  ⟨"专门委员会审议法规案，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_3808b0159140_31 (e : Evidence) :
    review check_3808b0159140_31 e = .matched ↔ backed check_3808b0159140_31 e :=
  matched_iff check_3808b0159140_31 e
example : tests check_3808b0159140_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十五条（节选）　社区综合服务设施应当设置服务大厅和多种功能室，
同一记录办理事项核对
-/
def check_913c11d90d70_15 : Rule :=
  ⟨"社区综合服务设施应当", false, .actSetUp, "服务大厅和多种功能室"⟩
theorem rule_913c11d90d70_15 (e : Evidence) :
    review check_913c11d90d70_15 e = .matched ↔ backed check_913c11d90d70_15 e :=
  matched_iff check_913c11d90d70_15 e
example : tests check_913c11d90d70_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五十一条（节选）　分期建设的工程项目，建设单位应当提供分期建设计划，
同一记录办理事项核对
-/
def check_5152916e18a2_51 : Rule :=
  ⟨"分期建设的工程项目，建设单位应当", false, .actSupply, "分期建设计划"⟩
theorem rule_5152916e18a2_51 (e : Evidence) :
    review check_5152916e18a2_51 e = .matched ↔ backed check_5152916e18a2_51 e :=
  matched_iff check_5152916e18a2_51 e
example : tests check_5152916e18a2_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第五条（节选）　市、县（市）、双阳区、九台区建设主管部门应当设置城建档案管理机构，
同一记录办理事项核对
-/
def check_36271675561a_5 : Rule :=
  ⟨"市、县（市）、双阳区、九台区建设主管部门应当", false, .actSetUp, "城建档案管理机构"⟩
theorem rule_36271675561a_5 (e : Evidence) :
    review check_36271675561a_5 e = .matched ↔ backed check_36271675561a_5 e :=
  matched_iff check_36271675561a_5 e
example : tests check_36271675561a_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十条（节选）　市、县（市）、双阳区、九台区人民政府应当组织相关单位，
同一记录办理事项核对
-/
def check_36271675561a_20 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府应当", false, .actOrganize, "相关单位"⟩
theorem rule_36271675561a_20 (e : Evidence) :
    review check_36271675561a_20 e = .matched ↔ backed check_36271675561a_20 e :=
  matched_iff check_36271675561a_20 e
example : tests check_36271675561a_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第八条（节选）　本市制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_9f45e7c83c59_8 : Rule :=
  ⟨"本市制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_9f45e7c83c59_8 (e : Evidence) :
    review check_9f45e7c83c59_8 e = .matched ↔ backed check_9f45e7c83c59_8 e :=
  matched_iff check_9f45e7c83c59_8 e
example : tests check_9f45e7c83c59_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第七条（节选）　市政设施建设应当落实海绵城市建设、发展装配式建筑等国家和省相关要求，
同一记录办理事项核对
-/
def check_232aed0c9b24_7 : Rule :=
  ⟨"市政设施建设应当", false, .actImplement, "海绵城市建设、发展装配式建筑等国家和省相关要求"⟩
theorem rule_232aed0c9b24_7 (e : Evidence) :
    review check_232aed0c9b24_7 e = .matched ↔ backed check_232aed0c9b24_7 e :=
  matched_iff check_232aed0c9b24_7 e
example : tests check_232aed0c9b24_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第四十一条（节选）　经依法登记的房屋抵押权因主债权转让而转让的，主债权的转让人和受让人应当申请抵押权转移登记，
同一记录办理事项核对
-/
def check_d00e61dcbfa1_41 : Rule :=
  ⟨"经依法登记的房屋抵押权因主债权转让而转让的，主债权的转让人和受让人应当", false, .actApplyFor, "抵押权转移登记"⟩
theorem rule_d00e61dcbfa1_41 (e : Evidence) :
    review check_d00e61dcbfa1_41 e = .matched ↔ backed check_d00e61dcbfa1_41 e :=
  matched_iff check_d00e61dcbfa1_41 e
example : tests check_d00e61dcbfa1_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第四条（节选）　停车场的规划、建设、使用和管理应当遵循科学规划、分类施策，
同一记录办理事项核对
-/
def check_a13915b9f595_4 : Rule :=
  ⟨"停车场的规划、建设、使用和管理应当", false, .actFollow, "科学规划、分类施策"⟩
theorem rule_a13915b9f595_4 (e : Evidence) :
    review check_a13915b9f595_4 e = .matched ↔ backed check_a13915b9f595_4 e :=
  matched_iff check_a13915b9f595_4 e
example : tests check_a13915b9f595_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十五条（节选）　在森林防火戒严期内林区禁止一切野外用火，进入林区人员应当办理《入山证》。
同一记录办理事项核对
-/
def check_08b28a7c83e7_15 : Rule :=
  ⟨"在森林防火戒严期内林区禁止一切野外用火，进入林区人员应当", false, .actProcess, "《入山证》"⟩
theorem rule_08b28a7c83e7_15 (e : Evidence) :
    review check_08b28a7c83e7_15 e = .matched ↔ backed check_08b28a7c83e7_15 e :=
  matched_iff check_08b28a7c83e7_15 e
example : tests check_08b28a7c83e7_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第四条（节选）　市、县（市）彩票公益金的本级使用部分，每年应当安排一定的比例用于发展残疾人事业。
同一记录办理事项核对
-/
def check_173809891173_4 : Rule :=
  ⟨"市、县（市）彩票公益金的本级使用部分，每年应当", false, .actArrange, "一定的比例用于发展残疾人事业"⟩
theorem rule_173809891173_4 (e : Evidence) :
    review check_173809891173_4 e = .matched ↔ backed check_173809891173_4 e :=
  matched_iff check_173809891173_4 e
example : tests check_173809891173_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十九条（节选）　在采矿区应当采取保护植被等措施，
同一记录办理事项核对
-/
def check_1bdda1a1df97_19 : Rule :=
  ⟨"在采矿区应当", false, .actTake, "保护植被等措施"⟩
theorem rule_1bdda1a1df97_19 (e : Evidence) :
    review check_1bdda1a1df97_19 e = .matched ↔ backed check_1bdda1a1df97_19 e :=
  matched_iff check_1bdda1a1df97_19 e
example : tests check_1bdda1a1df97_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十七条（节选）　国家机关、国有企事业单位和使用财政资金的其他组织应当实施绿色办公，
同一记录办理事项核对
-/
def check_37a5d2476fb6_37 : Rule :=
  ⟨"国家机关、国有企事业单位和使用财政资金的其他组织应当", false, .actApply, "绿色办公"⟩
theorem rule_37a5d2476fb6_37 (e : Evidence) :
    review check_37a5d2476fb6_37 e = .matched ↔ backed check_37a5d2476fb6_37 e :=
  matched_iff check_37a5d2476fb6_37 e
example : tests check_37a5d2476fb6_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当开展急救知识的公益宣传。
同一记录办理事项核对
-/
def check_ce4d30c74586_9 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体应当", false, .actCarryOut, "急救知识的公益宣传"⟩
theorem rule_ce4d30c74586_9 (e : Evidence) :
    review check_ce4d30c74586_9 e = .matched ↔ backed check_ce4d30c74586_9 e :=
  matched_iff check_ce4d30c74586_9 e
example : tests check_ce4d30c74586_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十条（节选）　计划用水户应当建立健全用水原始记录和统计台账，
同一记录办理事项核对
-/
def check_3cc866b87cd9_20 : Rule :=
  ⟨"计划用水户应当", false, .actBuildAndImprove, "用水原始记录和统计台账"⟩
theorem rule_3cc866b87cd9_20 (e : Evidence) :
    review check_3cc866b87cd9_20 e = .matched ↔ backed check_3cc866b87cd9_20 e :=
  matched_iff check_3cc866b87cd9_20 e
example : tests check_3cc866b87cd9_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十一条（节选）　重点用能单位应当安排资金用于本单位的节能技术改造，
同一记录办理事项核对
-/
def check_a3affde58831_11 : Rule :=
  ⟨"重点用能单位应当", false, .actArrange, "资金用于本单位的节能技术改造"⟩
theorem rule_a3affde58831_11 (e : Evidence) :
    review check_a3affde58831_11 e = .matched ↔ backed check_a3affde58831_11 e :=
  matched_iff check_a3affde58831_11 e
example : tests check_a3affde58831_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十五条（节选）　街道办事处应当实施网格化管理，
同一记录办理事项核对
-/
def check_f05c7bb461dc_25 : Rule :=
  ⟨"街道办事处应当", false, .actApply, "网格化管理"⟩
theorem rule_f05c7bb461dc_25 (e : Evidence) :
    review check_f05c7bb461dc_25 e = .matched ↔ backed check_f05c7bb461dc_25 e :=
  matched_iff check_f05c7bb461dc_25 e
example : tests check_f05c7bb461dc_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第九条（节选）　市人大财经委员会对预算初步方案进行初步审查时，市人大有关专门委员会组成人员参加，也可以邀请市人大代表和有关专家参加。
同一记录可选事项核对
-/
def check_977e3322a93b_9 : Rule :=
  ⟨"市人大财经委员会对预算初步方案进行初步审查时，市人大有关专门委员会组成人员参加，也可以", true, .actInvite, "市人大代表和有关专家参加"⟩
theorem rule_977e3322a93b_9 (e : Evidence) :
    review check_977e3322a93b_9 e = .matched ↔ backed check_977e3322a93b_9 e :=
  matched_iff check_977e3322a93b_9 e
example : tests check_977e3322a93b_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
