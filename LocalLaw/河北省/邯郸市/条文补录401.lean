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

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二十五条（节选）　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当及时通知动物卫生监督机构。
条件义务
-/
def check_4695495632b4_25 : Clause := .duty "任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的" "" "及时通知动物卫生监督机构"
theorem rule_4695495632b4_25 (f : Key → Fact) :
    evaluate check_4695495632b4_25 f = .opposed ↔ Opposed check_4695495632b4_25 f :=
  opposed_iff _ _
example : probes check_4695495632b4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二十九条（节选）　携带犬只乘坐小型出租汽车的，应当经出租车驾驶员同意。
条件义务
-/
def check_4695495632b4_29 : Clause := .duty "携带犬只乘坐小型出租汽车的" "" "经出租车驾驶员同意"
theorem rule_4695495632b4_29 (f : Key → Fact) :
    evaluate check_4695495632b4_29 f = .opposed ↔ Opposed check_4695495632b4_29 f :=
  opposed_iff _ _
example : probes check_4695495632b4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十二条（节选）　保护责任人不具备维护和修缮能力的，市、县级人民政府应当采取维护、修缮等保护措施。
条件义务
-/
def check_35a9ae37604f_32 : Clause := .duty "保护责任人不具备维护和修缮能力的" "市、县级人民政府" "采取维护、修缮等保护措施"
theorem rule_35a9ae37604f_32 (f : Key → Fact) :
    evaluate check_35a9ae37604f_32 f = .opposed ↔ Opposed check_35a9ae37604f_32 f :=
  opposed_iff _ _
example : probes check_35a9ae37604f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十五条（节选）　市、县级人民政府应当优先安排建设和完善历史文化名城、名镇、名村和传统村落的道路、通信、水电气热、地下管网等基础设施和公共服务设施，并与其整体风貌相协调。
并列义务
-/
def check_35a9ae37604f_35 : Clause := .both "市、县级人民政府" "优先安排建设和完善历史文化名城、名镇、名村和传统村落的道路、通信、水电气热、地下管网等基础设施和公共服务设施" "与其整体风貌相协调"
theorem rule_35a9ae37604f_35 (f : Key → Fact) :
    evaluate check_35a9ae37604f_35 f = .opposed ↔ Opposed check_35a9ae37604f_35 f :=
  opposed_iff _ _
example : probes check_35a9ae37604f_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十六条（节选）　现居住在历史文化名村和传统村落核心保护范围内的村民经批准易地建造住宅的，村民委员会或者农村集体经济组织应当依法与其就原宅基地上的建筑处置达成协议。
条件义务
-/
def check_35a9ae37604f_36 : Clause := .duty "现居住在历史文化名村和传统村落核心保护范围内的村民经批准易地建造住宅的" "村民委员会或者农村集体经济组织" "依法与其就原宅基地上的建筑处置达成协议"
theorem rule_35a9ae37604f_36 (f : Key → Fact) :
    evaluate check_35a9ae37604f_36 f = .opposed ↔ Opposed check_35a9ae37604f_36 f :=
  opposed_iff _ _
example : probes check_35a9ae37604f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_578ea3df8164_10 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_578ea3df8164_10 (f : Key → Fact) :
    evaluate check_578ea3df8164_10 f = .opposed ↔ Opposed check_578ea3df8164_10 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十九条（节选）　有关部门和单位对规章内容有不同意见的，市司法行政机关应当进行协调。
条件义务
-/
def check_578ea3df8164_49 : Clause := .duty "有关部门和单位对规章内容有不同意见的" "市司法行政机关" "进行协调"
theorem rule_578ea3df8164_49 (f : Key → Fact) :
    evaluate check_578ea3df8164_49 f = .opposed ↔ Opposed check_578ea3df8164_49 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十一条（节选）　规章草案需要向有关机关报告的，应当在审议前按照规定履行报告程序。
