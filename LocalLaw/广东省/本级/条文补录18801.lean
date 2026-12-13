import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十二条（节选）　涉案财物先行处理的实施细则由省反走私综合治理工作机构、财政部门会同有关部门另行制定。
事项与原文指定办理方
-/
def check_88046a98248f_22 : Rule :=
  ⟨"涉案财物先行处理的实施细则", "由省反走私综合治理工作机构、财政部门会同有关部门另行制定", .assignment⟩
theorem rule_88046a98248f_22 (e : Evidence) :
    applyRule check_88046a98248f_22 e = result check_88046a98248f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88046a98248f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88046a98248f_22.response = .yes :=
  triggered_iff check_88046a98248f_22 e
example : tests check_88046a98248f_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十七条（节选）　驻在不设区的市、市辖区、县、自治县内的上级国家机关、人民团体和不属于本级人民政府管辖的企业事业单位的选民参加所在地人民代表大会代表选举时，或者不设区的市、市辖区、县、自治县国家机关、政党、人民团体和企业事业单位的选民参加乡、民族乡、镇人民代表大会代表选举时，其代表名额由本级选举委员会根据本行政区域的实际情况依法进行分配。
事项与原文指定办理方
-/
def check_de57a38d7235_17 : Rule :=
  ⟨"驻在不设区的市、市辖区、县、自治县内的上级国家机关、人民团体和不属于本级人民政府管辖的企业事业单位的选民参加所在地人民代表大会代表选举时，或者不设区的市、市辖区、县、自治县国家机关、政党、人民团体和企业事业单位的选民参加乡、民族乡、镇人民代表大会代表选举时，其代表名额", "由本级选举委员会根据本行政区域的实际情况依法进行分配", .assignment⟩
theorem rule_de57a38d7235_17 (e : Evidence) :
    applyRule check_de57a38d7235_17 e = result check_de57a38d7235_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de57a38d7235_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de57a38d7235_17.response = .yes :=
  triggered_iff check_de57a38d7235_17 e
example : tests check_de57a38d7235_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十八条（节选）　立法规划和立法计划由省人民代表大会常务委员会主任会议（以下简称主任会议）通过并向社会公布。
事项与原文指定办理方
-/
def check_a9ef6a47ad76_18 : Rule :=
  ⟨"立法规划和立法计划", "由省人民代表大会常务委员会主任会议（以下简称主任会议）通过并向社会公布", .assignment⟩
theorem rule_a9ef6a47ad76_18 (e : Evidence) :
    applyRule check_a9ef6a47ad76_18 e = result check_a9ef6a47ad76_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9ef6a47ad76_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9ef6a47ad76_18.response = .yes :=
  triggered_iff check_a9ef6a47ad76_18 e
example : tests check_a9ef6a47ad76_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十六条（节选）　对具有重要历史、艺术、科学价值的水下文物遗存，由省人民政府确定为水下文物保护区，并予以公布。
事项与原文指定办理方
-/
def check_796684305ebc_26 : Rule :=
  ⟨"对具有重要历史、艺术、科学价值的水下文物遗存，", "由省人民政府确定为水下文物保护区，并予以公布", .assignment⟩
theorem rule_796684305ebc_26 (e : Evidence) :
    applyRule check_796684305ebc_26 e = result check_796684305ebc_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_796684305ebc_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_796684305ebc_26.response = .yes :=
  triggered_iff check_796684305ebc_26 e
example : tests check_796684305ebc_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十三条（节选）　人民法院、人民检察院、公安机关、海关和市场监督管理等部门依法没收、追缴的文物及古人类化石、古生物化石，应在结案后及时无偿移交省文物行政主管部门，由省文物行政主管部门指定具备条件的国有博物馆收藏保管。
事项与原文指定办理方
-/
def check_796684305ebc_33 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、海关和市场监督管理等部门依法没收、追缴的文物及古人类化石、古生物化石，应在结案后及时无偿移交省文物行政主管部门，", "由省文物行政主管部门指定具备条件的国有博物馆收藏保管", .assignment⟩
theorem rule_796684305ebc_33 (e : Evidence) :
    applyRule check_796684305ebc_33 e = result check_796684305ebc_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_796684305ebc_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_796684305ebc_33.response = .yes :=
  triggered_iff check_796684305ebc_33 e
