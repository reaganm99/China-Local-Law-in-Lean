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

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十六条（节选）　涉及跨区域重大线性基础设施布局调整的，应当征求相关部门的意见。
分句条件义务
-/
def check_22c08332ab1d_26 : Branch := ⟨.d, "涉及跨区域重大线性基础设施布局调整的", "", "征求相关部门的意见", ""⟩
theorem rule_22c08332ab1d_26 (e) :
    evaluate check_22c08332ab1d_26 e = .opposed ↔ Violated check_22c08332ab1d_26 e :=
  conflict_iff _ _
example : tests check_22c08332ab1d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十二条（节选）　专利权作价出资涉及国有资产的，应当按照国有资产管理的有关规定进行。
分句条件义务
-/
def check_515045575a24_12 : Branch := ⟨.d, "专利权作价出资涉及国有资产的", "", "按照国有资产管理的有关规定进行", ""⟩
theorem rule_515045575a24_12 (e) :
    evaluate check_515045575a24_12 e = .opposed ↔ Violated check_515045575a24_12 e :=
  conflict_iff _ _
example : tests check_515045575a24_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十一条（节选）　任何单位和个人不得破坏村庄公共绿地，不得损毁花木。
两项禁止
-/
def check_b5495c42a799_11 : Branch := ⟨.bb, "", "任何单位和个人", "破坏村庄公共绿地", "损毁花木"⟩
theorem rule_b5495c42a799_11 (e) :
    evaluate check_b5495c42a799_11 e = .opposed ↔ Violated check_b5495c42a799_11 e :=
  conflict_iff _ _
example : tests check_b5495c42a799_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十三条（节选）　人民调解委员会认为当事人的申请不符合受理条件的，应当告知当事人按照法律、法规规定提请有关行政机关处理或者向人民法院起诉；
分句条件义务
-/
def check_dffff1f9936f_23 : Branch := ⟨.d, "人民调解委员会认为当事人的申请不符合受理条件的", "", "告知当事人按照法律、法规规定提请有关行政机关处理或者向人民法院起诉", ""⟩
theorem rule_dffff1f9936f_23 (e) :
    evaluate check_dffff1f9936f_23 e = .opposed ↔ Violated check_dffff1f9936f_23 e :=
  conflict_iff _ _
example : tests check_dffff1f9936f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十七条（节选）　对达成调解协议的，人民调解委员会应当向纠纷当事人宣布调解协议；
分句条件义务
-/
def check_dffff1f9936f_37 : Branch := ⟨.d, "对达成调解协议的", "人民调解委员会", "向纠纷当事人宣布调解协议", ""⟩
theorem rule_dffff1f9936f_37 (e) :
    evaluate check_dffff1f9936f_37 e = .opposed ↔ Violated check_dffff1f9936f_37 e :=
  conflict_iff _ _
example : tests check_dffff1f9936f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十八条（节选）　实行庭式调解的，应当制作调解笔录。
分句条件义务
-/
def check_dffff1f9936f_38 : Branch := ⟨.d, "实行庭式调解的", "", "制作调解笔录", ""⟩
theorem rule_dffff1f9936f_38 (e) :
    evaluate check_dffff1f9936f_38 e = .opposed ↔ Violated check_dffff1f9936f_38 e :=
  conflict_iff _ _
example : tests check_dffff1f9936f_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十条（节选）　临时决定举办的，应当于活动举办三十日前报会展业主管部门备案。
分句条件义务
-/
def check_4334ea68a10f_20 : Branch := ⟨.d, "临时决定举办的", "", "于活动举办三十日前报会展业主管部门备案", ""⟩
theorem rule_4334ea68a10f_20 (e) :
    evaluate check_4334ea68a10f_20 e = .opposed ↔ Violated check_4334ea68a10f_20 e :=
  conflict_iff _ _
example : tests check_4334ea68a10f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十二条（节选）　确需取消或者变更的，应当依法办理相关手续，及时告知参展单位并按照合同约定妥善处理有关事宜；
分句条件义务
-/
def check_4334ea68a10f_22 : Branch := ⟨.d, "确需取消或者变更的", "", "依法办理相关手续，及时告知参展单位并按照合同约定妥善处理有关事宜", ""⟩
theorem rule_4334ea68a10f_22 (e) :
    evaluate check_4334ea68a10f_22 e = .opposed ↔ Violated check_4334ea68a10f_22 e :=
  conflict_iff _ _
example : tests check_4334ea68a10f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十一条（节选）　处理居民数字健康档案中涉及生物识别、医疗健康等敏感个人信息的，应当取得个人的单独同意；
分句条件义务
-/
def check_f7979d994ea1_11 : Branch := ⟨.d, "处理居民数字健康档案中涉及生物识别、医疗健康等敏感个人信息的", "", "取得个人的单独同意", ""⟩
theorem rule_f7979d994ea1_11 (e) :
    evaluate check_f7979d994ea1_11 e = .opposed ↔ Violated check_f7979d994ea1_11 e :=
  conflict_iff _ _
example : tests check_f7979d994ea1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十七条（节选）　任何单位和个人不得擅自改变住宅区的公共体育设施的建设项目，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_30e8f663053d_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变住宅区的公共体育设施的建设项目", "缩小其建设规模和降低其用地指标"⟩
theorem rule_30e8f663053d_17 (e) :
    evaluate check_30e8f663053d_17 e = .opposed ↔ Violated check_30e8f663053d_17 e :=
  conflict_iff _ _
example : tests check_30e8f663053d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十五条（节选）　任何组织和个人不得侵占、破坏公共体育设施，不得擅自改变公共体育设施的使用性质。
两项禁止
-/
def check_30e8f663053d_25 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、破坏公共体育设施", "擅自改变公共体育设施的使用性质"⟩
theorem rule_30e8f663053d_25 (e) :
    evaluate check_30e8f663053d_25 e = .opposed ↔ Violated check_30e8f663053d_25 e :=
  conflict_iff _ _
example : tests check_30e8f663053d_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第三十条（节选）　造成设施损坏的，应当赔偿损失。
分句条件义务
-/
def check_30e8f663053d_30 : Branch := ⟨.d, "造成设施损坏的", "", "赔偿损失", ""⟩
theorem rule_30e8f663053d_30 (e) :
    evaluate check_30e8f663053d_30 e = .opposed ↔ Violated check_30e8f663053d_30 e :=
  conflict_iff _ _
example : tests check_30e8f663053d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第二十条（节选）　对不能出示身份证件的，不得向其销售烟草制品。
分句条件禁止
-/
def check_7fbaf7880c02_20 : Branch := ⟨.b, "对不能出示身份证件的", "", "向其销售烟草制品", ""⟩
theorem rule_7fbaf7880c02_20 (e) :
    evaluate check_7fbaf7880c02_20 e = .opposed ↔ Violated check_7fbaf7880c02_20 e :=
  conflict_iff _ _