条件义务
-/
def check_578ea3df8164_51 : Clause := .duty "规章草案需要向有关机关报告的" "" "在审议前按照规定履行报告程序"
theorem rule_578ea3df8164_51 (f : Key → Fact) :
    evaluate check_578ea3df8164_51 f = .opposed ↔ Opposed check_578ea3df8164_51 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十九条（节选）　市、县（市）、镇人民政府应当依法制定近期建设规划，并报总体规划的审批机关备案。
并列义务
-/
def check_9bed9089730c_19 : Clause := .both "市、县（市）、镇人民政府" "依法制定近期建设规划" "报总体规划的审批机关备案"
theorem rule_9bed9089730c_19 (f : Key → Fact) :
    evaluate check_9bed9089730c_19 f = .opposed ↔ Opposed check_9bed9089730c_19 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十二条（节选）　需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_9bed9089730c_22 : Clause := .duty "需要建设单位编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_9bed9089730c_22 (f : Key → Fact) :
    evaluate check_9bed9089730c_22 f = .opposed ↔ Opposed check_9bed9089730c_22 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十七条（节选）　建设单位在取得建设用地规划许可证之日起一年内未取得建设用地批准文件的，应当在期限届满三十日前申请延期。
条件义务
-/
def check_9bed9089730c_27 : Clause := .duty "建设单位在取得建设用地规划许可证之日起一年内未取得建设用地批准文件的" "" "在期限届满三十日前申请延期"
theorem rule_9bed9089730c_27 (f : Key → Fact) :
    evaluate check_9bed9089730c_27 f = .opposed ↔ Opposed check_9bed9089730c_27 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十二条（节选）　改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的，建设单位应当向市、县（市）城乡规划主管部门重新申请建设用地规划许可证。
条件义务
-/
def check_9bed9089730c_32 : Clause := .duty "改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的" "建设单位" "向市、县（市）城乡规划主管部门重新申请建设用地规划许可证"
theorem rule_9bed9089730c_32 (f : Key → Fact) :
    evaluate check_9bed9089730c_32 f = .opposed ↔ Opposed check_9bed9089730c_32 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第三十九条（节选）　村民在取得乡村建设规划许可证之日起一年内未进行建设的，应当在限期届满三十日前申请延期。
条件义务
-/
def check_9bed9089730c_39 : Clause := .duty "村民在取得乡村建设规划许可证之日起一年内未进行建设的" "" "在限期届满三十日前申请延期"
theorem rule_9bed9089730c_39 (f : Key → Fact) :
    evaluate check_9bed9089730c_39 f = .opposed ↔ Opposed check_9bed9089730c_39 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十二条（节选）　确需延期使用的，应当在有效期届满三十日前向发证机关申请延期。
条件义务
-/
def check_9bed9089730c_42 : Clause := .duty "确需延期使用的" "" "在有效期届满三十日前向发证机关申请延期"
theorem rule_9bed9089730c_42 (f : Key → Fact) :
    evaluate check_9bed9089730c_42 f = .opposed ↔ Opposed check_9bed9089730c_42 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十五条（节选）　与地面建设工程同时开发利用地下空间的，应当与地面建设工程一并办理规划审批手续。
条件义务
-/
def check_9bed9089730c_45 : Clause := .duty "与地面建设工程同时开发利用地下空间的" "" "与地面建设工程一并办理规划审批手续"
theorem rule_9bed9089730c_45 (f : Key → Fact) :
    evaluate check_9bed9089730c_45 f = .opposed ↔ Opposed check_9bed9089730c_45 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十条（节选）　用途不符的，不得核发相关证件。
条件禁止
-/
def check_9bed9089730c_60 : Clause := .ban "用途不符的" "" "核发相关证件"
theorem rule_9bed9089730c_60 (f : Key → Fact) :
    evaluate check_9bed9089730c_60 f = .opposed ↔ Opposed check_9bed9089730c_60 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_60 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十一条（节选）　位于城市重要地块的建筑物、构筑物和城乡规划主管部门在审批时对建筑物、构筑物的外立面造型、色彩和灯饰、户外广告、牌匾的设置等有明确规划要求的，任何单位或者个人不得擅自变更。