example : tests check_796684305ebc_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十九条（节选）　无主管部门的矿山企业发生伤亡事故，由当地人民政府或县级以上安监部门组织调查。
事项与原文指定办理方
-/
def check_0450a1482a92_19 : Rule :=
  ⟨"无主管部门的矿山企业发生伤亡事故，", "由当地人民政府或县级以上安监部门组织调查", .assignment⟩
theorem rule_0450a1482a92_19 (e : Evidence) :
    applyRule check_0450a1482a92_19 e = result check_0450a1482a92_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0450a1482a92_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0450a1482a92_19.response = .yes :=
  triggered_iff check_0450a1482a92_19 e
example : tests check_0450a1482a92_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第十八条（节选）　引导和支持企业与岭南中药材种植者，通过签订合同，实行风险共担、利益共享合作模式，由企业提供岭南中药材生产原料和技术服务，并实行成品回购，推进优质优价，促进岭南中药材产品质量的提高。
事项与原文指定办理方
-/
def check_9a527fc6e3f4_18 : Rule :=
  ⟨"引导和支持企业与岭南中药材种植者，通过签订合同，实行风险共担、利益共享合作模式，", "由企业提供岭南中药材生产原料和技术服务，并实行成品回购，推进优质优价，促进岭南中药材产品质量的提高", .assignment⟩
theorem rule_9a527fc6e3f4_18 (e : Evidence) :
    applyRule check_9a527fc6e3f4_18 e = result check_9a527fc6e3f4_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a527fc6e3f4_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a527fc6e3f4_18.response = .yes :=
  triggered_iff check_9a527fc6e3f4_18 e
example : tests check_9a527fc6e3f4_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十条（节选）　优质岭南中药材生产基地周边保护距离由地级以上市、县级人民政府农业农村或者林业主管部门会同有关部门确定并公布。
事项与原文指定办理方
-/
def check_9a527fc6e3f4_30 : Rule :=
  ⟨"优质岭南中药材生产基地周边保护距离", "由地级以上市、县级人民政府农业农村或者林业主管部门会同有关部门确定并公布", .assignment⟩
theorem rule_9a527fc6e3f4_30 (e : Evidence) :
    applyRule check_9a527fc6e3f4_30 e = result check_9a527fc6e3f4_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a527fc6e3f4_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a527fc6e3f4_30.response = .yes :=
  triggered_iff check_9a527fc6e3f4_30 e
example : tests check_9a527fc6e3f4_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十四条（节选）　职工住院治疗工伤、康复的伙食补助费，以及经批准转地级以上市以外门诊治疗、康复及住院治疗、康复的，其在城市间往返一次的交通费用及在转入地所需的市内交通、食宿费用，由工伤保险基金按照省人民政府规定的标准支付。
事项与原文指定办理方
-/
def check_bc79c915c2e6_24 : Rule :=
  ⟨"职工住院治疗工伤、康复的伙食补助费，以及经批准转地级以上市以外门诊治疗、康复及住院治疗、康复的，其在城市间往返一次的交通费用及在转入地所需的市内交通、食宿费用，", "由工伤保险基金按照省人民政府规定的标准支付", .assignment⟩
theorem rule_bc79c915c2e6_24 (e : Evidence) :
    applyRule check_bc79c915c2e6_24 e = result check_bc79c915c2e6_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc79c915c2e6_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc79c915c2e6_24.response = .yes :=
  triggered_iff check_bc79c915c2e6_24 e
example : tests check_bc79c915c2e6_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二条（节选）　归侨、侨眷的身份需要确认的，须持所在单位或者街道办事处、乡镇人民政府或者户籍所在地公安派出所根据其人事档案、本人提供的有效证件或者户籍登记出具的亲属关系证明，由县级以上人民政府侨务部门办理。
事项与原文指定办理方
-/
def check_a17c065ff8c9_2 : Rule :=
  ⟨"归侨、侨眷的身份需要确认的，须持所在单位或者街道办事处、乡镇人民政府或者户籍所在地公安派出所根据其人事档案、本人提供的有效证件或者户籍登记出具的亲属关系证明，", "由县级以上人民政府侨务部门办理", .assignment⟩
theorem rule_a17c065ff8c9_2 (e : Evidence) :
    applyRule check_a17c065ff8c9_2 e = result check_a17c065ff8c9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a17c065ff8c9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a17c065ff8c9_2.response = .yes :=
  triggered_iff check_a17c065ff8c9_2 e
