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

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十条（节选）　水土保持设施验收合格后，生产建设单位应当将验收结果及验收材料向社会公开，并向水土保持方案审批机关报备。
条件下的两项义务
-/
def check_abd02babb14d_20 : Branch := ⟨.dd, "水土保持设施验收合格后", "生产建设单位", "将验收结果及验收材料向社会公开", "向水土保持方案审批机关报备"⟩
theorem rule_abd02babb14d_20 (e) :
    evaluate check_abd02babb14d_20 e = .opposed ↔ Violated check_abd02babb14d_20 e :=
  conflict_iff _ _
example : tests check_abd02babb14d_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十三条（节选）　水文监测人员在河道、公路、桥梁上进行水文监测时，应当提前告知公安、交通运输等有关部门，并按照国家有关规定设置警示标志。
条件下的两项义务
-/
def check_233b9ca539c8_23 : Branch := ⟨.dd, "水文监测人员在河道、公路、桥梁上进行水文监测时", "", "提前告知公安、交通运输等有关部门", "按照国家有关规定设置警示标志"⟩
theorem rule_233b9ca539c8_23 (e) :
    evaluate check_233b9ca539c8_23 e = .opposed ↔ Violated check_233b9ca539c8_23 e :=
  conflict_iff _ _
example : tests check_233b9ca539c8_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十四条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_73344a18beca_34 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_73344a18beca_34 (e) :
    evaluate check_73344a18beca_34 e = .opposed ↔ Violated check_73344a18beca_34 e :=
  conflict_iff _ _
example : tests check_73344a18beca_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第十三条（节选）　《云南省居住证》记载项目发生变化的，应当办理变更手续；
分句条件义务
-/
def check_9b5ad3b45515_13 : Branch := ⟨.d, "《云南省居住证》记载项目发生变化的", "", "办理变更手续", ""⟩
theorem rule_9b5ad3b45515_13 (e) :
    evaluate check_9b5ad3b45515_13 e = .opposed ↔ Violated check_9b5ad3b45515_13 e :=
  conflict_iff _ _
example : tests check_9b5ad3b45515_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第十六条（节选）　房屋出租人与承租房屋的流动人口终止租赁关系的，应当在终止租赁关系之日起5个工作日内，将人员名单告知原报送单位。
分句条件义务
-/
def check_9b5ad3b45515_16 : Branch := ⟨.d, "房屋出租人与承租房屋的流动人口终止租赁关系的", "", "在终止租赁关系之日起5个工作日内，将人员名单告知原报送单位", ""⟩
theorem rule_9b5ad3b45515_16 (e) :
    evaluate check_9b5ad3b45515_16 e = .opposed ↔ Violated check_9b5ad3b45515_16 e :=
  conflict_iff _ _
example : tests check_9b5ad3b45515_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第十八条（节选）　发现流动人口未办理居住登记或者居住证的，应当主动为其办理或者督促其办理；
分句条件义务
-/
def check_9b5ad3b45515_18 : Branch := ⟨.d, "发现流动人口未办理居住登记或者居住证的", "", "主动为其办理或者督促其办理", ""⟩
theorem rule_9b5ad3b45515_18 (e) :
    evaluate check_9b5ad3b45515_18 e = .opposed ↔ Violated check_9b5ad3b45515_18 e :=
  conflict_iff _ _
example : tests check_9b5ad3b45515_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十六条（节选）　属于互联网地图服务的，应当在地图页面标注审图号。
分句条件义务
-/
def check_b472300564e1_26 : Branch := ⟨.d, "属于互联网地图服务的", "", "在地图页面标注审图号", ""⟩
theorem rule_b472300564e1_26 (e) :
    evaluate check_b472300564e1_26 e = .opposed ↔ Violated check_b472300564e1_26 e :=
  conflict_iff _ _
example : tests check_b472300564e1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十一条（节选）　任何单位和个人不得损毁、破坏测绘基础设施，不得从事危害测绘基础设施安全和使用效能的活动。
两项禁止
-/
def check_b472300564e1_31 : Branch := ⟨.bb, "", "任何单位和个人", "损毁、破坏测绘基础设施", "从事危害测绘基础设施安全和使用效能的活动"⟩
theorem rule_b472300564e1_31 (e) :
    evaluate check_b472300564e1_31 e = .opposed ↔ Violated check_b472300564e1_31 e :=
  conflict_iff _ _
example : tests check_b472300564e1_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十三条（节选）　在始发或者中途更换车辆低于原乘坐车辆档次的，应当向消费者退还票价差额。
分句条件义务
-/
def check_213c6e873c81_23 : Branch := ⟨.d, "在始发或者中途更换车辆低于原乘坐车辆档次的", "", "向消费者退还票价差额", ""⟩
theorem rule_213c6e873c81_23 (e) :
    evaluate check_213c6e873c81_23 e = .opposed ↔ Violated check_213c6e873c81_23 e :=
  conflict_iff _ _
example : tests check_213c6e873c81_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十五条（节选）　安排旅游购物的，不得违反合同约定和行业规范。
分句条件禁止
-/
def check_213c6e873c81_25 : Branch := ⟨.b, "安排旅游购物的", "", "违反合同约定和行业规范", ""⟩
theorem rule_213c6e873c81_25 (e) :
    evaluate check_213c6e873c81_25 e = .opposed ↔ Violated check_213c6e873c81_25 e :=
  conflict_iff _ _
