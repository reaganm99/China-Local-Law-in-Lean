import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十七条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_90be3d8a3bbb_17 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_90be3d8a3bbb_17 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_17 f = .opposed ↔ Opposed check_90be3d8a3bbb_17 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十六条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_90be3d8a3bbb_26 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_90be3d8a3bbb_26 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_26 f = .opposed ↔ Opposed check_90be3d8a3bbb_26 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_90be3d8a3bbb_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_90be3d8a3bbb_37 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_37 f = .opposed ↔ Opposed check_90be3d8a3bbb_37 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见和工作委员会的审查意见没有采纳的，应当向有关的专门委员会和工作委员会反馈。
条件义务
-/
def check_90be3d8a3bbb_44 : Clause := .duty "对有关的专门委员会的审议意见和工作委员会的审查意见没有采纳的" "" "向有关的专门委员会和工作委员会反馈"
theorem rule_90be3d8a3bbb_44 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_44 f = .opposed ↔ Opposed check_90be3d8a3bbb_44 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十五条（节选）　法制委员会与专门委员会之间对法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_90be3d8a3bbb_45 : Clause := .duty "法制委员会与专门委员会之间对法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_90be3d8a3bbb_45 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_45 f = .opposed ↔ Opposed check_90be3d8a3bbb_45 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定或者修改的地方性法规实施满一年的，市人民政府应当向常务委员会书面报告法规执行情况。
条件义务
-/
def check_90be3d8a3bbb_61 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的地方性法规实施满一年的" "市人民政府" "向常务委员会书面报告法规执行情况"
theorem rule_90be3d8a3bbb_61 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_61 f = .opposed ↔ Opposed check_90be3d8a3bbb_61 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十七条（节选）　市人民政府及有关部门未能在规定期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_90be3d8a3bbb_67 : Clause := .duty "市人民政府及有关部门未能在规定期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_90be3d8a3bbb_67 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_67 f = .opposed ↔ Opposed check_90be3d8a3bbb_67 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_90be3d8a3bbb_70 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_90be3d8a3bbb_70 (f : Key → Fact) :
    evaluate check_90be3d8a3bbb_70 f = .opposed ↔ Opposed check_90be3d8a3bbb_70 f :=
  opposed_iff _ _
example : probes check_90be3d8a3bbb_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十四条（节选）　建筑物、构筑物外立面破损、污秽影响市容市貌的，其环境卫生责任人应当及时整修、清洗。
条件义务
-/
def check_a084b2183d8e_14 : Clause := .duty "建筑物、构筑物外立面破损、污秽影响市容市貌的" "其环境卫生责任人" "及时整修、清洗"
theorem rule_a084b2183d8e_14 (f : Key → Fact) :
    evaluate check_a084b2183d8e_14 f = .opposed ↔ Opposed check_a084b2183d8e_14 f :=
  opposed_iff _ _
example : probes check_a084b2183d8e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十条（节选）　开发建设单位应当按照规划方案配套建设环境卫生设施，并与主体工程同时设计、同时施工、同时验收并交付使用。
并列义务
-/
def check_a084b2183d8e_30 : Clause := .both "开发建设单位" "按照规划方案配套建设环境卫生设施" "与主体工程同时设计、同时施工、同时验收并交付使用"
theorem rule_a084b2183d8e_30 (f : Key → Fact) :
    evaluate check_a084b2183d8e_30 f = .opposed ↔ Opposed check_a084b2183d8e_30 f :=
  opposed_iff _ _
example : probes check_a084b2183d8e_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十七条（节选）　不听劝阻的，应当及时报告辖区派出所、城市管理综合执法部门、消防救援等有关管理部门依法处理。
条件义务
-/
def check_8f469c6285a3_27 : Clause := .duty "不听劝阻的" "" "及时报告辖区派出所、城市管理综合执法部门、消防救援等有关管理部门依法处理"
theorem rule_8f469c6285a3_27 (f : Key → Fact) :
    evaluate check_8f469c6285a3_27 f = .opposed ↔ Opposed check_8f469c6285a3_27 f :=
  opposed_iff _ _
example : probes check_8f469c6285a3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第九条（节选）　市、县（市）人民政府应当组织城乡规划行政主管部门和城市绿化行政主管部门共同编制本行政区域内的城市绿地系统规划，并纳入国土空间总体规划。
并列义务
-/
def check_ef3f9f89286a_9 : Clause := .both "市、县（市）人民政府" "组织城乡规划行政主管部门和城市绿化行政主管部门共同编制本行政区域内的城市绿地系统规划" "纳入国土空间总体规划"
theorem rule_ef3f9f89286a_9 (f : Key → Fact) :
    evaluate check_ef3f9f89286a_9 f = .opposed ↔ Opposed check_ef3f9f89286a_9 f :=
  opposed_iff _ _
example : probes check_ef3f9f89286a_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十条（节选）　确需调整城市绿地系统规划和城市绿线致使规划绿地减少的，应当在相应位置足量补充。
条件义务
-/
def check_ef3f9f89286a_10 : Clause := .duty "确需调整城市绿地系统规划和城市绿线致使规划绿地减少的" "" "在相应位置足量补充"
theorem rule_ef3f9f89286a_10 (f : Key → Fact) :
    evaluate check_ef3f9f89286a_10 f = .opposed ↔ Opposed check_ef3f9f89286a_10 f :=
  opposed_iff _ _
example : probes check_ef3f9f89286a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第九条（节选）　影响消防、避险、燃气、电梯及其他共用设施设备使用的，不得划分为不同的物业管理区域。
条件禁止
-/
def check_1e496df3e292_9 : Clause := .ban "影响消防、避险、燃气、电梯及其他共用设施设备使用的" "" "划分为不同的物业管理区域"
theorem rule_1e496df3e292_9 (f : Key → Fact) :
    evaluate check_1e496df3e292_9 f = .opposed ↔ Opposed check_1e496df3e292_9 f :=
  opposed_iff _ _
example : probes check_1e496df3e292_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十条（节选）　既有建筑申请加装电梯且符合相关法律、法规规定的，相关部门应当依法予以办理批准手续。
条件义务
-/
def check_f9bdb0fbea7b_10 : Clause := .duty "既有建筑申请加装电梯且符合相关法律、法规规定的" "相关部门" "依法予以办理批准手续"
theorem rule_f9bdb0fbea7b_10 (f : Key → Fact) :
    evaluate check_f9bdb0fbea7b_10 f = .opposed ↔ Opposed check_f9bdb0fbea7b_10 f :=
  opposed_iff _ _
example : probes check_f9bdb0fbea7b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十五条（节选）　对电梯轿厢进行装修可能影响电梯使用安全的，应当在电梯制造单位的指导下进行。
条件义务
-/
def check_f9bdb0fbea7b_15 : Clause := .duty "对电梯轿厢进行装修可能影响电梯使用安全的" "" "在电梯制造单位的指导下进行"
theorem rule_f9bdb0fbea7b_15 (f : Key → Fact) :
    evaluate check_f9bdb0fbea7b_15 f = .opposed ↔ Opposed check_f9bdb0fbea7b_15 f :=
  opposed_iff _ _
example : probes check_f9bdb0fbea7b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