example : tests check_a17c065ff8c9_2 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十三条（节选）　如果职务相同，则只保留得票最多的一人的职务，其他当选人由村民选举委员会宣布其当选无效。
事项与原文指定办理方
-/
def check_d7af62f10d57_33 : Rule :=
  ⟨"如果职务相同，则只保留得票最多的一人的职务，其他当选人", "由村民选举委员会宣布其当选无效", .assignment⟩
theorem rule_d7af62f10d57_33 (e : Evidence) :
    applyRule check_d7af62f10d57_33 e = result check_d7af62f10d57_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7af62f10d57_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7af62f10d57_33.response = .yes :=
  triggered_iff check_d7af62f10d57_33 e
example : tests check_d7af62f10d57_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十四条（节选）　违反本条例规定，破坏公益林、天然林资源的，根据所造成的生态损害，由县级以上人民政府林业主管部门在法定的处罚幅度内从重处罚。
事项与原文指定办理方
-/
def check_3dc273cf44ae_64 : Rule :=
  ⟨"违反本条例规定，破坏公益林、天然林资源的，根据所造成的生态损害，", "由县级以上人民政府林业主管部门在法定的处罚幅度内从重处罚", .assignment⟩
theorem rule_3dc273cf44ae_64 (e : Evidence) :
    applyRule check_3dc273cf44ae_64 e = result check_3dc273cf44ae_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3dc273cf44ae_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3dc273cf44ae_64.response = .yes :=
  triggered_iff check_3dc273cf44ae_64 e
example : tests check_3dc273cf44ae_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第五条（节选）　森林防火重点地区名录由省人民政府林业主管部门公布。
事项与原文指定办理方
-/
def check_c93d9065b1c4_5 : Rule :=
  ⟨"森林防火重点地区名录", "由省人民政府林业主管部门公布", .assignment⟩
theorem rule_c93d9065b1c4_5 (e : Evidence) :
    applyRule check_c93d9065b1c4_5 e = result check_c93d9065b1c4_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c93d9065b1c4_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c93d9065b1c4_5.response = .yes :=
  triggered_iff check_c93d9065b1c4_5 e
example : tests check_c93d9065b1c4_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十四条（节选）　全省或者跨地级以上市干流河道的水文水资源调查评价成果，由省人民政府水行政主管部门或者其委托的水文机构组织审定；
事项与原文指定办理方
-/
def check_a1b48d54ba55_24 : Rule :=
  ⟨"全省或者跨地级以上市干流河道的水文水资源调查评价成果，", "由省人民政府水行政主管部门或者其委托的水文机构组织审定", .assignment⟩
theorem rule_a1b48d54ba55_24 (e : Evidence) :
    applyRule check_a1b48d54ba55_24 e = result check_a1b48d54ba55_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1b48d54ba55_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1b48d54ba55_24.response = .yes :=
  triggered_iff check_a1b48d54ba55_24 e
example : tests check_a1b48d54ba55_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十三条（节选）　盐的进出口业务由国家指定的进出口企业统一经营。
事项与原文指定办理方
-/
def check_c7a0b5ac66f3_23 : Rule :=
  ⟨"盐的进出口业务", "由国家指定的进出口企业统一经营", .assignment⟩
theorem rule_c7a0b5ac66f3_23 (e : Evidence) :
    applyRule check_c7a0b5ac66f3_23 e = result check_c7a0b5ac66f3_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7a0b5ac66f3_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7a0b5ac66f3_23.response = .yes :=
  triggered_iff check_c7a0b5ac66f3_23 e
example : tests check_c7a0b5ac66f3_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十五条（节选）　对举报盐业违法行为有功的单位或者个人，由查处该违法行为的执法部门按规定给予奖励，并为举报人保密。
事项与原文指定办理方
-/
def check_c7a0b5ac66f3_35 : Rule :=
  ⟨"对举报盐业违法行为有功的单位或者个人，", "由查处该违法行为的执法部门按规定给予奖励，并为举报人保密", .assignment⟩
theorem rule_c7a0b5ac66f3_35 (e : Evidence) :
    applyRule check_c7a0b5ac66f3_35 e = result check_c7a0b5ac66f3_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7a0b5ac66f3_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7a0b5ac66f3_35.response = .yes :=
  triggered_iff check_c7a0b5ac66f3_35 e
example : tests check_c7a0b5ac66f3_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十七条（节选）　社会养老保险由单位所在地社会保险经办机构统一管理。
事项与原文指定办理方
-/
def check_dbc68c29efae_37 : Rule :=
  ⟨"社会养老保险", "由单位所在地社会保险经办机构统一管理", .assignment⟩