example : tests check_7fbaf7880c02_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十六条（节选）　实施新区开发、旧城改造、居住区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、码头、轨道交通等公共交通设施和旅游景点、大型商业、娱乐、文化、教育、体育等公共建筑时，建设单位应当按照城市规划要求配套建设公共汽车客运服务设施，并与主体工程同步设计、同步建设、同步竣工、同步交付使用。
条件下的两项义务
-/
def check_817154cf3755_16 : Branch := ⟨.dd, "实施新区开发、旧城改造、居住区建设以及新建、改建、扩建机场、火车站、长途汽车客运站、码头、轨道交通等公共交通设施和旅游景点、大型商业、娱乐、文化、教育、体育等公共建筑时", "建设单位", "按照城市规划要求配套建设公共汽车客运服务设施", "与主体工程同步设计、同步建设、同步竣工、同步交付使用"⟩
theorem rule_817154cf3755_16 (e) :
    evaluate check_817154cf3755_16 e = .opposed ↔ Violated check_817154cf3755_16 e :=
  conflict_iff _ _
example : tests check_817154cf3755_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三十七条（节选）　公共汽车客运线路经营者应当按照道路运输管理机构规定的线路、时间、站点营运，不得擅自进行调整。
义务与禁止
-/
def check_817154cf3755_37 : Branch := ⟨.db, "", "公共汽车客运线路经营者", "按照道路运输管理机构规定的线路、时间、站点营运", "擅自进行调整"⟩
theorem rule_817154cf3755_37 (e) :
    evaluate check_817154cf3755_37 e = .opposed ↔ Violated check_817154cf3755_37 e :=
  conflict_iff _ _
example : tests check_817154cf3755_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第三条（节选）　警务辅助人员应当在公安机关人民警察的指挥和监督下从事警务辅助工作，不得单独执法或者以个人名义执法。
义务与禁止
-/
def check_b9024af08017_3 : Branch := ⟨.db, "", "警务辅助人员", "在公安机关人民警察的指挥和监督下从事警务辅助工作", "单独执法或者以个人名义执法"⟩
theorem rule_b9024af08017_3 (e) :
    evaluate check_b9024af08017_3 e = .opposed ↔ Violated check_b9024af08017_3 e :=
  conflict_iff _ _
example : tests check_b9024af08017_3 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第十八条（节选）　公民、法人和其他组织向公安机关、其他有关部门举报和投诉警务辅助人员履行职责中的违法违纪行为的，受理举报和投诉的部门应当及时调查处理，并且按照有关规定将结果告知举报人、投诉人。
条件下的两项义务
-/
def check_b9024af08017_18 : Branch := ⟨.dd, "公民、法人和其他组织向公安机关、其他有关部门举报和投诉警务辅助人员履行职责中的违法违纪行为的", "受理举报和投诉的部门", "及时调查处理", "按照有关规定将结果告知举报人、投诉人"⟩
theorem rule_b9024af08017_18 (e) :
    evaluate check_b9024af08017_18 e = .opposed ↔ Violated check_b9024af08017_18 e :=
  conflict_iff _ _
example : tests check_b9024af08017_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十一条（节选）　公路经过饮用水水源保护区域或者环境敏感区域的，市和区、县（市）人民政府应当在相应路段设立明确的地理界标和明显的警示标志。
分句条件义务
-/
def check_a731c7e7d414_11 : Branch := ⟨.d, "公路经过饮用水水源保护区域或者环境敏感区域的", "市和区、县（市）人民政府", "在相应路段设立明确的地理界标和明显的警示标志", ""⟩
theorem rule_a731c7e7d414_11 (e) :
    evaluate check_a731c7e7d414_11 e = .opposed ↔ Violated check_a731c7e7d414_11 e :=
  conflict_iff _ _
example : tests check_a731c7e7d414_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十三条（节选）　农村公路因养护作业需要中断交通的，应当按照规定设置绕行标志，并提前向社会公告。
条件下的两项义务
-/
def check_70255d153d62_33 : Branch := ⟨.dd, "农村公路因养护作业需要中断交通的", "", "按照规定设置绕行标志", "提前向社会公告"⟩
theorem rule_70255d153d62_33 (e) :
    evaluate check_70255d153d62_33 e = .opposed ↔ Violated check_70255d153d62_33 e :=
  conflict_iff _ _
example : tests check_70255d153d62_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十二条（节选）　对国有历史建筑、传统风貌建筑进行利用的，应当符合相关保护要求，不得损害其历史文化价值。
条件下的义务与禁止
-/
def check_f480ea87c881_42 : Branch := ⟨.db, "对国有历史建筑、传统风貌建筑进行利用的", "", "符合相关保护要求", "损害其历史文化价值"⟩
theorem rule_f480ea87c881_42 (e) :
    evaluate check_f480ea87c881_42 e = .opposed ↔ Violated check_f480ea87c881_42 e :=
  conflict_iff _ _
example : tests check_f480ea87c881_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十一条（节选）　人民政府认为符合公共利益需要、确需征收房屋的，应当确定房屋征收范围，并予以公布。
条件下的两项义务
-/
def check_054605e2efb7_11 : Branch := ⟨.dd, "人民政府认为符合公共利益需要、确需征收房屋的", "", "确定房屋征收范围", "予以公布"⟩
theorem rule_054605e2efb7_11 (e) :
    evaluate check_054605e2efb7_11 e = .opposed ↔ Violated check_054605e2efb7_11 e :=
  conflict_iff _ _
example : tests check_054605e2efb7_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十五条（节选）　对认定为合法建筑和未超过批准期限的临时建筑的，应当给予补偿；
分句条件义务
-/
def check_054605e2efb7_15 : Branch := ⟨.d, "对认定为合法建筑和未超过批准期限的临时建筑的", "", "给予补偿", ""⟩
theorem rule_054605e2efb7_15 (e) :
    evaluate check_054605e2efb7_15 e = .opposed ↔ Violated check_054605e2efb7_15 e :=
  conflict_iff _ _
example : tests check_054605e2efb7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十六条（节选）　区、县（市）房屋征收部门在签订房屋征收评估委托合同后，应当将合同报市房屋征收部门备案。
分句条件义务
-/
def check_054605e2efb7_26 : Branch := ⟨.d, "区、县（市）房屋征收部门在签订房屋征收评估委托合同后", "", "将合同报市房屋征收部门备案", ""⟩
theorem rule_054605e2efb7_26 (e) :
    evaluate check_054605e2efb7_26 e = .opposed ↔ Violated check_054605e2efb7_26 e :=
  conflict_iff _ _
example : tests check_054605e2efb7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十九条（节选）　被征收个人住宅房屋建筑面积小于本市最低补偿建筑面积的，作出房屋征收决定的市或者区、县（市）人民政府应当按照本市最低补偿建筑面积给予补偿；
分句条件义务
-/
def check_054605e2efb7_29 : Branch := ⟨.d, "被征收个人住宅房屋建筑面积小于本市最低补偿建筑面积的", "作出房屋征收决定的市或者区、县（市）人民政府", "按照本市最低补偿建筑面积给予补偿", ""⟩
theorem rule_054605e2efb7_29 (e) :
    evaluate check_054605e2efb7_29 e = .opposed ↔ Violated check_054605e2efb7_29 e :=
  conflict_iff _ _
example : tests check_054605e2efb7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十二条（节选）　非农业建设项目占用耕地的，建设单位应当负责开垦与所占用耕地同等面积、同等质量的耕地；
分句条件义务
-/
def check_05bb26118c4f_12 : Branch := ⟨.d, "非农业建设项目占用耕地的", "建设单位", "负责开垦与所占用耕地同等面积、同等质量的耕地", ""⟩
theorem rule_05bb26118c4f_12 (e) :
    evaluate check_05bb26118c4f_12 e = .opposed ↔ Violated check_05bb26118c4f_12 e :=
  conflict_iff _ _
