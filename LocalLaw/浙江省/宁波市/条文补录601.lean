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

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十条（节选）　对不提供专利权有效证明的，任何单位和个人不得发布专利广告。
分句条件禁止
-/
def check_459260f1d5f9_20 : Branch := ⟨.b, "对不提供专利权有效证明的", "任何单位和个人", "发布专利广告", ""⟩
theorem rule_459260f1d5f9_20 (e) :
    evaluate check_459260f1d5f9_20 e = .opposed ↔ Violated check_459260f1d5f9_20 e :=
  conflict_iff _ _
example : tests check_459260f1d5f9_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十二条（节选）　专利服务机构应当依法从事专利服务，不得为他人出具虚假的专利检索报告、专利资产评估报告；
义务与禁止
-/
def check_459260f1d5f9_22 : Branch := ⟨.db, "", "专利服务机构", "依法从事专利服务", "为他人出具虚假的专利检索报告、专利资产评估报告"⟩
theorem rule_459260f1d5f9_22 (e) :
    evaluate check_459260f1d5f9_22 e = .opposed ↔ Violated check_459260f1d5f9_22 e :=
  conflict_iff _ _
example : tests check_459260f1d5f9_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十八条（节选）　任何单位和个人不得干扰中等职业学校的教学秩序，不得侵占、破坏或移用中等职业学校的校舍、场地、设备、财产。
两项禁止
-/
def check_a89cd1c9031c_18 : Branch := ⟨.bb, "", "任何单位和个人", "干扰中等职业学校的教学秩序", "侵占、破坏或移用中等职业学校的校舍、场地、设备、财产"⟩
theorem rule_a89cd1c9031c_18 (e) :
    evaluate check_a89cd1c9031c_18 e = .opposed ↔ Violated check_a89cd1c9031c_18 e :=
  conflict_iff _ _
example : tests check_a89cd1c9031c_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第十条（节选）　代表要求撤回本人提出的建议、批评和意见的，应当以书面形式提出，办理工作即行终止。
分句条件义务
-/
def check_254a9fbecb2d_10 : Branch := ⟨.d, "代表要求撤回本人提出的建议、批评和意见的", "", "以书面形式提出，办理工作即行终止", ""⟩
theorem rule_254a9fbecb2d_10 (e) :
    evaluate check_254a9fbecb2d_10 e = .opposed ↔ Violated check_254a9fbecb2d_10 e :=
  conflict_iff _ _
example : tests check_254a9fbecb2d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十条（节选）　对能够及时解决的，应当予以解决；
分句条件义务
-/
def check_254a9fbecb2d_20 : Branch := ⟨.d, "对能够及时解决的", "", "予以解决", ""⟩
theorem rule_254a9fbecb2d_20 (e) :
    evaluate check_254a9fbecb2d_20 e = .opposed ↔ Violated check_254a9fbecb2d_20 e :=
  conflict_iff _ _
example : tests check_254a9fbecb2d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十六条（节选）　调解协议因人民法院生效判决变更、撤销或者确认无效的，人民法院应当将结果反馈给相关人民调解委员会，并告知同级司法行政机关。
条件下的两项义务
-/
def check_059b6c9e0ed7_26 : Branch := ⟨.dd, "调解协议因人民法院生效判决变更、撤销或者确认无效的", "人民法院", "将结果反馈给相关人民调解委员会", "告知同级司法行政机关"⟩
theorem rule_059b6c9e0ed7_26 (e) :
    evaluate check_059b6c9e0ed7_26 e = .opposed ↔ Violated check_059b6c9e0ed7_26 e :=
  conflict_iff _ _
example : tests check_059b6c9e0ed7_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十七条（节选）　经延期不能达成调解协议或者不愿意继续调解的，应当下达终止调解通知书，并告知当事人其他合法解决途径。
条件下的两项义务
-/
def check_059b6c9e0ed7_27 : Branch := ⟨.dd, "经延期不能达成调解协议或者不愿意继续调解的", "", "下达终止调解通知书", "告知当事人其他合法解决途径"⟩
theorem rule_059b6c9e0ed7_27 (e) :
    evaluate check_059b6c9e0ed7_27 e = .opposed ↔ Violated check_059b6c9e0ed7_27 e :=
  conflict_iff _ _
example : tests check_059b6c9e0ed7_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四十二条（节选）　按照国家和省有关规定实行政府指导价的，价格主管部门应当制定和动态调整相应的基准价及其浮动幅度，并定期向社会公布。
条件下的两项义务
-/
def check_b4d71d310d83_42 : Branch := ⟨.dd, "按照国家和省有关规定实行政府指导价的", "价格主管部门", "制定和动态调整相应的基准价及其浮动幅度", "定期向社会公布"⟩
theorem rule_b4d71d310d83_42 (e) :
    evaluate check_b4d71d310d83_42 e = .opposed ↔ Violated check_b4d71d310d83_42 e :=
  conflict_iff _ _
example : tests check_b4d71d310d83_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四十九条（节选）　采用协议方式选聘物业服务企业的，业主委员会应当将两至三家备选的物业服务企业基本情况、拟订立的物业服务合同主要内容以及其他物业服务企业未入选的理由予以公示，并提请业主大会决定。
条件下的两项义务
-/
def check_b4d71d310d83_49 : Branch := ⟨.dd, "采用协议方式选聘物业服务企业的", "业主委员会", "将两至三家备选的物业服务企业基本情况、拟订立的物业服务合同主要内容以及其他物业服务企业未入选的理由予以公示", "提请业主大会决定"⟩
theorem rule_b4d71d310d83_49 (e) :
    evaluate check_b4d71d310d83_49 e = .opposed ↔ Violated check_b4d71d310d83_49 e :=
  conflict_iff _ _
example : tests check_b4d71d310d83_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十条（节选）　物业服务企业派驻物业管理区域的物业服务项目负责人兼管多个物业管理区域的，应当在业主大会选聘物业服务企业时告知业主委员会，并不得在物业服务合同期限内擅自增加兼管的物业管理区域。
条件下的义务与禁止
-/
def check_b4d71d310d83_50 : Branch := ⟨.db, "物业服务企业派驻物业管理区域的物业服务项目负责人兼管多个物业管理区域的", "", "在业主大会选聘物业服务企业时告知业主委员会", "在物业服务合同期限内擅自增加兼管的物业管理区域"⟩
theorem rule_b4d71d310d83_50 (e) :
    evaluate check_b4d71d310d83_50 e = .opposed ↔ Violated check_b4d71d310d83_50 e :=
  conflict_iff _ _
example : tests check_b4d71d310d83_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十二条（节选）　业主、物业使用人对房屋专有部分进行装修的，应当遵守房屋使用安全管理等法律、法规的规定，并接受所在地物业主管部门、物业服务企业、业主委员会、居（村）民委员会和利害关系人的监督。
条件下的两项义务
-/
def check_b4d71d310d83_62 : Branch := ⟨.dd, "业主、物业使用人对房屋专有部分进行装修的", "", "遵守房屋使用安全管理等法律、法规的规定", "接受所在地物业主管部门、物业服务企业、业主委员会、居（村）民委员会和利害关系人的监督"⟩
theorem rule_b4d71d310d83_62 (e) :
    evaluate check_b4d71d310d83_62 e = .opposed ↔ Violated check_b4d71d310d83_62 e :=
  conflict_iff _ _
example : tests check_b4d71d310d83_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十七条（节选）　业主、物业使用人对物业服务企业的服务质量有异议或者不满意的，物业服务企业应当及时作出解答；
分句条件义务
-/
def check_b4d71d310d83_77 : Branch := ⟨.d, "业主、物业使用人对物业服务企业的服务质量有异议或者不满意的", "物业服务企业", "及时作出解答", ""⟩
theorem rule_b4d71d310d83_77 (e) :
    evaluate check_b4d71d310d83_77 e = .opposed ↔ Violated check_b4d71d310d83_77 e :=
  conflict_iff _ _
example : tests check_b4d71d310d83_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十八条（节选）　对可能污染余姚江水体而缺乏治理技术和设备的，应当同时配套引进污染防治技术和设备。
分句条件义务
-/
def check_9ffaadf3ac04_18 : Branch := ⟨.d, "对可能污染余姚江水体而缺乏治理技术和设备的", "", "同时配套引进污染防治技术和设备", ""⟩
theorem rule_9ffaadf3ac04_18 (e) :
    evaluate check_9ffaadf3ac04_18 e = .opposed ↔ Violated check_9ffaadf3ac04_18 e :=
  conflict_iff _ _
example : tests check_9ffaadf3ac04_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第二十六条（节选）　城镇公共供水企业接收居民住宅二次供水设施后，应当定期进行维护、更新改造，并将有关情况及时向社会公布。
条件下的两项义务
-/
def check_6a34b440c0dd_26 : Branch := ⟨.dd, "城镇公共供水企业接收居民住宅二次供水设施后", "", "定期进行维护、更新改造", "将有关情况及时向社会公布"⟩
theorem rule_6a34b440c0dd_26 (e) :
    evaluate check_6a34b440c0dd_26 e = .opposed ↔ Violated check_6a34b440c0dd_26 e :=
  conflict_iff _ _
example : tests check_6a34b440c0dd_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第二十七条（节选）　经批准后改装、拆除或者迁移公共供水设施的，建设单位应当会同公共供水单位制定相应的补救措施，并承担重建、改建和采取临时措施的费用。
条件下的两项义务
-/
def check_6a34b440c0dd_27 : Branch := ⟨.dd, "经批准后改装、拆除或者迁移公共供水设施的", "建设单位", "会同公共供水单位制定相应的补救措施", "承担重建、改建和采取临时措施的费用"⟩
theorem rule_6a34b440c0dd_27 (e) :
    evaluate check_6a34b440c0dd_27 e = .opposed ↔ Violated check_6a34b440c0dd_27 e :=
  conflict_iff _ _