theorem rule_dbc68c29efae_37 (e : Evidence) :
    applyRule check_dbc68c29efae_37 e = result check_dbc68c29efae_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbc68c29efae_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbc68c29efae_37.response = .yes :=
  triggered_iff check_dbc68c29efae_37 e
example : tests check_dbc68c29efae_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十八条（节选）　临时救助的具体标准，由县级以上人民政府根据当地经济社会发展水平、救助对象困难类型、困难程度，合理确定、公布，并适时调整。
事项与原文指定办理方
-/
def check_8df9b92c80c1_58 : Rule :=
  ⟨"临时救助的具体标准，", "由县级以上人民政府根据当地经济社会发展水平、救助对象困难类型、困难程度，合理确定、公布，并适时调整", .assignment⟩
theorem rule_8df9b92c80c1_58 (e : Evidence) :
    applyRule check_8df9b92c80c1_58 e = result check_8df9b92c80c1_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8df9b92c80c1_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8df9b92c80c1_58.response = .yes :=
  triggered_iff check_8df9b92c80c1_58 e
example : tests check_8df9b92c80c1_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第五十八条（节选）　违反本条例规定，未依法履行相关科普工作责任或者未按照规定开展科普活动的单位和组织，由其上级机关或者相关主管部门责令改正；
事项与原文指定办理方
-/
def check_f0bfc5e30677_58 : Rule :=
  ⟨"违反本条例规定，未依法履行相关科普工作责任或者未按照规定开展科普活动的单位和组织，", "由其上级机关或者相关主管部门责令改正", .assignment⟩
theorem rule_f0bfc5e30677_58 (e : Evidence) :
    applyRule check_f0bfc5e30677_58 e = result check_f0bfc5e30677_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0bfc5e30677_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0bfc5e30677_58.response = .yes :=
  triggered_iff check_f0bfc5e30677_58 e
example : tests check_f0bfc5e30677_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第六条（节选）　在野生动物保护、科学研究、举报等方面成绩显著的组织和个人，由县级以上地方人民政府给予奖励。
事项与原文指定办理方
-/
def check_325032f06bc0_6 : Rule :=
  ⟨"在野生动物保护、科学研究、举报等方面成绩显著的组织和个人，", "由县级以上地方人民政府给予奖励", .assignment⟩
theorem rule_325032f06bc0_6 (e : Evidence) :
    applyRule check_325032f06bc0_6 e = result check_325032f06bc0_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_325032f06bc0_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_325032f06bc0_6.response = .yes :=
  triggered_iff check_325032f06bc0_6 e
example : tests check_325032f06bc0_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十三条（节选）　对依法接受社区戒毒、社区康复或者解除强制隔离戒毒措施的未成年人，由其户籍所在地或者居住地乡镇人民政府、街道办事处组织居民委员会、村民委员会与其父母或者其他监护人共同落实社区戒毒、社区康复和帮教措施。
事项与原文指定办理方
-/
def check_f20e1015ece9_53 : Rule :=
  ⟨"对依法接受社区戒毒、社区康复或者解除强制隔离戒毒措施的未成年人，", "由其户籍所在地或者居住地乡镇人民政府、街道办事处组织居民委员会、村民委员会与其父母或者其他监护人共同落实社区戒毒、社区康复和帮教措施", .assignment⟩
theorem rule_f20e1015ece9_53 (e : Evidence) :
    applyRule check_f20e1015ece9_53 e = result check_f20e1015ece9_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f20e1015ece9_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f20e1015ece9_53.response = .yes :=
  triggered_iff check_f20e1015ece9_53 e
example : tests check_f20e1015ece9_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十九条（节选）　尊重传统饮食文化习惯，地方特色餐饮食品传统使用的中药材品种由省人民政府卫生行政部门会同省人民政府食品安全监督管理部门收集、整理并公布。
事项与原文指定办理方
-/
def check_963e732d8d37_29 : Rule :=
  ⟨"尊重传统饮食文化习惯，地方特色餐饮食品传统使用的中药材品种", "由省人民政府卫生行政部门会同省人民政府食品安全监督管理部门收集、整理并公布", .assignment⟩
theorem rule_963e732d8d37_29 (e : Evidence) :
    applyRule check_963e732d8d37_29 e = result check_963e732d8d37_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_963e732d8d37_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_963e732d8d37_29.response = .yes :=
  triggered_iff check_963e732d8d37_29 e
example : tests check_963e732d8d37_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
