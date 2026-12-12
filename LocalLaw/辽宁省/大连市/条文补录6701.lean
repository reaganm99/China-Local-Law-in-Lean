import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十九条（节选）　合作创新区应当建立健全安全发展管理体制，
同一记录办理事项核对
-/
def check_45c98f39f27d_19 : Rule :=
  ⟨"合作创新区应当", false, .actBuildAndImprove, "安全发展管理体制"⟩
theorem rule_45c98f39f27d_19 (e : Evidence) :
    review check_45c98f39f27d_19 e = .matched ↔ backed check_45c98f39f27d_19 e :=
  matched_iff check_45c98f39f27d_19 e
example : tests check_45c98f39f27d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第十九条（节选）　从事旅游观光、宗教活动，举办大型活动，拍摄电影电视节目以及以其他形式利用或者使用不可移动文物，应当遵守不改变文物原状的原则，
同一记录办理事项核对
-/
def check_6d93b3acc809_19 : Rule :=
  ⟨"从事旅游观光、宗教活动，举办大型活动，拍摄电影电视节目以及以其他形式利用或者使用不可移动文物，应当", false, .actObserve, "不改变文物原状的原则"⟩
theorem rule_6d93b3acc809_19 (e : Evidence) :
    review check_6d93b3acc809_19 e = .matched ↔ backed check_6d93b3acc809_19 e :=
  matched_iff check_6d93b3acc809_19 e
example : tests check_6d93b3acc809_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十六条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_36c6976a8d08_46 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_36c6976a8d08_46 (e : Evidence) :
    review check_36c6976a8d08_46 e = .matched ↔ backed check_36c6976a8d08_46 e :=
  matched_iff check_36c6976a8d08_46 e
example : tests check_36c6976a8d08_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十八条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_36c6976a8d08_78 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_36c6976a8d08_78 (e : Evidence) :
    review check_36c6976a8d08_78 e = .matched ↔ backed check_36c6976a8d08_78 e :=
  matched_iff check_36c6976a8d08_78 e
example : tests check_36c6976a8d08_78 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十条（节选）　供热工程所需资金，可以采取供热单位自筹、用户投资、吸收社会资金、利用外资、政府补助等多种方式筹集。
同一记录可选事项核对
-/
def check_374104cb7bb5_10 : Rule :=
  ⟨"供热工程所需资金，可以", true, .actTake, "供热单位自筹、用户投资、吸收社会资金、利用外资、政府补助等多种方式筹集"⟩
theorem rule_374104cb7bb5_10 (e : Evidence) :
    review check_374104cb7bb5_10 e = .matched ↔ backed check_374104cb7bb5_10 e :=
  matched_iff check_374104cb7bb5_10 e
example : tests check_374104cb7bb5_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、分级分类管理、合理利用、社会参与、文脉传承的原则，
同一记录办理事项核对
-/
def check_2028b2c6187d_3 : Rule :=
  ⟨"历史文化名城保护应当", false, .actFollow, "科学规划、严格保护、分级分类管理、合理利用、社会参与、文脉传承的原则"⟩
theorem rule_2028b2c6187d_3 (e : Evidence) :
    review check_2028b2c6187d_3 e = .matched ↔ backed check_2028b2c6187d_3 e :=
  matched_iff check_2028b2c6187d_3 e
example : tests check_2028b2c6187d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四条（节选）　制定和实施国土空间规划，应当遵循山水林田湖草生命共同体理念，
同一记录办理事项核对
-/
def check_a10de80f26eb_4 : Rule :=
  ⟨"制定和实施国土空间规划，应当", false, .actFollow, "山水林田湖草生命共同体理念"⟩
theorem rule_a10de80f26eb_4 (e : Evidence) :
    review check_a10de80f26eb_4 e = .matched ↔ backed check_a10de80f26eb_4 e :=
  matched_iff check_a10de80f26eb_4 e
example : tests check_a10de80f26eb_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十一条（节选）　建设单位或者个人因经济社会发展、产业迭代升级等原因需要在自有存量土地上发展产业进行建设，应当提交建设项目选址论证报告。
同一记录办理事项核对
-/
def check_a10de80f26eb_51 : Rule :=
  ⟨"建设单位或者个人因经济社会发展、产业迭代升级等原因需要在自有存量土地上发展产业进行建设，应当", false, .actSubmit, "建设项目选址论证报告"⟩
theorem rule_a10de80f26eb_51 (e : Evidence) :
    review check_a10de80f26eb_51 e = .matched ↔ backed check_a10de80f26eb_51 e :=
  matched_iff check_a10de80f26eb_51 e
