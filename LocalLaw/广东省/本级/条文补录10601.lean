import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第七条（节选）　常务委员会会议议程和日程草案，由主任会议提出，提请常务委员会全体会议通过。
明列事项的承办核对
-/
def check_b244498400a5_7 : Rule :=
  ⟨"常务委员会会议议程和日程草案", .matter, "主任会议提出，提请常务委员会全体会议通过"⟩
theorem rule_b244498400a5_7 (e : Evidence) :
    review check_b244498400a5_7 e = .recorded ↔ e.scope check_b244498400a5_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b244498400a5_7 e = .yes ∧ e.office check_b244498400a5_7.handling = .yes ∧
      e.action check_b244498400a5_7.handling = .yes :=
  recorded_iff check_b244498400a5_7 e
example : tests check_b244498400a5_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十七条（节选）　各专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_716516e12e56_37 : Rule :=
  ⟨"各专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_716516e12e56_37 (e : Evidence) :
    review check_716516e12e56_37 e = .recorded ↔ e.scope check_716516e12e56_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_716516e12e56_37 e = .yes ∧ e.office check_716516e12e56_37.handling = .yes ∧
      e.action check_716516e12e56_37.handling = .yes :=
  recorded_iff check_716516e12e56_37 e
example : tests check_716516e12e56_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十九条（节选）　对社会保险服务机构骗取养老、失业、工伤保险基金支出，以及个人、法人或者其他组织骗取养老、失业、工伤保险待遇的劳动保障监察，由支出基金或者发放待遇的社会保险经办机构所属的人力资源社会保障行政部门管辖。
明列事项的承办核对
-/
def check_65bb8addd3c0_29 : Rule :=
  ⟨"对社会保险服务机构骗取养老、失业、工伤保险基金支出，以及个人、法人或者其他组织骗取养老、失业、工伤保险待遇的劳动保障监察", .matter, "支出基金或者发放待遇的社会保险经办机构所属的人力资源社会保障行政部门管辖"⟩
theorem rule_65bb8addd3c0_29 (e : Evidence) :
    review check_65bb8addd3c0_29 e = .recorded ↔ e.scope check_65bb8addd3c0_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_65bb8addd3c0_29 e = .yes ∧ e.office check_65bb8addd3c0_29.handling = .yes ∧
      e.action check_65bb8addd3c0_29.handling = .yes :=
  recorded_iff check_65bb8addd3c0_29 e
example : tests check_65bb8addd3c0_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第八条（节选）　人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候，由本级人民代表大会常务委员会在副主任中推选一人代理主任的职务。
明列事项的承办核对
-/
def check_a81b6e60a31f_8 : Rule :=
  ⟨"人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候", .matter, "本级人民代表大会常务委员会在副主任中推选一人代理主任的职务"⟩
theorem rule_a81b6e60a31f_8 (e : Evidence) :
    review check_a81b6e60a31f_8 e = .recorded ↔ e.scope check_a81b6e60a31f_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a81b6e60a31f_8 e = .yes ∧ e.office check_a81b6e60a31f_8.handling = .yes ∧
      e.action check_a81b6e60a31f_8.handling = .yes :=
  recorded_iff check_a81b6e60a31f_8 e
example : tests check_a81b6e60a31f_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第九条（节选）　在人民代表大会闭会期间，省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，由人民代表大会常务委员会从本级人民政府、监察委员会、人民法院、人民检察院副职领导人员中决定代理人选。
明列事项的承办核对
-/
def check_a81b6e60a31f_9 : Rule :=
  ⟨"在人民代表大会闭会期间，省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长因故不能担任职务的时候，根据主任会议的提名", .matter, "人民代表大会常务委员会从本级人民政府、监察委员会、人民法院、人民检察院副职领导人员中决定代理人选"⟩
theorem rule_a81b6e60a31f_9 (e : Evidence) :
    review check_a81b6e60a31f_9 e = .recorded ↔ e.scope check_a81b6e60a31f_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a81b6e60a31f_9 e = .yes ∧ e.office check_a81b6e60a31f_9.handling = .yes ∧
      e.action check_a81b6e60a31f_9.handling = .yes :=
  recorded_iff check_a81b6e60a31f_9 e