example : tests check_05bb26118c4f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十三条（节选）　不能恢复的，应当责令其限期开垦与被破坏耕地同等面积、同等质量的耕地；
分句条件义务
-/
def check_05bb26118c4f_13 : Branch := ⟨.d, "不能恢复的", "", "责令其限期开垦与被破坏耕地同等面积、同等质量的耕地", ""⟩
theorem rule_05bb26118c4f_13 (e) :
    evaluate check_05bb26118c4f_13 e = .opposed ↔ Violated check_05bb26118c4f_13 e :=
  conflict_iff _ _
example : tests check_05bb26118c4f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十三条（节选）　建设单位应当配合土地行政主管部门的复核验收工作，不得拒绝或妨碍建设用地复核验收。
义务与禁止
-/
def check_05bb26118c4f_33 : Branch := ⟨.db, "", "建设单位", "配合土地行政主管部门的复核验收工作", "拒绝或妨碍建设用地复核验收"⟩
theorem rule_05bb26118c4f_33 (e) :
    evaluate check_05bb26118c4f_33 e = .opposed ↔ Violated check_05bb26118c4f_33 e :=
  conflict_iff _ _
example : tests check_05bb26118c4f_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十六条（节选）　局部调整控制性详细规划的，控制性详细规划组织编制机关应当对调整的必要性进行论证，征求规划地段内利害关系人的意见。
分句条件义务
-/
def check_6e1d1f706004_16 : Branch := ⟨.d, "局部调整控制性详细规划的", "控制性详细规划组织编制机关", "对调整的必要性进行论证，征求规划地段内利害关系人的意见", ""⟩
theorem rule_6e1d1f706004_16 (e) :
    evaluate check_6e1d1f706004_16 e = .opposed ↔ Violated check_6e1d1f706004_16 e :=
  conflict_iff _ _
example : tests check_6e1d1f706004_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十二条（节选）　与地表建设工程一并开发利用地上、地下空间的，应当与地表建设工程一并办理规划许可手续；
分句条件义务
-/
def check_6e1d1f706004_22 : Branch := ⟨.d, "与地表建设工程一并开发利用地上、地下空间的", "", "与地表建设工程一并办理规划许可手续", ""⟩
theorem rule_6e1d1f706004_22 (e) :
    evaluate check_6e1d1f706004_22 e = .opposed ↔ Violated check_6e1d1f706004_22 e :=
  conflict_iff _ _
example : tests check_6e1d1f706004_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十一条（节选）　建设工程规划许可直接涉及申请人与他人之间重大利益关系的，应当在建设工程设计方案审定前组织公告，并告知申请人、利害关系人享有申请听证的权利。
条件下的两项义务
-/
def check_6e1d1f706004_31 : Branch := ⟨.dd, "建设工程规划许可直接涉及申请人与他人之间重大利益关系的", "", "在建设工程设计方案审定前组织公告", "告知申请人、利害关系人享有申请听证的权利"⟩
theorem rule_6e1d1f706004_31 (e) :
    evaluate check_6e1d1f706004_31 e = .opposed ↔ Violated check_6e1d1f706004_31 e :=
  conflict_iff _ _
example : tests check_6e1d1f706004_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十四条（节选）　工程施工影响供水设施安全的，建设单位和施工单位应当会同城市公共供水企业商定相应的保护措施，并组织实施。
条件下的两项义务
-/
def check_0d59ff57251f_24 : Branch := ⟨.dd, "工程施工影响供水设施安全的", "建设单位和施工单位", "会同城市公共供水企业商定相应的保护措施", "组织实施"⟩
theorem rule_0d59ff57251f_24 (e) :
    evaluate check_0d59ff57251f_24 e = .opposed ↔ Violated check_0d59ff57251f_24 e :=
  conflict_iff _ _
example : tests check_0d59ff57251f_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十七条（节选）　城市公共供水设施抢修时，有关单位和个人应当给予支持和配合，不得阻挠或者干扰抢修工作的进行。
条件下的义务与禁止
-/
def check_0d59ff57251f_37 : Branch := ⟨.db, "城市公共供水设施抢修时", "有关单位和个人", "给予支持和配合", "阻挠或者干扰抢修工作的进行"⟩
theorem rule_0d59ff57251f_37 (e) :
    evaluate check_0d59ff57251f_37 e = .opposed ↔ Violated check_0d59ff57251f_37 e :=
  conflict_iff _ _
example : tests check_0d59ff57251f_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十五条（节选）　开挖施工的城市地下管线工程覆土前，管线建设单位应当委托具有相应测绘资质的单位进行竣工测量；
分句条件义务
-/
def check_1173fc86e5ae_15 : Branch := ⟨.d, "开挖施工的城市地下管线工程覆土前", "管线建设单位", "委托具有相应测绘资质的单位进行竣工测量", ""⟩
theorem rule_1173fc86e5ae_15 (e) :
    evaluate check_1173fc86e5ae_15 e = .opposed ↔ Violated check_1173fc86e5ae_15 e :=
  conflict_iff _ _
example : tests check_1173fc86e5ae_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第十四条（节选）　房地产开发企业在出售商品房时，应当向买受人出示国有建设用地使用权属证书、建设工程规划许可证、建设工程施工许可证；
分句条件义务
-/
def check_77ddcffda703_14 : Branch := ⟨.d, "房地产开发企业在出售商品房时", "", "向买受人出示国有建设用地使用权属证书、建设工程规划许可证、建设工程施工许可证", ""⟩
theorem rule_77ddcffda703_14 (e) :
    evaluate check_77ddcffda703_14 e = .opposed ↔ Violated check_77ddcffda703_14 e :=
  conflict_iff _ _
example : tests check_77ddcffda703_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十九条（节选）　确因建设工程项目无法避让或其他特殊原因需要占用城市绿地的，建设单位应当就近在同一等级土地范围内易地建设同等面积的绿地；
分句条件义务
-/
def check_1b4dd39acc1e_19 : Branch := ⟨.d, "确因建设工程项目无法避让或其他特殊原因需要占用城市绿地的", "建设单位", "就近在同一等级土地范围内易地建设同等面积的绿地", ""⟩
theorem rule_1b4dd39acc1e_19 (e) :
    evaluate check_1b4dd39acc1e_19 e = .opposed ↔ Violated check_1b4dd39acc1e_19 e :=
  conflict_iff _ _
example : tests check_1b4dd39acc1e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十八条（节选）　在古树名木保护范围内进行工程建设的，建设单位应当按照市城市绿化行政主管部门的要求制定避让或保护措施，保护古树名木。
分句条件义务
-/
def check_1b4dd39acc1e_28 : Branch := ⟨.d, "在古树名木保护范围内进行工程建设的", "建设单位", "按照市城市绿化行政主管部门的要求制定避让或保护措施，保护古树名木", ""⟩
theorem rule_1b4dd39acc1e_28 (e) :
    evaluate check_1b4dd39acc1e_28 e = .opposed ↔ Violated check_1b4dd39acc1e_28 e :=
  conflict_iff _ _
example : tests check_1b4dd39acc1e_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第九条（节选）　预计参加人数在五千人以上或者跨区、县（市）举办大型群众性活动的，应当向市公安机关申请安全许可。
分句条件义务
-/
def check_0c25d030c634_9 : Branch := ⟨.d, "预计参加人数在五千人以上或者跨区、县（市）举办大型群众性活动的", "", "向市公安机关申请安全许可", ""⟩
theorem rule_0c25d030c634_9 (e) :
    evaluate check_0c25d030c634_9 e = .opposed ↔ Violated check_0c25d030c634_9 e :=
  conflict_iff _ _