example : tests check_213c6e873c81_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十八条（节选）　经营者提供服务后，应当将全部照片、底片、数码相机存储的数据资料交付消费者，不得自行保留和另行收取费用。
条件下的义务与禁止
-/
def check_213c6e873c81_28 : Branch := ⟨.db, "经营者提供服务后", "", "将全部照片、底片、数码相机存储的数据资料交付消费者", "自行保留和另行收取费用"⟩
theorem rule_213c6e873c81_28 (e) :
    evaluate check_213c6e873c81_28 e = .opposed ↔ Violated check_213c6e873c81_28 e :=
  conflict_iff _ _
example : tests check_213c6e873c81_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十二条（节选）　已进入施工现场的，建设、施工和监理单位应当核查产品市场准入文件和产品质量检验、检测合格文件。
分句条件义务
-/
def check_0495550ab552_22 : Branch := ⟨.d, "已进入施工现场的", "建设、施工和监理单位", "核查产品市场准入文件和产品质量检验、检测合格文件", ""⟩
theorem rule_0495550ab552_22 (e) :
    evaluate check_0495550ab552_22 e = .opposed ↔ Violated check_0495550ab552_22 e :=
  conflict_iff _ _
example : tests check_0495550ab552_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十三条（节选）　公众聚集场所扩大经营面积、变更经营场所或者经营性质的，应当重新办理消防安全检查手续；
分句条件义务
-/
def check_0495550ab552_23 : Branch := ⟨.d, "公众聚集场所扩大经营面积、变更经营场所或者经营性质的", "", "重新办理消防安全检查手续", ""⟩
theorem rule_0495550ab552_23 (e) :
    evaluate check_0495550ab552_23 e = .opposed ↔ Violated check_0495550ab552_23 e :=
  conflict_iff _ _
example : tests check_0495550ab552_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十六条（节选）　生产、储存、经营、输配燃油或者燃气的，必须按照规定采取消防安全措施，防止发生泄漏。
分句条件义务
-/
def check_0495550ab552_26 : Branch := ⟨.d, "生产、储存、经营、输配燃油或者燃气的", "", "按照规定采取消防安全措施，防止发生泄漏", ""⟩
theorem rule_0495550ab552_26 (e) :
    evaluate check_0495550ab552_26 e = .opposed ↔ Violated check_0495550ab552_26 e :=
  conflict_iff _ _
example : tests check_0495550ab552_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第四十一条（节选）　确实需要设置的，必须采取措施保障通行，并告知消防救援机构。
条件下的两项义务
-/
def check_0495550ab552_41 : Branch := ⟨.dd, "确实需要设置的", "", "采取措施保障通行", "告知消防救援机构"⟩
theorem rule_0495550ab552_41 (e) :
    evaluate check_0495550ab552_41 e = .opposed ↔ Violated check_0495550ab552_41 e :=
  conflict_iff _ _
example : tests check_0495550ab552_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第三十四条（节选）　在渔业水域建闸、筑坝或者建设其他工程对水生生物资源有影响的，建设单位应当建造过鱼设施、水生生物资源增殖放流站或者采取其他补救措施；
分句条件义务
-/
def check_2d2efe5c1d31_34 : Branch := ⟨.d, "在渔业水域建闸、筑坝或者建设其他工程对水生生物资源有影响的", "建设单位", "建造过鱼设施、水生生物资源增殖放流站或者采取其他补救措施", ""⟩
theorem rule_2d2efe5c1d31_34 (e) :
    evaluate check_2d2efe5c1d31_34 e = .opposed ↔ Violated check_2d2efe5c1d31_34 e :=
  conflict_iff _ _
example : tests check_2d2efe5c1d31_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十八条（节选）　涉及一般湿地的，应当征求县（市、区）人民政府授权的部门的意见。
分句条件义务
-/
def check_bef07a7c59a9_18 : Branch := ⟨.d, "涉及一般湿地的", "", "征求县（市、区）人民政府授权的部门的意见", ""⟩
theorem rule_bef07a7c59a9_18 (e) :
    evaluate check_bef07a7c59a9_18 e = .opposed ↔ Violated check_bef07a7c59a9_18 e :=
  conflict_iff _ _
example : tests check_bef07a7c59a9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十七条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_d6c95ee6fdca_37 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_d6c95ee6fdca_37 (e) :
    evaluate check_d6c95ee6fdca_37 e = .opposed ↔ Violated check_d6c95ee6fdca_37 e :=
  conflict_iff _ _
example : tests check_d6c95ee6fdca_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十条（节选）　未取得污水排入排水管网许可证的，不得向城镇排水设施排放污水。
分句条件禁止
-/
def check_d6c95ee6fdca_40 : Branch := ⟨.b, "未取得污水排入排水管网许可证的", "", "向城镇排水设施排放污水", ""⟩
theorem rule_d6c95ee6fdca_40 (e) :
    evaluate check_d6c95ee6fdca_40 e = .opposed ↔ Violated check_d6c95ee6fdca_40 e :=
  conflict_iff _ _
example : tests check_d6c95ee6fdca_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第十六条（节选）　发掘、零星采集澄江化石要占用耕地、林地的，应当依法办理有关手续，并按照规定给予补偿。
条件下的两项义务
-/
def check_f3783eef4937_16 : Branch := ⟨.dd, "发掘、零星采集澄江化石要占用耕地、林地的", "", "依法办理有关手续", "按照规定给予补偿"⟩
theorem rule_f3783eef4937_16 (e) :
    evaluate check_f3783eef4937_16 e = .opposed ↔ Violated check_f3783eef4937_16 e :=
  conflict_iff _ _