example : tests check_a81b6e60a31f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十六条（节选）　各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_de57a38d7235_16 : Rule :=
  ⟨"各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_de57a38d7235_16 (e : Evidence) :
    review check_de57a38d7235_16 e = .recorded ↔ e.scope check_de57a38d7235_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de57a38d7235_16 e = .yes ∧ e.office check_de57a38d7235_16.handling = .yes ∧
      e.action check_de57a38d7235_16.handling = .yes :=
  recorded_iff check_de57a38d7235_16 e
example : tests check_de57a38d7235_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十三条（节选）　公民在选举期间出国探亲、学习、讲学、访问、考察、援外等的，由其近亲属或者所在工作单位代为办理选民登记。
明示前提的承办核对
-/
def check_de57a38d7235_23 : Rule :=
  ⟨"公民在选举期间出国探亲、学习、讲学、访问、考察、援外等的", .ifCase, "其近亲属或者所在工作单位代为办理选民登记"⟩
theorem rule_de57a38d7235_23 (e : Evidence) :
    review check_de57a38d7235_23 e = .recorded ↔ e.scope check_de57a38d7235_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de57a38d7235_23 e = .yes ∧ e.office check_de57a38d7235_23.handling = .yes ∧
      e.action check_de57a38d7235_23.handling = .yes :=
  recorded_iff check_de57a38d7235_23 e
example : tests check_de57a38d7235_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十条（节选）　各级人民代表大会代表的代表证，由本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会主席团颁发。
明列事项的承办核对
-/
def check_de57a38d7235_50 : Rule :=
  ⟨"各级人民代表大会代表的代表证", .matter, "本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会主席团颁发"⟩
theorem rule_de57a38d7235_50 (e : Evidence) :
    review check_de57a38d7235_50 e = .recorded ↔ e.scope check_de57a38d7235_50.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de57a38d7235_50 e = .yes ∧ e.office check_de57a38d7235_50.handling = .yes ∧
      e.action check_de57a38d7235_50.handling = .yes :=
  recorded_iff check_de57a38d7235_50 e
example : tests check_de57a38d7235_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十八条（节选）　常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况和主要问题的报告，印发常务委员会会议，由分组会议进一步审议。
明列事项的承办核对
-/
def check_a9ef6a47ad76_48 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况和主要问题的报告，印发常务委员会会议", .matter, "分组会议进一步审议"⟩
theorem rule_a9ef6a47ad76_48 (e : Evidence) :
    review check_a9ef6a47ad76_48 e = .recorded ↔ e.scope check_a9ef6a47ad76_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9ef6a47ad76_48 e = .yes ∧ e.office check_a9ef6a47ad76_48.handling = .yes ∧
      e.action check_a9ef6a47ad76_48.handling = .yes :=
  recorded_iff check_a9ef6a47ad76_48 e
example : tests check_a9ef6a47ad76_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十九条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_a9ef6a47ad76_49 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_a9ef6a47ad76_49 (e : Evidence) :
    review check_a9ef6a47ad76_49 e = .recorded ↔ e.scope check_a9ef6a47ad76_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9ef6a47ad76_49 e = .yes ∧ e.office check_a9ef6a47ad76_49.handling = .yes ∧
      e.action check_a9ef6a47ad76_49.handling = .yes :=
  recorded_iff check_a9ef6a47ad76_49 e
example : tests check_a9ef6a47ad76_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十一条（节选）　常务委员会会议审议修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明，由分组会议对修改地方性法规的决定草案、废止地方性法规的决定草案进行审议。
明列事项的承办核对
-/
def check_a9ef6a47ad76_51 : Rule :=
  ⟨"常务委员会会议审议修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明", .matter, "分组会议对修改地方性法规的决定草案、废止地方性法规的决定草案进行审议"⟩
theorem rule_a9ef6a47ad76_51 (e : Evidence) :
    review check_a9ef6a47ad76_51 e = .recorded ↔ e.scope check_a9ef6a47ad76_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9ef6a47ad76_51 e = .yes ∧ e.office check_a9ef6a47ad76_51.handling = .yes ∧
      e.action check_a9ef6a47ad76_51.handling = .yes :=
  recorded_iff check_a9ef6a47ad76_51 e