条件禁止
-/
def check_9bed9089730c_61 : Clause := .ban "位于城市重要地块的建筑物、构筑物和城乡规划主管部门在审批时对建筑物、构筑物的外立面造型、色彩和灯饰、户外广告、牌匾的设置等有明确规划要求的" "任何单位或者个人" "擅自变更"
theorem rule_9bed9089730c_61 (f : Key → Fact) :
    evaluate check_9bed9089730c_61 f = .opposed ↔ Opposed check_9bed9089730c_61 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_61 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十四条（节选）　经检查不合格的，应当责令改正。
条件义务
-/
def check_9bed9089730c_64 : Clause := .duty "经检查不合格的" "" "责令改正"
theorem rule_9bed9089730c_64 (f : Key → Fact) :
    evaluate check_9bed9089730c_64 f = .opposed ↔ Opposed check_9bed9089730c_64 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十七条（节选）　有关部门应当及时组织核查、处理，并为举报人、控告人保密。
并列义务
-/
def check_9bed9089730c_67 : Clause := .both "有关部门" "及时组织核查、处理" "为举报人、控告人保密"
theorem rule_9bed9089730c_67 (f : Key → Fact) :
    evaluate check_9bed9089730c_67 f = .opposed ↔ Opposed check_9bed9089730c_67 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十八条（节选）　热源单位、供热单位擅自停业、弃管造成损失的，应当承担相应责任。
条件义务
-/
def check_f0c5a083d1f8_18 : Clause := .duty "热源单位、供热单位擅自停业、弃管造成损失的" "" "承担相应责任"
theorem rule_f0c5a083d1f8_18 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_18 f = .opposed ↔ Opposed check_f0c5a083d1f8_18 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十二条（节选）　连续停热达到二十四小时以上的，应当按天数退还热费。
条件义务
-/
def check_f0c5a083d1f8_22 : Clause := .duty "连续停热达到二十四小时以上的" "" "按天数退还热费"
theorem rule_f0c5a083d1f8_22 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_22 f = .opposed ↔ Opposed check_f0c5a083d1f8_22 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十九条（节选）　在城市供热管道及其附属设施的上下或者两侧埋设其他地下管线的，应当遵守管线工程规划和施工管理的有关规定。
条件义务
-/
def check_f0c5a083d1f8_29 : Clause := .duty "在城市供热管道及其附属设施的上下或者两侧埋设其他地下管线的" "" "遵守管线工程规划和施工管理的有关规定"
theorem rule_f0c5a083d1f8_29 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_29 f = .opposed ↔ Opposed check_f0c5a083d1f8_29 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十条（节选）　因供热单位原因造成供热期内减少或者停止供热的，供热单位应当将核减的热费退还给热用户。
条件义务
-/
def check_f0c5a083d1f8_40 : Clause := .duty "因供热单位原因造成供热期内减少或者停止供热的" "供热单位" "将核减的热费退还给热用户"
theorem rule_f0c5a083d1f8_40 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_40 f = .opposed ↔ Opposed check_f0c5a083d1f8_40 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十一条（节选）　既有居住建筑和公共建筑进行建筑节能改造的，应当同步安装供热系统调控装置、供热计量装置和室温调控装置。
条件义务
-/
def check_f0c5a083d1f8_41 : Clause := .duty "既有居住建筑和公共建筑进行建筑节能改造的" "" "同步安装供热系统调控装置、供热计量装置和室温调控装置"
theorem rule_f0c5a083d1f8_41 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_41 f = .opposed ↔ Opposed check_f0c5a083d1f8_41 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十二条（节选）　符合划拨用地目录的，应当以划拨方式供地。
条件义务
-/
def check_ff77a28c0f33_12 : Clause := .duty "符合划拨用地目录的" "" "以划拨方式供地"
theorem rule_ff77a28c0f33_12 (f : Key → Fact) :
    evaluate check_ff77a28c0f33_12 f = .opposed ↔ Opposed check_ff77a28c0f33_12 f :=
  opposed_iff _ _