example : tests check_a10de80f26eb_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十三条（节选）　集贸市场和各类摊亭（点）应当设置垃圾容器，
同一记录办理事项核对
-/
def check_48e1b85af5a7_13 : Rule :=
  ⟨"集贸市场和各类摊亭（点）应当", false, .actSetUp, "垃圾容器"⟩
theorem rule_48e1b85af5a7_13 (e : Evidence) :
    review check_48e1b85af5a7_13 e = .matched ↔ backed check_48e1b85af5a7_13 e :=
  matched_iff check_48e1b85af5a7_13 e
example : tests check_48e1b85af5a7_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十一条（节选）　本市应当完善社会力量参与社区服务的激励政策，
同一记录办理事项核对
-/
def check_39094a5725f9_31 : Rule :=
  ⟨"本市应当", false, .actImprove, "社会力量参与社区服务的激励政策"⟩
theorem rule_39094a5725f9_31 (e : Evidence) :
    review check_39094a5725f9_31 e = .matched ↔ backed check_39094a5725f9_31 e :=
  matched_iff check_39094a5725f9_31 e
example : tests check_39094a5725f9_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第七条（节选）　乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等应当明确负责安全生产监督管理的有关工作机构及其职责，
同一记录办理事项核对
-/
def check_a35407d43299_7 : Rule :=
  ⟨"乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等应当", false, .actSpecify, "负责安全生产监督管理的有关工作机构及其职责"⟩
theorem rule_a35407d43299_7 (e : Evidence) :
    review check_a35407d43299_7 e = .matched ↔ backed check_a35407d43299_7 e :=
  matched_iff check_a35407d43299_7 e
example : tests check_a35407d43299_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第三十八条（节选）　生产经营单位制定或者修改有关安全生产的规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_a35407d43299_38 : Rule :=
  ⟨"生产经营单位制定或者修改有关安全生产的规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_a35407d43299_38 (e : Evidence) :
    review check_a35407d43299_38 e = .matched ↔ backed check_a35407d43299_38 e :=
  matched_iff check_a35407d43299_38 e
example : tests check_a35407d43299_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第四条（节选）　发展循环经济应当遵循统筹规划、合理布局，
同一记录办理事项核对
-/
def check_97356cbeecd9_4 : Rule :=
  ⟨"发展循环经济应当", false, .actFollow, "统筹规划、合理布局"⟩
theorem rule_97356cbeecd9_4 (e : Evidence) :
    review check_97356cbeecd9_4 e = .matched ↔ backed check_97356cbeecd9_4 e :=
  matched_iff check_97356cbeecd9_4 e
example : tests check_97356cbeecd9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第五条（节选）　志愿服务应当遵循自愿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_674908747713_5 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、平等、诚信、合法的原则"⟩
theorem rule_674908747713_5 (e : Evidence) :
    review check_674908747713_5 e = .matched ↔ backed check_674908747713_5 e :=
  matched_iff check_674908747713_5 e
example : tests check_674908747713_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第九条（节选）　督学应当接受政治理论、教育法律法规、教育理论和业务以及教育管理、教育督导、教育评估等方面的培训。
同一记录办理事项核对
-/
def check_d7e5847b1a5c_9 : Rule :=
  ⟨"督学应当", false, .actUndergo, "政治理论、教育法律法规、教育理论和业务以及教育管理、教育督导、教育评估等方面的培训"⟩
theorem rule_d7e5847b1a5c_9 (e : Evidence) :
    review check_d7e5847b1a5c_9 e = .matched ↔ backed check_d7e5847b1a5c_9 e :=
  matched_iff check_d7e5847b1a5c_9 e
example : tests check_d7e5847b1a5c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则，
同一记录办理事项核对
-/
def check_32261f92ae51_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则"⟩
theorem rule_32261f92ae51_3 (e : Evidence) :
    review check_32261f92ae51_3 e = .matched ↔ backed check_32261f92ae51_3 e :=
  matched_iff check_32261f92ae51_3 e
example : tests check_32261f92ae51_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十七条（节选）　全市应当设立统一的投诉举报平台，
同一记录办理事项核对
-/
def check_32261f92ae51_37 : Rule :=
  ⟨"全市应当", false, .actCreate, "统一的投诉举报平台"⟩
theorem rule_32261f92ae51_37 (e : Evidence) :
    review check_32261f92ae51_37 e = .matched ↔ backed check_32261f92ae51_37 e :=
  matched_iff check_32261f92ae51_37 e
example : tests check_32261f92ae51_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二十四条（节选）　旅游者应当遵守社会公共秩序和社会公德，
同一记录办理事项核对
-/
def check_fbac4d2b03b2_24 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "社会公共秩序和社会公德"⟩
theorem rule_fbac4d2b03b2_24 (e : Evidence) :
    review check_fbac4d2b03b2_24 e = .matched ↔ backed check_fbac4d2b03b2_24 e :=
  matched_iff check_fbac4d2b03b2_24 e