example : tests check_a9ef6a47ad76_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十三条（节选）　报请批准的地方性法规，由省人民代表大会常务委员会法制工作机构征求有关方面的意见。
明列事项的承办核对
-/
def check_a9ef6a47ad76_83 : Rule :=
  ⟨"报请批准的地方性法规", .matter, "省人民代表大会常务委员会法制工作机构征求有关方面的意见"⟩
theorem rule_a9ef6a47ad76_83 (e : Evidence) :
    review check_a9ef6a47ad76_83 e = .recorded ↔ e.scope check_a9ef6a47ad76_83.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9ef6a47ad76_83 e = .yes ∧ e.office check_a9ef6a47ad76_83.handling = .yes ∧
      e.action check_a9ef6a47ad76_83.handling = .yes :=
  recorded_iff check_a9ef6a47ad76_83 e
example : tests check_a9ef6a47ad76_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十九条（节选）　设区的市的地方性法规、自治县的自治条例和单行条例的解释程序，由设区的市的人民代表大会或者其常务委员会、自治县的人民代表大会规定。
明列事项的承办核对
-/
def check_a9ef6a47ad76_99 : Rule :=
  ⟨"设区的市的地方性法规、自治县的自治条例和单行条例的解释程序", .matter, "设区的市的人民代表大会或者其常务委员会、自治县的人民代表大会规定"⟩
theorem rule_a9ef6a47ad76_99 (e : Evidence) :
    review check_a9ef6a47ad76_99 e = .recorded ↔ e.scope check_a9ef6a47ad76_99.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9ef6a47ad76_99 e = .yes ∧ e.office check_a9ef6a47ad76_99.handling = .yes ∧
      e.action check_a9ef6a47ad76_99.handling = .yes :=
  recorded_iff check_a9ef6a47ad76_99 e
example : tests check_a9ef6a47ad76_99 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第八条（节选）　对涉及多个办学层次的设立申请，由负责审批高层次学校的审批机关统一受理，并征求其他层次审批机关的意见。
明列事项的承办核对
-/
def check_3af66db4b8d8_8 : Rule :=
  ⟨"对涉及多个办学层次的设立申请", .matter, "负责审批高层次学校的审批机关统一受理，并征求其他层次审批机关的意见"⟩
theorem rule_3af66db4b8d8_8 (e : Evidence) :
    review check_3af66db4b8d8_8 e = .recorded ↔ e.scope check_3af66db4b8d8_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3af66db4b8d8_8 e = .yes ∧ e.office check_3af66db4b8d8_8.handling = .yes ∧
      e.action check_3af66db4b8d8_8.handling = .yes :=
  recorded_iff check_3af66db4b8d8_8 e
example : tests check_3af66db4b8d8_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十九条（节选）　本省行政区域内的东江、西江、北江、韩江及其他跨地级以上市行政区域的流域水量分配方案，由省人民政府水行政主管部门征求同级有关部门和有关地级以上市人民政府意见后制订，报省人民政府批准。
明列事项的承办核对
-/
def check_f60d1610963a_19 : Rule :=
  ⟨"本省行政区域内的东江、西江、北江、韩江及其他跨地级以上市行政区域的流域水量分配方案", .matter, "省人民政府水行政主管部门征求同级有关部门和有关地级以上市人民政府意见后制订，报省人民政府批准"⟩
theorem rule_f60d1610963a_19 (e : Evidence) :
    review check_f60d1610963a_19 e = .recorded ↔ e.scope check_f60d1610963a_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f60d1610963a_19 e = .yes ∧ e.office check_f60d1610963a_19.handling = .yes ∧
      e.action check_f60d1610963a_19.handling = .yes :=
  recorded_iff check_f60d1610963a_19 e
example : tests check_f60d1610963a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十六条（节选）　工伤职工已经被鉴定为一级至四级伤残等级并经劳动能力鉴定委员会确认需要生活护理的，由工伤保险基金按照工伤职工生活自理障碍等级支付生活护理费。
明示前提的承办核对
-/
def check_bc79c915c2e6_26 : Rule :=
  ⟨"工伤职工已经被鉴定为一级至四级伤残等级并经劳动能力鉴定委员会确认需要生活护理的", .ifCase, "工伤保险基金按照工伤职工生活自理障碍等级支付生活护理费"⟩