example : probes check_ff77a28c0f33_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第二十三条（节选）　城市公共汽车客运票价低于正常运营成本的，市、县级人民政府应当对低于正常运营成本的部分给予补偿。
条件义务
-/
def check_ff77a28c0f33_23 : Clause := .duty "城市公共汽车客运票价低于正常运营成本的" "市、县级人民政府" "对低于正常运营成本的部分给予补偿"
theorem rule_ff77a28c0f33_23 (f : Key → Fact) :
    evaluate check_ff77a28c0f33_23 f = .opposed ↔ Opposed check_ff77a28c0f33_23 f :=
  opposed_iff _ _
example : probes check_ff77a28c0f33_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第九条（节选）　举报内容经查核实的，城市管理行政主管部门应当对举报人予以表彰或奖励。
条件义务
-/
def check_2b7615f24642_9 : Clause := .duty "举报内容经查核实的" "城市管理行政主管部门" "对举报人予以表彰或奖励"
theorem rule_2b7615f24642_9 (f : Key → Fact) :
    evaluate check_2b7615f24642_9 f = .opposed ↔ Opposed check_2b7615f24642_9 f :=
  opposed_iff _ _
example : probes check_2b7615f24642_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十九条（节选）　街道两侧的建筑物进行门面装饰、装修的，应当符合城市容貌标准。
条件义务
-/
def check_2b7615f24642_29 : Clause := .duty "街道两侧的建筑物进行门面装饰、装修的" "" "符合城市容貌标准"
theorem rule_2b7615f24642_29 (f : Key → Fact) :
    evaluate check_2b7615f24642_29 f = .opposed ↔ Opposed check_2b7615f24642_29 f :=
  opposed_iff _ _
example : probes check_2b7615f24642_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十一条（节选）　照明设施损坏、断亮的，应当及时维修或更换。
条件义务
-/
def check_2b7615f24642_41 : Clause := .duty "照明设施损坏、断亮的" "" "及时维修或更换"
theorem rule_2b7615f24642_41 (f : Key → Fact) :
    evaluate check_2b7615f24642_41 f = .opposed ↔ Opposed check_2b7615f24642_41 f :=
  opposed_iff _ _
example : probes check_2b7615f24642_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十六条（节选）　垃圾收集单位应当做到日产日清、密闭运输，并清运到指定地点。
并列义务
-/
def check_2b7615f24642_56 : Clause := .both "垃圾收集单位" "做到日产日清、密闭运输" "清运到指定地点"
theorem rule_2b7615f24642_56 (f : Key → Fact) :
    evaluate check_2b7615f24642_56 f = .opposed ↔ Opposed check_2b7615f24642_56 f :=
  opposed_iff _ _
example : probes check_2b7615f24642_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十二条（节选）　因特殊情况确需变更的，必须报原审批机关批准。
条件义务
-/
def check_2b7615f24642_62 : Clause := .duty "因特殊情况确需变更的" "" "报原审批机关批准"
theorem rule_2b7615f24642_62 (f : Key → Fact) :
    evaluate check_2b7615f24642_62 f = .opposed ↔ Opposed check_2b7615f24642_62 f :=
  opposed_iff _ _
example : probes check_2b7615f24642_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第八条（节选）　已建成排水与污水处理设施不符合国家有关标准的，城市排水主管部门应当编制改造计划并逐步实施。
条件义务
-/
def check_b6fa0ff1c522_8 : Clause := .duty "已建成排水与污水处理设施不符合国家有关标准的" "城市排水主管部门" "编制改造计划并逐步实施"
theorem rule_b6fa0ff1c522_8 (f : Key → Fact) :
    evaluate check_b6fa0ff1c522_8 f = .opposed ↔ Opposed check_b6fa0ff1c522_8 f :=
  opposed_iff _ _