example : tests check_6a34b440c0dd_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十一条（节选）　区（县、市）城镇供水主管部门在确定用水单位定额分类时，应当听取用水单位意见并予以反馈。
分句条件义务
-/
def check_6a34b440c0dd_31 : Branch := ⟨.d, "区（县、市）城镇供水主管部门在确定用水单位定额分类时", "", "听取用水单位意见并予以反馈", ""⟩
theorem rule_6a34b440c0dd_31 (e) :
    evaluate check_6a34b440c0dd_31 e = .opposed ↔ Violated check_6a34b440c0dd_31 e :=
  conflict_iff _ _
example : tests check_6a34b440c0dd_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十条（节选）　城乡规划主管部门在审核时，应当征求公安机关交通管理部门意见；
分句条件义务
-/
def check_26dac7a75827_10 : Branch := ⟨.d, "城乡规划主管部门在审核时", "", "征求公安机关交通管理部门意见", ""⟩
theorem rule_26dac7a75827_10 (e) :
    evaluate check_26dac7a75827_10 e = .opposed ↔ Violated check_26dac7a75827_10 e :=
  conflict_iff _ _
example : tests check_26dac7a75827_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十三条（节选）　公办学校在规划、建设配套的体育设施时，应当根据向社会开放的实际需要，使体育设施与教学区域相对隔离。
分句条件义务
-/
def check_9278970dc434_13 : Branch := ⟨.d, "公办学校在规划、建设配套的体育设施时", "", "根据向社会开放的实际需要，使体育设施与教学区域相对隔离", ""⟩
theorem rule_9278970dc434_13 (e) :
    evaluate check_9278970dc434_13 e = .opposed ↔ Violated check_9278970dc434_13 e :=
  conflict_iff _ _
example : tests check_9278970dc434_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第十六条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除公共阅读服务设施，不得擅自改变公共图书馆、村（社区）图书室、公共阅读栏（屏）、数字阅读设备终端等公共阅读服务设施的性质和功能或者缩小其设施配置标准、建筑面积。
两项禁止
-/
def check_5d7c07634606_16 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自拆除公共阅读服务设施", "擅自改变公共图书馆、村（社区）图书室、公共阅读栏（屏）、数字阅读设备终端等公共阅读服务设施的性质和功能或者缩小其设施配置标准、建筑面积"⟩
theorem rule_5d7c07634606_16 (e) :
    evaluate check_5d7c07634606_16 e = .opposed ↔ Violated check_5d7c07634606_16 e :=
  conflict_iff _ _
example : tests check_5d7c07634606_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十二条（节选）　道路交通条件许可的，应当设置公共汽车专用车道和优先通行标志；
分句条件义务
-/
def check_0c395085d9ab_12 : Branch := ⟨.d, "道路交通条件许可的", "", "设置公共汽车专用车道和优先通行标志", ""⟩
theorem rule_0c395085d9ab_12 (e) :
    evaluate check_0c395085d9ab_12 e = .opposed ↔ Violated check_0c395085d9ab_12 e :=
  conflict_iff _ _
example : tests check_0c395085d9ab_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三十三条（节选）　犬只诊疗、经营机构应当依法对死亡犬只和诊疗、整容废弃物进行无害化处理或者送至无害化处理场所，不得随意丢弃。
义务与禁止
-/
def check_7b35da58f37a_33 : Branch := ⟨.db, "", "犬只诊疗、经营机构", "依法对死亡犬只和诊疗、整容废弃物进行无害化处理或者送至无害化处理场所", "随意丢弃"⟩
theorem rule_7b35da58f37a_33 (e) :
    evaluate check_7b35da58f37a_33 e = .opposed ↔ Violated check_7b35da58f37a_33 e :=
  conflict_iff _ _
example : tests check_7b35da58f37a_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三十二条（节选）　有关方面接到投诉、举报后，应当及时处理，并将处理结果向投诉人、举报人反馈。
条件下的两项义务
-/
def check_d560f8826a40_32 : Branch := ⟨.dd, "有关方面接到投诉、举报后", "", "及时处理", "将处理结果向投诉人、举报人反馈"⟩
theorem rule_d560f8826a40_32 (e) :
    evaluate check_d560f8826a40_32 e = .opposed ↔ Violated check_d560f8826a40_32 e :=
  conflict_iff _ _
example : tests check_d560f8826a40_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第十七条（节选）　申请拖拉机驾驶培训资格的，应当依照国家有关规定向市农业机械管理部门提交相关材料，并经依法批准。
条件下的两项义务
-/
def check_4c123555cc00_17 : Branch := ⟨.dd, "申请拖拉机驾驶培训资格的", "", "依照国家有关规定向市农业机械管理部门提交相关材料", "经依法批准"⟩
theorem rule_4c123555cc00_17 (e) :
    evaluate check_4c123555cc00_17 e = .opposed ↔ Violated check_4c123555cc00_17 e :=
  conflict_iff _ _
example : tests check_4c123555cc00_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第二十三条（节选）　未经检验或者检验不合格的，不得使用。
分句条件禁止
-/
def check_4c123555cc00_23 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "使用", ""⟩
theorem rule_4c123555cc00_23 (e) :
    evaluate check_4c123555cc00_23 e = .opposed ↔ Violated check_4c123555cc00_23 e :=
  conflict_iff _ _
example : tests check_4c123555cc00_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第七条（节选）　确需变更时，必须经过原批准机关批准。
分句条件义务
-/
def check_c6b6ef9adba5_7 : Branch := ⟨.d, "确需变更时", "", "经过原批准机关批准", ""⟩
theorem rule_c6b6ef9adba5_7 (e) :
    evaluate check_c6b6ef9adba5_7 e = .opposed ↔ Violated check_c6b6ef9adba5_7 e :=
  conflict_iff _ _
example : tests check_c6b6ef9adba5_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十一条（节选）　出租人、承租人应当依法安全用电，不得私拉乱接电线、超负荷用电或者实施其他危害用电安全的行为。
义务与禁止
-/
def check_51ede8742c23_11 : Branch := ⟨.db, "", "出租人、承租人", "依法安全用电", "私拉乱接电线、超负荷用电或者实施其他危害用电安全的行为"⟩
theorem rule_51ede8742c23_11 (e) :
    evaluate check_51ede8742c23_11 e = .opposed ↔ Violated check_51ede8742c23_11 e :=
  conflict_iff _ _
example : tests check_51ede8742c23_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十三条（节选）　物业服务企业或者村（居）民委员会发现出租房存在违法装修行为的，应当立即劝阻、制止，并报告区（县、市）住房和城乡建设部门。
条件下的两项义务
-/
def check_51ede8742c23_23 : Branch := ⟨.dd, "物业服务企业或者村（居）民委员会发现出租房存在违法装修行为的", "", "立即劝阻、制止", "报告区（县、市）住房和城乡建设部门"⟩
theorem rule_51ede8742c23_23 (e) :
    evaluate check_51ede8742c23_23 e = .opposed ↔ Violated check_51ede8742c23_23 e :=
  conflict_iff _ _
example : tests check_51ede8742c23_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十九条（节选）　拒不整改的，应当及时依法处置。
分句条件义务
-/
def check_51ede8742c23_29 : Branch := ⟨.d, "拒不整改的", "", "及时依法处置", ""⟩
theorem rule_51ede8742c23_29 (e) :
    evaluate check_51ede8742c23_29 e = .opposed ↔ Violated check_51ede8742c23_29 e :=
  conflict_iff _ _
example : tests check_51ede8742c23_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三十七条（节选）　相关公用事业经营企业发现出租人、承租人违法使用供水、电器、燃气设施或者水电气使用异常存在安全隐患的，应当书面告知其及时采取措施消除隐患；
分句条件义务
-/
def check_51ede8742c23_37 : Branch := ⟨.d, "相关公用事业经营企业发现出租人、承租人违法使用供水、电器、燃气设施或者水电气使用异常存在安全隐患的", "", "书面告知其及时采取措施消除隐患", ""⟩
theorem rule_51ede8742c23_37 (e) :
    evaluate check_51ede8742c23_37 e = .opposed ↔ Violated check_51ede8742c23_37 e :=
  conflict_iff _ _
example : tests check_51ede8742c23_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二十九条（节选）　无法归还的，应当及时上交所在单位或者出租汽车管理机构、公安部门。
分句条件义务
-/
def check_3235b669d0ec_29 : Branch := ⟨.d, "无法归还的", "", "及时上交所在单位或者出租汽车管理机构、公安部门", ""⟩
theorem rule_3235b669d0ec_29 (e) :
    evaluate check_3235b669d0ec_29 e = .opposed ↔ Violated check_3235b669d0ec_29 e :=
  conflict_iff _ _
example : tests check_3235b669d0ec_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第十五条（节选）　需要实施手术、特殊检查、特殊治疗的，医务人员应当及时向患者说明医疗风险、替代医疗方案等情况，并取得其书面同意；
条件下的两项义务
-/
def check_50d1ce11ad48_15 : Branch := ⟨.dd, "需要实施手术、特殊检查、特殊治疗的", "医务人员", "及时向患者说明医疗风险、替代医疗方案等情况", "取得其书面同意"⟩
theorem rule_50d1ce11ad48_15 (e) :
    evaluate check_50d1ce11ad48_15 e = .opposed ↔ Violated check_50d1ce11ad48_15 e :=
  conflict_iff _ _