theorem rule_bc79c915c2e6_26 (e : Evidence) :
    review check_bc79c915c2e6_26 e = .recorded ↔ e.scope check_bc79c915c2e6_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bc79c915c2e6_26 e = .yes ∧ e.office check_bc79c915c2e6_26.handling = .yes ∧
      e.action check_bc79c915c2e6_26.handling = .yes :=
  recorded_iff check_bc79c915c2e6_26 e
example : tests check_bc79c915c2e6_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十条（节选）　（二）保留与用人单位的劳动关系，由用人单位安排适当工作。
明列事项的承办核对
-/
def check_bc79c915c2e6_30 : Rule :=
  ⟨"（二）保留与用人单位的劳动关系", .matter, "用人单位安排适当工作"⟩
theorem rule_bc79c915c2e6_30 (e : Evidence) :
    review check_bc79c915c2e6_30 e = .recorded ↔ e.scope check_bc79c915c2e6_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bc79c915c2e6_30 e = .yes ∧ e.office check_bc79c915c2e6_30.handling = .yes ∧
      e.action check_bc79c915c2e6_30.handling = .yes :=
  recorded_iff check_bc79c915c2e6_30 e
example : tests check_bc79c915c2e6_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第九条（节选）　省传统工艺美术品种和技艺、省工艺美术珍品的认定申请，由从事工艺美术相关活动的组织或者个人向认定工作社会组织提出。
明列事项的承办核对
-/
def check_b2616f76cfd7_9 : Rule :=
  ⟨"省传统工艺美术品种和技艺、省工艺美术珍品的认定申请", .matter, "从事工艺美术相关活动的组织或者个人向认定工作社会组织提出"⟩
theorem rule_b2616f76cfd7_9 (e : Evidence) :
    review check_b2616f76cfd7_9 e = .recorded ↔ e.scope check_b2616f76cfd7_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2616f76cfd7_9 e = .yes ∧ e.office check_b2616f76cfd7_9.handling = .yes ∧
      e.action check_b2616f76cfd7_9.handling = .yes :=
  recorded_iff check_b2616f76cfd7_9 e
example : tests check_b2616f76cfd7_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六十三条（节选）　学校是指承担未成年人教育任务的，由地方人民政府设置或者批准设置的全日制小学、全日制普通中学、中等职业技术学校、专门学校、盲童学校、聋哑学校、弱智儿童辅助学校等。
明示前提的承办核对
-/
def check_a2efe1393b67_63 : Rule :=
  ⟨"学校是指承担未成年人教育任务的", .ifCase, "地方人民政府设置或者批准设置的全日制小学、全日制普通中学、中等职业技术学校、专门学校、盲童学校、聋哑学校、弱智儿童辅助学校等"⟩
theorem rule_a2efe1393b67_63 (e : Evidence) :
    review check_a2efe1393b67_63 e = .recorded ↔ e.scope check_a2efe1393b67_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a2efe1393b67_63 e = .yes ∧ e.office check_a2efe1393b67_63.handling = .yes ∧
      e.action check_a2efe1393b67_63.handling = .yes :=
  recorded_iff check_a2efe1393b67_63 e
example : tests check_a2efe1393b67_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十五条（节选）　其他水利工程的管理范围，由县或乡镇人民政府参照上述标准划定。
明列事项的承办核对
-/
def check_986893156eb5_15 : Rule :=
  ⟨"其他水利工程的管理范围", .matter, "县或乡镇人民政府参照上述标准划定"⟩
theorem rule_986893156eb5_15 (e : Evidence) :
    review check_986893156eb5_15 e = .recorded ↔ e.scope check_986893156eb5_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_986893156eb5_15 e = .yes ∧ e.office check_986893156eb5_15.handling = .yes ∧
      e.action check_986893156eb5_15.handling = .yes :=
  recorded_iff check_986893156eb5_15 e