example : probes check_b6fa0ff1c522_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十七条（节选）　符合工业遗产认定条件的，应当纳入工业遗产保护名录进行保护和利用。
条件义务
-/
def check_6e7ba13f4f1d_27 : Clause := .duty "符合工业遗产认定条件的" "" "纳入工业遗产保护名录进行保护和利用"
theorem rule_6e7ba13f4f1d_27 (f : Key → Fact) :
    evaluate check_6e7ba13f4f1d_27 f = .opposed ↔ Opposed check_6e7ba13f4f1d_27 f :=
  opposed_iff _ _
example : probes check_6e7ba13f4f1d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十二条（节选）　既有住宅需要加装电梯的，应当按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决。
条件义务
-/
def check_6e7ba13f4f1d_32 : Clause := .duty "既有住宅需要加装电梯的" "" "按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决"
theorem rule_6e7ba13f4f1d_32 (f : Key → Fact) :
    evaluate check_6e7ba13f4f1d_32 f = .opposed ↔ Opposed check_6e7ba13f4f1d_32 f :=
  opposed_iff _ _
example : probes check_6e7ba13f4f1d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十七条（节选）　因特殊需要改变绿地规划、绿地性质的，必须报原审批机关批准。
条件义务
-/
def check_1639ddf492bc_17 : Clause := .duty "因特殊需要改变绿地规划、绿地性质的" "" "报原审批机关批准"
theorem rule_1639ddf492bc_17 (f : Key → Fact) :
    evaluate check_1639ddf492bc_17 f = .opposed ↔ Opposed check_1639ddf492bc_17 f :=
  opposed_iff _ _
example : probes check_1639ddf492bc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十五条（节选）　国家、省、市的能源、交通、水利等重点建设项目确需占用基本农田的，必须依照有关法律、法规规定的审批程序审批。
条件义务
-/
def check_057d1334abd3_15 : Clause := .duty "国家、省、市的能源、交通、水利等重点建设项目确需占用基本农田的" "" "依照有关法律、法规规定的审批程序审批"
theorem rule_057d1334abd3_15 (f : Key → Fact) :
    evaluate check_057d1334abd3_15 f = .opposed ↔ Opposed check_057d1334abd3_15 f :=
  opposed_iff _ _
example : probes check_057d1334abd3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十条（节选）　一氧化碳等可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_fe6e45bc579f_10 : Clause := .duty "一氧化碳等可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_fe6e45bc579f_10 (f : Key → Fact) :
    evaluate check_fe6e45bc579f_10 f = .opposed ↔ Opposed check_fe6e45bc579f_10 f :=
  opposed_iff _ _
example : probes check_fe6e45bc579f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第十六条（节选）　未通过验收和备案的，教育行政部门不得发放办学许可证。
条件禁止
-/
def check_a968ed3179a0_16 : Clause := .ban "未通过验收和备案的" "教育行政部门" "发放办学许可证"
theorem rule_a968ed3179a0_16 (f : Key → Fact) :
    evaluate check_a968ed3179a0_16 f = .opposed ↔ Opposed check_a968ed3179a0_16 f :=
  opposed_iff _ _
example : probes check_a968ed3179a0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十四条（节选）　监护人、近亲属代为办理的，应当提供双方合法有效身份证件或者证明材料。
条件义务
-/
def check_6a37607592b5_24 : Clause := .duty "监护人、近亲属代为办理的" "" "提供双方合法有效身份证件或者证明材料"
theorem rule_6a37607592b5_24 (f : Key → Fact) :
    evaluate check_6a37607592b5_24 f = .opposed ↔ Opposed check_6a37607592b5_24 f :=
  opposed_iff _ _