example : tests check_50d1ce11ad48_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第十七条（节选）　发生医疗纠纷后，应当通过合法途径表达意见和要求。
分句条件义务
-/
def check_50d1ce11ad48_17 : Branch := ⟨.d, "发生医疗纠纷后", "", "通过合法途径表达意见和要求", ""⟩
theorem rule_50d1ce11ad48_17 (e) :
    evaluate check_50d1ce11ad48_17 e = .opposed ↔ Violated check_50d1ce11ad48_17 e :=
  conflict_iff _ _
example : tests check_50d1ce11ad48_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第十九条（节选）　卫生行政部门接到医疗纠纷报告后，应当责令医疗机构立即采取必要的救治措施；
分句条件义务
-/
def check_50d1ce11ad48_19 : Branch := ⟨.d, "卫生行政部门接到医疗纠纷报告后", "", "责令医疗机构立即采取必要的救治措施", ""⟩
theorem rule_50d1ce11ad48_19 (e) :
    evaluate check_50d1ce11ad48_19 e = .opposed ↔ Violated check_50d1ce11ad48_19 e :=
  conflict_iff _ _
example : tests check_50d1ce11ad48_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十六条（节选）　索赔金额十五万元以上（含十五万元）的，应当进行医疗损害鉴定。
分句条件义务
-/
def check_50d1ce11ad48_36 : Branch := ⟨.d, "索赔金额十五万元以上（含十五万元）的", "", "进行医疗损害鉴定", ""⟩
theorem rule_50d1ce11ad48_36 (e) :
    evaluate check_50d1ce11ad48_36 e = .opposed ↔ Violated check_50d1ce11ad48_36 e :=
  conflict_iff _ _
example : tests check_50d1ce11ad48_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第九条（节选）　单位和个人提供未经认定的古树名木资源信息的，区（县、市）古树名木主管部门应当及时组织专家开展调查，并出具鉴定意见。
条件下的两项义务
-/
def check_e3bf2e6c2ac3_9 : Branch := ⟨.dd, "单位和个人提供未经认定的古树名木资源信息的", "区（县、市）古树名木主管部门", "及时组织专家开展调查", "出具鉴定意见"⟩
theorem rule_e3bf2e6c2ac3_9 (e) :
    evaluate check_e3bf2e6c2ac3_9 e = .opposed ↔ Violated check_e3bf2e6c2ac3_9 e :=
  conflict_iff _ _
example : tests check_e3bf2e6c2ac3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十七条（节选）　确需分期建设的，建设单位应当在建设工程设计方案中明确分期建设和分期实施年限，并依照规划条件优先建设基础设施和公共服务设施。
条件下的两项义务
-/
def check_b3a1bd18e58b_47 : Branch := ⟨.dd, "确需分期建设的", "建设单位", "在建设工程设计方案中明确分期建设和分期实施年限", "依照规划条件优先建设基础设施和公共服务设施"⟩
theorem rule_b3a1bd18e58b_47 (e) :
    evaluate check_b3a1bd18e58b_47 e = .opposed ↔ Violated check_b3a1bd18e58b_47 e :=
  conflict_iff _ _
example : tests check_b3a1bd18e58b_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第十六条（节选）　经核查确有错误的，测绘地理信息主管部门或其他有关部门和单位应当及时纠正，并告知提出建议的公民、法人和其他组织。
条件下的两项义务
-/
def check_e85c6ecd56fb_16 : Branch := ⟨.dd, "经核查确有错误的", "测绘地理信息主管部门或其他有关部门和单位", "及时纠正", "告知提出建议的公民、法人和其他组织"⟩
theorem rule_e85c6ecd56fb_16 (e) :
    evaluate check_e85c6ecd56fb_16 e = .opposed ↔ Violated check_e85c6ecd56fb_16 e :=
  conflict_iff _ _
example : tests check_e85c6ecd56fb_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十六条（节选）　单位和个人应当配合网格化服务管理工作，不得阻碍网格服务管理人员依法履职。
义务与禁止
-/
def check_17b46ae77474_16 : Branch := ⟨.db, "", "单位和个人", "配合网格化服务管理工作", "阻碍网格服务管理人员依法履职"⟩
theorem rule_17b46ae77474_16 (e) :
    evaluate check_17b46ae77474_16 e = .opposed ↔ Violated check_17b46ae77474_16 e :=
  conflict_iff _ _
example : tests check_17b46ae77474_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十一条（节选）　房屋建筑工程交付使用时，建设单位应当向受让人提交房屋质量保证书、房屋使用说明书和房屋结构设计文件等有关资料，明确告知受让人房屋的基本情况、性能指标、合理使用年限、装修限度、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_2106932b6914_11 : Branch := ⟨.d, "房屋建筑工程交付使用时", "建设单位", "向受让人提交房屋质量保证书、房屋使用说明书和房屋结构设计文件等有关资料，明确告知受让人房屋的基本情况、性能指标、合理使用年限、装修限度、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_2106932b6914_11 (e) :
    evaluate check_2106932b6914_11 e = .opposed ↔ Violated check_2106932b6914_11 e :=
  conflict_iff _ _
example : tests check_2106932b6914_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十六条（节选）　发现房屋使用违法行为的，应当予以劝阻；
分句条件义务
-/
def check_2106932b6914_16 : Branch := ⟨.d, "发现房屋使用违法行为的", "", "予以劝阻", ""⟩
theorem rule_2106932b6914_16 (e) :
    evaluate check_2106932b6914_16 e = .opposed ↔ Violated check_2106932b6914_16 e :=
  conflict_iff _ _
example : tests check_2106932b6914_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三十八条（节选）　拒不依照规定搬出的，县（市）区住房和城乡建设行政主管部门应当书面责令有关人员搬出；
分句条件义务
-/
def check_2106932b6914_38 : Branch := ⟨.d, "拒不依照规定搬出的", "县（市）区住房和城乡建设行政主管部门", "书面责令有关人员搬出", ""⟩
theorem rule_2106932b6914_38 (e) :
    evaluate check_2106932b6914_38 e = .opposed ↔ Violated check_2106932b6914_38 e :=
  conflict_iff _ _
example : tests check_2106932b6914_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十条（节选）　实施产业类更新的，应当按照产业发展和转型升级导向，合理确定产业功能和业态。
分句条件义务
-/
def check_f29068d5e79f_20 : Branch := ⟨.d, "实施产业类更新的", "", "按照产业发展和转型升级导向，合理确定产业功能和业态", ""⟩
theorem rule_f29068d5e79f_20 (e) :
    evaluate check_f29068d5e79f_20 e = .opposed ↔ Violated check_f29068d5e79f_20 e :=
  conflict_iff _ _
example : tests check_f29068d5e79f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十九条（节选）　经批准的，应当就近易地补建相同等级、面积的城市绿地。
分句条件义务
-/
def check_ff74d3ef57ae_29 : Branch := ⟨.d, "经批准的", "", "就近易地补建相同等级、面积的城市绿地", ""⟩
theorem rule_ff74d3ef57ae_29 (e) :
    evaluate check_ff74d3ef57ae_29 e = .opposed ↔ Violated check_ff74d3ef57ae_29 e :=
  conflict_iff _ _
example : tests check_ff74d3ef57ae_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第三十一条（节选）　因立体绿化所依附的建（构）筑物改建、扩建、修缮等确需临时占用、拆除立体绿化的，应当在占用、拆除前向城市绿化行政主管部门报告，并在改建、扩建、修缮完成后及时恢复立体绿化。
条件下的两项义务
-/
def check_ff74d3ef57ae_31 : Branch := ⟨.dd, "因立体绿化所依附的建（构）筑物改建、扩建、修缮等确需临时占用、拆除立体绿化的", "", "在占用、拆除前向城市绿化行政主管部门报告", "在改建、扩建、修缮完成后及时恢复立体绿化"⟩
theorem rule_ff74d3ef57ae_31 (e) :
    evaluate check_ff74d3ef57ae_31 e = .opposed ↔ Violated check_ff74d3ef57ae_31 e :=
  conflict_iff _ _
example : tests check_ff74d3ef57ae_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十一条（节选）　机动车、船舶所有人或者驾驶人员应当配合相关部门的监督抽测，不得拒绝、阻挠。
义务与禁止
-/
def check_32273f68a95a_41 : Branch := ⟨.db, "", "机动车、船舶所有人或者驾驶人员", "配合相关部门的监督抽测", "拒绝、阻挠"⟩
theorem rule_32273f68a95a_41 (e) :
    evaluate check_32273f68a95a_41 e = .opposed ↔ Violated check_32273f68a95a_41 e :=
  conflict_iff _ _
example : tests check_32273f68a95a_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第七条（节选）　住宅小区配套建设的学前教育设施建成后，建设单位应当按照土地出让合同的要求，及时移交给当地教育行政部门。
分句条件义务
-/
def check_7fec29b3729d_7 : Branch := ⟨.d, "住宅小区配套建设的学前教育设施建成后", "建设单位", "按照土地出让合同的要求，及时移交给当地教育行政部门", ""⟩
theorem rule_7fec29b3729d_7 (e) :
    evaluate check_7fec29b3729d_7 e = .opposed ↔ Violated check_7fec29b3729d_7 e :=
  conflict_iff _ _