example : tests check_0c25d030c634_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十一条（节选）　市大运河遗产保护规划经批准公布后，不得擅自变更；
分句条件禁止
-/
def check_51c721a75d5f_11 : Branch := ⟨.b, "市大运河遗产保护规划经批准公布后", "", "擅自变更", ""⟩
theorem rule_51c721a75d5f_11 (e) :
    evaluate check_51c721a75d5f_11 e = .opposed ↔ Violated check_51c721a75d5f_11 e :=
  conflict_iff _ _
example : tests check_51c721a75d5f_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十八条（节选）　不属于职权范围的，应当书面告知维护管理单位或者有管辖权的部门。
分句条件义务
-/
def check_51c721a75d5f_28 : Branch := ⟨.d, "不属于职权范围的", "", "书面告知维护管理单位或者有管辖权的部门", ""⟩
theorem rule_51c721a75d5f_28 (e) :
    evaluate check_51c721a75d5f_28 e = .opposed ↔ Violated check_51c721a75d5f_28 e :=
  conflict_iff _ _
example : tests check_51c721a75d5f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二十五条（节选）　生产经营单位接受劳务派遣的，应当为劳务派遣人员提供符合安全生产要求的作业场所和安全防护用品，并对劳务派遣人员的安全生产工作进行指导、教育和管理。
条件下的两项义务
-/
def check_818fff0eb814_25 : Branch := ⟨.dd, "生产经营单位接受劳务派遣的", "", "为劳务派遣人员提供符合安全生产要求的作业场所和安全防护用品", "对劳务派遣人员的安全生产工作进行指导、教育和管理"⟩
theorem rule_818fff0eb814_25 (e) :
    evaluate check_818fff0eb814_25 e = .opposed ↔ Violated check_818fff0eb814_25 e :=
  conflict_iff _ _
example : tests check_818fff0eb814_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二十八条（节选）　在整改期间，应当落实必要的安全防范措施，并在醒目位置设置事故隐患警示标志。
条件下的两项义务
-/
def check_818fff0eb814_28 : Branch := ⟨.dd, "在整改期间", "", "落实必要的安全防范措施", "在醒目位置设置事故隐患警示标志"⟩
theorem rule_818fff0eb814_28 (e) :
    evaluate check_818fff0eb814_28 e = .opposed ↔ Violated check_818fff0eb814_28 e :=
  conflict_iff _ _
example : tests check_818fff0eb814_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十五条（节选）　进行其他建设工程的，不得影响古城墙安全及其周边环境，不得破坏古城墙及其周边环境的历史风貌；
条件下的两项禁止
-/
def check_310a62bb0129_15 : Branch := ⟨.bb, "进行其他建设工程的", "", "影响古城墙安全及其周边环境", "破坏古城墙及其周边环境的历史风貌"⟩
theorem rule_310a62bb0129_15 (e) :
    evaluate check_310a62bb0129_15 e = .opposed ↔ Violated check_310a62bb0129_15 e :=
  conflict_iff _ _
example : tests check_310a62bb0129_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十一条（节选）　居家养老服务机构及其从业人员应当维护老年人尊严和隐私，不得侵害老年人的合法权益。
义务与禁止
-/
def check_c8036594617d_41 : Branch := ⟨.db, "", "居家养老服务机构及其从业人员", "维护老年人尊严和隐私", "侵害老年人的合法权益"⟩
theorem rule_c8036594617d_41 (e) :
    evaluate check_c8036594617d_41 e = .opposed ↔ Violated check_c8036594617d_41 e :=
  conflict_iff _ _
example : tests check_c8036594617d_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十一条（节选）　项目终止时，应当按照接管单位的要求，将维持特许经营项目正常运转所需的设施、设备及相关档案、资料完好移交；
分句条件义务
-/
def check_e7856c8760e3_21 : Branch := ⟨.d, "项目终止时", "", "按照接管单位的要求，将维持特许经营项目正常运转所需的设施、设备及相关档案、资料完好移交", ""⟩
theorem rule_e7856c8760e3_21 (e) :
    evaluate check_e7856c8760e3_21 e = .opposed ↔ Violated check_e7856c8760e3_21 e :=
  conflict_iff _ _
example : tests check_e7856c8760e3_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十四条（节选）　确需使用的，不得影响桥梁安全。
分句条件禁止
-/
def check_8afb9d0ad596_34 : Branch := ⟨.b, "确需使用的", "", "影响桥梁安全", ""⟩
theorem rule_8afb9d0ad596_34 (e) :
    evaluate check_8afb9d0ad596_34 e = .opposed ↔ Violated check_8afb9d0ad596_34 e :=
  conflict_iff _ _
example : tests check_8afb9d0ad596_34 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第九条（节选）　市和县（市）环境卫生主管部门会同规划和自然资源、交通运输等部门编制环境卫生专项规划时，应当明确建筑垃圾中转场地、利用处置场所的设施布局、规模和用地面积，并与国土空间详细规划做好衔接。
条件下的两项义务
-/
def check_e93747391600_9 : Branch := ⟨.dd, "市和县（市）环境卫生主管部门会同规划和自然资源、交通运输等部门编制环境卫生专项规划时", "", "明确建筑垃圾中转场地、利用处置场所的设施布局、规模和用地面积", "与国土空间详细规划做好衔接"⟩
theorem rule_e93747391600_9 (e) :
    evaluate check_e93747391600_9 e = .opposed ↔ Violated check_e93747391600_9 e :=
  conflict_iff _ _
example : tests check_e93747391600_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十八条（节选）　施工单位临时贮存建筑垃圾的，应当符合生态环境、交通安全、市容环境卫生管理规定，不得影响周边建（构）筑物安全和居民正常生活。
条件下的义务与禁止
-/
def check_e93747391600_18 : Branch := ⟨.db, "施工单位临时贮存建筑垃圾的", "", "符合生态环境、交通安全、市容环境卫生管理规定", "影响周边建（构）筑物安全和居民正常生活"⟩
theorem rule_e93747391600_18 (e) :
    evaluate check_e93747391600_18 e = .opposed ↔ Violated check_e93747391600_18 e :=
  conflict_iff _ _
example : tests check_e93747391600_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第二十二条（节选）　因客观条件限制无法设置的，应当告知所在地的乡镇人民政府、街道办事处；
分句条件义务
-/
def check_e93747391600_22 : Branch := ⟨.d, "因客观条件限制无法设置的", "", "告知所在地的乡镇人民政府、街道办事处", ""⟩
theorem rule_e93747391600_22 (e) :
    evaluate check_e93747391600_22 e = .opposed ↔ Violated check_e93747391600_22 e :=
  conflict_iff _ _
example : tests check_e93747391600_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十二条（节选）　房屋建筑工程施工现场同时存在两家以上施工单位的，建设单位应当指定其中一家承担施工工程量较大、施工时间较长、资质等级较高的施工单位对施工现场的安全生产负总责，并履行相应的施工现场安全生产管理职责。
条件下的两项义务
-/
def check_9068ab1e158f_12 : Branch := ⟨.dd, "房屋建筑工程施工现场同时存在两家以上施工单位的", "建设单位", "指定其中一家承担施工工程量较大、施工时间较长、资质等级较高的施工单位对施工现场的安全生产负总责", "履行相应的施工现场安全生产管理职责"⟩
theorem rule_9068ab1e158f_12 (e) :
    evaluate check_9068ab1e158f_12 e = .opposed ↔ Violated check_9068ab1e158f_12 e :=
  conflict_iff _ _