example : probes check_6a37607592b5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十二条（节选）　城市跨河桥涵安全保护范围内涉及河道管理的，应当按照河道管理的相关法律法规执行。
条件义务
-/
def check_5357dddde63f_22 : Clause := .duty "城市跨河桥涵安全保护范围内涉及河道管理的" "" "按照河道管理的相关法律法规执行"
theorem rule_5357dddde63f_22 (f : Key → Fact) :
    evaluate check_5357dddde63f_22 f = .opposed ↔ Opposed check_5357dddde63f_22 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三十条（节选）　损坏城市道路、桥涵以及其他设施的，应当予以赔偿。
条件义务
-/
def check_5357dddde63f_30 : Clause := .duty "损坏城市道路、桥涵以及其他设施的" "" "予以赔偿"
theorem rule_5357dddde63f_30 (f : Key → Fact) :
    evaluate check_5357dddde63f_30 f = .opposed ↔ Opposed check_5357dddde63f_30 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第四十三条（节选）　市政设施在保修期内出现质量问题的，市政设施管理单位应当及时通知建设单位维修。
条件义务
-/
def check_5357dddde63f_43 : Clause := .duty "市政设施在保修期内出现质量问题的" "市政设施管理单位" "及时通知建设单位维修"
theorem rule_5357dddde63f_43 (f : Key → Fact) :
    evaluate check_5357dddde63f_43 f = .opposed ↔ Opposed check_5357dddde63f_43 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第十条（节选）　涉及消防安全的，应当向公安消防部门通报。
条件义务
-/
def check_7c5832d1aa36_10 : Clause := .duty "涉及消防安全的" "" "向公安消防部门通报"
theorem rule_7c5832d1aa36_10 (f : Key → Fact) :
    evaluate check_7c5832d1aa36_10 f = .opposed ↔ Opposed check_7c5832d1aa36_10 f :=
  opposed_iff _ _
example : probes check_7c5832d1aa36_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十七条（节选）　经营者以村民住宅从事各类经营活动的，应当依法符合所从事行业对房屋的条件要求。
条件义务
-/
def check_77217e2e99d3_17 : Clause := .duty "经营者以村民住宅从事各类经营活动的" "" "依法符合所从事行业对房屋的条件要求"
theorem rule_77217e2e99d3_17 (f : Key → Fact) :
    evaluate check_77217e2e99d3_17 f = .opposed ↔ Opposed check_77217e2e99d3_17 f :=
  opposed_iff _ _
example : probes check_77217e2e99d3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十五条（节选）　市、县级人民政府应当在学校、机场、车站、旅游景点等人员密集区和公共活动场所建设气象预警信息接收和传播设施，并保证设施的正常运转。
并列义务
-/
def check_f1b305a135e4_15 : Clause := .both "市、县级人民政府" "在学校、机场、车站、旅游景点等人员密集区和公共活动场所建设气象预警信息接收和传播设施" "保证设施的正常运转"
theorem rule_f1b305a135e4_15 (f : Key → Fact) :
    evaluate check_f1b305a135e4_15 f = .opposed ↔ Opposed check_f1b305a135e4_15 f :=
  opposed_iff _ _
example : probes check_f1b305a135e4_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十一条（节选）　在水利工程管理范围内的建设项目在施工过程中可能损坏水利工程、设置或者留置阻水障碍物的，建设单位应当在开工前与水利工程管理单位签订相关的责任协议。
条件义务
-/
def check_5c1e708df34f_11 : Clause := .duty "在水利工程管理范围内的建设项目在施工过程中可能损坏水利工程、设置或者留置阻水障碍物的" "建设单位" "在开工前与水利工程管理单位签订相关的责任协议"
theorem rule_5c1e708df34f_11 (f : Key → Fact) :
    evaluate check_5c1e708df34f_11 f = .opposed ↔ Opposed check_5c1e708df34f_11 f :=
  opposed_iff _ _