example : tests check_f3783eef4937_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十八条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用；
条件下的两项义务
-/
def check_945afbc0a546_38 : Branch := ⟨.dd, "餐饮等行业的生产经营单位使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_945afbc0a546_38 (e) :
    evaluate check_945afbc0a546_38 e = .opposed ↔ Violated check_945afbc0a546_38 e :=
  conflict_iff _ _
example : tests check_945afbc0a546_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十七条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_945afbc0a546_47 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_945afbc0a546_47 (e) :
    evaluate check_945afbc0a546_47 e = .opposed ↔ Violated check_945afbc0a546_47 e :=
  conflict_iff _ _
example : tests check_945afbc0a546_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十五条（节选）　牛栏江流域发生水污染事件时，所在地县级人民政府应当及时处置，并按照规定报告上一级人民政府；
条件下的两项义务
-/
def check_2acda9c27ecf_25 : Branch := ⟨.dd, "牛栏江流域发生水污染事件时", "所在地县级人民政府", "及时处置", "按照规定报告上一级人民政府"⟩
theorem rule_2acda9c27ecf_25 (e) :
    evaluate check_2acda9c27ecf_25 e = .opposed ↔ Violated check_2acda9c27ecf_25 e :=
  conflict_iff _ _
example : tests check_2acda9c27ecf_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四十三条（节选）　有关部门接到投诉、举报后，应当认真处理，并将处理结果及时反馈投诉、举报人。
条件下的两项义务
-/
def check_b9e686adc1df_43 : Branch := ⟨.dd, "有关部门接到投诉、举报后", "", "认真处理", "将处理结果及时反馈投诉、举报人"⟩
theorem rule_b9e686adc1df_43 (e) :
    evaluate check_b9e686adc1df_43 e = .opposed ↔ Violated check_b9e686adc1df_43 e :=
  conflict_iff _ _
example : tests check_b9e686adc1df_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十条（节选）　出省的，应当逐级报省林业行政主管部门批准。
分句条件义务
-/
def check_6f346e22ed29_10 : Branch := ⟨.d, "出省的", "", "逐级报省林业行政主管部门批准", ""⟩
theorem rule_6f346e22ed29_10 (e) :
    evaluate check_6f346e22ed29_10 e = .opposed ↔ Violated check_6f346e22ed29_10 e :=
  conflict_iff _ _
example : tests check_6f346e22ed29_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得投入生产或者使用。
分句条件禁止
-/
def check_7c44ac69deaa_18 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入生产或者使用", ""⟩
theorem rule_7c44ac69deaa_18 (e) :
    evaluate check_7c44ac69deaa_18 e = .opposed ↔ Violated check_7c44ac69deaa_18 e :=
  conflict_iff _ _
example : tests check_7c44ac69deaa_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十八条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_7c44ac69deaa_38 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_7c44ac69deaa_38 (e) :
    evaluate check_7c44ac69deaa_38 e = .opposed ↔ Violated check_7c44ac69deaa_38 e :=
  conflict_iff _ _
example : tests check_7c44ac69deaa_38 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第五条（节选）　任何单位和个人不得危害电信设施安全，不得阻碍依法实施的电信设施建设和维护。
两项禁止
-/
def check_8c89f888c171_5 : Branch := ⟨.bb, "", "任何单位和个人", "危害电信设施安全", "阻碍依法实施的电信设施建设和维护"⟩
theorem rule_8c89f888c171_5 (e) :
    evaluate check_8c89f888c171_5 e = .opposed ↔ Violated check_8c89f888c171_5 e :=
  conflict_iff _ _
example : tests check_8c89f888c171_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十二条（节选）　使用国有土地建设电信设施的，应当依法办理公用设施建设用地相关手续；
分句条件义务
-/
def check_8c89f888c171_12 : Branch := ⟨.d, "使用国有土地建设电信设施的", "", "依法办理公用设施建设用地相关手续", ""⟩
theorem rule_8c89f888c171_12 (e) :
    evaluate check_8c89f888c171_12 e = .opposed ↔ Violated check_8c89f888c171_12 e :=
  conflict_iff _ _
example : tests check_8c89f888c171_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十七条（节选）　任何单位和个人不得阻止应急通信保障、电信设施抢修人员、车辆进入通信保障应急处置场所或者电信设施抢修、维护现场，不得收取费用。
两项禁止
-/
def check_8c89f888c171_27 : Branch := ⟨.bb, "", "任何单位和个人", "阻止应急通信保障、电信设施抢修人员、车辆进入通信保障应急处置场所或者电信设施抢修、维护现场", "收取费用"⟩
theorem rule_8c89f888c171_27 (e) :
    evaluate check_8c89f888c171_27 e = .opposed ↔ Violated check_8c89f888c171_27 e :=
  conflict_iff _ _
example : tests check_8c89f888c171_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十八条（节选）　不实行土地征收的，电力建设单位应当给予补偿，并依法依规办理相关手续。
条件下的两项义务
-/
def check_b5cedd6ce132_38 : Branch := ⟨.dd, "不实行土地征收的", "电力建设单位", "给予补偿", "依法依规办理相关手续"⟩
theorem rule_b5cedd6ce132_38 (e) :
    evaluate check_b5cedd6ce132_38 e = .opposed ↔ Violated check_b5cedd6ce132_38 e :=
  conflict_iff _ _
