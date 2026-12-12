import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第二十条（节选）　确定为经营性停车场的，应当通过招标、拍卖等竞争性方式，公开选择经营者。
分句条件义务
-/
def check_3a606ca755fe_20 : Branch := ⟨.d, "确定为经营性停车场的", "", "通过招标、拍卖等竞争性方式，公开选择经营者", ""⟩
theorem rule_3a606ca755fe_20 (e) :
    evaluate check_3a606ca755fe_20 e = .opposed ↔ Violated check_3a606ca755fe_20 e :=
  conflict_iff _ _
example : tests check_3a606ca755fe_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十九条（节选）　入海河流受到污染可能影响海水水质的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并及时通报相关行政主管部门和单位；
条件下的两项义务
-/
def check_81b68c1c9d14_29 : Branch := ⟨.dd, "入海河流受到污染可能影响海水水质的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "及时通报相关行政主管部门和单位"⟩
theorem rule_81b68c1c9d14_29 (e) :
    evaluate check_81b68c1c9d14_29 e = .opposed ↔ Violated check_81b68c1c9d14_29 e :=
  conflict_iff _ _
example : tests check_81b68c1c9d14_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十六条（节选）　涉及社会公众切身利益的，应当通过论证会、听证会等方式，广泛征求社会各界意见。
分句条件义务
-/
def check_cc8a510eee99_16 : Branch := ⟨.d, "涉及社会公众切身利益的", "", "通过论证会、听证会等方式，广泛征求社会各界意见", ""⟩
theorem rule_cc8a510eee99_16 (e) :
    evaluate check_cc8a510eee99_16 e = .opposed ↔ Violated check_cc8a510eee99_16 e :=
  conflict_iff _ _
example : tests check_cc8a510eee99_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十四条（节选）　需要对本市多部地方性法规进行集中修改、废止的，应当一并提出有关建议。
分句条件义务
-/
def check_cc8a510eee99_64 : Branch := ⟨.d, "需要对本市多部地方性法规进行集中修改、废止的", "", "一并提出有关建议", ""⟩
theorem rule_cc8a510eee99_64 (e) :
    evaluate check_cc8a510eee99_64 e = .opposed ↔ Violated check_cc8a510eee99_64 e :=
  conflict_iff _ _
example : tests check_cc8a510eee99_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十条（节选）　已建排水设施未实现雨水、污水分流的，应当按照城镇排水与污水处理规划的要求，因地制宜推进改造。
分句条件义务
-/
def check_fad214dbd945_10 : Branch := ⟨.d, "已建排水设施未实现雨水、污水分流的", "", "按照城镇排水与污水处理规划的要求，因地制宜推进改造", ""⟩
theorem rule_fad214dbd945_10 (e) :
    evaluate check_fad214dbd945_10 e = .opposed ↔ Violated check_fad214dbd945_10 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十条（节选）　排入污水管网的，应当按规定缴纳污水处理费。
分句条件义务
-/
def check_fad214dbd945_20 : Branch := ⟨.d, "排入污水管网的", "", "按规定缴纳污水处理费", ""⟩
theorem rule_fad214dbd945_20 (e) :
    evaluate check_fad214dbd945_20 e = .opposed ↔ Violated check_fad214dbd945_20 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十一条（节选）　食品摊贩经营者应当向污水集中收集设施倾倒污水，不得随意泼倒或者向雨水收集设施倾倒。
义务与禁止
-/
def check_fad214dbd945_21 : Branch := ⟨.db, "", "食品摊贩经营者", "向污水集中收集设施倾倒污水", "随意泼倒或者向雨水收集设施倾倒"⟩
theorem rule_fad214dbd945_21 (e) :
    evaluate check_fad214dbd945_21 e = .opposed ↔ Violated check_fad214dbd945_21 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十三条（节选）　毗邻城镇的村庄申请将生活污水接入城镇污水处理设施的，城镇排水与污水处理主管部门应当组织运营单位对污水处理厂处理能力和准备接入的村庄污水水质、水量等因素进行综合评估，并出具纳管意见。