example : probes check_5c1e708df34f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十条（节选）　未取得水资源论证报告审查意见及取水申请批准文件的，项目主管部门不得审批、核准该建设项目。
条件禁止
-/
def check_f0d16e0372f3_10 : Clause := .ban "未取得水资源论证报告审查意见及取水申请批准文件的" "项目主管部门" "审批、核准该建设项目"
theorem rule_f0d16e0372f3_10 (f : Key → Fact) :
    evaluate check_f0d16e0372f3_10 f = .opposed ↔ Opposed check_f0d16e0372f3_10 f :=
  opposed_iff _ _
example : probes check_f0d16e0372f3_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十三条（节选）　确需变更的，应当到原批准机关办理变更手续。
条件义务
-/
def check_f0d16e0372f3_13 : Clause := .duty "确需变更的" "" "到原批准机关办理变更手续"
theorem rule_f0d16e0372f3_13 (f : Key → Fact) :
    evaluate check_f0d16e0372f3_13 f = .opposed ↔ Opposed check_f0d16e0372f3_13 f :=
  opposed_iff _ _
example : probes check_f0d16e0372f3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十八条（节选）　在河流、水库、湖泊、渠道等新建、改建或者扩大排污口的，应当经过有审批权限的行政审批机关同意。
条件义务
-/
def check_f0d16e0372f3_28 : Clause := .duty "在河流、水库、湖泊、渠道等新建、改建或者扩大排污口的" "" "经过有审批权限的行政审批机关同意"
theorem rule_f0d16e0372f3_28 (f : Key → Fact) :
    evaluate check_f0d16e0372f3_28 f = .opposed ↔ Opposed check_f0d16e0372f3_28 f :=
  opposed_iff _ _
example : probes check_f0d16e0372f3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第三条（节选）　机关、团体、企业、事业等单位应当确保本单位区域内消防车通道符合消防技术标准且保持畅通，并依法组织开展经常性的消防宣传教育。
并列义务
-/
def check_27c0784fdc5b_3 : Clause := .both "机关、团体、企业、事业等单位" "确保本单位区域内消防车通道符合消防技术标准且保持畅通" "依法组织开展经常性的消防宣传教育"
theorem rule_27c0784fdc5b_3 (f : Key → Fact) :
    evaluate check_27c0784fdc5b_3 f = .opposed ↔ Opposed check_27c0784fdc5b_3 f :=
  opposed_iff _ _
example : probes check_27c0784fdc5b_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十七条（节选）　施工单位拒不整改或者不停止施工的，监理单位应当及时向住房城乡建设部门报告。
条件义务
-/
def check_27c0784fdc5b_17 : Clause := .duty "施工单位拒不整改或者不停止施工的" "监理单位" "及时向住房城乡建设部门报告"
theorem rule_27c0784fdc5b_17 (f : Key → Fact) :
    evaluate check_27c0784fdc5b_17 f = .opposed ↔ Opposed check_27c0784fdc5b_17 f :=
  opposed_iff _ _
example : probes check_27c0784fdc5b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十六条（节选）　工程开工前建设单位应当将施工方案告知市人民政府水行政主管部门，并与河道管理单位签订相关的安全责任协议。
并列义务
-/
def check_f146e5a771be_16 : Clause := .both "工程开工前建设单位" "将施工方案告知市人民政府水行政主管部门" "与河道管理单位签订相关的安全责任协议"
theorem rule_f146e5a771be_16 (f : Key → Fact) :
    evaluate check_f146e5a771be_16 f = .opposed ↔ Opposed check_f146e5a771be_16 f :=
  opposed_iff _ _
example : probes check_f146e5a771be_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十一条（节选）　滏阳河其他河段河道管理范围内新建、改建或者扩大排污口的，应当达到水质排放标准并经有管辖权的水行政主管部门同意。
条件义务
-/
def check_f146e5a771be_21 : Clause := .duty "滏阳河其他河段河道管理范围内新建、改建或者扩大排污口的" "" "达到水质排放标准并经有管辖权的水行政主管部门同意"
theorem rule_f146e5a771be_21 (f : Key → Fact) :
    evaluate check_f146e5a771be_21 f = .opposed ↔ Opposed check_f146e5a771be_21 f :=
  opposed_iff _ _