example : tests check_b5cedd6ce132_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十五条（节选）　对不属于其职责范围的，应当移送有关部门或者单位处理；
分句条件义务
-/
def check_107e7062defb_25 : Branch := ⟨.d, "对不属于其职责范围的", "", "移送有关部门或者单位处理", ""⟩
theorem rule_107e7062defb_25 (e) :
    evaluate check_107e7062defb_25 e = .opposed ↔ Violated check_107e7062defb_25 e :=
  conflict_iff _ _
example : tests check_107e7062defb_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十七条（节选）　劳动保障行政部门、地方税务机关、财政部门的工作人员在履行监督检查职责时，应当出示执法证件；
分句条件义务
-/
def check_86cf78450574_27 : Branch := ⟨.d, "劳动保障行政部门、地方税务机关、财政部门的工作人员在履行监督检查职责时", "", "出示执法证件", ""⟩
theorem rule_86cf78450574_27 (e) :
    evaluate check_86cf78450574_27 e = .opposed ↔ Violated check_86cf78450574_27 e :=
  conflict_iff _ _
example : tests check_86cf78450574_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第九条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织应当按照全国公共信用信息基础目录将相关信息纳入公共信用信息，不得擅自扩大纳入范围。
义务与禁止
-/
def check_646339c1cae0_9 : Branch := ⟨.db, "", "国家机关和法律、法规授权的具有管理公共事务职能的组织", "按照全国公共信用信息基础目录将相关信息纳入公共信用信息", "擅自扩大纳入范围"⟩
theorem rule_646339c1cae0_9 (e) :
    evaluate check_646339c1cae0_9 e = .opposed ↔ Violated check_646339c1cae0_9 e :=
  conflict_iff _ _
example : tests check_646339c1cae0_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十一条（节选）　行业主管部门在作出将信用主体列入严重失信主体名单决定前，应当告知其作出决定的事实、依据、理由、当事人依法享有的权利和救济措施；
分句条件义务
-/
def check_646339c1cae0_31 : Branch := ⟨.d, "行业主管部门在作出将信用主体列入严重失信主体名单决定前", "", "告知其作出决定的事实、依据、理由、当事人依法享有的权利和救济措施", ""⟩
theorem rule_646339c1cae0_31 (e) :
    evaluate check_646339c1cae0_31 e = .opposed ↔ Violated check_646339c1cae0_31 e :=
  conflict_iff _ _
example : tests check_646339c1cae0_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第四十九条（节选）　各级人民政府和有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_646339c1cae0_49 : Branch := ⟨.db, "", "各级人民政府和有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_646339c1cae0_49 (e) :
    evaluate check_646339c1cae0_49 e = .opposed ↔ Violated check_646339c1cae0_49 e :=
  conflict_iff _ _
example : tests check_646339c1cae0_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十四条（节选）　戒毒（康复）人员死亡的，戒毒（康复）机构应当立即报告所属主管机关，并通知其亲属、决定机关和有关部门。
条件下的两项义务
-/
def check_0b7bf317dc4a_44 : Branch := ⟨.dd, "戒毒（康复）人员死亡的", "戒毒（康复）机构", "立即报告所属主管机关", "通知其亲属、决定机关和有关部门"⟩
theorem rule_0b7bf317dc4a_44 (e) :
    evaluate check_0b7bf317dc4a_44 e = .opposed ↔ Violated check_0b7bf317dc4a_44 e :=
  conflict_iff _ _
example : tests check_0b7bf317dc4a_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十八条（节选）　发现驾驶人员有吸毒行为的，应当责令其立即停止驾驶，并向公安机关报告。
条件下的两项义务
-/
def check_0b7bf317dc4a_48 : Branch := ⟨.dd, "发现驾驶人员有吸毒行为的", "", "责令其立即停止驾驶", "向公安机关报告"⟩
theorem rule_0b7bf317dc4a_48 (e) :
    evaluate check_0b7bf317dc4a_48 e = .opposed ↔ Violated check_0b7bf317dc4a_48 e :=
  conflict_iff _ _
example : tests check_0b7bf317dc4a_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十六条（节选）　对企业技术创新的研究开发费用有异议的，应当征求州（市）以上人民政府科学技术行政部门的意见。
分句条件义务
-/
def check_44be6c3b5df0_16 : Branch := ⟨.d, "对企业技术创新的研究开发费用有异议的", "", "征求州（市）以上人民政府科学技术行政部门的意见", ""⟩
theorem rule_44be6c3b5df0_16 (e) :
    evaluate check_44be6c3b5df0_16 e = .opposed ↔ Violated check_44be6c3b5df0_16 e :=
  conflict_iff _ _
example : tests check_44be6c3b5df0_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_aa0082819e1f_30 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_aa0082819e1f_30 (e) :
    evaluate check_aa0082819e1f_30 e = .opposed ↔ Violated check_aa0082819e1f_30 e :=
  conflict_iff _ _
example : tests check_aa0082819e1f_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十五条（节选）　各级人民政府及有关部门接到预警信息后，应当按照有关规定采取有效措施做好防御工作，避免或者减轻突发事件造成或者可能造成的损害；
分句条件义务
-/
def check_52075afc5d6d_25 : Branch := ⟨.d, "各级人民政府及有关部门接到预警信息后", "", "按照有关规定采取有效措施做好防御工作，避免或者减轻突发事件造成或者可能造成的损害", ""⟩
theorem rule_52075afc5d6d_25 (e) :
    evaluate check_52075afc5d6d_25 e = .opposed ↔ Violated check_52075afc5d6d_25 e :=
  conflict_iff _ _