example : tests check_7fec29b3729d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第十九条（节选）　学前教育机构的从业人员应当尊重、爱护儿童，不得对儿童实施体罚、变相体罚或者其他侮辱人格尊严的行为。
义务与禁止
-/
def check_7fec29b3729d_19 : Branch := ⟨.db, "", "学前教育机构的从业人员", "尊重、爱护儿童", "对儿童实施体罚、变相体罚或者其他侮辱人格尊严的行为"⟩
theorem rule_7fec29b3729d_19 (e) :
    evaluate check_7fec29b3729d_19 e = .opposed ↔ Violated check_7fec29b3729d_19 e :=
  conflict_iff _ _
example : tests check_7fec29b3729d_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十三条（节选）　学前教育机构不得收取与学龄前儿童入园挂钩的赞助费，也不得占用正常保育教育活动时间举办兴趣班、实验班并收取额外费用。
两项禁止
-/
def check_7fec29b3729d_43 : Branch := ⟨.bb, "", "学前教育机构", "收取与学龄前儿童入园挂钩的赞助费", "占用正常保育教育活动时间举办兴趣班、实验班并收取额外费用"⟩
theorem rule_7fec29b3729d_43 (e) :
    evaluate check_7fec29b3729d_43 e = .opposed ↔ Violated check_7fec29b3729d_43 e :=
  conflict_iff _ _
example : tests check_7fec29b3729d_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第二十七条（节选）　任何单位、个人不得在学校门前及其两侧规定范围设置集贸市场、摆摊设点、堆放杂物，不得依傍学校围墙搭建建（构）筑物。
两项禁止
-/
def check_d0bbd11e06a9_27 : Branch := ⟨.bb, "", "任何单位、个人", "在学校门前及其两侧规定范围设置集贸市场、摆摊设点、堆放杂物", "依傍学校围墙搭建建（构）筑物"⟩
theorem rule_d0bbd11e06a9_27 (e) :
    evaluate check_d0bbd11e06a9_27 e = .opposed ↔ Violated check_d0bbd11e06a9_27 e :=
  conflict_iff _ _
example : tests check_d0bbd11e06a9_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十六条（节选）　情形严重的，学校应当立即向主管的教育行政部门及有关部门报告；
分句条件义务
-/
def check_d0bbd11e06a9_36 : Branch := ⟨.d, "情形严重的", "学校", "立即向主管的教育行政部门及有关部门报告", ""⟩
theorem rule_d0bbd11e06a9_36 (e) :
    evaluate check_d0bbd11e06a9_36 e = .opposed ↔ Violated check_d0bbd11e06a9_36 e :=
  conflict_iff _ _
example : tests check_d0bbd11e06a9_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第五条（节选）　发现利用宗教活动场所进行违法活动的，应当及时报告。
分句条件义务
-/
def check_674c77bc9eb8_5 : Branch := ⟨.d, "发现利用宗教活动场所进行违法活动的", "", "及时报告", ""⟩
theorem rule_674c77bc9eb8_5 (e) :
    evaluate check_674c77bc9eb8_5 e = .opposed ↔ Violated check_674c77bc9eb8_5 e :=
  conflict_iff _ _
example : tests check_674c77bc9eb8_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十二条（节选）　工会劳动保障法律监督员履行职责时，应当严格遵守规定程序和工作纪律，不得徇私舞弊、收受贿赂、泄露举报人的有关情况和被调查用人单位的商业秘密。
条件下的义务与禁止
-/
def check_832f856add25_12 : Branch := ⟨.db, "工会劳动保障法律监督员履行职责时", "", "严格遵守规定程序和工作纪律", "徇私舞弊、收受贿赂、泄露举报人的有关情况和被调查用人单位的商业秘密"⟩
theorem rule_832f856add25_12 (e) :
    evaluate check_832f856add25_12 e = .opposed ↔ Violated check_832f856add25_12 e :=
  conflict_iff _ _
example : tests check_832f856add25_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十一条（节选）　用人单位接到监督意见书后，应当予以研究处理，并及时作出书面答复。
条件下的两项义务
-/
def check_832f856add25_21 : Branch := ⟨.dd, "用人单位接到监督意见书后", "", "予以研究处理", "及时作出书面答复"⟩
theorem rule_832f856add25_21 (e) :
    evaluate check_832f856add25_21 e = .opposed ↔ Violated check_832f856add25_21 e :=
  conflict_iff _ _
example : tests check_832f856add25_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十二条（节选）　有管辖权的政府有关部门收到监督建议书后，应当依法处理，并将结果及时告知工会。
条件下的两项义务
-/
def check_832f856add25_22 : Branch := ⟨.dd, "有管辖权的政府有关部门收到监督建议书后", "", "依法处理", "将结果及时告知工会"⟩
theorem rule_832f856add25_22 (e) :
    evaluate check_832f856add25_22 e = .opposed ↔ Violated check_832f856add25_22 e :=
  conflict_iff _ _
example : tests check_832f856add25_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十八条（节选）　对主要街道两侧和重点区域建筑物外立面进行装修装饰的，应当遵守有关规划管理法律、法规的规定，并符合城市容貌标准。
条件下的两项义务
-/
def check_df9634484fae_18 : Branch := ⟨.dd, "对主要街道两侧和重点区域建筑物外立面进行装修装饰的", "", "遵守有关规划管理法律、法规的规定", "符合城市容貌标准"⟩
theorem rule_df9634484fae_18 (e) :
    evaluate check_df9634484fae_18 e = .opposed ↔ Violated check_df9634484fae_18 e :=
  conflict_iff _ _
example : tests check_df9634484fae_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十条（节选）　主要街道和重点区域建筑物、构筑物临街一侧需要设置隔离设施的，应当采用透景围墙或栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观。
条件下的两项义务
-/
def check_df9634484fae_20 : Branch := ⟨.dd, "主要街道和重点区域建筑物、构筑物临街一侧需要设置隔离设施的", "", "采用透景围墙或栅栏、绿篱、花坛（池）、草坪等形式", "保持整洁、美观"⟩
theorem rule_df9634484fae_20 (e) :
    evaluate check_df9634484fae_20 e = .opposed ↔ Violated check_df9634484fae_20 e :=
  conflict_iff _ _
example : tests check_df9634484fae_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十二条（节选）　出现污损、毁坏的，管理单位应当及时清洗、维修或者更换。
分句条件义务
-/
def check_df9634484fae_22 : Branch := ⟨.d, "出现污损、毁坏的", "管理单位", "及时清洗、维修或者更换", ""⟩
theorem rule_df9634484fae_22 (e) :
    evaluate check_df9634484fae_22 e = .opposed ↔ Violated check_df9634484fae_22 e :=
  conflict_iff _ _
example : tests check_df9634484fae_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十八条（节选）　餐厨垃圾收集、运输单位应当将餐厨垃圾交由依法取得生活垃圾处置许可的餐厨垃圾资源化处理场所或者生活垃圾卫生填埋场所等餐厨垃圾处理单位进行无害化处理，不得随意进行处置。
义务与禁止
-/
def check_df9634484fae_48 : Branch := ⟨.db, "", "餐厨垃圾收集、运输单位", "将餐厨垃圾交由依法取得生活垃圾处置许可的餐厨垃圾资源化处理场所或者生活垃圾卫生填埋场所等餐厨垃圾处理单位进行无害化处理", "随意进行处置"⟩
theorem rule_df9634484fae_48 (e) :
    evaluate check_df9634484fae_48 e = .opposed ↔ Violated check_df9634484fae_48 e :=
  conflict_iff _ _
example : tests check_df9634484fae_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十一条（节选）　建设工程竣工验收后，施工单位应当及时清除剩余建筑材料、拆除临时施工设施，并按照规定及时清运、处置施工过程中产生的建筑垃圾和其他废弃物。
条件下的两项义务
-/
def check_df9634484fae_51 : Branch := ⟨.dd, "建设工程竣工验收后", "施工单位", "及时清除剩余建筑材料、拆除临时施工设施", "按照规定及时清运、处置施工过程中产生的建筑垃圾和其他废弃物"⟩
theorem rule_df9634484fae_51 (e) :
    evaluate check_df9634484fae_51 e = .opposed ↔ Violated check_df9634484fae_51 e :=
  conflict_iff _ _
example : tests check_df9634484fae_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十三条（节选）　建筑垃圾运输单位应当按照规定的路线、时间将建筑垃圾运至市容环境卫生行政主管部门确认的建筑垃圾消纳场所和中转场所，不得沿途丢弃、遗撒、随意倾倒。
义务与禁止
-/
def check_df9634484fae_53 : Branch := ⟨.db, "", "建筑垃圾运输单位", "按照规定的路线、时间将建筑垃圾运至市容环境卫生行政主管部门确认的建筑垃圾消纳场所和中转场所", "沿途丢弃、遗撒、随意倾倒"⟩
theorem rule_df9634484fae_53 (e) :
    evaluate check_df9634484fae_53 e = .opposed ↔ Violated check_df9634484fae_53 e :=
  conflict_iff _ _
example : tests check_df9634484fae_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十七条（节选）　新区开发、旧区改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时，应当按照规定的标准配套建设公共厕所、垃圾中转站等环境卫生设施，并与其主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_df9634484fae_57 : Branch := ⟨.dd, "新区开发、旧区改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时", "", "按照规定的标准配套建设公共厕所、垃圾中转站等环境卫生设施", "与其主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_df9634484fae_57 (e) :
    evaluate check_df9634484fae_57 e = .opposed ↔ Violated check_df9634484fae_57 e :=
  conflict_iff _ _