example : tests check_986893156eb5_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十七条（节选）　城市规划区内水利工程的管理范围和保护范围，由水行政主管部门会同自然资源等有关部门根据实际情况划定，报同级人民政府批准。
明列事项的承办核对
-/
def check_986893156eb5_17 : Rule :=
  ⟨"城市规划区内水利工程的管理范围和保护范围", .matter, "水行政主管部门会同自然资源等有关部门根据实际情况划定，报同级人民政府批准"⟩
theorem rule_986893156eb5_17 (e : Evidence) :
    review check_986893156eb5_17 e = .recorded ↔ e.scope check_986893156eb5_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_986893156eb5_17 e = .yes ∧ e.office check_986893156eb5_17.handling = .yes ∧
      e.action check_986893156eb5_17.handling = .yes :=
  recorded_iff check_986893156eb5_17 e
example : tests check_986893156eb5_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十一条（节选）　一个物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_ed8512bba398_11 : Rule :=
  ⟨"一个物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_ed8512bba398_11 (e : Evidence) :
    review check_ed8512bba398_11 e = .recorded ↔ e.scope check_ed8512bba398_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ed8512bba398_11 e = .yes ∧ e.office check_ed8512bba398_11.handling = .yes ∧
      e.action check_ed8512bba398_11.handling = .yes :=
  recorded_iff check_ed8512bba398_11 e
example : tests check_ed8512bba398_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十三条（节选）　县级以上红十字会监事会，由会员代表大会民主选举产生，向会员代表大会负责并报告工作，接受其监督。
明列事项的承办核对
-/
def check_fc2036c8f60a_13 : Rule :=
  ⟨"县级以上红十字会监事会", .matter, "会员代表大会民主选举产生，向会员代表大会负责并报告工作，接受其监督"⟩
theorem rule_fc2036c8f60a_13 (e : Evidence) :
    review check_fc2036c8f60a_13 e = .recorded ↔ e.scope check_fc2036c8f60a_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc2036c8f60a_13 e = .yes ∧ e.office check_fc2036c8f60a_13.handling = .yes ∧
      e.action check_fc2036c8f60a_13.handling = .yes :=
  recorded_iff check_fc2036c8f60a_13 e
example : tests check_fc2036c8f60a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十七条（节选）　原通航河流因建闸坝、桥梁和其他建筑物，造成断航、碍航、航道淤积的，航道部门应根据通航需要提出复航计划或解决办法，按管辖权限报经县级以上人民政府批准后，由县级以上人民政府责成有关单位或个人限期补建过船建筑物，改建或拆除碍航建筑物，清除淤积，恢复通航。
所列节点之后的承办核对
-/
def check_07285a1726b2_17 : Rule :=
  ⟨"原通航河流因建闸坝、桥梁和其他建筑物，造成断航、碍航、航道淤积的，航道部门应根据通航需要提出复航计划或解决办法，按管辖权限报经县级以上人民政府批准后", .later, "县级以上人民政府责成有关单位或个人限期补建过船建筑物，改建或拆除碍航建筑物，清除淤积，恢复通航"⟩
theorem rule_07285a1726b2_17 (e : Evidence) :
    review check_07285a1726b2_17 e = .recorded ↔ e.scope check_07285a1726b2_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_07285a1726b2_17 e = .yes ∧ e.office check_07285a1726b2_17.handling = .yes ∧
      e.action check_07285a1726b2_17.handling = .yes :=
  recorded_iff check_07285a1726b2_17 e
example : tests check_07285a1726b2_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十三条（节选）　对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施，由所在地县级以上人民政府组织有关部门与铁路运输企业协商，指定维护、管理单位，签订安全协议，落实安全管理责任。
明列事项的承办核对
-/
def check_e0da50bc38ba_23 : Rule :=
  ⟨"对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施", .matter, "所在地县级以上人民政府组织有关部门与铁路运输企业协商，指定维护、管理单位，签订安全协议，落实安全管理责任"⟩
theorem rule_e0da50bc38ba_23 (e : Evidence) :
    review check_e0da50bc38ba_23 e = .recorded ↔ e.scope check_e0da50bc38ba_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e0da50bc38ba_23 e = .yes ∧ e.office check_e0da50bc38ba_23.handling = .yes ∧
      e.action check_e0da50bc38ba_23.handling = .yes :=
  recorded_iff check_e0da50bc38ba_23 e
example : tests check_e0da50bc38ba_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