example : tests check_52075afc5d6d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十七条（节选）　特别重大、重大突发事件发生后，省人民政府应当在四小时内上报国务院；
分句条件义务
-/
def check_52075afc5d6d_27 : Branch := ⟨.d, "特别重大、重大突发事件发生后", "省人民政府", "在四小时内上报国务院", ""⟩
theorem rule_52075afc5d6d_27 (e) :
    evaluate check_52075afc5d6d_27 e = .opposed ↔ Violated check_52075afc5d6d_27 e :=
  conflict_iff _ _
example : tests check_52075afc5d6d_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十六条（节选）　开展恢复重建工作需要上一级人民政府支持的，上一级人民政府应当根据情况提供资金、物资支持和技术指导，组织其他地区提供必要的支援。
分句条件义务
-/
def check_52075afc5d6d_36 : Branch := ⟨.d, "开展恢复重建工作需要上一级人民政府支持的", "上一级人民政府", "根据情况提供资金、物资支持和技术指导，组织其他地区提供必要的支援", ""⟩
theorem rule_52075afc5d6d_36 (e) :
    evaluate check_52075afc5d6d_36 e = .opposed ↔ Violated check_52075afc5d6d_36 e :=
  conflict_iff _ _
example : tests check_52075afc5d6d_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十七条（节选）　突发事件应急处置工作结束后，组织处置突发事件的人民政府应当及时对突发事件及其处置进行分析评估，并将分析评估情况报上级人民政府和本级人民代表大会常务委员会。
条件下的两项义务
-/
def check_52075afc5d6d_37 : Branch := ⟨.dd, "突发事件应急处置工作结束后", "组织处置突发事件的人民政府", "及时对突发事件及其处置进行分析评估", "将分析评估情况报上级人民政府和本级人民代表大会常务委员会"⟩
theorem rule_52075afc5d6d_37 (e) :
    evaluate check_52075afc5d6d_37 e = .opposed ↔ Violated check_52075afc5d6d_37 e :=
  conflict_iff _ _
example : tests check_52075afc5d6d_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第二十一条（节选）　调查结束后，应当向省级文化和旅游行政部门如实提交调查报告副本和调查中取得的实物图片、资料复制件。
分句条件义务
-/
def check_74fbb3b67dc7_21 : Branch := ⟨.d, "调查结束后", "", "向省级文化和旅游行政部门如实提交调查报告副本和调查中取得的实物图片、资料复制件", ""⟩
theorem rule_74fbb3b67dc7_21 (e) :
    evaluate check_74fbb3b67dc7_21 e = .opposed ↔ Violated check_74fbb3b67dc7_21 e :=
  conflict_iff _ _
example : tests check_74fbb3b67dc7_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十五条（节选）　县级人民政府实施农村危旧房屋改造时，应当对经济困难的老年人家庭优先安排；
分句条件义务
-/
def check_7f478852bd49_25 : Branch := ⟨.d, "县级人民政府实施农村危旧房屋改造时", "", "对经济困难的老年人家庭优先安排", ""⟩
theorem rule_7f478852bd49_25 (e) :
    evaluate check_7f478852bd49_25 e = .opposed ↔ Violated check_7f478852bd49_25 e :=
  conflict_iff _ _
example : tests check_7f478852bd49_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十四条（节选）　因科学研究确需进入的，应当依法获得批准；
分句条件义务
-/
def check_8c9a3280ebba_14 : Branch := ⟨.d, "因科学研究确需进入的", "", "依法获得批准", ""⟩
theorem rule_8c9a3280ebba_14 (e) :
    evaluate check_8c9a3280ebba_14 e = .opposed ↔ Violated check_8c9a3280ebba_14 e :=
  conflict_iff _ _
example : tests check_8c9a3280ebba_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第二十三条（节选）　县级以上人民政府有关项目审批和设计审查部门在对建设项目进行初步设计审查和施工图审查时，应当将节水设施的建设标准列入项目审查内容，并通知同级水行政主管部门参加审查。
条件下的两项义务
-/
def check_61bb90e5f8bb_23 : Branch := ⟨.dd, "县级以上人民政府有关项目审批和设计审查部门在对建设项目进行初步设计审查和施工图审查时", "", "将节水设施的建设标准列入项目审查内容", "通知同级水行政主管部门参加审查"⟩
theorem rule_61bb90e5f8bb_23 (e) :
    evaluate check_61bb90e5f8bb_23 e = .opposed ↔ Violated check_61bb90e5f8bb_23 e :=
  conflict_iff _ _
example : tests check_61bb90e5f8bb_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十一条（节选）　医疗机构应当凭处方调配药品，不得以邮寄、开放式柜台自选、试用等方式销售或者变相销售药品。
义务与禁止
-/
def check_517a249f2352_21 : Branch := ⟨.db, "", "医疗机构", "凭处方调配药品", "以邮寄、开放式柜台自选、试用等方式销售或者变相销售药品"⟩
theorem rule_517a249f2352_21 (e) :
    evaluate check_517a249f2352_21 e = .opposed ↔ Violated check_517a249f2352_21 e :=
  conflict_iff _ _
example : tests check_517a249f2352_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十六条（节选）　利用国家实施保护的野生动物、野生植物进行新药研究或者生产药品的，应当依照有关法律、法规的规定，报经野生动物、野生植物保护行政主管部门批准。
分句条件义务
-/
def check_517a249f2352_36 : Branch := ⟨.d, "利用国家实施保护的野生动物、野生植物进行新药研究或者生产药品的", "", "依照有关法律、法规的规定，报经野生动物、野生植物保护行政主管部门批准", ""⟩
theorem rule_517a249f2352_36 (e) :
    evaluate check_517a249f2352_36 e = .opposed ↔ Violated check_517a249f2352_36 e :=
  conflict_iff _ _