example : tests check_df9634484fae_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第六十条（节选）　任何单位和个人不得侵占、损坏、拆除、关闭环境卫生设施，不得擅自改变环境卫生设施的使用性质。
两项禁止
-/
def check_df9634484fae_60 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏、拆除、关闭环境卫生设施", "擅自改变环境卫生设施的使用性质"⟩
theorem rule_df9634484fae_60 (e) :
    evaluate check_df9634484fae_60 e = .opposed ↔ Violated check_df9634484fae_60 e :=
  conflict_iff _ _
example : tests check_df9634484fae_60 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七十条（节选）　当事人不在场的，市容环境卫生行政主管部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_df9634484fae_70 : Branch := ⟨.dd, "当事人不在场的", "市容环境卫生行政主管部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_df9634484fae_70 (e) :
    evaluate check_df9634484fae_70 e = .opposed ↔ Violated check_df9634484fae_70 e :=
  conflict_iff _ _
example : tests check_df9634484fae_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十一条（节选）　产权人或者管理人自行使用的，应当按照市政设施标准自行养护、维修，并接受市政设施主管部门的监督。
条件下的两项义务
-/
def check_d9814042bbfa_21 : Branch := ⟨.dd, "产权人或者管理人自行使用的", "", "按照市政设施标准自行养护、维修", "接受市政设施主管部门的监督"⟩
theorem rule_d9814042bbfa_21 (e) :
    evaluate check_d9814042bbfa_21 e = .opposed ↔ Violated check_d9814042bbfa_21 e :=
  conflict_iff _ _
example : tests check_d9814042bbfa_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十一条（节选）　因工程建设需要占用、挖掘城市道路的，应当根据实际情况设置临时行人交通设施，保障行人通行安全。
分句条件义务
-/
def check_d9814042bbfa_31 : Branch := ⟨.d, "因工程建设需要占用、挖掘城市道路的", "", "根据实际情况设置临时行人交通设施，保障行人通行安全", ""⟩
theorem rule_d9814042bbfa_31 (e) :
    evaluate check_d9814042bbfa_31 e = .opposed ↔ Violated check_d9814042bbfa_31 e :=
  conflict_iff _ _
example : tests check_d9814042bbfa_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十四条（节选）　需要临时封闭交通的，公安机关交通管理部门、海事管理机构和航道管理机构应当依法采取相应措施，并向社会公告。
条件下的两项义务
-/
def check_d9814042bbfa_34 : Branch := ⟨.dd, "需要临时封闭交通的", "公安机关交通管理部门、海事管理机构和航道管理机构", "依法采取相应措施", "向社会公告"⟩
theorem rule_d9814042bbfa_34 (e) :
    evaluate check_d9814042bbfa_34 e = .opposed ↔ Violated check_d9814042bbfa_34 e :=
  conflict_iff _ _
example : tests check_d9814042bbfa_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第十二条（节选）　未经依法批准，任何单位和个人不得设置广播电视发射、转播设施，不得擅自占用、干扰广播电视专用频段和频率。
条件下的两项禁止
-/
def check_645e77e2a964_12 : Branch := ⟨.bb, "未经依法批准", "任何单位和个人", "设置广播电视发射、转播设施", "擅自占用、干扰广播电视专用频段和频率"⟩
theorem rule_645e77e2a964_12 (e) :
    evaluate check_645e77e2a964_12 e = .opposed ↔ Violated check_645e77e2a964_12 e :=
  conflict_iff _ _
example : tests check_645e77e2a964_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第八条（节选）　市和县（市）市容环境卫生主管部门会同自然资源和规划、住房和城乡建设主管部门编制本级市容环境卫生设施专项规划时，应当明确建筑垃圾车船驳运码头和工程泥浆固化、资源化利用、消纳场所等设施布局、规模和用地面积等要求，并纳入本级国土空间规划体系。
条件下的两项义务
-/
def check_4308aac2db1e_8 : Branch := ⟨.dd, "市和县（市）市容环境卫生主管部门会同自然资源和规划、住房和城乡建设主管部门编制本级市容环境卫生设施专项规划时", "", "明确建筑垃圾车船驳运码头和工程泥浆固化、资源化利用、消纳场所等设施布局、规模和用地面积等要求", "纳入本级国土空间规划体系"⟩
theorem rule_4308aac2db1e_8 (e) :
    evaluate check_4308aac2db1e_8 e = .opposed ↔ Violated check_4308aac2db1e_8 e :=
  conflict_iff _ _
example : tests check_4308aac2db1e_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第十九条（节选）　施工单位确需临时贮存建设工程垃圾的，应当符合生态环境、交通安全、市容环境卫生管理规定，并不得影响周边建（构）筑物安全和居民正常生活。
条件下的义务与禁止
-/
def check_4308aac2db1e_19 : Branch := ⟨.db, "施工单位确需临时贮存建设工程垃圾的", "", "符合生态环境、交通安全、市容环境卫生管理规定", "影响周边建（构）筑物安全和居民正常生活"⟩
theorem rule_4308aac2db1e_19 (e) :
    evaluate check_4308aac2db1e_19 e = .opposed ↔ Violated check_4308aac2db1e_19 e :=
  conflict_iff _ _
example : tests check_4308aac2db1e_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十六条（节选）　按照相关法律、法规规定需要签订书面协议的，应当签订书面协议。
分句条件义务
-/
def check_47fe2886eb36_16 : Branch := ⟨.d, "按照相关法律、法规规定需要签订书面协议的", "", "签订书面协议", ""⟩
theorem rule_47fe2886eb36_16 (e) :
    evaluate check_47fe2886eb36_16 e = .opposed ↔ Violated check_47fe2886eb36_16 e :=
  conflict_iff _ _
example : tests check_47fe2886eb36_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十八条（节选）　任何组织和个人不得以志愿服务名义进行营利性活动、非法活动或者其他与志愿服务无关的活动，不得强行指派志愿者、志愿服务组织、志愿服务团队提供志愿服务。
两项禁止
-/
def check_47fe2886eb36_18 : Branch := ⟨.bb, "", "任何组织和个人", "以志愿服务名义进行营利性活动、非法活动或者其他与志愿服务无关的活动", "强行指派志愿者、志愿服务组织、志愿服务团队提供志愿服务"⟩
theorem rule_47fe2886eb36_18 (e) :
    evaluate check_47fe2886eb36_18 e = .opposed ↔ Violated check_47fe2886eb36_18 e :=
  conflict_iff _ _
example : tests check_47fe2886eb36_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第四条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
分句条件义务
-/
def check_f432637d663b_4 : Branch := ⟨.d, "慈善组织有业务主管单位的", "业务主管单位", "对其进行指导、监督", ""⟩
theorem rule_f432637d663b_4 (e) :
    evaluate check_f432637d663b_4 e = .opposed ↔ Violated check_f432637d663b_4 e :=
  conflict_iff _ _
example : tests check_f432637d663b_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十二条（节选）　合作结束后，具有公开募捐资格的慈善组织应当及时对合作项目开展绩效评估，并将评估结果向社会公开。
条件下的两项义务
-/
def check_f432637d663b_12 : Branch := ⟨.dd, "合作结束后", "具有公开募捐资格的慈善组织", "及时对合作项目开展绩效评估", "将评估结果向社会公开"⟩
theorem rule_f432637d663b_12 (e) :
    evaluate check_f432637d663b_12 e = .opposed ↔ Violated check_f432637d663b_12 e :=
  conflict_iff _ _
example : tests check_f432637d663b_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十五条（节选）　捐赠批量产品的，应当提供产品质量检验证书或者相关证明材料。
分句条件义务
-/
def check_f432637d663b_15 : Branch := ⟨.d, "捐赠批量产品的", "", "提供产品质量检验证书或者相关证明材料", ""⟩
theorem rule_f432637d663b_15 (e) :
    evaluate check_f432637d663b_15 e = .opposed ↔ Violated check_f432637d663b_15 e :=
  conflict_iff _ _
example : tests check_f432637d663b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十五条（节选）　在风貌协调区内的建（构）筑物上安装有关设施时，应当进行必要的装饰，并符合慈城古县城容貌标准。
条件下的两项义务
-/
def check_8d7238f19493_25 : Branch := ⟨.dd, "在风貌协调区内的建（构）筑物上安装有关设施时", "", "进行必要的装饰", "符合慈城古县城容貌标准"⟩
theorem rule_8d7238f19493_25 (e) :
    evaluate check_8d7238f19493_25 e = .opposed ↔ Violated check_8d7238f19493_25 e :=
  conflict_iff _ _
example : tests check_8d7238f19493_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十七条（节选）　劝阻、制止无效的，应当及时向有关行政主管部门或者街道办事处、镇（乡）人民政府报告。
分句条件义务
-/
def check_c76c2ac3b521_27 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向有关行政主管部门或者街道办事处、镇（乡）人民政府报告", ""⟩
theorem rule_c76c2ac3b521_27 (e) :
    evaluate check_c76c2ac3b521_27 e = .opposed ↔ Violated check_c76c2ac3b521_27 e :=
  conflict_iff _ _
example : tests check_c76c2ac3b521_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十八条（节选）　对其中属于违法行为的，应当及时告知有关行政主管部门。
分句条件义务
-/
def check_c76c2ac3b521_28 : Branch := ⟨.d, "对其中属于违法行为的", "", "及时告知有关行政主管部门", ""⟩
theorem rule_c76c2ac3b521_28 (e) :
    evaluate check_c76c2ac3b521_28 e = .opposed ↔ Violated check_c76c2ac3b521_28 e :=
  conflict_iff _ _