example : tests check_9068ab1e158f_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十九条（节选）　因施工现场狭小需要搭建三层活动板房的，应当按国家有关规范进行设计和施工，并向所在地建设工程安全监督机构备案。
条件下的两项义务
-/
def check_9068ab1e158f_29 : Branch := ⟨.dd, "因施工现场狭小需要搭建三层活动板房的", "", "按国家有关规范进行设计和施工", "向所在地建设工程安全监督机构备案"⟩
theorem rule_9068ab1e158f_29 (e) :
    evaluate check_9068ab1e158f_29 e = .opposed ↔ Violated check_9068ab1e158f_29 e :=
  conflict_iff _ _
example : tests check_9068ab1e158f_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第七条（节选）　招募时，应当以适当的方式公告志愿服务计划。
分句条件义务
-/
def check_1798c800d825_7 : Branch := ⟨.d, "招募时", "", "以适当的方式公告志愿服务计划", ""⟩
theorem rule_1798c800d825_7 (e) :
    evaluate check_1798c800d825_7 e = .opposed ↔ Violated check_1798c800d825_7 e :=
  conflict_iff _ _
example : tests check_1798c800d825_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十二条（节选）　房屋共有部分委托物业服务人管理的，物业服务人应当按照合同约定承担房屋共有部分的安全检查、维护、修缮等管理责任，并建立相应管理档案。
条件下的两项义务
-/
def check_f55caa1537d5_12 : Branch := ⟨.dd, "房屋共有部分委托物业服务人管理的", "物业服务人", "按照合同约定承担房屋共有部分的安全检查、维护、修缮等管理责任", "建立相应管理档案"⟩
theorem rule_f55caa1537d5_12 (e) :
    evaluate check_f55caa1537d5_12 e = .opposed ↔ Violated check_f55caa1537d5_12 e :=
  conflict_iff _ _
example : tests check_f55caa1537d5_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十八条（节选）　当事人拒不改正或者可能造成房屋安全隐患的，村民委员会应当及时报告乡镇人民政府或者街道办事处；
分句条件义务
-/
def check_f55caa1537d5_18 : Branch := ⟨.d, "当事人拒不改正或者可能造成房屋安全隐患的", "村民委员会", "及时报告乡镇人民政府或者街道办事处", ""⟩
theorem rule_f55caa1537d5_18 (e) :
    evaluate check_f55caa1537d5_18 e = .opposed ↔ Violated check_f55caa1537d5_18 e :=
  conflict_iff _ _
example : tests check_f55caa1537d5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十五条（节选）　二年内未开工建设的，项目单位应当在可行性研究报告批复有效期届满前一个月内向市发展和改革部门提出延期申请。
分句条件义务
-/
def check_97a4c46834ed_25 : Branch := ⟨.d, "二年内未开工建设的", "项目单位", "在可行性研究报告批复有效期届满前一个月内向市发展和改革部门提出延期申请", ""⟩
theorem rule_97a4c46834ed_25 (e) :
    evaluate check_97a4c46834ed_25 e = .opposed ↔ Violated check_97a4c46834ed_25 e :=
  conflict_iff _ _
example : tests check_97a4c46834ed_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十三条（节选）　属于违法行为的，应当及时告知有关行政执法部门。
分句条件义务
-/
def check_6f77528500ac_33 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关行政执法部门", ""⟩
theorem rule_6f77528500ac_33 (e) :
    evaluate check_6f77528500ac_33 e = .opposed ↔ Violated check_6f77528500ac_33 e :=
  conflict_iff _ _
example : tests check_6f77528500ac_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十七条（节选）　委托拍卖的文物在拍卖前，必须经文物行政管理部门依法审核，并委托具有文物拍卖资格的拍卖机构进行拍卖。
条件下的两项义务
-/
def check_a32a112b6f94_17 : Branch := ⟨.dd, "委托拍卖的文物在拍卖前", "", "经文物行政管理部门依法审核", "委托具有文物拍卖资格的拍卖机构进行拍卖"⟩
theorem rule_a32a112b6f94_17 (e) :
    evaluate check_a32a112b6f94_17 e = .opposed ↔ Violated check_a32a112b6f94_17 e :=
  conflict_iff _ _
example : tests check_a32a112b6f94_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十九条（节选）　未经依法批准，不得拍摄照片和录像。
分句条件禁止
-/
def check_a32a112b6f94_19 : Branch := ⟨.b, "未经依法批准", "", "拍摄照片和录像", ""⟩
theorem rule_a32a112b6f94_19 (e) :
    evaluate check_a32a112b6f94_19 e = .opposed ↔ Violated check_a32a112b6f94_19 e :=
  conflict_iff _ _
example : tests check_a32a112b6f94_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五十三条（节选）　第三方网络交易平台为旅行社提供交易服务的，应当核实其营业执照和经营许可，并在旅游产品页面的显著位置标明其旅行社业务许可证信息。
条件下的两项义务
-/
def check_03816d55ea45_53 : Branch := ⟨.dd, "第三方网络交易平台为旅行社提供交易服务的", "", "核实其营业执照和经营许可", "在旅游产品页面的显著位置标明其旅行社业务许可证信息"⟩
theorem rule_03816d55ea45_53 (e) :
    evaluate check_03816d55ea45_53 e = .opposed ↔ Violated check_03816d55ea45_53 e :=
  conflict_iff _ _
example : tests check_03816d55ea45_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十四条（节选）　市经济和信息化主管部门收到智能网联车辆安全性自我声明和规定的证明材料后，应当及时组织相关领域专家开展评估论证，并会同市智能网联车辆道路测试、创新应用监督管理联合工作机制的有关成员单位进行确认。
条件下的两项义务
-/
def check_c16ee67cd9bd_14 : Branch := ⟨.dd, "市经济和信息化主管部门收到智能网联车辆安全性自我声明和规定的证明材料后", "", "及时组织相关领域专家开展评估论证", "会同市智能网联车辆道路测试、创新应用监督管理联合工作机制的有关成员单位进行确认"⟩
theorem rule_c16ee67cd9bd_14 (e) :
    evaluate check_c16ee67cd9bd_14 e = .opposed ↔ Violated check_c16ee67cd9bd_14 e :=
  conflict_iff _ _
example : tests check_c16ee67cd9bd_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十八条（节选）　智能网联车辆发生交通事故的，应当根据事故各方的行为对事故发生所起的作用以及过错严重程度，确定各方的事故责任。
分句条件义务
-/
def check_c16ee67cd9bd_28 : Branch := ⟨.d, "智能网联车辆发生交通事故的", "", "根据事故各方的行为对事故发生所起的作用以及过错严重程度，确定各方的事故责任", ""⟩
theorem rule_c16ee67cd9bd_28 (e) :
    evaluate check_c16ee67cd9bd_28 e = .opposed ↔ Violated check_c16ee67cd9bd_28 e :=
  conflict_iff _ _