example : tests check_517a249f2352_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第九条（节选）　收费单位不得擅自设立收费项目、扩大收费范围，不得自定收费标准或提高收费标准。
两项禁止
-/
def check_fc47210bdaa4_9 : Branch := ⟨.bb, "", "收费单位", "擅自设立收费项目、扩大收费范围", "自定收费标准或提高收费标准"⟩
theorem rule_fc47210bdaa4_9 (e) :
    evaluate check_fc47210bdaa4_9 e = .opposed ↔ Violated check_fc47210bdaa4_9 e :=
  conflict_iff _ _
example : tests check_fc47210bdaa4_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十五条（节选）　县级以上人民政府划定河道管理范围时，应当征得上一级人民政府同意，并按规定办理。
条件下的两项义务
-/
def check_b8ffb56a6d1d_15 : Branch := ⟨.dd, "县级以上人民政府划定河道管理范围时", "", "征得上一级人民政府同意", "按规定办理"⟩
theorem rule_b8ffb56a6d1d_15 (e) :
    evaluate check_b8ffb56a6d1d_15 e = .opposed ↔ Violated check_b8ffb56a6d1d_15 e :=
  conflict_iff _ _
example : tests check_b8ffb56a6d1d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第五十条（节选）　城乡建设、旅游发展中涉及文化遗产的，应当依法加强保护和管理，不得对文化遗产造成损害。
条件下的义务与禁止
-/
def check_b8ffb56a6d1d_50 : Branch := ⟨.db, "城乡建设、旅游发展中涉及文化遗产的", "", "依法加强保护和管理", "对文化遗产造成损害"⟩
theorem rule_b8ffb56a6d1d_50 (e) :
    evaluate check_b8ffb56a6d1d_50 e = .opposed ↔ Violated check_b8ffb56a6d1d_50 e :=
  conflict_iff _ _
example : tests check_b8ffb56a6d1d_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十二条（节选）　省人民政府及边境州（市）人民政府在制定国民经济和社会发展规划、计划时，应当有推动边境地区加快发展的目标、任务及保障措施等内容，并应当加强督促落实。
条件下的两项义务
-/
def check_7c834a18e29e_22 : Branch := ⟨.dd, "省人民政府及边境州（市）人民政府在制定国民经济和社会发展规划、计划时", "", "有推动边境地区加快发展的目标、任务及保障措施等内容", "加强督促落实"⟩
theorem rule_7c834a18e29e_22 (e) :
    evaluate check_7c834a18e29e_22 e = .opposed ↔ Violated check_7c834a18e29e_22 e :=
  conflict_iff _ _
example : tests check_7c834a18e29e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十七条（节选）　当事人提出的事实、理由成立的，应当予以采纳；
分句条件义务
-/
def check_4ed51133e6c5_17 : Branch := ⟨.d, "当事人提出的事实、理由成立的", "", "予以采纳", ""⟩
theorem rule_4ed51133e6c5_17 (e) :
    evaluate check_4ed51133e6c5_17 e = .opposed ↔ Violated check_4ed51133e6c5_17 e :=
  conflict_iff _ _
example : tests check_4ed51133e6c5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十八条（节选）　当事人收到限期拆除违法建筑决定后，应当自行拆除；
分句条件义务
-/
def check_4ed51133e6c5_18 : Branch := ⟨.d, "当事人收到限期拆除违法建筑决定后", "", "自行拆除", ""⟩
theorem rule_4ed51133e6c5_18 (e) :
    evaluate check_4ed51133e6c5_18 e = .opposed ↔ Violated check_4ed51133e6c5_18 e :=
  conflict_iff _ _
example : tests check_4ed51133e6c5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十三条（节选）　违法建筑处置部门和乡（镇）人民政府对违法建筑实施强制拆除的，应当书面告知当事人到场；
分句条件义务
-/
def check_4ed51133e6c5_23 : Branch := ⟨.d, "违法建筑处置部门和乡（镇）人民政府对违法建筑实施强制拆除的", "", "书面告知当事人到场", ""⟩
theorem rule_4ed51133e6c5_23 (e) :
    evaluate check_4ed51133e6c5_23 e = .opposed ↔ Violated check_4ed51133e6c5_23 e :=
  conflict_iff _ _
example : tests check_4ed51133e6c5_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十九条（节选）　遇紧急情况需要停车的，应当紧靠应急车道的最右侧停车，并在来车方向150米以外设置警告标志。
条件下的两项义务
-/
def check_3448b42a8954_49 : Branch := ⟨.dd, "遇紧急情况需要停车的", "", "紧靠应急车道的最右侧停车", "在来车方向150米以外设置警告标志"⟩
theorem rule_3448b42a8954_49 (e) :
    evaluate check_3448b42a8954_49 e = .opposed ↔ Violated check_3448b42a8954_49 e :=
  conflict_iff _ _
example : tests check_3448b42a8954_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十条（节选）　机动车驾驶员培训机构应当在注册地开展培训业务，不得异地培训。
义务与禁止
-/
def check_6110da471c08_30 : Branch := ⟨.db, "", "机动车驾驶员培训机构", "在注册地开展培训业务", "异地培训"⟩
theorem rule_6110da471c08_30 (e) :
    evaluate check_6110da471c08_30 e = .opposed ↔ Violated check_6110da471c08_30 e :=
  conflict_iff _ _