example : tests check_c76c2ac3b521_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第十七条（节选）　在古文化遗址、古墓葬和地下、水下文物埋藏区等文物保护点的保护范围内进行工程建设的，建设单位应当在工程建设项目选址确定之前，申请文物行政部门组织进行地下文物勘探。
分句条件义务
-/
def check_d78dbc6c625a_17 : Branch := ⟨.d, "在古文化遗址、古墓葬和地下、水下文物埋藏区等文物保护点的保护范围内进行工程建设的", "建设单位", "在工程建设项目选址确定之前，申请文物行政部门组织进行地下文物勘探", ""⟩
theorem rule_d78dbc6c625a_17 (e) :
    evaluate check_d78dbc6c625a_17 e = .opposed ↔ Violated check_d78dbc6c625a_17 e :=
  conflict_iff _ _
example : tests check_d78dbc6c625a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第二十条（节选）　文物保护点改变用途的，应当报公布该文物保护点的文物行政部门备案，并不得改变文物原状和危害文物安全。
条件下的义务与禁止
-/
def check_d78dbc6c625a_20 : Branch := ⟨.db, "文物保护点改变用途的", "", "报公布该文物保护点的文物行政部门备案", "改变文物原状和危害文物安全"⟩
theorem rule_d78dbc6c625a_20 (e) :
    evaluate check_d78dbc6c625a_20 e = .opposed ↔ Violated check_d78dbc6c625a_20 e :=
  conflict_iff _ _
example : tests check_d78dbc6c625a_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第十条（节选）　投资主管部门在审批、核准旅游景区建设项目时，应当书面征求同级旅游主管部门和有关部门的意见；
分句条件义务
-/
def check_3973bc4a6843_10 : Branch := ⟨.d, "投资主管部门在审批、核准旅游景区建设项目时", "", "书面征求同级旅游主管部门和有关部门的意见", ""⟩
theorem rule_3973bc4a6843_10 (e) :
    evaluate check_3973bc4a6843_10 e = .opposed ↔ Violated check_3973bc4a6843_10 e :=
  conflict_iff _ _
example : tests check_3973bc4a6843_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第十四条（节选）　旅游景区建设项目建成后，建设单位应当按照有关规定及时组织竣工验收,并通知旅游主管部门参加。
分句条件义务
-/
def check_3973bc4a6843_14 : Branch := ⟨.d, "旅游景区建设项目建成后", "建设单位", "按照有关规定及时组织竣工验收,并通知旅游主管部门参加", ""⟩
theorem rule_3973bc4a6843_14 (e) :
    evaluate check_3973bc4a6843_14 e = .opposed ↔ Violated check_3973bc4a6843_14 e :=
  conflict_iff _ _
example : tests check_3973bc4a6843_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第三十一条（节选）　行为人拒不改正或者情节严重的，应当及时通知有关部门依法予以处理；
分句条件义务
-/
def check_3973bc4a6843_31 : Branch := ⟨.d, "行为人拒不改正或者情节严重的", "", "及时通知有关部门依法予以处理", ""⟩
theorem rule_3973bc4a6843_31 (e) :
    evaluate check_3973bc4a6843_31 e = .opposed ↔ Violated check_3973bc4a6843_31 e :=
  conflict_iff _ _
example : tests check_3973bc4a6843_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十一条（节选）　单位破产、解散或者关闭的，应当在六个月内对档案进行清理、鉴定和整理，并向市或区县（市）综合档案馆或专业（行业）管理部门的档案工作机构移交。
条件下的两项义务
-/
def check_3cae32e0732e_21 : Branch := ⟨.dd, "单位破产、解散或者关闭的", "", "在六个月内对档案进行清理、鉴定和整理", "向市或区县（市）综合档案馆或专业（行业）管理部门的档案工作机构移交"⟩
theorem rule_3cae32e0732e_21 (e) :
    evaluate check_3cae32e0732e_21 e = .opposed ↔ Violated check_3cae32e0732e_21 e :=
  conflict_iff _ _
example : tests check_3cae32e0732e_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十二条（节选）　需要赠送、交换、出卖其复制件的，必须遵守国家保密规定，并按照国家有关规定办理。
条件下的两项义务
-/
def check_3cae32e0732e_22 : Branch := ⟨.dd, "需要赠送、交换、出卖其复制件的", "", "遵守国家保密规定", "按照国家有关规定办理"⟩
theorem rule_3cae32e0732e_22 (e) :
    evaluate check_3cae32e0732e_22 e = .opposed ↔ Violated check_3cae32e0732e_22 e :=
  conflict_iff _ _
example : tests check_3cae32e0732e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第十一条（节选）　举办者参加学校理事会、董事会或者其他形式决策机构的，应当依照学校章程规定的权限和程序，参与学校的办学与管理活动。
分句条件义务
-/
def check_3ee3c60b51c1_11 : Branch := ⟨.d, "举办者参加学校理事会、董事会或者其他形式决策机构的", "", "依照学校章程规定的权限和程序，参与学校的办学与管理活动", ""⟩
theorem rule_3ee3c60b51c1_11 (e) :
    evaluate check_3ee3c60b51c1_11 e = .opposed ↔ Violated check_3ee3c60b51c1_11 e :=
  conflict_iff _ _
example : tests check_3ee3c60b51c1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十一条（节选）　民办学校学生办理注册、缴费手续后提出退学的，学校应当按照市价格主管部门和教育行政部门的规定，办理退费手续。
分句条件义务
-/
def check_3ee3c60b51c1_21 : Branch := ⟨.d, "民办学校学生办理注册、缴费手续后提出退学的", "学校", "按照市价格主管部门和教育行政部门的规定，办理退费手续", ""⟩
theorem rule_3ee3c60b51c1_21 (e) :
    evaluate check_3ee3c60b51c1_21 e = .opposed ↔ Violated check_3ee3c60b51c1_21 e :=
  conflict_iff _ _
example : tests check_3ee3c60b51c1_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十三条（节选）　气象灾害消除后，市和区县（市）人民政府应当及时解除有关应急处置措施，并向社会公告。
条件下的两项义务
-/
def check_8699ace607c4_23 : Branch := ⟨.dd, "气象灾害消除后", "市和区县（市）人民政府", "及时解除有关应急处置措施", "向社会公告"⟩
theorem rule_8699ace607c4_23 (e) :
    evaluate check_8699ace607c4_23 e = .opposed ↔ Violated check_8699ace607c4_23 e :=
  conflict_iff _ _
example : tests check_8699ace607c4_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十八条（节选）　未经设计审核或者设计审核不合格的，不得施工；
分句条件禁止
-/
def check_8699ace607c4_28 : Branch := ⟨.b, "未经设计审核或者设计审核不合格的", "", "施工", ""⟩
theorem rule_8699ace607c4_28 (e) :
    evaluate check_8699ace607c4_28 e = .opposed ↔ Violated check_8699ace607c4_28 e :=
  conflict_iff _ _
example : tests check_8699ace607c4_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十二条（节选）　涉及取用地下水的，应当提交有资质的技术部门的水文地质勘察资料；
分句条件义务
-/
def check_684860845023_12 : Branch := ⟨.d, "涉及取用地下水的", "", "提交有资质的技术部门的水文地质勘察资料", ""⟩
theorem rule_684860845023_12 (e) :
    evaluate check_684860845023_12 e = .opposed ↔ Violated check_684860845023_12 e :=
  conflict_iff _ _
example : tests check_684860845023_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十五条（节选）　造成损失的，应当赔偿损失。
分句条件义务
-/
def check_684860845023_25 : Branch := ⟨.d, "造成损失的", "", "赔偿损失", ""⟩
theorem rule_684860845023_25 (e) :
    evaluate check_684860845023_25 e = .opposed ↔ Violated check_684860845023_25 e :=
  conflict_iff _ _
example : tests check_684860845023_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十七条（节选）　需设置水污染防治设施的，必须与主体工程同时设计、同时施工、同时投产。
分句条件义务
-/
def check_684860845023_27 : Branch := ⟨.d, "需设置水污染防治设施的", "", "与主体工程同时设计、同时施工、同时投产", ""⟩
theorem rule_684860845023_27 (e) :
    evaluate check_684860845023_27 e = .opposed ↔ Violated check_684860845023_27 e :=
  conflict_iff _ _
example : tests check_684860845023_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十一条（节选）　对他方造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_684860845023_31 : Branch := ⟨.d, "对他方造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_684860845023_31 (e) :
    evaluate check_684860845023_31 e = .opposed ↔ Violated check_684860845023_31 e :=
  conflict_iff _ _
example : tests check_684860845023_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第九条（节选）　新建、改（扩）建项目涉及河道水域的，应当符合河道水域保护规划和相关控制性详细规划的要求，不得缩减该建设项目地块红线范围内的河道基本水面率。
条件下的义务与禁止
-/
def check_4b613b7f200e_9 : Branch := ⟨.db, "新建、改（扩）建项目涉及河道水域的", "", "符合河道水域保护规划和相关控制性详细规划的要求", "缩减该建设项目地块红线范围内的河道基本水面率"⟩
theorem rule_4b613b7f200e_9 (e) :
    evaluate check_4b613b7f200e_9 e = .opposed ↔ Violated check_4b613b7f200e_9 e :=
  conflict_iff _ _