example : tests check_c16ee67cd9bd_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十条（节选）　各机关应当按照核定面积合理使用办公用房，不得擅自改变使用功能。
义务与禁止
-/
def check_12d462e179fe_10 : Branch := ⟨.db, "", "各机关", "按照核定面积合理使用办公用房", "擅自改变使用功能"⟩
theorem rule_12d462e179fe_10 (e) :
    evaluate check_12d462e179fe_10 e = .opposed ↔ Violated check_12d462e179fe_10 e :=
  conflict_iff _ _
example : tests check_12d462e179fe_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十四条（节选）　建设单位在组织工程竣工验收时，应当同时对建筑围护结构节能、用能设备节能、可再生能源利用和建筑用能监测系统等是否符合设计文件要求进行验收，并在竣工验收报告中载明建筑节能设计实施情况。
条件下的两项义务
-/
def check_847d4b1e5572_24 : Branch := ⟨.dd, "建设单位在组织工程竣工验收时", "", "同时对建筑围护结构节能、用能设备节能、可再生能源利用和建筑用能监测系统等是否符合设计文件要求进行验收", "在竣工验收报告中载明建筑节能设计实施情况"⟩
theorem rule_847d4b1e5572_24 (e) :
    evaluate check_847d4b1e5572_24 e = .opposed ↔ Violated check_847d4b1e5572_24 e :=
  conflict_iff _ _
example : tests check_847d4b1e5572_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十五条（节选）　能效测评结果不合格的，不得通过竣工验收。
分句条件禁止
-/
def check_847d4b1e5572_25 : Branch := ⟨.b, "能效测评结果不合格的", "", "通过竣工验收", ""⟩
theorem rule_847d4b1e5572_25 (e) :
    evaluate check_847d4b1e5572_25 e = .opposed ↔ Violated check_847d4b1e5572_25 e :=
  conflict_iff _ _
example : tests check_847d4b1e5572_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十六条（节选）　不服从管理又不听劝阻的，运维单位应当及时向停靠点管理部门报告。
分句条件义务
-/
def check_c5fc6d525c75_16 : Branch := ⟨.d, "不服从管理又不听劝阻的", "运维单位", "及时向停靠点管理部门报告", ""⟩
theorem rule_c5fc6d525c75_16 (e) :
    evaluate check_c5fc6d525c75_16 e = .opposed ↔ Violated check_c5fc6d525c75_16 e :=
  conflict_iff _ _
example : tests check_c5fc6d525c75_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十七条（节选）　涉及航道的，应当征求市交通运输主管部门意见。
分句条件义务
-/
def check_71edcb100373_27 : Branch := ⟨.d, "涉及航道的", "", "征求市交通运输主管部门意见", ""⟩
theorem rule_71edcb100373_27 (e) :
    evaluate check_71edcb100373_27 e = .opposed ↔ Violated check_71edcb100373_27 e :=
  conflict_iff _ _
example : tests check_71edcb100373_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十九条（节选）　符合申领条件的，应当予以签注；
分句条件义务
-/
def check_d2bfdacd0b66_19 : Branch := ⟨.d, "符合申领条件的", "", "予以签注", ""⟩
theorem rule_d2bfdacd0b66_19 (e) :
    evaluate check_d2bfdacd0b66_19 e = .opposed ↔ Violated check_d2bfdacd0b66_19 e :=
  conflict_iff _ _
example : tests check_d2bfdacd0b66_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十三条（节选）　确实需要使用的，应当减少对水体、土壤和空气的污染以及对重要生物资源的影响。
分句条件义务
-/
def check_c2bb5514f5c1_23 : Branch := ⟨.d, "确实需要使用的", "", "减少对水体、土壤和空气的污染以及对重要生物资源的影响", ""⟩
theorem rule_c2bb5514f5c1_23 (e) :
    evaluate check_c2bb5514f5c1_23 e = .opposed ↔ Violated check_c2bb5514f5c1_23 e :=
  conflict_iff _ _
example : tests check_c2bb5514f5c1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十一条（节选）　从事燃气经营活动的，应当依法取得燃气经营许可证，并按照许可证规定的经营范围、期限和燃气种类等开展经营活动。
条件下的两项义务
-/
def check_3538b5e4481e_11 : Branch := ⟨.dd, "从事燃气经营活动的", "", "依法取得燃气经营许可证", "按照许可证规定的经营范围、期限和燃气种类等开展经营活动"⟩
theorem rule_3538b5e4481e_11 (e) :
    evaluate check_3538b5e4481e_11 e = .opposed ↔ Violated check_3538b5e4481e_11 e :=
  conflict_iff _ _
example : tests check_3538b5e4481e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十四条（节选）　燃气经营者不得向高层建筑提供瓶装燃气，不得向用气环境不符合安全用气条件的场所提供燃气。
两项禁止
-/
def check_3538b5e4481e_14 : Branch := ⟨.bb, "", "燃气经营者", "向高层建筑提供瓶装燃气", "向用气环境不符合安全用气条件的场所提供燃气"⟩
theorem rule_3538b5e4481e_14 (e) :
    evaluate check_3538b5e4481e_14 e = .opposed ↔ Violated check_3538b5e4481e_14 e :=
  conflict_iff _ _
example : tests check_3538b5e4481e_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第二十三条（节选）　造成损失的，应当依法承担相应责任。
分句条件义务
-/
def check_3538b5e4481e_23 : Branch := ⟨.d, "造成损失的", "", "依法承担相应责任", ""⟩
theorem rule_3538b5e4481e_23 (e) :
    evaluate check_3538b5e4481e_23 e = .opposed ↔ Violated check_3538b5e4481e_23 e :=
  conflict_iff _ _
example : tests check_3538b5e4481e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第二十九条（节选）　行政执法机关不处罚的，市、区、县（市）爱国卫生运动委员会应当督促该机关处罚；
分句条件义务
-/
def check_e7f66d2f8b24_29 : Branch := ⟨.d, "行政执法机关不处罚的", "市、区、县（市）爱国卫生运动委员会", "督促该机关处罚", ""⟩
theorem rule_e7f66d2f8b24_29 (e) :
    evaluate check_e7f66d2f8b24_29 e = .opposed ↔ Violated check_e7f66d2f8b24_29 e :=
  conflict_iff _ _
example : tests check_e7f66d2f8b24_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十九条（节选）　物业专项维修资金本息余额不足首期交存额的百分之三十的，业主委员会应当组织续交；
分句条件义务
-/
def check_2b7f3803d975_69 : Branch := ⟨.d, "物业专项维修资金本息余额不足首期交存额的百分之三十的", "业主委员会", "组织续交", ""⟩
theorem rule_2b7f3803d975_69 (e) :
    evaluate check_2b7f3803d975_69 e = .opposed ↔ Violated check_2b7f3803d975_69 e :=
  conflict_iff _ _
example : tests check_2b7f3803d975_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第七十一条（节选）　工程完工后，业主委员会应当组织验收，并委托专门机构进行决（结）算审计；
条件下的两项义务
-/
def check_2b7f3803d975_71 : Branch := ⟨.dd, "工程完工后", "业主委员会", "组织验收", "委托专门机构进行决（结）算审计"⟩
theorem rule_2b7f3803d975_71 (e) :
    evaluate check_2b7f3803d975_71 e = .opposed ↔ Violated check_2b7f3803d975_71 e :=
  conflict_iff _ _