example : tests check_6110da471c08_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第四十三条（节选）　道路运输管理机构的工作人员应当按照职责权限和程序进行监督检查，不得乱设卡、乱收费、乱罚款。
义务与禁止
-/
def check_6110da471c08_43 : Branch := ⟨.db, "", "道路运输管理机构的工作人员", "按照职责权限和程序进行监督检查", "乱设卡、乱收费、乱罚款"⟩
theorem rule_6110da471c08_43 (e) :
    evaluate check_6110da471c08_43 e = .opposed ↔ Violated check_6110da471c08_43 e :=
  conflict_iff _ _
example : tests check_6110da471c08_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十三条（节选）　不能在原址重建或者就近新建的，当地人民政府应当在方便群众用邮的地方划拨土地重建，所需费用由征收主体或者建设单位承担。
分句条件义务
-/
def check_5332dcce0624_13 : Branch := ⟨.d, "不能在原址重建或者就近新建的", "当地人民政府", "在方便群众用邮的地方划拨土地重建，所需费用由征收主体或者建设单位承担", ""⟩
theorem rule_5332dcce0624_13 (e) :
    evaluate check_5332dcce0624_13 e = .opposed ↔ Violated check_5332dcce0624_13 e :=
  conflict_iff _ _
example : tests check_5332dcce0624_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十三条（节选）　逾期未改正的，不得进行项目综合验收。
分句条件禁止
-/
def check_5332dcce0624_43 : Branch := ⟨.b, "逾期未改正的", "", "进行项目综合验收", ""⟩
theorem rule_5332dcce0624_43 (e) :
    evaluate check_5332dcce0624_43 e = .opposed ↔ Violated check_5332dcce0624_43 e :=
  conflict_iff _ _
example : tests check_5332dcce0624_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十一条（节选）　生态环境部门在审批生态环境影响报告书时，应当征求同级野生植物保护主管部门的意见。
分句条件义务
-/
def check_e51433ff7a1e_11 : Branch := ⟨.d, "生态环境部门在审批生态环境影响报告书时", "", "征求同级野生植物保护主管部门的意见", ""⟩
theorem rule_e51433ff7a1e_11 (e) :
    evaluate check_e51433ff7a1e_11 e = .opposed ↔ Violated check_e51433ff7a1e_11 e :=
  conflict_iff _ _
example : tests check_e51433ff7a1e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十二条（节选）　因安全保卫、应急救援、现场勘察、农业生产、施工作业、气象探测、影视拍摄等升放无人驾驶航空器的，应当依法办理相关手续，并确保铁路安全。
条件下的两项义务
-/
def check_89d26a5e34bd_22 : Branch := ⟨.dd, "因安全保卫、应急救援、现场勘察、农业生产、施工作业、气象探测、影视拍摄等升放无人驾驶航空器的", "", "依法办理相关手续", "确保铁路安全"⟩
theorem rule_89d26a5e34bd_22 (e) :
    evaluate check_89d26a5e34bd_22 e = .opposed ↔ Violated check_89d26a5e34bd_22 e :=
  conflict_iff _ _
example : tests check_89d26a5e34bd_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十条（节选）　发生列车晚点、迂回、停运、调整运行径路、迟延运输等情况的，铁路运输企业应当及时向旅客通报信息、说明情况，并采取有效的应对措施。
条件下的两项义务
-/
def check_89d26a5e34bd_30 : Branch := ⟨.dd, "发生列车晚点、迂回、停运、调整运行径路、迟延运输等情况的", "铁路运输企业", "及时向旅客通报信息、说明情况", "采取有效的应对措施"⟩
theorem rule_89d26a5e34bd_30 (e) :
    evaluate check_89d26a5e34bd_30 e = .opposed ↔ Violated check_89d26a5e34bd_30 e :=
  conflict_iff _ _
example : tests check_89d26a5e34bd_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十二条（节选）　铁路运营指挥调度、列车运行控制、安全通信等无线电频率受到干扰的，铁路运输企业应当立即自查并排除干扰；
分句条件义务
-/
def check_89d26a5e34bd_32 : Branch := ⟨.d, "铁路运营指挥调度、列车运行控制、安全通信等无线电频率受到干扰的", "铁路运输企业", "立即自查并排除干扰", ""⟩
theorem rule_89d26a5e34bd_32 (e) :
    evaluate check_89d26a5e34bd_32 e = .opposed ↔ Violated check_89d26a5e34bd_32 e :=
  conflict_iff _ _
example : tests check_89d26a5e34bd_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十八条（节选）　铁路运输企业发现发生或者可能发生突发公共卫生事件时，应当立即按照规定采取措施，并立即向所在地疾病预防控制机构和有关行业主管部门报告。
条件下的两项义务
-/
def check_89d26a5e34bd_38 : Branch := ⟨.dd, "铁路运输企业发现发生或者可能发生突发公共卫生事件时", "", "立即按照规定采取措施", "立即向所在地疾病预防控制机构和有关行业主管部门报告"⟩
theorem rule_89d26a5e34bd_38 (e) :
    evaluate check_89d26a5e34bd_38 e = .opposed ↔ Violated check_89d26a5e34bd_38 e :=
  conflict_iff _ _
example : tests check_89d26a5e34bd_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第七条（节选）　已经建成的，有关主管部门和建设单位应当采取防御措施。
分句条件义务
-/
def check_2ad8874db37a_7 : Branch := ⟨.d, "已经建成的", "有关主管部门和建设单位", "采取防御措施", ""⟩
theorem rule_2ad8874db37a_7 (e) :
    evaluate check_2ad8874db37a_7 e = .opposed ↔ Violated check_2ad8874db37a_7 e :=
  conflict_iff _ _