example : tests check_4b613b7f200e_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第十三条（节选）　未经合法性审查或者经审查不合法的，不得提交决策机关讨论、发布文件、作出决定、签订合同。
分句条件禁止
-/
def check_baaeaea0ec70_13 : Branch := ⟨.b, "未经合法性审查或者经审查不合法的", "", "提交决策机关讨论、发布文件、作出决定、签订合同", ""⟩
theorem rule_baaeaea0ec70_13 (e) :
    evaluate check_baaeaea0ec70_13 e = .opposed ↔ Violated check_baaeaea0ec70_13 e :=
  conflict_iff _ _
example : tests check_baaeaea0ec70_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第三十一条（节选）　村民委员会成员侵害村集体以及村民合法权益的，区县（市）人民政府及其相关部门和乡（镇）人民政府应当责令改正；
分句条件义务
-/
def check_baaeaea0ec70_31 : Branch := ⟨.d, "村民委员会成员侵害村集体以及村民合法权益的", "区县（市）人民政府及其相关部门和乡（镇）人民政府", "责令改正", ""⟩
theorem rule_baaeaea0ec70_31 (e) :
    evaluate check_baaeaea0ec70_31 e = .opposed ↔ Violated check_baaeaea0ec70_31 e :=
  conflict_iff _ _
example : tests check_baaeaea0ec70_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十条（节选）　因不可抗力或者突发事件原因需要调整供气量或者暂停供气的，应当通过电视、网络、移动电话、固定电话等媒介及时告知用户，并报告燃气主管部门；
条件下的两项义务
-/
def check_96e9ff15fea7_20 : Branch := ⟨.dd, "因不可抗力或者突发事件原因需要调整供气量或者暂停供气的", "", "通过电视、网络、移动电话、固定电话等媒介及时告知用户", "报告燃气主管部门"⟩
theorem rule_96e9ff15fea7_20 (e) :
    evaluate check_96e9ff15fea7_20 e = .opposed ↔ Violated check_96e9ff15fea7_20 e :=
  conflict_iff _ _
example : tests check_96e9ff15fea7_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十五条（节选）　确需在燃气设施安全保护范围内从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，建设单位、施工单位应当与燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件下的两项义务
-/
def check_96e9ff15fea7_25 : Branch := ⟨.dd, "确需在燃气设施安全保护范围内从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的", "建设单位、施工单位", "与燃气经营者共同制定燃气设施保护方案", "采取相应的安全保护措施"⟩
theorem rule_96e9ff15fea7_25 (e) :
    evaluate check_96e9ff15fea7_25 e = .opposed ↔ Violated check_96e9ff15fea7_25 e :=
  conflict_iff _ _
example : tests check_96e9ff15fea7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十七条（节选）　因施工造成燃气设施损坏的，建设单位或者施工单位应当为燃气经营者抢修提供便利，并依法承担相应责任。
条件下的两项义务
-/
def check_96e9ff15fea7_27 : Branch := ⟨.dd, "因施工造成燃气设施损坏的", "建设单位或者施工单位", "为燃气经营者抢修提供便利", "依法承担相应责任"⟩
theorem rule_96e9ff15fea7_27 (e) :
    evaluate check_96e9ff15fea7_27 e = .opposed ↔ Violated check_96e9ff15fea7_27 e :=
  conflict_iff _ _
example : tests check_96e9ff15fea7_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十八条（节选）　管道燃气用户改装、拆除其维护范围内的管道燃气设施的，应当征得管道燃气经营者的同意，并应当委托由具有相应资质的企业实施。
条件下的两项义务
-/
def check_96e9ff15fea7_38 : Branch := ⟨.dd, "管道燃气用户改装、拆除其维护范围内的管道燃气设施的", "", "征得管道燃气经营者的同意", "委托由具有相应资质的企业实施"⟩
theorem rule_96e9ff15fea7_38 (e) :
    evaluate check_96e9ff15fea7_38 e = .opposed ↔ Violated check_96e9ff15fea7_38 e :=
  conflict_iff _ _
example : tests check_96e9ff15fea7_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十条（节选）　瓶装燃气经营者应当根据购销成本合理确定燃气销售价格，不得串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为。
义务与禁止
-/
def check_96e9ff15fea7_40 : Branch := ⟨.db, "", "瓶装燃气经营者", "根据购销成本合理确定燃气销售价格", "串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为"⟩
theorem rule_96e9ff15fea7_40 (e) :
    evaluate check_96e9ff15fea7_40 e = .opposed ↔ Violated check_96e9ff15fea7_40 e :=
  conflict_iff _ _
example : tests check_96e9ff15fea7_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十二条（节选）　环境保护主管部门核发排污许可证时，应当根据国家和省有关规定，分别确定排污许可证正本和副本载明的事项。
分句条件义务
-/
def check_2acdb610d04e_12 : Branch := ⟨.d, "环境保护主管部门核发排污许可证时", "", "根据国家和省有关规定，分别确定排污许可证正本和副本载明的事项", ""⟩
theorem rule_2acdb610d04e_12 (e) :
    evaluate check_2acdb610d04e_12 e = .opposed ↔ Violated check_2acdb610d04e_12 e :=
  conflict_iff _ _
example : tests check_2acdb610d04e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十八条（节选）　对拒绝重新归集的，应当及时报告市容环境卫生主管部门或者乡（镇）人民政府、街道办事处处理。
分句条件义务
-/
def check_1532cc55f251_28 : Branch := ⟨.d, "对拒绝重新归集的", "", "及时报告市容环境卫生主管部门或者乡（镇）人民政府、街道办事处处理", ""⟩
theorem rule_1532cc55f251_28 (e) :
    evaluate check_1532cc55f251_28 e = .opposed ↔ Violated check_1532cc55f251_28 e :=
  conflict_iff _ _
example : tests check_1532cc55f251_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十四条（节选）　确需在河道内设置桥墩、桩墩的，应当符合防洪、通航标准和相关技术规范，并具备与河道通航船舶等级相适应的防撞能力。
条件下的两项义务
-/
def check_786be5bc8a2a_14 : Branch := ⟨.dd, "确需在河道内设置桥墩、桩墩的", "", "符合防洪、通航标准和相关技术规范", "具备与河道通航船舶等级相适应的防撞能力"⟩
theorem rule_786be5bc8a2a_14 (e) :
    evaluate check_786be5bc8a2a_14 e = .opposed ↔ Violated check_786be5bc8a2a_14 e :=
  conflict_iff _ _
example : tests check_786be5bc8a2a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十六条（节选）　在保修期内发生质量问题的，建设单位应当履行保修义务，并依法对造成的损失承担赔偿责任。
条件下的两项义务
-/
def check_9d4dc449bf19_16 : Branch := ⟨.dd, "在保修期内发生质量问题的", "建设单位", "履行保修义务", "依法对造成的损失承担赔偿责任"⟩
theorem rule_9d4dc449bf19_16 (e) :
    evaluate check_9d4dc449bf19_16 e = .opposed ↔ Violated check_9d4dc449bf19_16 e :=
  conflict_iff _ _
example : tests check_9d4dc449bf19_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十五条（节选）　有关单位在矛盾纠纷化解过程中发现有直接利害关系第三人的，应当及时通知其参加；
分句条件义务
-/
def check_0e4e72e7324c_15 : Branch := ⟨.d, "有关单位在矛盾纠纷化解过程中发现有直接利害关系第三人的", "", "及时通知其参加", ""⟩
theorem rule_0e4e72e7324c_15 (e) :
    evaluate check_0e4e72e7324c_15 e = .opposed ↔ Violated check_0e4e72e7324c_15 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十七条（节选）　没有约定的，有关单位应当以三十日为调解期限。
分句条件义务
-/
def check_0e4e72e7324c_17 : Branch := ⟨.d, "没有约定的", "有关单位", "以三十日为调解期限", ""⟩
theorem rule_0e4e72e7324c_17 (e) :
    evaluate check_0e4e72e7324c_17 e = .opposed ↔ Violated check_0e4e72e7324c_17 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第二十条（节选）　对可能引发强烈社会反响或者给国家、集体财产和公民生命财产造成严重损失的重大事件的，应当及时报告属地人民政府。
分句条件义务
-/
def check_0e4e72e7324c_20 : Branch := ⟨.d, "对可能引发强烈社会反响或者给国家、集体财产和公民生命财产造成严重损失的重大事件的", "", "及时报告属地人民政府", ""⟩
theorem rule_0e4e72e7324c_20 (e) :
    evaluate check_0e4e72e7324c_20 e = .opposed ↔ Violated check_0e4e72e7324c_20 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第二十二条（节选）　当事人不愿调解或者调解不成的，应当及时作出裁决。
分句条件义务
-/
def check_0e4e72e7324c_22 : Branch := ⟨.d, "当事人不愿调解或者调解不成的", "", "及时作出裁决", ""⟩
theorem rule_0e4e72e7324c_22 (e) :
    evaluate check_0e4e72e7324c_22 e = .opposed ↔ Violated check_0e4e72e7324c_22 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第二十三条（节选）　当事人不愿调解或者调解不成的，应当及时作出行政裁决。
分句条件义务
-/
def check_0e4e72e7324c_23 : Branch := ⟨.d, "当事人不愿调解或者调解不成的", "", "及时作出行政裁决", ""⟩
theorem rule_0e4e72e7324c_23 (e) :
    evaluate check_0e4e72e7324c_23 e = .opposed ↔ Violated check_0e4e72e7324c_23 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第二十七条（节选）　对当事人不愿调解或者调解不成的，人民法院应当及时将案件转入审理程序。
分句条件义务
-/
def check_0e4e72e7324c_27 : Branch := ⟨.d, "对当事人不愿调解或者调解不成的", "人民法院", "及时将案件转入审理程序", ""⟩
theorem rule_0e4e72e7324c_27 (e) :
    evaluate check_0e4e72e7324c_27 e = .opposed ↔ Violated check_0e4e72e7324c_27 e :=
  conflict_iff _ _