条件下的两项义务
-/
def check_fad214dbd945_23 : Branch := ⟨.dd, "毗邻城镇的村庄申请将生活污水接入城镇污水处理设施的", "城镇排水与污水处理主管部门", "组织运营单位对污水处理厂处理能力和准备接入的村庄污水水质、水量等因素进行综合评估", "出具纳管意见"⟩
theorem rule_fad214dbd945_23 (e) :
    evaluate check_fad214dbd945_23 e = .opposed ↔ Violated check_fad214dbd945_23 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十八条（节选）　城镇污水处理设施维护运营单位、污泥处理处置单位、污泥运输单位以及其他污泥接收单位应当建立污泥转运联单制度并如实填写转运联单，不得转运、接收无联单的污泥。
义务与禁止
-/
def check_fad214dbd945_28 : Branch := ⟨.db, "", "城镇污水处理设施维护运营单位、污泥处理处置单位、污泥运输单位以及其他污泥接收单位", "建立污泥转运联单制度并如实填写转运联单", "转运、接收无联单的污泥"⟩
theorem rule_fad214dbd945_28 (e) :
    evaluate check_fad214dbd945_28 e = .opposed ↔ Violated check_fad214dbd945_28 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十八条（节选）　抢修前，运营单位应当根据作业需要提前向沿线用户发布暂停排水、排污通告，并明确抢修时限；
条件下的两项义务
-/
def check_fad214dbd945_38 : Branch := ⟨.dd, "抢修前", "运营单位", "根据作业需要提前向沿线用户发布暂停排水、排污通告", "明确抢修时限"⟩
theorem rule_fad214dbd945_38 (e) :
    evaluate check_fad214dbd945_38 e = .opposed ↔ Violated check_fad214dbd945_38 e :=
  conflict_iff _ _
example : tests check_fad214dbd945_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第九条（节选）　临街建（构）筑物的窗户、阳台、外廊需要安装防盗窗（网）的，应当符合国家有关技术标准和消防安全要求，不得超出建（构）筑物外立面。
条件下的义务与禁止
-/
def check_8187ee855d7d_9 : Branch := ⟨.db, "临街建（构）筑物的窗户、阳台、外廊需要安装防盗窗（网）的", "", "符合国家有关技术标准和消防安全要求", "超出建（构）筑物外立面"⟩
theorem rule_8187ee855d7d_9 (e) :
    evaluate check_8187ee855d7d_9 e = .opposed ↔ Violated check_8187ee855d7d_9 e :=
  conflict_iff _ _
example : tests check_8187ee855d7d_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十五条（节选）　超过三个月未开工的，应当采取临时绿化等防尘措施；
分句条件义务
-/
def check_8187ee855d7d_35 : Branch := ⟨.d, "超过三个月未开工的", "", "采取临时绿化等防尘措施", ""⟩
theorem rule_8187ee855d7d_35 (e) :
    evaluate check_8187ee855d7d_35 e = .opposed ↔ Violated check_8187ee855d7d_35 e :=
  conflict_iff _ _
example : tests check_8187ee855d7d_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第四十三条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_8187ee855d7d_43 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_8187ee855d7d_43 (e) :
    evaluate check_8187ee855d7d_43 e = .opposed ↔ Violated check_8187ee855d7d_43 e :=
  conflict_iff _ _
example : tests check_8187ee855d7d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第四十六条（节选）　无法确认其责任人的，城市管理综合执法部门应当在公共媒体以及车辆所在地发布公告，督促车辆责任人履行责任。
分句条件义务
-/
def check_8187ee855d7d_46 : Branch := ⟨.d, "无法确认其责任人的", "城市管理综合执法部门", "在公共媒体以及车辆所在地发布公告，督促车辆责任人履行责任", ""⟩
theorem rule_8187ee855d7d_46 (e) :
    evaluate check_8187ee855d7d_46 e = .opposed ↔ Violated check_8187ee855d7d_46 e :=
  conflict_iff _ _