example : tests check_fbac4d2b03b2_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第二十一条（节选）　对符合市政府有关部门规定条件的居家安养残疾人，可以发放一定数额的居家看护补助。
同一记录可选事项核对
-/
def check_074fdcd7c4ad_21 : Rule :=
  ⟨"对符合市政府有关部门规定条件的居家安养残疾人，可以", true, .actDistribute, "一定数额的居家看护补助"⟩
theorem rule_074fdcd7c4ad_21 (e : Evidence) :
    review check_074fdcd7c4ad_21 e = .matched ↔ backed check_074fdcd7c4ad_21 e :=
  matched_iff check_074fdcd7c4ad_21 e
example : tests check_074fdcd7c4ad_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四条（节选）　水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。
同一记录办理事项核对
-/
def check_fe93f5db987d_4 : Rule :=
  ⟨"水土保持工作应当", false, .actFollow, "预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针"⟩
theorem rule_fe93f5db987d_4 (e : Evidence) :
    review check_fe93f5db987d_4 e = .matched ↔ backed check_fe93f5db987d_4 e :=
  matched_iff check_fe93f5db987d_4 e
example : tests check_fe93f5db987d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十四条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_fe93f5db987d_24 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_fe93f5db987d_24 (e : Evidence) :
    review check_fe93f5db987d_24 e = .matched ↔ backed check_fe93f5db987d_24 e :=
  matched_iff check_fe93f5db987d_24 e
example : tests check_fe93f5db987d_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第十三条（节选）　公民因实施见义勇为行为产生诉讼的，可以申请法律援助，
同一记录可选事项核对
-/
def check_ba7f9f4980ba_13 : Rule :=
  ⟨"公民因实施见义勇为行为产生诉讼的，可以", true, .actApplyFor, "法律援助"⟩
theorem rule_ba7f9f4980ba_13 (e : Evidence) :
    review check_ba7f9f4980ba_13 e = .matched ↔ backed check_ba7f9f4980ba_13 e :=
  matched_iff check_ba7f9f4980ba_13 e
example : tests check_ba7f9f4980ba_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第六条（节选）　编制海洋功能区划，应当遵循《中华人民共和国海域使用管理法》规定的原则，
同一记录办理事项核对
-/
def check_b0d9c219fc9c_6 : Rule :=
  ⟨"编制海洋功能区划，应当", false, .actFollow, "《中华人民共和国海域使用管理法》规定的原则"⟩
theorem rule_b0d9c219fc9c_6 (e : Evidence) :
    review check_b0d9c219fc9c_6 e = .matched ↔ backed check_b0d9c219fc9c_6 e :=
  matched_iff check_b0d9c219fc9c_6 e
example : tests check_b0d9c219fc9c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十八条（节选）　土壤污染责任人无法认定的，土地使用权人应当实施土壤污染风险管控和修复。
同一记录办理事项核对
-/
def check_320925f3caed_48 : Rule :=
  ⟨"土壤污染责任人无法认定的，土地使用权人应当", false, .actApply, "土壤污染风险管控和修复"⟩
theorem rule_320925f3caed_48 (e : Evidence) :
    review check_320925f3caed_48 e = .matched ↔ backed check_320925f3caed_48 e :=
  matched_iff check_320925f3caed_48 e
example : tests check_320925f3caed_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十二条（节选）　利用风景名胜资源从事经营活动的单位和个人，应当缴纳风景名胜资源有偿使用费。
同一记录办理事项核对
-/
def check_5dda7c4c56ac_22 : Rule :=
  ⟨"利用风景名胜资源从事经营活动的单位和个人，应当", false, .actPay, "风景名胜资源有偿使用费"⟩
theorem rule_5dda7c4c56ac_22 (e : Evidence) :
    review check_5dda7c4c56ac_22 e = .matched ↔ backed check_5dda7c4c56ac_22 e :=
  matched_iff check_5dda7c4c56ac_22 e
example : tests check_5dda7c4c56ac_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第三条（节选）　度假区的开发建设应当遵循生态文明理念，
同一记录办理事项核对
-/
def check_457948a6f076_3 : Rule :=
  ⟨"度假区的开发建设应当", false, .actFollow, "生态文明理念"⟩
theorem rule_457948a6f076_3 (e : Evidence) :
    review check_457948a6f076_3 e = .matched ↔ backed check_457948a6f076_3 e :=
  matched_iff check_457948a6f076_3 e
example : tests check_457948a6f076_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