example : tests check_0e4e72e7324c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十七条（节选）　公共管理机构存在政务失信记录的，应当依法追究相应的主体责任，并按照有关规定取消其参加各类选优评先的资格；
条件下的两项义务
-/
def check_ad1ef6f1b9bd_27 : Branch := ⟨.dd, "公共管理机构存在政务失信记录的", "", "依法追究相应的主体责任", "按照有关规定取消其参加各类选优评先的资格"⟩
theorem rule_ad1ef6f1b9bd_27 (e) :
    evaluate check_ad1ef6f1b9bd_27 e = .opposed ↔ Violated check_ad1ef6f1b9bd_27 e :=
  conflict_iff _ _
example : tests check_ad1ef6f1b9bd_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十四条（节选）　医疗机构发现住院治疗的精神障碍者未办理出院手续擅自离院的，应当立即寻找并及时通知其监护人或者近亲属；
分句条件义务
-/
def check_37398e1d1bef_34 : Branch := ⟨.d, "医疗机构发现住院治疗的精神障碍者未办理出院手续擅自离院的", "", "立即寻找并及时通知其监护人或者近亲属", ""⟩
theorem rule_37398e1d1bef_34 (e) :
    evaluate check_37398e1d1bef_34 e = .opposed ↔ Violated check_37398e1d1bef_34 e :=
  conflict_iff _ _
example : tests check_37398e1d1bef_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第九条（节选）　公安机关对符合条件的，应当核发焰火燃放许可证，并将许可燃放的时间、地点、种类、规格、数量向社会公告。
条件下的两项义务
-/
def check_e866cfd8a3b3_9 : Branch := ⟨.dd, "公安机关对符合条件的", "", "核发焰火燃放许可证", "将许可燃放的时间、地点、种类、规格、数量向社会公告"⟩
theorem rule_e866cfd8a3b3_9 (e) :
    evaluate check_e866cfd8a3b3_9 e = .opposed ↔ Violated check_e866cfd8a3b3_9 e :=
  conflict_iff _ _
example : tests check_e866cfd8a3b3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第十三条（节选）　造成国家、集体财产损失或者他人人身伤害、财产损失的，应当依法承担赔偿责任；
分句条件义务
-/
def check_e866cfd8a3b3_13 : Branch := ⟨.d, "造成国家、集体财产损失或者他人人身伤害、财产损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_e866cfd8a3b3_13 (e) :
    evaluate check_e866cfd8a3b3_13 e = .opposed ↔ Violated check_e866cfd8a3b3_13 e :=
  conflict_iff _ _
example : tests check_e866cfd8a3b3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十一条（节选）　对上岗实习的，应当给予适当的劳动报酬。
分句条件义务
-/
def check_e16403980e23_11 : Branch := ⟨.d, "对上岗实习的", "", "给予适当的劳动报酬", ""⟩
theorem rule_e16403980e23_11 (e) :
    evaluate check_e16403980e23_11 e = .opposed ↔ Violated check_e16403980e23_11 e :=
  conflict_iff _ _
example : tests check_e16403980e23_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十六条（节选）　房地产开发企业在销售商品房时，应当向购买人明示所售商品房的能源消耗指标、节能措施和保护、围护结构保温隔热性能指标、保温工程保修期等信息，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明。
条件下的两项义务
-/
def check_1787aa1f89ec_26 : Branch := ⟨.dd, "房地产开发企业在销售商品房时", "", "向购买人明示所售商品房的能源消耗指标、节能措施和保护、围护结构保温隔热性能指标、保温工程保修期等信息", "在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明"⟩
theorem rule_1787aa1f89ec_26 (e) :
    evaluate check_1787aa1f89ec_26 e = .opposed ↔ Violated check_1787aa1f89ec_26 e :=
  conflict_iff _ _
example : tests check_1787aa1f89ec_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十条（节选）　建设单位应当按照建设工程规划许可证的内容进行建设，不得变更涉菜市场建设工程规划许可的强制性内容。
义务与禁止
-/
def check_e4bc445c2a98_10 : Branch := ⟨.db, "", "建设单位", "按照建设工程规划许可证的内容进行建设", "变更涉菜市场建设工程规划许可的强制性内容"⟩
theorem rule_e4bc445c2a98_10 (e) :
    evaluate check_e4bc445c2a98_10 e = .opposed ↔ Violated check_e4bc445c2a98_10 e :=
  conflict_iff _ _
example : tests check_e4bc445c2a98_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十一条（节选）　菜市场设施建设和服务管理符合相应规范的，市和区县（市）人民政府应当给予资金支持，并将相关情况向社会公布。
条件下的两项义务
-/
def check_e4bc445c2a98_11 : Branch := ⟨.dd, "菜市场设施建设和服务管理符合相应规范的", "市和区县（市）人民政府", "给予资金支持", "将相关情况向社会公布"⟩
theorem rule_e4bc445c2a98_11 (e) :
    evaluate check_e4bc445c2a98_11 e = .opposed ↔ Violated check_e4bc445c2a98_11 e :=
  conflict_iff _ _
example : tests check_e4bc445c2a98_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十六条（节选）　菜市场经依法登记的，任何单位和个人不得擅自关闭或者停止其经营，不得擅自将菜市场全部或者部分营业面积采取分割出租、转让等方式调整为其他用途。
条件下的两项禁止
-/
def check_e4bc445c2a98_26 : Branch := ⟨.bb, "菜市场经依法登记的", "任何单位和个人", "擅自关闭或者停止其经营", "擅自将菜市场全部或者部分营业面积采取分割出租、转让等方式调整为其他用途"⟩
theorem rule_e4bc445c2a98_26 (e) :
    evaluate check_e4bc445c2a98_26 e = .opposed ↔ Violated check_e4bc445c2a98_26 e :=
  conflict_iff _ _
example : tests check_e4bc445c2a98_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十四条（节选）　超过标准排放污染物的，应当依法限期治理；
分句条件义务
-/
def check_28c97f0a803d_14 : Branch := ⟨.d, "超过标准排放污染物的", "", "依法限期治理", ""⟩
theorem rule_28c97f0a803d_14 (e) :
    evaluate check_28c97f0a803d_14 e = .opposed ↔ Violated check_28c97f0a803d_14 e :=
  conflict_iff _ _
example : tests check_28c97f0a803d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十五条（节选）　确需围海、填海的，应当报经市以上人民政府批准。
分句条件义务
-/
def check_28c97f0a803d_35 : Branch := ⟨.d, "确需围海、填海的", "", "报经市以上人民政府批准", ""⟩
theorem rule_28c97f0a803d_35 (e) :
    evaluate check_28c97f0a803d_35 e = .opposed ↔ Violated check_28c97f0a803d_35 e :=
  conflict_iff _ _
example : tests check_28c97f0a803d_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十八条（节选）　因科学研究、技术推广等需要引进外来海洋动植物物种的，应当按照有关法律、法规规定报有关部门批准，并先在指定的区域进行完全可控制的试验和论证。
条件下的两项义务
-/
def check_28c97f0a803d_38 : Branch := ⟨.dd, "因科学研究、技术推广等需要引进外来海洋动植物物种的", "", "按照有关法律、法规规定报有关部门批准", "先在指定的区域进行完全可控制的试验和论证"⟩
theorem rule_28c97f0a803d_38 (e) :
    evaluate check_28c97f0a803d_38 e = .opposed ↔ Violated check_28c97f0a803d_38 e :=
  conflict_iff _ _
example : tests check_28c97f0a803d_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第九条（节选）　已经建在受山洪威胁的地方的，应当采取兴修防洪工程设施、控制建设等防御措施。
分句条件义务
-/
def check_80df588a594a_9 : Branch := ⟨.d, "已经建在受山洪威胁的地方的", "", "采取兴修防洪工程设施、控制建设等防御措施", ""⟩
theorem rule_80df588a594a_9 (e) :
    evaluate check_80df588a594a_9 e = .opposed ↔ Violated check_80df588a594a_9 e :=
  conflict_iff _ _
example : tests check_80df588a594a_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十七条（节选）　在台风（热带风暴）影响期间，各级防汛指挥机构和各有关部门应当按照防御台风（热带风暴）暴雨工作方案组织防汛抗洪工作，服从市防汛指挥机构统一调度。
分句条件义务
-/
def check_80df588a594a_27 : Branch := ⟨.d, "在台风（热带风暴）影响期间", "各级防汛指挥机构和各有关部门", "按照防御台风（热带风暴）暴雨工作方案组织防汛抗洪工作，服从市防汛指挥机构统一调度", ""⟩
theorem rule_80df588a594a_27 (e) :
    evaluate check_80df588a594a_27 e = .opposed ↔ Violated check_80df588a594a_27 e :=
  conflict_iff _ _
example : tests check_80df588a594a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十一条（节选）　任何单位和个人不得冒用院前医疗急救专用标志图案，不得假冒急救车辆执行院前医疗急救服务任务。
两项禁止
-/
def check_459dbc8a5f25_11 : Branch := ⟨.bb, "", "任何单位和个人", "冒用院前医疗急救专用标志图案", "假冒急救车辆执行院前医疗急救服务任务"⟩
theorem rule_459dbc8a5f25_11 (e) :
    evaluate check_459dbc8a5f25_11 e = .opposed ↔ Violated check_459dbc8a5f25_11 e :=
  conflict_iff _ _
example : tests check_459dbc8a5f25_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