example : tests check_2ad8874db37a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第十六条（节选）　中止或者终止地震监测台网运行的，应当按照国家和省的有关规定，报省地震工作主管部门审批。
分句条件义务
-/
def check_d4cbab675a47_16 : Branch := ⟨.d, "中止或者终止地震监测台网运行的", "", "按照国家和省的有关规定，报省地震工作主管部门审批", ""⟩
theorem rule_d4cbab675a47_16 (e) :
    evaluate check_d4cbab675a47_16 e = .opposed ↔ Violated check_d4cbab675a47_16 e :=
  conflict_iff _ _
example : tests check_d4cbab675a47_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十一条（节选）　任何单位和个人不得违反规定擅自向社会发布或者泄漏地震预测意见，不得制造、散布地震虚假信息。
两项禁止
-/
def check_d4cbab675a47_21 : Branch := ⟨.bb, "", "任何单位和个人", "违反规定擅自向社会发布或者泄漏地震预测意见", "制造、散布地震虚假信息"⟩
theorem rule_d4cbab675a47_21 (e) :
    evaluate check_d4cbab675a47_21 e = .opposed ↔ Violated check_d4cbab675a47_21 e :=
  conflict_iff _ _
example : tests check_d4cbab675a47_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十八条（节选）　地震灾害发生后，省地震工作主管部门应当及时将震情和初判灾情报告省人民政府，并通报省抗震救灾指挥机构成员单位。
条件下的两项义务
-/
def check_d4cbab675a47_38 : Branch := ⟨.dd, "地震灾害发生后", "省地震工作主管部门", "及时将震情和初判灾情报告省人民政府", "通报省抗震救灾指挥机构成员单位"⟩
theorem rule_d4cbab675a47_38 (e) :
    evaluate check_d4cbab675a47_38 e = .opposed ↔ Violated check_d4cbab675a47_38 e :=
  conflict_iff _ _
example : tests check_d4cbab675a47_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十三条（节选）　县级以上人民政府及有关部门履行防震减灾监督检查职责时，任何单位和个人应当予以配合，不得拒绝和阻挠。
条件下的义务与禁止
-/
def check_d4cbab675a47_53 : Branch := ⟨.db, "县级以上人民政府及有关部门履行防震减灾监督检查职责时", "任何单位和个人", "予以配合", "拒绝和阻挠"⟩
theorem rule_d4cbab675a47_53 (e) :
    evaluate check_d4cbab675a47_53 e = .opposed ↔ Violated check_d4cbab675a47_53 e :=
  conflict_iff _ _
example : tests check_d4cbab675a47_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三十二条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_a6c1c93fcfac_32 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_a6c1c93fcfac_32 (e) :
    evaluate check_a6c1c93fcfac_32 e = .opposed ↔ Violated check_a6c1c93fcfac_32 e :=
  conflict_iff _ _
example : tests check_a6c1c93fcfac_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第四十四条（节选）　阳宗海处于最低运行水位以下需要取用湖水的，应当经昆明市人民政府批准，并报省人民政府水行政主管部门备案。
条件下的两项义务
-/
def check_a6c1c93fcfac_44 : Branch := ⟨.dd, "阳宗海处于最低运行水位以下需要取用湖水的", "", "经昆明市人民政府批准", "报省人民政府水行政主管部门备案"⟩
theorem rule_a6c1c93fcfac_44 (e) :
    evaluate check_a6c1c93fcfac_44 e = .opposed ↔ Violated check_a6c1c93fcfac_44 e :=
  conflict_iff _ _
example : tests check_a6c1c93fcfac_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十五条（节选）　从事非物质文化遗产考察、研究需要对相关资料和实物进行摄影、录音、录像的，应当征得资料、实物所有者同意，不得损害其合法权益。
条件下的义务与禁止
-/
def check_f5ea3bef7e3b_15 : Branch := ⟨.db, "从事非物质文化遗产考察、研究需要对相关资料和实物进行摄影、录音、录像的", "", "征得资料、实物所有者同意", "损害其合法权益"⟩
theorem rule_f5ea3bef7e3b_15 (e) :
    evaluate check_f5ea3bef7e3b_15 e = .opposed ↔ Violated check_f5ea3bef7e3b_15 e :=
  conflict_iff _ _
example : tests check_f5ea3bef7e3b_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十八条（节选）　未经省人民政府或者省人民政府财政部门批准，上级执收单位不得集中下级执收单位的非税收入；
分句条件禁止
-/
def check_177328e32259_18 : Branch := ⟨.b, "未经省人民政府或者省人民政府财政部门批准", "上级执收单位", "集中下级执收单位的非税收入", ""⟩
theorem rule_177328e32259_18 (e) :
    evaluate check_177328e32259_18 e = .opposed ↔ Violated check_177328e32259_18 e :=
  conflict_iff _ _
example : tests check_177328e32259_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十六条（节选）　已经建设的，应当按照风景名胜区规划，限期迁出。
分句条件义务
-/
def check_4527826d65d0_16 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，限期迁出", ""⟩
theorem rule_4527826d65d0_16 (e) :
    evaluate check_4527826d65d0_16 e = .opposed ↔ Violated check_4527826d65d0_16 e :=
  conflict_iff _ _
example : tests check_4527826d65d0_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