example : tests check_2b7f3803d975_71 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八十条（节选）　发生突发事件时，街道办事处、乡镇人民政府应当按照响应等级组织落实市和区、县（市）人民政府的应急措施，指导、督促物业服务人配合居民委员会开展工作。
分句条件义务
-/
def check_2b7f3803d975_80 : Branch := ⟨.d, "发生突发事件时", "街道办事处、乡镇人民政府", "按照响应等级组织落实市和区、县（市）人民政府的应急措施，指导、督促物业服务人配合居民委员会开展工作", ""⟩
theorem rule_2b7f3803d975_80 (e) :
    evaluate check_2b7f3803d975_80 e = .opposed ↔ Violated check_2b7f3803d975_80 e :=
  conflict_iff _ _
example : tests check_2b7f3803d975_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十六条（节选）　在环境受到污染、可能影响公众健康和环境安全时，应当依法及时发布预警信息，采取应急措施。
分句条件义务
-/
def check_f0b4232fc984_76 : Branch := ⟨.d, "在环境受到污染、可能影响公众健康和环境安全时", "", "依法及时发布预警信息，采取应急措施", ""⟩
theorem rule_f0b4232fc984_76 (e) :
    evaluate check_f0b4232fc984_76 e = .opposed ↔ Violated check_f0b4232fc984_76 e :=
  conflict_iff _ _
example : tests check_f0b4232fc984_76 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第二十条（节选）　发生乘客被困故障时，应当立即组织救援，并按照规定及时报告市场监督管理部门；
条件下的两项义务
-/
def check_def53be66664_20 : Branch := ⟨.dd, "发生乘客被困故障时", "", "立即组织救援", "按照规定及时报告市场监督管理部门"⟩
theorem rule_def53be66664_20 (e) :
    evaluate check_def53be66664_20 e = .opposed ↔ Violated check_def53be66664_20 e :=
  conflict_iff _ _
example : tests check_def53be66664_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第二十一条（节选）　电梯恢复使用前，电梯使用单位应当进行检查。
分句条件义务
-/
def check_def53be66664_21 : Branch := ⟨.d, "电梯恢复使用前", "电梯使用单位", "进行检查", ""⟩
theorem rule_def53be66664_21 (e) :
    evaluate check_def53be66664_21 e = .opposed ↔ Violated check_def53be66664_21 e :=
  conflict_iff _ _
example : tests check_def53be66664_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十条（节选）　接到乘客被困报告后，电梯维护保养单位应当及时派出维护保养人员实施救援；
分句条件义务
-/
def check_def53be66664_30 : Branch := ⟨.d, "接到乘客被困报告后", "电梯维护保养单位", "及时派出维护保养人员实施救援", ""⟩
theorem rule_def53be66664_30 (e) :
    evaluate check_def53be66664_30 e = .opposed ↔ Violated check_def53be66664_30 e :=
  conflict_iff _ _
example : tests check_def53be66664_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第八条（节选）　村民委员会、居民委员会、网格员、人民调解员、社会志愿力量等发现矛盾纠纷的，应当按照规定向有关部门报送信息并及时采取应对措施，防止矛盾纠纷激化。
分句条件义务
-/
def check_903ecd00d8eb_8 : Branch := ⟨.d, "村民委员会、居民委员会、网格员、人民调解员、社会志愿力量等发现矛盾纠纷的", "", "按照规定向有关部门报送信息并及时采取应对措施，防止矛盾纠纷激化", ""⟩
theorem rule_903ecd00d8eb_8 (e) :
    evaluate check_903ecd00d8eb_8 e = .opposed ↔ Violated check_903ecd00d8eb_8 e :=
  conflict_iff _ _
example : tests check_903ecd00d8eb_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十三条（节选）　当事人不同意调解或者经调解未达成协议的，应当及时作出裁决、决定、裁定、判决。
分句条件义务
-/
def check_903ecd00d8eb_33 : Branch := ⟨.d, "当事人不同意调解或者经调解未达成协议的", "", "及时作出裁决、决定、裁定、判决", ""⟩
theorem rule_903ecd00d8eb_33 (e) :
    evaluate check_903ecd00d8eb_33 e = .opposed ↔ Violated check_903ecd00d8eb_33 e :=
  conflict_iff _ _
example : tests check_903ecd00d8eb_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十四条（节选）　对不适宜调解或者经调解未达成协议的，应当引导当事人依法通过其他途径化解矛盾纠纷。
分句条件义务
-/
def check_903ecd00d8eb_34 : Branch := ⟨.d, "对不适宜调解或者经调解未达成协议的", "", "引导当事人依法通过其他途径化解矛盾纠纷", ""⟩
theorem rule_903ecd00d8eb_34 (e) :
    evaluate check_903ecd00d8eb_34 e = .opposed ↔ Violated check_903ecd00d8eb_34 e :=
  conflict_iff _ _
example : tests check_903ecd00d8eb_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十四条（节选）　知识产权主管部门在查处商业秘密案件过程中，权利人应当提供商业秘密及侵权行为存在的有关证明材料；
分句条件义务
-/
def check_4b9eec68d12d_24 : Branch := ⟨.d, "知识产权主管部门在查处商业秘密案件过程中", "权利人", "提供商业秘密及侵权行为存在的有关证明材料", ""⟩
theorem rule_4b9eec68d12d_24 (e) :
    evaluate check_4b9eec68d12d_24 e = .opposed ↔ Violated check_4b9eec68d12d_24 e :=
  conflict_iff _ _
example : tests check_4b9eec68d12d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第七条（节选）　公安机关作出准予许可决定的，应当核发焰火燃放许可证件，并将许可燃放的时间、地点、种类、规格、数量向社会公告。
条件下的两项义务
-/
def check_77609b694217_7 : Branch := ⟨.dd, "公安机关作出准予许可决定的", "", "核发焰火燃放许可证件", "将许可燃放的时间、地点、种类、规格、数量向社会公告"⟩
theorem rule_77609b694217_7 (e) :
    evaluate check_77609b694217_7 e = .opposed ↔ Violated check_77609b694217_7 e :=
  conflict_iff _ _
example : tests check_77609b694217_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十二条（节选）　地方性法规草案起草过程中，应当通过座谈、论证、听证、咨询等工作机制，保证人民群众的利益诉求和意志主张的充分表达。
分句条件义务
-/
def check_5a09125f22fb_12 : Branch := ⟨.d, "地方性法规草案起草过程中", "", "通过座谈、论证、听证、咨询等工作机制，保证人民群众的利益诉求和意志主张的充分表达", ""⟩
theorem rule_5a09125f22fb_12 (e) :
    evaluate check_5a09125f22fb_12 e = .opposed ↔ Violated check_5a09125f22fb_12 e :=
  conflict_iff _ _
example : tests check_5a09125f22fb_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第十四条（节选）　设立营利性心理咨询机构的，应当向市场监督管理部门办理注册登记，领取营业执照。
分句条件义务
-/
def check_75bf4d77c42c_14 : Branch := ⟨.d, "设立营利性心理咨询机构的", "", "向市场监督管理部门办理注册登记，领取营业执照", ""⟩
theorem rule_75bf4d77c42c_14 (e) :
    evaluate check_75bf4d77c42c_14 e = .opposed ↔ Violated check_75bf4d77c42c_14 e :=
  conflict_iff _ _