example : probes check_f146e5a771be_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第二十一条（节选）　对于当事人的违法行为依法不予行政处罚的，有关部门和机构应当对当事人进行批评教育。
条件义务
-/
def check_780e22bf05d0_21 : Clause := .duty "对于当事人的违法行为依法不予行政处罚的" "有关部门和机构" "对当事人进行批评教育"
theorem rule_780e22bf05d0_21 (f : Key → Fact) :
    evaluate check_780e22bf05d0_21 f = .opposed ↔ Opposed check_780e22bf05d0_21 f :=
  opposed_iff _ _
example : probes check_780e22bf05d0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十五条（节选）　经安全评估结论为报废的，必须进行强制报废。
条件义务
-/
def check_27b225a0a9f6_35 : Clause := .duty "经安全评估结论为报废的" "" "进行强制报废"
theorem rule_27b225a0a9f6_35 (f : Key → Fact) :
    evaluate check_27b225a0a9f6_35 f = .opposed ↔ Opposed check_27b225a0a9f6_35 f :=
  opposed_iff _ _
example : probes check_27b225a0a9f6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四十条（节选）　出现人员伤亡情形的，使用管理单位应当先行救治、安置伤亡人员。
条件义务
-/
def check_27b225a0a9f6_40 : Clause := .duty "出现人员伤亡情形的" "使用管理单位" "先行救治、安置伤亡人员"
theorem rule_27b225a0a9f6_40 (f : Key → Fact) :
    evaluate check_27b225a0a9f6_40 f = .opposed ↔ Opposed check_27b225a0a9f6_40 f :=
  opposed_iff _ _
example : probes check_27b225a0a9f6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第十六条（节选）　市和县（市、区）人民政府应当对校企合作发展专项资金的使用情况进行绩效评价，并根据评价结果对资金使用进行调整。
并列义务
-/
def check_68c7473b2872_16 : Clause := .both "市和县（市、区）人民政府" "对校企合作发展专项资金的使用情况进行绩效评价" "根据评价结果对资金使用进行调整"
theorem rule_68c7473b2872_16 (f : Key → Fact) :
    evaluate check_68c7473b2872_16 f = .opposed ↔ Opposed check_68c7473b2872_16 f :=
  opposed_iff _ _
example : probes check_68c7473b2872_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第十九条（节选）　发展改革、国有资产管理、工业和信息化、农业、商务等相关部门应当引导和鼓励相关企业与职业院校开展职业教育校企合作，并对促进当地经济和社会发展的重点合作项目优先予以扶持。
并列义务
-/
def check_68c7473b2872_19 : Clause := .both "发展改革、国有资产管理、工业和信息化、农业、商务等相关部门" "引导和鼓励相关企业与职业院校开展职业教育校企合作" "对促进当地经济和社会发展的重点合作项目优先予以扶持"
theorem rule_68c7473b2872_19 (f : Key → Fact) :
    evaluate check_68c7473b2872_19 f = .opposed ↔ Opposed check_68c7473b2872_19 f :=
  opposed_iff _ _
example : probes check_68c7473b2872_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十六条（节选）　见义勇为人员或者其亲属因实施见义勇为荣誉、名誉受到侵害、遭受人身损害、财产损失或者引起其他民事权益纠纷请求法律援助的，法律援助机构应当依法提供法律援助。
条件义务
-/
def check_4c1e339b97ca_26 : Clause := .duty "见义勇为人员或者其亲属因实施见义勇为荣誉、名誉受到侵害、遭受人身损害、财产损失或者引起其他民事权益纠纷请求法律援助的" "法律援助机构" "依法提供法律援助"
theorem rule_4c1e339b97ca_26 (f : Key → Fact) :
    evaluate check_4c1e339b97ca_26 f = .opposed ↔ Opposed check_4c1e339b97ca_26 f :=
  opposed_iff _ _
example : probes check_4c1e339b97ca_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