example : tests check_8187ee855d7d_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十三条（节选）　建设单位编制或者组织编制建设项目申请报告、项目建议书、可行性研究报告、方案设计、初步设计以及施工图设计时，应当按照规划设计条件、有关技术标准和规范，落实海绵城市建设管控指标。
分句条件义务
-/
def check_0b9e448314bf_13 : Branch := ⟨.d, "建设单位编制或者组织编制建设项目申请报告、项目建议书、可行性研究报告、方案设计、初步设计以及施工图设计时", "", "按照规划设计条件、有关技术标准和规范，落实海绵城市建设管控指标", ""⟩
theorem rule_0b9e448314bf_13 (e) :
    evaluate check_0b9e448314bf_13 e = .opposed ↔ Violated check_0b9e448314bf_13 e :=
  conflict_iff _ _
example : tests check_0b9e448314bf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十二条（节选）　采用书面征求意见的形式召开业主大会会议的，应当将征求意见书送达每位业主；
分句条件义务
-/
def check_a896823fe225_22 : Branch := ⟨.d, "采用书面征求意见的形式召开业主大会会议的", "", "将征求意见书送达每位业主", ""⟩
theorem rule_a896823fe225_22 (e) :
    evaluate check_a896823fe225_22 e = .opposed ↔ Violated check_a896823fe225_22 e :=
  conflict_iff _ _
example : tests check_a896823fe225_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十条（节选）　物业交付时，建设单位应当向物业买受人提供使用说明书和质量保证书，并按照国家规定的保修期限和保修范围承担物业保修责任。
条件下的两项义务
-/
def check_a896823fe225_40 : Branch := ⟨.dd, "物业交付时", "建设单位", "向物业买受人提供使用说明书和质量保证书", "按照国家规定的保修期限和保修范围承担物业保修责任"⟩
theorem rule_a896823fe225_40 (e) :
    evaluate check_a896823fe225_40 e = .opposed ↔ Violated check_a896823fe225_40 e :=
  conflict_iff _ _
example : tests check_a896823fe225_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十一条（节选）　建设单位将未达到交付条件的新建物业交付给买受人的，应当承担违约责任，并承担相应的前期物业服务费用。
条件下的两项义务
-/
def check_a896823fe225_41 : Branch := ⟨.dd, "建设单位将未达到交付条件的新建物业交付给买受人的", "", "承担违约责任", "承担相应的前期物业服务费用"⟩
theorem rule_a896823fe225_41 (e) :
    evaluate check_a896823fe225_41 e = .opposed ↔ Violated check_a896823fe225_41 e :=
  conflict_iff _ _
example : tests check_a896823fe225_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十五条（节选）　业主或者物业使用人在住宅室内装饰装修工程开工前，应当告知物业服务企业，并向住建主管部门申报登记。
条件下的两项义务
-/
def check_a896823fe225_55 : Branch := ⟨.dd, "业主或者物业使用人在住宅室内装饰装修工程开工前", "", "告知物业服务企业", "向住建主管部门申报登记"⟩
theorem rule_a896823fe225_55 (e) :
    evaluate check_a896823fe225_55 e = .opposed ↔ Violated check_a896823fe225_55 e :=
  conflict_iff _ _
example : tests check_a896823fe225_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十三条（节选）　新建、改建、扩建架空电力线路跨越、穿越林地或者城市绿化林的，电力设施建设单位应当采取安全措施；
分句条件义务
-/
def check_c52397c7c526_23 : Branch := ⟨.d, "新建、改建、扩建架空电力线路跨越、穿越林地或者城市绿化林的", "电力设施建设单位", "采取安全措施", ""⟩
theorem rule_c52397c7c526_23 (e) :
    evaluate check_c52397c7c526_23 e = .opposed ↔ Violated check_c52397c7c526_23 e :=
  conflict_iff _ _