example : tests check_75bf4d77c42c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十二条（节选）　经评估认为需要转院治疗的，应当转至具有相应诊疗能力的医疗机构。
分句条件义务
-/
def check_75bf4d77c42c_32 : Branch := ⟨.d, "经评估认为需要转院治疗的", "", "转至具有相应诊疗能力的医疗机构", ""⟩
theorem rule_75bf4d77c42c_32 (e) :
    evaluate check_75bf4d77c42c_32 e = .opposed ↔ Violated check_75bf4d77c42c_32 e :=
  conflict_iff _ _
example : tests check_75bf4d77c42c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十条（节选）　考古发掘工作结束后，考古发掘单位应当向良渚古城遗址保护管理机构提交考古调查、勘探、发掘情况报告和出土文物清单，并且提出保护意见。
条件下的两项义务
-/
def check_89cebb83f849_20 : Branch := ⟨.dd, "考古发掘工作结束后", "考古发掘单位", "向良渚古城遗址保护管理机构提交考古调查、勘探、发掘情况报告和出土文物清单", "提出保护意见"⟩
theorem rule_89cebb83f849_20 (e) :
    evaluate check_89cebb83f849_20 e = .opposed ↔ Violated check_89cebb83f849_20 e :=
  conflict_iff _ _
example : tests check_89cebb83f849_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十九条（节选）　建设活动结束后，应当按照规定及时清理施工场地，恢复环境原貌。
分句条件义务
-/
def check_88206e577cde_19 : Branch := ⟨.d, "建设活动结束后", "", "按照规定及时清理施工场地，恢复环境原貌", ""⟩
theorem rule_88206e577cde_19 (e) :
    evaluate check_88206e577cde_19 e = .opposed ↔ Violated check_88206e577cde_19 e :=
  conflict_iff _ _
example : tests check_88206e577cde_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十三条（节选）　无法治理的，必须予以搬迁。
分句条件义务
-/
def check_175d35d3724c_13 : Branch := ⟨.d, "无法治理的", "", "予以搬迁", ""⟩
theorem rule_175d35d3724c_13 (e) :
    evaluate check_175d35d3724c_13 e = .opposed ↔ Violated check_175d35d3724c_13 e :=
  conflict_iff _ _
example : tests check_175d35d3724c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十九条（节选）　急救中心接到呼救信息后，应当按照是否为急、危、重伤病员进行分类和信息登记，并根据具体情况迅速合理调配急救资源。
条件下的两项义务
-/
def check_599f0ad5879f_19 : Branch := ⟨.dd, "急救中心接到呼救信息后", "", "按照是否为急、危、重伤病员进行分类和信息登记", "根据具体情况迅速合理调配急救资源"⟩
theorem rule_599f0ad5879f_19 (e) :
    evaluate check_599f0ad5879f_19 e = .opposed ↔ Violated check_599f0ad5879f_19 e :=
  conflict_iff _ _
example : tests check_599f0ad5879f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十一条（节选）　需要送至医疗机构救治的，院前医疗急救机构应当按照《浙江省院前医疗急救条例》等的规定，将伤病员转运至医疗机构及时救治。
分句条件义务
-/
def check_599f0ad5879f_21 : Branch := ⟨.d, "需要送至医疗机构救治的", "院前医疗急救机构", "按照《浙江省院前医疗急救条例》等的规定，将伤病员转运至医疗机构及时救治", ""⟩
theorem rule_599f0ad5879f_21 (e) :
    evaluate check_599f0ad5879f_21 e = .opposed ↔ Violated check_599f0ad5879f_21 e :=
  conflict_iff _ _
example : tests check_599f0ad5879f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十二条（节选）　接诊医疗机构接到伤病员信息后，应当根据预先收到的病情相关信息，做好接收伤病员的各项抢救准备工作。
分句条件义务
-/
def check_599f0ad5879f_22 : Branch := ⟨.d, "接诊医疗机构接到伤病员信息后", "", "根据预先收到的病情相关信息，做好接收伤病员的各项抢救准备工作", ""⟩
theorem rule_599f0ad5879f_22 (e) :
    evaluate check_599f0ad5879f_22 e = .opposed ↔ Violated check_599f0ad5879f_22 e :=
  conflict_iff _ _
example : tests check_599f0ad5879f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十四条（节选）　事态严重的，应当及时向公安机关报案。
分句条件义务
-/
def check_2b9df8162897_14 : Branch := ⟨.d, "事态严重的", "", "及时向公安机关报案", ""⟩
theorem rule_2b9df8162897_14 (e) :
    evaluate check_2b9df8162897_14 e = .opposed ↔ Violated check_2b9df8162897_14 e :=
  conflict_iff _ _
example : tests check_2b9df8162897_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第十八条（节选）　符合条件的，应当依法确定为文物保护单位、历史文化街区、历史建筑。
分句条件义务
-/
def check_c161619ed6b6_18 : Branch := ⟨.d, "符合条件的", "", "依法确定为文物保护单位、历史文化街区、历史建筑", ""⟩
theorem rule_c161619ed6b6_18 (e) :
    evaluate check_c161619ed6b6_18 e = .opposed ↔ Violated check_c161619ed6b6_18 e :=
  conflict_iff _ _
example : tests check_c161619ed6b6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十二条（节选）　风景区管委会对建设项目进行审核时，应当组织遗产影响评估，并实行专家咨询论证制度。
条件下的两项义务
-/
def check_e0a9b96423fb_12 : Branch := ⟨.dd, "风景区管委会对建设项目进行审核时", "", "组织遗产影响评估", "实行专家咨询论证制度"⟩
theorem rule_e0a9b96423fb_12 (e) :
    evaluate check_e0a9b96423fb_12 e = .opposed ↔ Violated check_e0a9b96423fb_12 e :=
  conflict_iff _ _
example : tests check_e0a9b96423fb_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十二条（节选）　湿地公园总体规划经依法批准后，不得擅自修改；
分句条件禁止
-/
def check_4a4ad3f009f2_12 : Branch := ⟨.b, "湿地公园总体规划经依法批准后", "", "擅自修改", ""⟩
theorem rule_4a4ad3f009f2_12 (e) :
    evaluate check_4a4ad3f009f2_12 e = .opposed ↔ Violated check_4a4ad3f009f2_12 e :=
  conflict_iff _ _
example : tests check_4a4ad3f009f2_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十五条（节选）　经论证无法避让的，应当采取必要措施减少对湿地资源、生态环境、生态系统和生态功能的不利影响。
分句条件义务
-/
def check_4a4ad3f009f2_15 : Branch := ⟨.d, "经论证无法避让的", "", "采取必要措施减少对湿地资源、生态环境、生态系统和生态功能的不利影响", ""⟩
theorem rule_4a4ad3f009f2_15 (e) :
    evaluate check_4a4ad3f009f2_15 e = .opposed ↔ Violated check_4a4ad3f009f2_15 e :=
  conflict_iff _ _
example : tests check_4a4ad3f009f2_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第三十一条（节选）　需要修缮的，应当保持其原有风貌。
分句条件义务
-/
def check_4a4ad3f009f2_31 : Branch := ⟨.d, "需要修缮的", "", "保持其原有风貌", ""⟩
theorem rule_4a4ad3f009f2_31 (e) :
    evaluate check_4a4ad3f009f2_31 e = .opposed ↔ Violated check_4a4ad3f009f2_31 e :=
  conflict_iff _ _
example : tests check_4a4ad3f009f2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