example : tests check_c52397c7c526_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十六条（节选）　造成电力设施损毁的，开采企业应当赔偿损失。
分句条件义务
-/
def check_c52397c7c526_26 : Branch := ⟨.d, "造成电力设施损毁的", "开采企业", "赔偿损失", ""⟩
theorem rule_c52397c7c526_26 (e) :
    evaluate check_c52397c7c526_26 e = .opposed ↔ Violated check_c52397c7c526_26 e :=
  conflict_iff _ _
example : tests check_c52397c7c526_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十七条（节选）　发电厂、变电站、换流站等电力设施建设需要压覆重要矿床的，建设单位应当依法办理压覆矿产资源申报登记手续；
分句条件义务
-/
def check_c52397c7c526_27 : Branch := ⟨.d, "发电厂、变电站、换流站等电力设施建设需要压覆重要矿床的", "建设单位", "依法办理压覆矿产资源申报登记手续", ""⟩
theorem rule_c52397c7c526_27 (e) :
    evaluate check_c52397c7c526_27 e = .opposed ↔ Violated check_c52397c7c526_27 e :=
  conflict_iff _ _
example : tests check_c52397c7c526_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十四条（节选）　发生或者可能发生危及长城安全的突发事件时，应当立即采取必要的控制措施，并及时向所在地县（区）人民政府文物主管部门报告。
条件下的两项义务
-/
def check_c9e49466a76d_14 : Branch := ⟨.dd, "发生或者可能发生危及长城安全的突发事件时", "", "立即采取必要的控制措施", "及时向所在地县（区）人民政府文物主管部门报告"⟩
theorem rule_c9e49466a76d_14 (e) :
    evaluate check_c9e49466a76d_14 e = .opposed ↔ Violated check_c9e49466a76d_14 e :=
  conflict_iff _ _
example : tests check_c9e49466a76d_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十七条（节选）　任何单位和个人不得盗窃、倒卖长城砖、长城石刻等长城建筑构件，不得擅自拓印长城石刻、城砖铭文。
两项禁止
-/
def check_c9e49466a76d_17 : Branch := ⟨.bb, "", "任何单位和个人", "盗窃、倒卖长城砖、长城石刻等长城建筑构件", "擅自拓印长城石刻、城砖铭文"⟩
theorem rule_c9e49466a76d_17 (e) :
    evaluate check_c9e49466a76d_17 e = .opposed ↔ Violated check_c9e49466a76d_17 e :=
  conflict_iff _ _
example : tests check_c9e49466a76d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第二十一条（节选）　因故暂停设施设备运行的，应当及时向县级人民政府市容和环境卫生主管部门报告，并做好未处置餐厨废弃物的收储。
条件下的两项义务
-/
def check_20ee58507ca0_21 : Branch := ⟨.dd, "因故暂停设施设备运行的", "", "及时向县级人民政府市容和环境卫生主管部门报告", "做好未处置餐厨废弃物的收储"⟩
theorem rule_20ee58507ca0_21 (e) :
    evaluate check_20ee58507ca0_21 e = .opposed ↔ Violated check_20ee58507ca0_21 e :=
  conflict_iff _ _
example : tests check_20ee58507ca0_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十二条（节选）　生态保护补偿资金需要直接补偿给单位和个人的，应当按照规定及时补偿，不得截留、占用、挪用或者拖欠。
条件下的义务与禁止
-/
def check_52659eff2075_12 : Branch := ⟨.db, "生态保护补偿资金需要直接补偿给单位和个人的", "", "按照规定及时补偿", "截留、占用、挪用或者拖欠"⟩
theorem rule_52659eff2075_12 (e) :
    evaluate check_52659eff2075_12 e = .opposed ↔ Violated check_52659eff2075_12 e :=
  conflict_iff _ _
example : tests check_52659eff2075_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十九条（节选）　公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆行驶线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_52659eff2075_19 : Branch := ⟨.d, "公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆行驶线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_52659eff2075_19 (e) :
    evaluate check_52659eff2075_19 e = .opposed ↔ Violated check_52659eff2075_19 e :=
  conflict_iff _ _
example : tests check_52659eff2075_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
