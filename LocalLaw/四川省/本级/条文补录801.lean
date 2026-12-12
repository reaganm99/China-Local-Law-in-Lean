import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第八条（节选）　省人民政府负责组织领导自贸试验区建设和管理工作。
直接负责事项
-/
def check_ad3144615eaa_8 : Rule := ⟨.direct, "省人民政府", "组织领导自贸试验区建设和管理工作"⟩
theorem rule_ad3144615eaa_8 (x : Record) :
    assess check_ad3144615eaa_8 x = .missing ↔
      x.inScope check_ad3144615eaa_8.office check_ad3144615eaa_8.matter = .yes ∧
      allocation check_ad3144615eaa_8 x = .yes ∧ x.performed check_ad3144615eaa_8.office check_ad3144615eaa_8.matter = .no :=
  missing_iff _ _
example : tests check_ad3144615eaa_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五条（节选）　发展改革、科技、财政、人力资源社会保障、自然资源、生态环境、农业农村、商务、文化旅游、国资、市场监管、税务、金融监管等部门在各自职责范围内负责中小企业促进工作。
职责分工事项
-/
def check_34ba5e16deec_5 : Rule := ⟨.allocated, "发展改革、科技、财政、人力资源社会保障、自然资源、生态环境、农业农村、商务、文化旅游、国资、市场监管、税务、金融监管等部门", "负责中小企业促进工作"⟩
theorem rule_34ba5e16deec_5 (x : Record) :
    assess check_34ba5e16deec_5 x = .missing ↔
      x.inScope check_34ba5e16deec_5.office check_34ba5e16deec_5.matter = .yes ∧
      allocation check_34ba5e16deec_5 x = .yes ∧ x.performed check_34ba5e16deec_5.office check_34ba5e16deec_5.matter = .no :=
  missing_iff _ _
example : tests check_34ba5e16deec_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二十五条（节选）　县级以上地方人民政府教育行政部门负责校长的聘任、培训、考核、交流等管理工作。
直接负责事项
-/
def check_605d6b3b40ef_25 : Rule := ⟨.direct, "县级以上地方人民政府教育行政部门", "校长的聘任、培训、考核、交流等管理工作"⟩
theorem rule_605d6b3b40ef_25 (x : Record) :
    assess check_605d6b3b40ef_25 x = .missing ↔
      x.inScope check_605d6b3b40ef_25.office check_605d6b3b40ef_25.matter = .yes ∧
      allocation check_605d6b3b40ef_25 x = .yes ∧ x.performed check_605d6b3b40ef_25.office check_605d6b3b40ef_25.matter = .no :=
  missing_iff _ _
example : tests check_605d6b3b40ef_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十一条（节选）　县级以上地方人民政府交通行政主管部门及其公路管理机构负责公路突发事件应急处理的组织实施工作；
直接负责事项
-/
def check_2767d51d3de0_41 : Rule := ⟨.direct, "县级以上地方人民政府交通行政主管部门及其公路管理机构", "公路突发事件应急处理的组织实施工作"⟩
theorem rule_2767d51d3de0_41 (x : Record) :
    assess check_2767d51d3de0_41 x = .missing ↔
      x.inScope check_2767d51d3de0_41.office check_2767d51d3de0_41.matter = .yes ∧
      allocation check_2767d51d3de0_41 x = .yes ∧ x.performed check_2767d51d3de0_41.office check_2767d51d3de0_41.matter = .no :=
  missing_iff _ _
example : tests check_2767d51d3de0_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十一条（节选）　档案主管部门负责档案相关工作的监督和指导。
直接负责事项
-/
def check_80fe59cdfa5f_41 : Rule := ⟨.direct, "档案主管部门", "档案相关工作的监督和指导"⟩
theorem rule_80fe59cdfa5f_41 (x : Record) :
    assess check_80fe59cdfa5f_41 x = .missing ↔
      x.inScope check_80fe59cdfa5f_41.office check_80fe59cdfa5f_41.matter = .yes ∧
      allocation check_80fe59cdfa5f_41 x = .yes ∧ x.performed check_80fe59cdfa5f_41.office check_80fe59cdfa5f_41.matter = .no :=
  missing_iff _ _
example : tests check_80fe59cdfa5f_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二条（节选）　地方各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_3c5f79f45f1b_2 : Rule := ⟨.direct, "地方各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_3c5f79f45f1b_2 (x : Record) :
    assess check_3c5f79f45f1b_2 x = .missing ↔
      x.inScope check_3c5f79f45f1b_2.office check_3c5f79f45f1b_2.matter = .yes ∧
      allocation check_3c5f79f45f1b_2 x = .yes ∧ x.performed check_3c5f79f45f1b_2.office check_3c5f79f45f1b_2.matter = .no :=
  missing_iff _ _
example : tests check_3c5f79f45f1b_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第五条（节选）　省文物行政主管部门负责本省行政区域内博物馆设立的审核工作。
直接负责事项
-/
def check_3c5f79f45f1b_5 : Rule := ⟨.direct, "省文物行政主管部门", "本省行政区域内博物馆设立的审核工作"⟩
theorem rule_3c5f79f45f1b_5 (x : Record) :
    assess check_3c5f79f45f1b_5 x = .missing ↔
      x.inScope check_3c5f79f45f1b_5.office check_3c5f79f45f1b_5.matter = .yes ∧
      allocation check_3c5f79f45f1b_5 x = .yes ∧ x.performed check_3c5f79f45f1b_5.office check_3c5f79f45f1b_5.matter = .no :=
  missing_iff _ _
example : tests check_3c5f79f45f1b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四十一条（节选）　农业、财政、审计等人民政府相关部门在各自职责范围内做好相关工作。
职责分工事项
-/
def check_e485c6895669_41 : Rule := ⟨.allocated, "农业、财政、审计等人民政府相关部门", "做好相关工作"⟩
theorem rule_e485c6895669_41 (x : Record) :
    assess check_e485c6895669_41 x = .missing ↔
      x.inScope check_e485c6895669_41.office check_e485c6895669_41.matter = .yes ∧
      allocation check_e485c6895669_41 x = .yes ∧ x.performed check_e485c6895669_41.office check_e485c6895669_41.matter = .no :=
  missing_iff _ _
example : tests check_e485c6895669_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十九条（节选）　县级以上地方人民政府人力资源和社会保障等有关主管部门在各自的职责范围内对残疾人就业进行监督检查。
职责分工事项
-/
def check_37f5db8a9828_29 : Rule := ⟨.allocated, "县级以上地方人民政府人力资源和社会保障等有关主管部门", "对残疾人就业进行监督检查"⟩
theorem rule_37f5db8a9828_29 (x : Record) :
    assess check_37f5db8a9828_29 x = .missing ↔
      x.inScope check_37f5db8a9828_29.office check_37f5db8a9828_29.matter = .yes ∧
      allocation check_37f5db8a9828_29 x = .yes ∧ x.performed check_37f5db8a9828_29.office check_37f5db8a9828_29.matter = .no :=
  missing_iff _ _
example : tests check_37f5db8a9828_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第六条（节选）　县级以上地方人民政府的财政、民政、公安、教育、劳动保障、计划生育等部门在各自职责范围内，配合卫生行政部门共同做好母婴保健工作。
职责分工事项
-/
def check_9d360930a176_6 : Rule := ⟨.allocated, "县级以上地方人民政府的财政、民政、公安、教育、劳动保障、计划生育等部门", "配合卫生行政部门共同做好母婴保健工作"⟩
theorem rule_9d360930a176_6 (x : Record) :
    assess check_9d360930a176_6 x = .missing ↔
      x.inScope check_9d360930a176_6.office check_9d360930a176_6.matter = .yes ∧
      allocation check_9d360930a176_6 x = .yes ∧ x.performed check_9d360930a176_6.office check_9d360930a176_6.matter = .no :=
  missing_iff _ _
example : tests check_9d360930a176_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十条（节选）　母婴保健医学技术鉴定委员会负责本行政区域内有异议的婚前医学检查、遗传病诊断、产前诊断和有异议的下一级医学技术鉴定委员会的鉴定结论等方面的医学技术鉴定。
直接负责事项
-/
def check_9d360930a176_30 : Rule := ⟨.direct, "母婴保健医学技术鉴定委员会", "本行政区域内有异议的婚前医学检查、遗传病诊断、产前诊断和有异议的下一级医学技术鉴定委员会的鉴定结论等方面的医学技术鉴定"⟩
theorem rule_9d360930a176_30 (x : Record) :
    assess check_9d360930a176_30 x = .missing ↔
      x.inScope check_9d360930a176_30.office check_9d360930a176_30.matter = .yes ∧
      allocation check_9d360930a176_30 x = .yes ∧ x.performed check_9d360930a176_30.office check_9d360930a176_30.matter = .no :=
  missing_iff _ _
example : tests check_9d360930a176_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第三条（节选）　县级以上气象主管机构负责本行政区域内的气象工作。
直接负责事项
-/
def check_d23a15aa40df_3 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内的气象工作"⟩
theorem rule_d23a15aa40df_3 (x : Record) :
    assess check_d23a15aa40df_3 x = .missing ↔
      x.inScope check_d23a15aa40df_3.office check_d23a15aa40df_3.matter = .yes ∧
      allocation check_d23a15aa40df_3 x = .yes ∧ x.performed check_d23a15aa40df_3.office check_d23a15aa40df_3.matter = .no :=
  missing_iff _ _
example : tests check_d23a15aa40df_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省的水土保持工作。
直接负责事项
-/
def check_6442fbee8fb4_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省的水土保持工作"⟩
theorem rule_6442fbee8fb4_5 (x : Record) :
    assess check_6442fbee8fb4_5 x = .missing ↔
      x.inScope check_6442fbee8fb4_5.office check_6442fbee8fb4_5.matter = .yes ∧
      allocation check_6442fbee8fb4_5 x = .yes ∧ x.performed check_6442fbee8fb4_5.office check_6442fbee8fb4_5.matter = .no :=
  missing_iff _ _
example : tests check_6442fbee8fb4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十四条（节选）　县级以上水行政主管部门负责水量分配方案和调度计划在本行政区域内的执行和监督。
直接负责事项
-/
def check_86573cdf3649_24 : Rule := ⟨.direct, "县级以上水行政主管部门", "水量分配方案和调度计划在本行政区域内的执行和监督"⟩
theorem rule_86573cdf3649_24 (x : Record) :
    assess check_86573cdf3649_24 x = .missing ↔
      x.inScope check_86573cdf3649_24.office check_86573cdf3649_24.matter = .yes ∧
      allocation check_86573cdf3649_24 x = .yes ∧ x.performed check_86573cdf3649_24.office check_86573cdf3649_24.matter = .no :=
  missing_iff _ _
example : tests check_86573cdf3649_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十二条（节选）　县级以上水行政主管部门和有关主管部门在各自的职责范围内对供用水单位的取水、供水和用水情况进行监督检查。
职责分工事项
-/
def check_86573cdf3649_32 : Rule := ⟨.allocated, "县级以上水行政主管部门和有关主管部门", "对供用水单位的取水、供水和用水情况进行监督检查"⟩
theorem rule_86573cdf3649_32 (x : Record) :
    assess check_86573cdf3649_32 x = .missing ↔
      x.inScope check_86573cdf3649_32.office check_86573cdf3649_32.matter = .yes ∧
      allocation check_86573cdf3649_32 x = .yes ∧ x.performed check_86573cdf3649_32.office check_86573cdf3649_32.matter = .no :=
  missing_iff _ _
example : tests check_86573cdf3649_32 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第四条（节选）　县级以上地方人民政府市场监督管理、公安、生态环境、农业农村、卫生健康、科技、交通运输、网信、教育等有关部门按照各自职责，做好野生动物保护相关工作。
职责分工事项
-/
def check_03e2e02345c9_4 : Rule := ⟨.allocated, "县级以上地方人民政府市场监督管理、公安、生态环境、农业农村、卫生健康、科技、交通运输、网信、教育等有关部门", "做好野生动物保护相关工作"⟩
theorem rule_03e2e02345c9_4 (x : Record) :
    assess check_03e2e02345c9_4 x = .missing ↔
      x.inScope check_03e2e02345c9_4.office check_03e2e02345c9_4.matter = .yes ∧
      allocation check_03e2e02345c9_4 x = .yes ∧ x.performed check_03e2e02345c9_4.office check_03e2e02345c9_4.matter = .no :=
  missing_iff _ _
example : tests check_03e2e02345c9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第五条（节选）　德阳市、广汉市人民政府文物主管部门按照各自职责，依法承担三星堆遗址保护的监督管理和行政执法工作。
职责分工事项
-/
def check_510d09dfe268_5 : Rule := ⟨.allocated, "德阳市、广汉市人民政府文物主管部门", "依法承担三星堆遗址保护的监督管理和行政执法工作"⟩
theorem rule_510d09dfe268_5 (x : Record) :
    assess check_510d09dfe268_5 x = .missing ↔
      x.inScope check_510d09dfe268_5.office check_510d09dfe268_5.matter = .yes ∧
      allocation check_510d09dfe268_5 x = .yes ∧ x.performed check_510d09dfe268_5.office check_510d09dfe268_5.matter = .no :=
  missing_iff _ _
example : tests check_510d09dfe268_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第六条（节选）　县级以上地方人民政府人事行政部门负责本行政区域内继续教育的综合管理、指导和监督工作。
直接负责事项
-/
def check_0330694142d5_6 : Rule := ⟨.direct, "县级以上地方人民政府人事行政部门", "本行政区域内继续教育的综合管理、指导和监督工作"⟩
theorem rule_0330694142d5_6 (x : Record) :
    assess check_0330694142d5_6 x = .missing ↔
      x.inScope check_0330694142d5_6.office check_0330694142d5_6.matter = .yes ∧
      allocation check_0330694142d5_6 x = .yes ∧ x.performed check_0330694142d5_6.office check_0330694142d5_6.matter = .no :=
  missing_iff _ _
example : tests check_0330694142d5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第九条（节选）　省人民政府负责全省世界遗产申报的领导、组织和协调工作。
直接负责事项
-/
def check_bd567fc22f64_9 : Rule := ⟨.direct, "省人民政府", "全省世界遗产申报的领导、组织和协调工作"⟩
theorem rule_bd567fc22f64_9 (x : Record) :
    assess check_bd567fc22f64_9 x = .missing ↔
      x.inScope check_bd567fc22f64_9.office check_bd567fc22f64_9.matter = .yes ∧
      allocation check_bd567fc22f64_9 x = .yes ∧ x.performed check_bd567fc22f64_9.office check_bd567fc22f64_9.matter = .no :=
  missing_iff _ _
example : tests check_bd567fc22f64_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第五条（节选）　省人民政府中医药主管部门负责全省的中医药管理工作。
直接负责事项
-/
def check_269e820c5cf3_5 : Rule := ⟨.direct, "省人民政府中医药主管部门", "全省的中医药管理工作"⟩
theorem rule_269e820c5cf3_5 (x : Record) :
    assess check_269e820c5cf3_5 x = .missing ↔
      x.inScope check_269e820c5cf3_5.office check_269e820c5cf3_5.matter = .yes ∧
      allocation check_269e820c5cf3_5 x = .yes ∧ x.performed check_269e820c5cf3_5.office check_269e820c5cf3_5.matter = .no :=
  missing_iff _ _
example : tests check_269e820c5cf3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第五条（节选）　省人民政府有关部门在各自的职责范围内负责产品质量监督管理工作。
职责分工事项
-/
def check_cbb4cd943c9c_5 : Rule := ⟨.allocated, "省人民政府有关部门", "负责产品质量监督管理工作"⟩
theorem rule_cbb4cd943c9c_5 (x : Record) :
    assess check_cbb4cd943c9c_5 x = .missing ↔
      x.inScope check_cbb4cd943c9c_5.office check_cbb4cd943c9c_5.matter = .yes ∧
      allocation check_cbb4cd943c9c_5 x = .yes ∧ x.performed check_cbb4cd943c9c_5.office check_cbb4cd943c9c_5.matter = .no :=
  missing_iff _ _
example : tests check_cbb4cd943c9c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十八条（节选）　省监察委员会、省高级人民法院、省人民检察院负责对其办理的代表建议、批评和意见的分办工作进行统筹协调。
直接负责事项
-/
def check_fd90b509d8b8_18 : Rule := ⟨.direct, "省监察委员会、省高级人民法院、省人民检察院", "对其办理的代表建议、批评和意见的分办工作进行统筹协调"⟩
theorem rule_fd90b509d8b8_18 (x : Record) :
    assess check_fd90b509d8b8_18 x = .missing ↔
      x.inScope check_fd90b509d8b8_18.office check_fd90b509d8b8_18.matter = .yes ∧
      allocation check_fd90b509d8b8_18 x = .yes ∧ x.performed check_fd90b509d8b8_18.office check_fd90b509d8b8_18.matter = .no :=
  missing_iff _ _
example : tests check_fd90b509d8b8_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十二条（节选）　省人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_1760ab9b4aa8_12 : Rule := ⟨.direct, "省人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_1760ab9b4aa8_12 (x : Record) :
    assess check_1760ab9b4aa8_12 x = .missing ↔
      x.inScope check_1760ab9b4aa8_12.office check_1760ab9b4aa8_12.matter = .yes ∧
      allocation check_1760ab9b4aa8_12 x = .yes ∧ x.performed check_1760ab9b4aa8_12.office check_1760ab9b4aa8_12.matter = .no :=
  missing_iff _ _
example : tests check_1760ab9b4aa8_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十八条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作机构负责对审议意见研究处理情况和决议执行情况的跟踪监督。
直接负责事项
-/
def check_ccd1be703674_38 : Rule := ⟨.direct, "省人民代表大会有关专门委员会、常务委员会有关工作机构", "对审议意见研究处理情况和决议执行情况的跟踪监督"⟩
theorem rule_ccd1be703674_38 (x : Record) :
    assess check_ccd1be703674_38 x = .missing ↔
      x.inScope check_ccd1be703674_38.office check_ccd1be703674_38.matter = .yes ∧
      allocation check_ccd1be703674_38 x = .yes ∧ x.performed check_ccd1be703674_38.office check_ccd1be703674_38.matter = .no :=
  missing_iff _ _
example : tests check_ccd1be703674_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第五条（节选）　县级以上地方人民政府住房城乡建设主管部门负责本行政区域内传统村落保护发展的指导、监督和管理工作。
直接负责事项
-/
def check_2faf9ab3acd2_5 : Rule := ⟨.direct, "县级以上地方人民政府住房城乡建设主管部门", "本行政区域内传统村落保护发展的指导、监督和管理工作"⟩
theorem rule_2faf9ab3acd2_5 (x : Record) :
    assess check_2faf9ab3acd2_5 x = .missing ↔
      x.inScope check_2faf9ab3acd2_5.office check_2faf9ab3acd2_5.matter = .yes ∧
      allocation check_2faf9ab3acd2_5 x = .yes ∧ x.performed check_2faf9ab3acd2_5.office check_2faf9ab3acd2_5.matter = .no :=
  missing_iff _ _
example : tests check_2faf9ab3acd2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五条（节选）　卫生健康行政部门负责将运动健身纳入健康教育、疾病预防、健康管理等工作。
直接负责事项
-/
def check_f25451725166_5 : Rule := ⟨.direct, "卫生健康行政部门", "将运动健身纳入健康教育、疾病预防、健康管理等工作"⟩
theorem rule_f25451725166_5 (x : Record) :
    assess check_f25451725166_5 x = .missing ↔
      x.inScope check_f25451725166_5.office check_f25451725166_5.matter = .yes ∧
      allocation check_f25451725166_5 x = .yes ∧ x.performed check_f25451725166_5.office check_f25451725166_5.matter = .no :=
  missing_iff _ _
example : tests check_f25451725166_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第五条（节选）　县级以上地方人民政府商务部门负责统筹推进本行政区域内促进川菜发展工作。
直接负责事项
-/
def check_330e0bd7a221_5 : Rule := ⟨.direct, "县级以上地方人民政府商务部门", "统筹推进本行政区域内促进川菜发展工作"⟩
theorem rule_330e0bd7a221_5 (x : Record) :
    assess check_330e0bd7a221_5 x = .missing ↔
      x.inScope check_330e0bd7a221_5.office check_330e0bd7a221_5.matter = .yes ∧
      allocation check_330e0bd7a221_5 x = .yes ∧ x.performed check_330e0bd7a221_5.office check_330e0bd7a221_5.matter = .no :=
  missing_iff _ _
example : tests check_330e0bd7a221_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五条（节选）　县级以上地方人民政府负责管理、指导、协调本行政区域内科技成果转化促进工作。
直接负责事项
-/
def check_f0cd6d75015f_5 : Rule := ⟨.direct, "县级以上地方人民政府", "管理、指导、协调本行政区域内科技成果转化促进工作"⟩
theorem rule_f0cd6d75015f_5 (x : Record) :
    assess check_f0cd6d75015f_5 x = .missing ↔
      x.inScope check_f0cd6d75015f_5.office check_f0cd6d75015f_5.matter = .yes ∧
      allocation check_f0cd6d75015f_5 x = .yes ∧ x.performed check_f0cd6d75015f_5.office check_f0cd6d75015f_5.matter = .no :=
  missing_iff _ _
example : tests check_f0cd6d75015f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第七条（节选）　县级以上地方人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_34b61cae5968_7 : Rule := ⟨.direct, "县级以上地方人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_34b61cae5968_7 (x : Record) :
    assess check_34b61cae5968_7 x = .missing ↔
      x.inScope check_34b61cae5968_7.office check_34b61cae5968_7.matter = .yes ∧
      allocation check_34b61cae5968_7 x = .yes ∧ x.performed check_34b61cae5968_7.office check_34b61cae5968_7.matter = .no :=
  missing_iff _ _
example : tests check_34b61cae5968_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第三条（节选）　县级以上人民政府卫生行政部门负责血站和医疗机构采供血工作的监督管理。
直接负责事项
-/
def check_ca6aba71fa52_3 : Rule := ⟨.direct, "县级以上人民政府卫生行政部门", "血站和医疗机构采供血工作的监督管理"⟩
theorem rule_ca6aba71fa52_3 (x : Record) :
    assess check_ca6aba71fa52_3 x = .missing ↔
      x.inScope check_ca6aba71fa52_3.office check_ca6aba71fa52_3.matter = .yes ∧
      allocation check_ca6aba71fa52_3 x = .yes ∧ x.performed check_ca6aba71fa52_3.office check_ca6aba71fa52_3.matter = .no :=
  missing_iff _ _
example : tests check_ca6aba71fa52_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五条（节选）　卫生健康部门负责推进疾病防治、医疗护理、健康促进、医养结合等老年健康服务工作。
直接负责事项
-/
def check_45cf83735c66_5 : Rule := ⟨.direct, "卫生健康部门", "推进疾病防治、医疗护理、健康促进、医养结合等老年健康服务工作"⟩
theorem rule_45cf83735c66_5 (x : Record) :
    assess check_45cf83735c66_5 x = .missing ↔
      x.inScope check_45cf83735c66_5.office check_45cf83735c66_5.matter = .yes ∧
      allocation check_45cf83735c66_5 x = .yes ∧ x.performed check_45cf83735c66_5.office check_45cf83735c66_5.matter = .no :=
  missing_iff _ _
example : tests check_45cf83735c66_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第四条（节选）　县级以上地方人民政府有关部门按照各自职责，做好农作物种子监督管理工作。
职责分工事项
-/
def check_8eec834cef52_4 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好农作物种子监督管理工作"⟩
theorem rule_8eec834cef52_4 (x : Record) :
    assess check_8eec834cef52_4 x = .missing ↔
      x.inScope check_8eec834cef52_4.office check_8eec834cef52_4.matter = .yes ∧
      allocation check_8eec834cef52_4 x = .yes ∧ x.performed check_8eec834cef52_4.office check_8eec834cef52_4.matter = .no :=
  missing_iff _ _
example : tests check_8eec834cef52_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五条（节选）　省人民政府交通运输主管部门负责指导、监督全省农村公路工作。
直接负责事项
-/
def check_a98e25c936a4_5 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "指导、监督全省农村公路工作"⟩
theorem rule_a98e25c936a4_5 (x : Record) :
    assess check_a98e25c936a4_5 x = .missing ↔
      x.inScope check_a98e25c936a4_5.office check_a98e25c936a4_5.matter = .yes ∧
      allocation check_a98e25c936a4_5 x = .yes ∧ x.performed check_a98e25c936a4_5.office check_a98e25c936a4_5.matter = .no :=
  missing_iff _ _
example : tests check_a98e25c936a4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十一条（节选）　村民委员会负责村道的日常养护。
直接负责事项
-/
def check_a98e25c936a4_41 : Rule := ⟨.direct, "村民委员会", "村道的日常养护"⟩
theorem rule_a98e25c936a4_41 (x : Record) :
    assess check_a98e25c936a4_41 x = .missing ↔
      x.inScope check_a98e25c936a4_41.office check_a98e25c936a4_41.matter = .yes ∧
      allocation check_a98e25c936a4_41 x = .yes ∧ x.performed check_a98e25c936a4_41.office check_a98e25c936a4_41.matter = .no :=
  missing_iff _ _
example : tests check_a98e25c936a4_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五条（节选）　县级以上地方人民政府农村扶贫开发行政主管部门负责农村扶贫开发工作的规划、协调、指导、监督、管理。
直接负责事项
-/
def check_e3cbfb10407a_5 : Rule := ⟨.direct, "县级以上地方人民政府农村扶贫开发行政主管部门", "农村扶贫开发工作的规划、协调、指导、监督、管理"⟩
theorem rule_e3cbfb10407a_5 (x : Record) :
    assess check_e3cbfb10407a_5 x = .missing ↔
      x.inScope check_e3cbfb10407a_5.office check_e3cbfb10407a_5.matter = .yes ∧
      allocation check_e3cbfb10407a_5 x = .yes ∧ x.performed check_e3cbfb10407a_5.office check_e3cbfb10407a_5.matter = .no :=
  missing_iff _ _
example : tests check_e3cbfb10407a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十六条（节选）　农业机械主管部门负责农村机电提灌站国有资产的监督管理。
直接负责事项
-/
def check_b6471b7a2ca4_16 : Rule := ⟨.direct, "农业机械主管部门", "农村机电提灌站国有资产的监督管理"⟩
theorem rule_b6471b7a2ca4_16 (x : Record) :
    assess check_b6471b7a2ca4_16 x = .missing ↔
      x.inScope check_b6471b7a2ca4_16.office check_b6471b7a2ca4_16.matter = .yes ∧
      allocation check_b6471b7a2ca4_16 x = .yes ∧ x.performed check_b6471b7a2ca4_16.office check_b6471b7a2ca4_16.matter = .no :=
  missing_iff _ _
example : tests check_b6471b7a2ca4_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第四条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内的农药监督管理工作。
直接负责事项
-/
def check_feb8921bf9fd_4 : Rule := ⟨.direct, "县级以上地方人民政府农业农村主管部门", "本行政区域内的农药监督管理工作"⟩
theorem rule_feb8921bf9fd_4 (x : Record) :
    assess check_feb8921bf9fd_4 x = .missing ↔
      x.inScope check_feb8921bf9fd_4.office check_feb8921bf9fd_4.matter = .yes ∧
      allocation check_feb8921bf9fd_4 x = .yes ∧ x.performed check_feb8921bf9fd_4.office check_feb8921bf9fd_4.matter = .no :=
  missing_iff _ _
example : tests check_feb8921bf9fd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第七条（节选）　省劳动和社会保障行政部门负责对省级机关和中央在川、省属的用人单位以及在省级以上部门登记注册的用人单位实施劳动和社会保障监察。
直接负责事项
-/
def check_30f10677ce82_7 : Rule := ⟨.direct, "省劳动和社会保障行政部门", "对省级机关和中央在川、省属的用人单位以及在省级以上部门登记注册的用人单位实施劳动和社会保障监察"⟩
theorem rule_30f10677ce82_7 (x : Record) :
    assess check_30f10677ce82_7 x = .missing ↔
      x.inScope check_30f10677ce82_7.office check_30f10677ce82_7.matter = .yes ∧
      allocation check_30f10677ce82_7 x = .yes ∧ x.performed check_30f10677ce82_7.office check_30f10677ce82_7.matter = .no :=
  missing_iff _ _
example : tests check_30f10677ce82_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第七条（节选）　县级以上地方人民政府卫生健康主管部门负责本行政区域内医疗机构的监督管理工作。
直接负责事项
-/
def check_c250768a7f1e_7 : Rule := ⟨.direct, "县级以上地方人民政府卫生健康主管部门", "本行政区域内医疗机构的监督管理工作"⟩
theorem rule_c250768a7f1e_7 (x : Record) :
    assess check_c250768a7f1e_7 x = .missing ↔
      x.inScope check_c250768a7f1e_7.office check_c250768a7f1e_7.matter = .yes ∧
      allocation check_c250768a7f1e_7 x = .yes ∧ x.performed check_c250768a7f1e_7.office check_c250768a7f1e_7.matter = .no :=
  missing_iff _ _
example : tests check_c250768a7f1e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十八条（节选）　县级以上地方人民政府司法行政部门负责指导本行政区域内的医疗纠纷人民调解工作。
直接负责事项
-/
def check_c250768a7f1e_58 : Rule := ⟨.direct, "县级以上地方人民政府司法行政部门", "指导本行政区域内的医疗纠纷人民调解工作"⟩
theorem rule_c250768a7f1e_58 (x : Record) :
    assess check_c250768a7f1e_58 x = .missing ↔
      x.inScope check_c250768a7f1e_58.office check_c250768a7f1e_58.matter = .yes ∧
      allocation check_c250768a7f1e_58 x = .yes ∧ x.performed check_c250768a7f1e_58.office check_c250768a7f1e_58.matter = .no :=
  missing_iff _ _
example : tests check_c250768a7f1e_58 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第六条（节选）　县级以上地方各级人民政府其他有关部门按照各自职责做好华侨权益保护相关工作。
职责分工事项
-/
def check_3b792411e3e0_6 : Rule := ⟨.allocated, "县级以上地方各级人民政府其他有关部门", "做好华侨权益保护相关工作"⟩
theorem rule_3b792411e3e0_6 (x : Record) :
    assess check_3b792411e3e0_6 x = .missing ↔
      x.inScope check_3b792411e3e0_6.office check_3b792411e3e0_6.matter = .yes ∧
      allocation check_3b792411e3e0_6 x = .yes ∧ x.performed check_3b792411e3e0_6.office check_3b792411e3e0_6.matter = .no :=
  missing_iff _ _
example : tests check_3b792411e3e0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第四条（节选）　公安、民政、住房城乡建设、文化和旅游、卫生健康、网信、商务、地方金融监管等部门按照各自职责做好反不正当竞争的相关工作。
职责分工事项
-/
def check_4b3d5bda42de_4 : Rule := ⟨.allocated, "公安、民政、住房城乡建设、文化和旅游、卫生健康、网信、商务、地方金融监管等部门", "做好反不正当竞争的相关工作"⟩
theorem rule_4b3d5bda42de_4 (x : Record) :
    assess check_4b3d5bda42de_4 x = .missing ↔
      x.inScope check_4b3d5bda42de_4.office check_4b3d5bda42de_4.matter = .yes ∧
      allocation check_4b3d5bda42de_4 x = .yes ∧ x.performed check_4b3d5bda42de_4.office check_4b3d5bda42de_4.matter = .no :=
  missing_iff _ _
example : tests check_4b3d5bda42de_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第六条（节选）　县级以上地方人民政府有关部门在各自职责范围内做好反间谍安全防范工作。
职责分工事项
-/
def check_32913db28e93_6 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好反间谍安全防范工作"⟩
theorem rule_32913db28e93_6 (x : Record) :
    assess check_32913db28e93_6 x = .missing ↔
      x.inScope check_32913db28e93_6.office check_32913db28e93_6.matter = .yes ∧
      allocation check_32913db28e93_6 x = .yes ∧ x.performed check_32913db28e93_6.office check_32913db28e93_6.matter = .no :=
  missing_iff _ _
example : tests check_32913db28e93_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门在各自职责范围内做好古籍保护利用相关工作。
职责分工事项
-/
def check_6e8a1f28d88d_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好古籍保护利用相关工作"⟩
theorem rule_6e8a1f28d88d_5 (x : Record) :
    assess check_6e8a1f28d88d_5 x = .missing ↔
      x.inScope check_6e8a1f28d88d_5.office check_6e8a1f28d88d_5.matter = .yes ∧
      allocation check_6e8a1f28d88d_5 x = .yes ∧ x.performed check_6e8a1f28d88d_5.office check_6e8a1f28d88d_5.matter = .no :=
  missing_iff _ _
example : tests check_6e8a1f28d88d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五条（节选）　省司法行政部门负责全省司法鉴定机构、司法鉴定人的登记、名册编制和公告以及司法鉴定活动的监督管理工作。
直接负责事项
-/
def check_7268988f6dfc_5 : Rule := ⟨.direct, "省司法行政部门", "全省司法鉴定机构、司法鉴定人的登记、名册编制和公告以及司法鉴定活动的监督管理工作"⟩
theorem rule_7268988f6dfc_5 (x : Record) :
    assess check_7268988f6dfc_5 x = .missing ↔
      x.inScope check_7268988f6dfc_5.office check_7268988f6dfc_5.matter = .yes ∧
      allocation check_7268988f6dfc_5 x = .yes ∧ x.performed check_7268988f6dfc_5.office check_7268988f6dfc_5.matter = .no :=
  missing_iff _ _
example : tests check_7268988f6dfc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第六条（节选）　发展改革、教育、科技、民政、财政、人力资源社会保障、生态环境、卫生健康、市场监管、税务、金融监管等部门按照各自职责，做好司法鉴定管理相关工作。
职责分工事项
-/
def check_7268988f6dfc_6 : Rule := ⟨.allocated, "发展改革、教育、科技、民政、财政、人力资源社会保障、生态环境、卫生健康、市场监管、税务、金融监管等部门", "做好司法鉴定管理相关工作"⟩
theorem rule_7268988f6dfc_6 (x : Record) :
    assess check_7268988f6dfc_6 x = .missing ↔
      x.inScope check_7268988f6dfc_6.office check_7268988f6dfc_6.matter = .yes ∧
      allocation check_7268988f6dfc_6 x = .yes ∧ x.performed check_7268988f6dfc_6.office check_7268988f6dfc_6.matter = .no :=
  missing_iff _ _
example : tests check_7268988f6dfc_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十九条（节选）　有关行政主管部门应当依照各自的职责及时处理。
职责分工事项
-/
def check_14484e8f536d_39 : Rule := ⟨.allocated, "有关行政主管部门", "及时处理"⟩
theorem rule_14484e8f536d_39 (x : Record) :
    assess check_14484e8f536d_39 x = .missing ↔
      x.inScope check_14484e8f536d_39.office check_14484e8f536d_39.matter = .yes ∧
      allocation check_14484e8f536d_39 x = .yes ∧ x.performed check_14484e8f536d_39.office check_14484e8f536d_39.matter = .no :=
  missing_iff _ _
example : tests check_14484e8f536d_39 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四条（节选）　市、县级人民政府负责本行政区域的房屋征收与补偿工作。
直接负责事项
-/
def check_22082081f069_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域的房屋征收与补偿工作"⟩
theorem rule_22082081f069_4 (x : Record) :
    assess check_22082081f069_4 x = .missing ↔
      x.inScope check_22082081f069_4.office check_22082081f069_4.matter = .yes ∧
      allocation check_22082081f069_4 x = .yes ∧ x.performed check_22082081f069_4.office check_22082081f069_4.matter = .no :=
  missing_iff _ _
example : tests check_22082081f069_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十四条（节选）　乡镇人民政府（街道办事处）和村（居）民委员会应当按照各自职责，做好避险搬迁的具体工作。
职责分工事项
-/
def check_8e7ec063d542_44 : Rule := ⟨.allocated, "乡镇人民政府（街道办事处）和村（居）民委员会", "做好避险搬迁的具体工作"⟩
theorem rule_8e7ec063d542_44 (x : Record) :
    assess check_8e7ec063d542_44 x = .missing ↔
      x.inScope check_8e7ec063d542_44.office check_8e7ec063d542_44.matter = .yes ∧
      allocation check_8e7ec063d542_44 x = .yes ∧ x.performed check_8e7ec063d542_44.office check_8e7ec063d542_44.matter = .no :=
  missing_iff _ _
example : tests check_8e7ec063d542_44 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第六条（节选）　县级以上人民政府地质矿产行政主管部门负责本行政区域内地质环境的管理和监督工作。
直接负责事项
-/
def check_875e9e82cd67_6 : Rule := ⟨.direct, "县级以上人民政府地质矿产行政主管部门", "本行政区域内地质环境的管理和监督工作"⟩
theorem rule_875e9e82cd67_6 (x : Record) :
    assess check_875e9e82cd67_6 x = .missing ↔
      x.inScope check_875e9e82cd67_6.office check_875e9e82cd67_6.matter = .yes ∧
      allocation check_875e9e82cd67_6 x = .yes ∧ x.performed check_875e9e82cd67_6.office check_875e9e82cd67_6.matter = .no :=
  missing_iff _ _
example : tests check_875e9e82cd67_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第二十六条（节选）　地质矿产行政主管部门所属的地质环境监测机构负责本地区地质环境的动态监测及资料收集、储存和利用。
直接负责事项
-/
def check_875e9e82cd67_26 : Rule := ⟨.direct, "地质矿产行政主管部门所属的地质环境监测机构", "本地区地质环境的动态监测及资料收集、储存和利用"⟩
theorem rule_875e9e82cd67_26 (x : Record) :
    assess check_875e9e82cd67_26 x = .missing ↔
      x.inScope check_875e9e82cd67_26.office check_875e9e82cd67_26.matter = .yes ∧
      allocation check_875e9e82cd67_26 x = .yes ∧ x.performed check_875e9e82cd67_26.office check_875e9e82cd67_26.matter = .no :=
  missing_iff _ _
example : tests check_875e9e82cd67_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十条（节选）　县人民政府负责组织编制县域村镇体系规划。
直接负责事项
-/
def check_8797dac80494_10 : Rule := ⟨.direct, "县人民政府", "组织编制县域村镇体系规划"⟩
theorem rule_8797dac80494_10 (x : Record) :
    assess check_8797dac80494_10 x = .missing ↔
      x.inScope check_8797dac80494_10.office check_8797dac80494_10.matter = .yes ∧
      allocation check_8797dac80494_10 x = .yes ∧ x.performed check_8797dac80494_10.office check_8797dac80494_10.matter = .no :=
  missing_iff _ _
example : tests check_8797dac80494_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责指导全省城市供水监督管理工作。
直接负责事项
-/
def check_c9d1e62c7bd2_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "指导全省城市供水监督管理工作"⟩
theorem rule_c9d1e62c7bd2_4 (x : Record) :
    assess check_c9d1e62c7bd2_4 x = .missing ↔
      x.inScope check_c9d1e62c7bd2_4.office check_c9d1e62c7bd2_4.matter = .yes ∧
      allocation check_c9d1e62c7bd2_4 x = .yes ∧ x.performed check_c9d1e62c7bd2_4.office check_c9d1e62c7bd2_4.matter = .no :=
  missing_iff _ _
example : tests check_c9d1e62c7bd2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十八条（节选）　省人民政府住房城乡建设主管部门负责全省城市供水管网覆盖范围内的节约用水工作。
直接负责事项
-/
def check_c9d1e62c7bd2_48 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省城市供水管网覆盖范围内的节约用水工作"⟩
theorem rule_c9d1e62c7bd2_48 (x : Record) :
    assess check_c9d1e62c7bd2_48 x = .missing ↔
      x.inScope check_c9d1e62c7bd2_48.office check_c9d1e62c7bd2_48.matter = .yes ∧
      allocation check_c9d1e62c7bd2_48 x = .yes ∧ x.performed check_c9d1e62c7bd2_48.office check_c9d1e62c7bd2_48.matter = .no :=
  missing_iff _ _
example : tests check_c9d1e62c7bd2_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责全省城镇排水与污水处理监督管理工作。
直接负责事项
-/
def check_54a1352e089c_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省城镇排水与污水处理监督管理工作"⟩
theorem rule_54a1352e089c_4 (x : Record) :
    assess check_54a1352e089c_4 x = .missing ↔
      x.inScope check_54a1352e089c_4.office check_54a1352e089c_4.matter = .yes ∧
      allocation check_54a1352e089c_4 x = .yes ∧ x.performed check_54a1352e089c_4.office check_54a1352e089c_4.matter = .no :=
  missing_iff _ _
example : tests check_54a1352e089c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五条（节选）　县（市、区）人民政府移民管理机构负责本行政区域内的移民具体工作。
直接负责事项
-/
def check_eec87d4dc73c_5 : Rule := ⟨.direct, "县（市、区）人民政府移民管理机构", "本行政区域内的移民具体工作"⟩
theorem rule_eec87d4dc73c_5 (x : Record) :
    assess check_eec87d4dc73c_5 x = .missing ↔
      x.inScope check_eec87d4dc73c_5.office check_eec87d4dc73c_5.matter = .yes ∧
      allocation check_eec87d4dc73c_5 x = .yes ∧ x.performed check_eec87d4dc73c_5.office check_eec87d4dc73c_5.matter = .no :=
  missing_iff _ _
example : tests check_eec87d4dc73c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十五条（节选）　省人民政府移民管理机构负责大型水电工程和跨市（州）的大型水利工程移民安置实施阶段综合设计单位和技术咨询审查机构的委托；
直接负责事项
-/
def check_eec87d4dc73c_25 : Rule := ⟨.direct, "省人民政府移民管理机构", "大型水电工程和跨市（州）的大型水利工程移民安置实施阶段综合设计单位和技术咨询审查机构的委托"⟩
theorem rule_eec87d4dc73c_25 (x : Record) :
    assess check_eec87d4dc73c_25 x = .missing ↔
      x.inScope check_eec87d4dc73c_25.office check_eec87d4dc73c_25.matter = .yes ∧
      allocation check_eec87d4dc73c_25 x = .yes ∧ x.performed check_eec87d4dc73c_25.office check_eec87d4dc73c_25.matter = .no :=
  missing_iff _ _
example : tests check_eec87d4dc73c_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十九条（节选）　县（市、区）人民政府负责移民后期扶持人口核实登记工作。
直接负责事项
-/
def check_eec87d4dc73c_39 : Rule := ⟨.direct, "县（市、区）人民政府", "移民后期扶持人口核实登记工作"⟩
theorem rule_eec87d4dc73c_39 (x : Record) :
    assess check_eec87d4dc73c_39 x = .missing ↔
      x.inScope check_eec87d4dc73c_39.office check_eec87d4dc73c_39.matter = .yes ∧
      allocation check_eec87d4dc73c_39 x = .yes ∧ x.performed check_eec87d4dc73c_39.office check_eec87d4dc73c_39.matter = .no :=
  missing_iff _ _
example : tests check_eec87d4dc73c_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十九条（节选）　财政部门负责审核资金分配预案、下达资金预算。
直接负责事项
-/
def check_eec87d4dc73c_49 : Rule := ⟨.direct, "财政部门", "审核资金分配预案、下达资金预算"⟩
theorem rule_eec87d4dc73c_49 (x : Record) :
    assess check_eec87d4dc73c_49 x = .missing ↔
      x.inScope check_eec87d4dc73c_49.office check_eec87d4dc73c_49.matter = .yes ∧
      allocation check_eec87d4dc73c_49 x = .yes ∧ x.performed check_eec87d4dc73c_49.office check_eec87d4dc73c_49.matter = .no :=
  missing_iff _ _
example : tests check_eec87d4dc73c_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十四条（节选）　生态环境主管部门、认证认可监督管理部门应当在各自职责范围内定期组织对排放检验机构开展监督性检查和动态抽检。
职责分工事项
-/
def check_f8489137bad8_44 : Rule := ⟨.allocated, "生态环境主管部门、认证认可监督管理部门", "定期组织对排放检验机构开展监督性检查和动态抽检"⟩
theorem rule_f8489137bad8_44 (x : Record) :
    assess check_f8489137bad8_44 x = .missing ↔
      x.inScope check_f8489137bad8_44.office check_f8489137bad8_44.matter = .yes ∧
      allocation check_f8489137bad8_44 x = .yes ∧ x.performed check_f8489137bad8_44.office check_f8489137bad8_44.matter = .no :=
  missing_iff _ _
example : tests check_f8489137bad8_44 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十五条（节选）　交通运输、生态环境等有关部门应当在各自职责范围内依法加强监督管理。
职责分工事项
-/
def check_f8489137bad8_45 : Rule := ⟨.allocated, "交通运输、生态环境等有关部门", "依法加强监督管理"⟩
theorem rule_f8489137bad8_45 (x : Record) :
    assess check_f8489137bad8_45 x = .missing ↔
      x.inScope check_f8489137bad8_45.office check_f8489137bad8_45.matter = .yes ∧
      allocation check_f8489137bad8_45 x = .yes ∧ x.performed check_f8489137bad8_45.office check_f8489137bad8_45.matter = .no :=
  missing_iff _ _
example : tests check_f8489137bad8_45 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第五条（节选）　省林业主管部门负责全省天然林保护的管理、监督工作。
直接负责事项
-/
def check_0b15e21c1158_5 : Rule := ⟨.direct, "省林业主管部门", "全省天然林保护的管理、监督工作"⟩
theorem rule_0b15e21c1158_5 (x : Record) :
    assess check_0b15e21c1158_5 x = .missing ↔
      x.inScope check_0b15e21c1158_5.office check_0b15e21c1158_5.matter = .yes ∧
      allocation check_0b15e21c1158_5 x = .yes ∧ x.performed check_0b15e21c1158_5.office check_0b15e21c1158_5.matter = .no :=
  missing_iff _ _
example : tests check_0b15e21c1158_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六条（节选）　县级以上地方人民政府有关部门在各自职责范围内依法对安全生产实施监督管理。
职责分工事项
-/
def check_57de30009e03_6 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "依法对安全生产实施监督管理"⟩
theorem rule_57de30009e03_6 (x : Record) :
    assess check_57de30009e03_6 x = .missing ↔
      x.inScope check_57de30009e03_6.office check_57de30009e03_6.matter = .yes ∧
      allocation check_57de30009e03_6 x = .yes ∧ x.performed check_57de30009e03_6.office check_57de30009e03_6.matter = .no :=
  missing_iff _ _
example : tests check_57de30009e03_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第六条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门负责本行政区域内川剧保护传承工作。
直接负责事项
-/
def check_4f733ee067d6_6 : Rule := ⟨.direct, "省和相关市（州）、县（市、区）人民政府文化和旅游主管部门", "本行政区域内川剧保护传承工作"⟩
theorem rule_4f733ee067d6_6 (x : Record) :
    assess check_4f733ee067d6_6 x = .missing ↔
      x.inScope check_4f733ee067d6_6.office check_4f733ee067d6_6.matter = .yes ∧
      allocation check_4f733ee067d6_6 x = .yes ∧ x.performed check_4f733ee067d6_6.office check_4f733ee067d6_6.matter = .no :=
  missing_iff _ _
example : tests check_4f733ee067d6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第五条（节选）　县级以上人民政府广播电视行政部门负责本行政区域内的广播电视宣传、事业建设和行业行政管理工作。
直接负责事项
-/
def check_e334d9eded5e_5 : Rule := ⟨.direct, "县级以上人民政府广播电视行政部门", "本行政区域内的广播电视宣传、事业建设和行业行政管理工作"⟩
theorem rule_e334d9eded5e_5 (x : Record) :
    assess check_e334d9eded5e_5 x = .missing ↔
      x.inScope check_e334d9eded5e_5.office check_e334d9eded5e_5.matter = .yes ∧
      allocation check_e334d9eded5e_5 x = .yes ∧ x.performed check_e334d9eded5e_5.office check_e334d9eded5e_5.matter = .no :=
  missing_iff _ _
example : tests check_e334d9eded5e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责全省建筑活动的统一监督管理。
直接负责事项
-/
def check_c7d575a98049_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省建筑活动的统一监督管理"⟩
theorem rule_c7d575a98049_4 (x : Record) :
    assess check_c7d575a98049_4 x = .missing ↔
      x.inScope check_c7d575a98049_4.office check_c7d575a98049_4.matter = .yes ∧
      allocation check_c7d575a98049_4 x = .yes ∧ x.performed check_c7d575a98049_4.office check_c7d575a98049_4.matter = .no :=
  missing_iff _ _
example : tests check_c7d575a98049_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第四条（节选）　县级以上地方人民政府住房城乡建设主管部门负责本行政区域内建设工程勘察、设计活动的监督管理。
直接负责事项
-/
def check_0173abf23bc5_4 : Rule := ⟨.direct, "县级以上地方人民政府住房城乡建设主管部门", "本行政区域内建设工程勘察、设计活动的监督管理"⟩
theorem rule_0173abf23bc5_4 (x : Record) :
    assess check_0173abf23bc5_4 x = .missing ↔
      x.inScope check_0173abf23bc5_4.office check_0173abf23bc5_4.matter = .yes ∧
      allocation check_0173abf23bc5_4 x = .yes ∧ x.performed check_0173abf23bc5_4.office check_0173abf23bc5_4.matter = .no :=
  missing_iff _ _
example : tests check_0173abf23bc5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第五条（节选）　省人民政府发展改革部门负责统筹全省开发区的规划布局、综合协调、改革创新、考核评价、指导服务等工作。
直接负责事项
-/
def check_5a1f24bec953_5 : Rule := ⟨.direct, "省人民政府发展改革部门", "统筹全省开发区的规划布局、综合协调、改革创新、考核评价、指导服务等工作"⟩
theorem rule_5a1f24bec953_5 (x : Record) :
    assess check_5a1f24bec953_5 x = .missing ↔
      x.inScope check_5a1f24bec953_5.office check_5a1f24bec953_5.matter = .yes ∧
      allocation check_5a1f24bec953_5 x = .yes ∧ x.performed check_5a1f24bec953_5.office check_5a1f24bec953_5.matter = .no :=
  missing_iff _ _
example : tests check_5a1f24bec953_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内技术市场监督、协调、服务工作。
直接负责事项
-/
def check_fa9f1e9728de_5 : Rule := ⟨.direct, "县级以上人民政府科学技术行政部门", "本行政区域内技术市场监督、协调、服务工作"⟩
theorem rule_fa9f1e9728de_5 (x : Record) :
    assess check_fa9f1e9728de_5 x = .missing ↔
      x.inScope check_fa9f1e9728de_5.office check_fa9f1e9728de_5.matter = .yes ∧
      allocation check_fa9f1e9728de_5 x = .yes ∧ x.performed check_fa9f1e9728de_5.office check_fa9f1e9728de_5.matter = .no :=
  missing_iff _ _
example : tests check_fa9f1e9728de_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第六条（节选）　省人民政府教育督导委员会负责全省教育督导工作。
直接负责事项
-/
def check_caffaa55116a_6 : Rule := ⟨.direct, "省人民政府教育督导委员会", "全省教育督导工作"⟩
theorem rule_caffaa55116a_6 (x : Record) :
    assess check_caffaa55116a_6 x = .missing ↔
      x.inScope check_caffaa55116a_6.office check_caffaa55116a_6.matter = .yes ∧
      allocation check_caffaa55116a_6 x = .yes ∧ x.performed check_caffaa55116a_6.office check_caffaa55116a_6.matter = .no :=
  missing_iff _ _
example : tests check_caffaa55116a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第四条（节选）　县级以上地方人民政府住房城乡建设行政主管部门负责本行政区域内散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件发展应用的监督管理工作。
直接负责事项
-/
def check_94f90ffcbcdb_4 : Rule := ⟨.direct, "县级以上地方人民政府住房城乡建设行政主管部门", "本行政区域内散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件发展应用的监督管理工作"⟩
theorem rule_94f90ffcbcdb_4 (x : Record) :
    assess check_94f90ffcbcdb_4 x = .missing ↔
      x.inScope check_94f90ffcbcdb_4.office check_94f90ffcbcdb_4.matter = .yes ∧
      allocation check_94f90ffcbcdb_4 x = .yes ∧ x.performed check_94f90ffcbcdb_4.office check_94f90ffcbcdb_4.matter = .no :=
  missing_iff _ _
example : tests check_94f90ffcbcdb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五条（节选）　发展改革、经济和信息化等主管部门按照各自职责，做好数据领域发展促进工作。
职责分工事项
-/
def check_183c35c39f87_5 : Rule := ⟨.allocated, "发展改革、经济和信息化等主管部门", "做好数据领域发展促进工作"⟩
theorem rule_183c35c39f87_5 (x : Record) :
    assess check_183c35c39f87_5 x = .missing ↔
      x.inScope check_183c35c39f87_5.office check_183c35c39f87_5.matter = .yes ∧
      allocation check_183c35c39f87_5 x = .yes ∧ x.performed check_183c35c39f87_5.office check_183c35c39f87_5.matter = .no :=
  missing_iff _ _
example : tests check_183c35c39f87_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十二条（节选）　县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、应急、统计等部门依照各自职责，对本级机关运行经费使用、服务保障资源配置等进行监督。
职责分工事项
-/
def check_95d83ec817d1_52 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、应急、统计等部门", "对本级机关运行经费使用、服务保障资源配置等进行监督"⟩
theorem rule_95d83ec817d1_52 (x : Record) :
    assess check_95d83ec817d1_52 x = .missing ↔
      x.inScope check_95d83ec817d1_52.office check_95d83ec817d1_52.matter = .yes ∧
      allocation check_95d83ec817d1_52 x = .yes ∧ x.performed check_95d83ec817d1_52.office check_95d83ec817d1_52.matter = .no :=
  missing_iff _ _
example : tests check_95d83ec817d1_52 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第五条（节选）　县级以上地方人民政府民政部门负责本行政区域内村务公开的指导、协调和监督工作。
直接负责事项
-/
def check_818dbe345820_5 : Rule := ⟨.direct, "县级以上地方人民政府民政部门", "本行政区域内村务公开的指导、协调和监督工作"⟩
theorem rule_818dbe345820_5 (x : Record) :
    assess check_818dbe345820_5 x = .missing ↔
      x.inScope check_818dbe345820_5.office check_818dbe345820_5.matter = .yes ∧
      allocation check_818dbe345820_5 x = .yes ∧ x.performed check_818dbe345820_5.office check_818dbe345820_5.matter = .no :=
  missing_iff _ _
example : tests check_818dbe345820_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第六条（节选）　乡级人民政府负责本行政区域的村镇规划建设管理工作。
直接负责事项
-/
def check_2ae89507143a_6 : Rule := ⟨.direct, "乡级人民政府", "本行政区域的村镇规划建设管理工作"⟩
theorem rule_2ae89507143a_6 (x : Record) :
    assess check_2ae89507143a_6 x = .missing ↔
      x.inScope check_2ae89507143a_6.office check_2ae89507143a_6.matter = .yes ∧
      allocation check_2ae89507143a_6 x = .yes ∧ x.performed check_2ae89507143a_6.office check_2ae89507143a_6.matter = .no :=
  missing_iff _ _
example : tests check_2ae89507143a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第四条（节选）　发展改革、科技、公安、财政、自然资源、生态环境、交通运输、农业农村、市场监管、邮政管理等有关部门按照各自职责，做好林木种子相关工作。
职责分工事项
-/
def check_87c33af3c91a_4 : Rule := ⟨.allocated, "发展改革、科技、公安、财政、自然资源、生态环境、交通运输、农业农村、市场监管、邮政管理等有关部门", "做好林木种子相关工作"⟩
theorem rule_87c33af3c91a_4 (x : Record) :
    assess check_87c33af3c91a_4 x = .missing ↔
      x.inScope check_87c33af3c91a_4.office check_87c33af3c91a_4.matter = .yes ∧
      allocation check_87c33af3c91a_4 x = .yes ∧ x.performed check_87c33af3c91a_4.office check_87c33af3c91a_4.matter = .no :=
  missing_iff _ _
example : tests check_87c33af3c91a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第五条（节选）　其他有关行政主管部门应当在各自职责范围内做好本部门、本行业的标准化管理工作。
职责分工事项
-/
def check_69bcf05b0150_5 : Rule := ⟨.allocated, "其他有关行政主管部门", "做好本部门、本行业的标准化管理工作"⟩
theorem rule_69bcf05b0150_5 (x : Record) :
    assess check_69bcf05b0150_5 x = .missing ↔
      x.inScope check_69bcf05b0150_5.office check_69bcf05b0150_5.matter = .yes ∧
      allocation check_69bcf05b0150_5 x = .yes ∧ x.performed check_69bcf05b0150_5.office check_69bcf05b0150_5.matter = .no :=
  missing_iff _ _
example : tests check_69bcf05b0150_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第五条（节选）　县级以上地方人民政府林业草原主管部门负责本行政区域内森林公园的管理工作。
直接负责事项
-/
def check_ff6dbec764d2_5 : Rule := ⟨.direct, "县级以上地方人民政府林业草原主管部门", "本行政区域内森林公园的管理工作"⟩
theorem rule_ff6dbec764d2_5 (x : Record) :
    assess check_ff6dbec764d2_5 x = .missing ↔
      x.inScope check_ff6dbec764d2_5.office check_ff6dbec764d2_5.matter = .yes ∧
      allocation check_ff6dbec764d2_5 x = .yes ∧ x.performed check_ff6dbec764d2_5.office check_ff6dbec764d2_5.matter = .no :=
  missing_iff _ _
example : tests check_ff6dbec764d2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十四条（节选）　县级以上地方各级气象主管机构负责气象灾害监测信息的共享工作；
直接负责事项
-/
def check_4be96bf117c6_34 : Rule := ⟨.direct, "县级以上地方各级气象主管机构", "气象灾害监测信息的共享工作"⟩
theorem rule_4be96bf117c6_34 (x : Record) :
    assess check_4be96bf117c6_34 x = .missing ↔
      x.inScope check_4be96bf117c6_34.office check_4be96bf117c6_34.matter = .yes ∧
      allocation check_4be96bf117c6_34 x = .yes ∧ x.performed check_4be96bf117c6_34.office check_4be96bf117c6_34.matter = .no :=
  missing_iff _ _
example : tests check_4be96bf117c6_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第五条（节选）　县级以上人民政府交通行政主管部门设置的航务海事管理机构负责对本行政区域内的通航水域实施水上交通安全监督管理。
直接负责事项
-/
def check_034771c40f9d_5 : Rule := ⟨.direct, "县级以上人民政府交通行政主管部门设置的航务海事管理机构", "对本行政区域内的通航水域实施水上交通安全监督管理"⟩
theorem rule_034771c40f9d_5 (x : Record) :
    assess check_034771c40f9d_5 x = .missing ↔
      x.inScope check_034771c40f9d_5.office check_034771c40f9d_5.matter = .yes ∧
      allocation check_034771c40f9d_5 x = .yes ∧ x.performed check_034771c40f9d_5.office check_034771c40f9d_5.matter = .no :=
  missing_iff _ _
example : tests check_034771c40f9d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第四条（节选）　县级以上地方人民政府发展改革、经信、财政、自然资源、生态环境、交通运输、应急等部门在各自职责范围内配合做好有关工作。
职责分工事项
-/
def check_4a58e0a5b1a2_4 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、经信、财政、自然资源、生态环境、交通运输、应急等部门", "配合做好有关工作"⟩
theorem rule_4a58e0a5b1a2_4 (x : Record) :
    assess check_4a58e0a5b1a2_4 x = .missing ↔
      x.inScope check_4a58e0a5b1a2_4.office check_4a58e0a5b1a2_4.matter = .yes ∧
      allocation check_4a58e0a5b1a2_4 x = .yes ∧ x.performed check_4a58e0a5b1a2_4.office check_4a58e0a5b1a2_4.matter = .no :=
  missing_iff _ _
example : tests check_4a58e0a5b1a2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_7debec27dd99_4 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_7debec27dd99_4 (x : Record) :
    assess check_7debec27dd99_4 x = .missing ↔
      x.inScope check_7debec27dd99_4.office check_7debec27dd99_4.matter = .yes ∧
      allocation check_7debec27dd99_4 x = .yes ∧ x.performed check_7debec27dd99_4.office check_7debec27dd99_4.matter = .no :=
  missing_iff _ _
example : tests check_7debec27dd99_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第四条（节选）　县级以上地方人民政府测绘地理信息主管部门负责本行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_1e26ca2df728_4 : Rule := ⟨.direct, "县级以上地方人民政府测绘地理信息主管部门", "本行政区域内测绘工作的统一监督管理"⟩
theorem rule_1e26ca2df728_4 (x : Record) :
    assess check_1e26ca2df728_4 x = .missing ↔
      x.inScope check_1e26ca2df728_4.office check_1e26ca2df728_4.matter = .yes ∧
      allocation check_1e26ca2df728_4 x = .yes ∧ x.performed check_1e26ca2df728_4.office check_1e26ca2df728_4.matter = .no :=
  missing_iff _ _
example : tests check_1e26ca2df728_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五条（节选）　各级行政机关、司法机关应当根据各自职责，依法保障消费者合法权益不受侵害。
职责分工事项
-/
def check_4ba3cd5029e6_5 : Rule := ⟨.allocated, "各级行政机关、司法机关", "依法保障消费者合法权益不受侵害"⟩
theorem rule_4ba3cd5029e6_5 (x : Record) :
    assess check_4ba3cd5029e6_5 x = .missing ↔
      x.inScope check_4ba3cd5029e6_5.office check_4ba3cd5029e6_5.matter = .yes ∧
      allocation check_4ba3cd5029e6_5 x = .yes ∧ x.performed check_4ba3cd5029e6_5.office check_4ba3cd5029e6_5.matter = .no :=
  missing_iff _ _
example : tests check_4ba3cd5029e6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第五条（节选）　县级以上地方人民政府自然资源主管部门负责本行政区域内湿地资源调查评价、湿地资源权属登记等工作。
直接负责事项
-/
def check_885e8e373a45_5 : Rule := ⟨.direct, "县级以上地方人民政府自然资源主管部门", "本行政区域内湿地资源调查评价、湿地资源权属登记等工作"⟩
theorem rule_885e8e373a45_5 (x : Record) :
    assess check_885e8e373a45_5 x = .missing ↔
      x.inScope check_885e8e373a45_5.office check_885e8e373a45_5.matter = .yes ∧
      allocation check_885e8e373a45_5 x = .yes ∧ x.performed check_885e8e373a45_5.office check_885e8e373a45_5.matter = .no :=
  missing_iff _ _
example : tests check_885e8e373a45_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第三十七条（节选）　县（市、区）人民政府林业草原主管部门负责组织开展泥炭沼泽湿地管护巡护工作。
直接负责事项
-/
def check_885e8e373a45_37 : Rule := ⟨.direct, "县（市、区）人民政府林业草原主管部门", "组织开展泥炭沼泽湿地管护巡护工作"⟩
theorem rule_885e8e373a45_37 (x : Record) :
    assess check_885e8e373a45_37 x = .missing ↔
      x.inScope check_885e8e373a45_37.office check_885e8e373a45_37.matter = .yes ∧
      allocation check_885e8e373a45_37 x = .yes ∧ x.performed check_885e8e373a45_37.office check_885e8e373a45_37.matter = .no :=
  missing_iff _ _
example : tests check_885e8e373a45_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六条（节选）　省人民政府住房城乡建设主管部门负责全省燃气管理工作。
直接负责事项
-/
def check_ce5c5d4d2554_6 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省燃气管理工作"⟩
theorem rule_ce5c5d4d2554_6 (x : Record) :
    assess check_ce5c5d4d2554_6 x = .missing ↔
      x.inScope check_ce5c5d4d2554_6.office check_ce5c5d4d2554_6.matter = .yes ∧
      allocation check_ce5c5d4d2554_6 x = .yes ∧ x.performed check_ce5c5d4d2554_6.office check_ce5c5d4d2554_6.matter = .no :=
  missing_iff _ _
example : tests check_ce5c5d4d2554_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门按照各自职责，共同做好爱国卫生与健康促进相关工作。
职责分工事项
-/
def check_8e0aa98900ac_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "共同做好爱国卫生与健康促进相关工作"⟩
theorem rule_8e0aa98900ac_5 (x : Record) :
    assess check_8e0aa98900ac_5 x = .missing ↔
      x.inScope check_8e0aa98900ac_5.office check_8e0aa98900ac_5.matter = .yes ∧
      allocation check_8e0aa98900ac_5 x = .yes ∧ x.performed check_8e0aa98900ac_5.office check_8e0aa98900ac_5.matter = .no :=
  missing_iff _ _
example : tests check_8e0aa98900ac_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第七条（节选）　各行业主管部门负责督促和指导本行业、本领域有关单位和个人开展爱国卫生与健康促进工作。
直接负责事项
-/
def check_8e0aa98900ac_7 : Rule := ⟨.direct, "各行业主管部门", "督促和指导本行业、本领域有关单位和个人开展爱国卫生与健康促进工作"⟩
theorem rule_8e0aa98900ac_7 (x : Record) :
    assess check_8e0aa98900ac_7 x = .missing ↔
      x.inScope check_8e0aa98900ac_7.office check_8e0aa98900ac_7.matter = .yes ∧
      allocation check_8e0aa98900ac_7 x = .yes ∧ x.performed check_8e0aa98900ac_7.office check_8e0aa98900ac_7.matter = .no :=
  missing_iff _ _
example : tests check_8e0aa98900ac_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六条（节选）　县级以上地方人民政府发展改革、经济和信息化、公安、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急、市场监管等有关部门按照各自职责做好物业管理活动的相关监督管理工作。
职责分工事项
-/
def check_c3961b007c34_6 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、经济和信息化、公安、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急、市场监管等有关部门", "做好物业管理活动的相关监督管理工作"⟩
theorem rule_c3961b007c34_6 (x : Record) :
    assess check_c3961b007c34_6 x = .missing ↔
      x.inScope check_c3961b007c34_6.office check_c3961b007c34_6.matter = .yes ∧
      allocation check_c3961b007c34_6 x = .yes ∧ x.performed check_c3961b007c34_6.office check_c3961b007c34_6.matter = .no :=
  missing_iff _ _
example : tests check_c3961b007c34_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第五条（节选）　省人民政府负责现代农业园区建设管理的统筹协调、政策支持。
直接负责事项
-/
def check_2bb447e90871_5 : Rule := ⟨.direct, "省人民政府", "现代农业园区建设管理的统筹协调、政策支持"⟩
theorem rule_2bb447e90871_5 (x : Record) :
    assess check_2bb447e90871_5 x = .missing ↔
      x.inScope check_2bb447e90871_5.office check_2bb447e90871_5.matter = .yes ∧
      allocation check_2bb447e90871_5 x = .yes ∧ x.performed check_2bb447e90871_5.office check_2bb447e90871_5.matter = .no :=
  missing_iff _ _
example : tests check_2bb447e90871_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第六条（节选）　其他有关部门按照各自职责做好相关管理和服务工作。
职责分工事项
-/
def check_2bb447e90871_6 : Rule := ⟨.allocated, "其他有关部门", "做好相关管理和服务工作"⟩
theorem rule_2bb447e90871_6 (x : Record) :
    assess check_2bb447e90871_6 x = .missing ↔
      x.inScope check_2bb447e90871_6.office check_2bb447e90871_6.matter = .yes ∧
      allocation check_2bb447e90871_6 x = .yes ∧ x.performed check_2bb447e90871_6.office check_2bb447e90871_6.matter = .no :=
  missing_iff _ _
example : tests check_2bb447e90871_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四条（节选）　省电信管理机构负责全省电信设施规划建设和管理保护的组织协调、监督检查工作。
直接负责事项
-/
def check_6a83c535926b_4 : Rule := ⟨.direct, "省电信管理机构", "全省电信设施规划建设和管理保护的组织协调、监督检查工作"⟩
theorem rule_6a83c535926b_4 (x : Record) :
    assess check_6a83c535926b_4 x = .missing ↔
      x.inScope check_6a83c535926b_4.office check_6a83c535926b_4.matter = .yes ∧
      allocation check_6a83c535926b_4 x = .yes ∧ x.performed check_6a83c535926b_4.office check_6a83c535926b_4.matter = .no :=
  missing_iff _ _
example : tests check_6a83c535926b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第五条（节选）　县级以上地方人民政府公安、国土资源、林业、城乡规划建设、交通运输、能源等有关部门按照各自职责，做好电力设施保护和供用电秩序维护有关工作。
职责分工事项
-/
def check_3d0f2a230e2c_5 : Rule := ⟨.allocated, "县级以上地方人民政府公安、国土资源、林业、城乡规划建设、交通运输、能源等有关部门", "做好电力设施保护和供用电秩序维护有关工作"⟩
theorem rule_3d0f2a230e2c_5 (x : Record) :
    assess check_3d0f2a230e2c_5 x = .missing ↔
      x.inScope check_3d0f2a230e2c_5.office check_3d0f2a230e2c_5.matter = .yes ∧
      allocation check_3d0f2a230e2c_5 x = .yes ∧ x.performed check_3d0f2a230e2c_5.office check_3d0f2a230e2c_5.matter = .no :=
  missing_iff _ _
example : tests check_3d0f2a230e2c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十七条（节选）　县级以上地方人民政府公安机关负责依法查处破坏电力设施、哄抢或者盗窃电力设施器材、窃电案件。
直接负责事项
-/
def check_3d0f2a230e2c_47 : Rule := ⟨.direct, "县级以上地方人民政府公安机关", "依法查处破坏电力设施、哄抢或者盗窃电力设施器材、窃电案件"⟩
theorem rule_3d0f2a230e2c_47 (x : Record) :
    assess check_3d0f2a230e2c_47 x = .missing ↔
      x.inScope check_3d0f2a230e2c_47.office check_3d0f2a230e2c_47.matter = .yes ∧
      allocation check_3d0f2a230e2c_47 x = .yes ∧ x.performed check_3d0f2a230e2c_47.office check_3d0f2a230e2c_47.matter = .no :=
  missing_iff _ _
example : tests check_3d0f2a230e2c_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第四十六条（节选）　县级以上地方人民政府住房城乡建设、交通运输、水行政等有关部门应当按照各自职责，对新建、改建、扩建建设项目中电梯的配置、设计和电梯机房、井道、底坑、通道等工程质量进行监督管理。
职责分工事项
-/
def check_435a94e3f23a_46 : Rule := ⟨.allocated, "县级以上地方人民政府住房城乡建设、交通运输、水行政等有关部门", "对新建、改建、扩建建设项目中电梯的配置、设计和电梯机房、井道、底坑、通道等工程质量进行监督管理"⟩
theorem rule_435a94e3f23a_46 (x : Record) :
    assess check_435a94e3f23a_46 x = .missing ↔
      x.inScope check_435a94e3f23a_46.office check_435a94e3f23a_46.matter = .yes ∧
      allocation check_435a94e3f23a_46 x = .yes ∧ x.performed check_435a94e3f23a_46.office check_435a94e3f23a_46.matter = .no :=
  missing_iff _ _
example : tests check_435a94e3f23a_46 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第三条（节选）　县级以上地方人民政府市场监管部门负责本行政区域内食盐质量安全监督管理工作。
直接负责事项
-/
def check_1e9cd5f54d14_3 : Rule := ⟨.direct, "县级以上地方人民政府市场监管部门", "本行政区域内食盐质量安全监督管理工作"⟩
theorem rule_1e9cd5f54d14_3 (x : Record) :
    assess check_1e9cd5f54d14_3 x = .missing ↔
      x.inScope check_1e9cd5f54d14_3.office check_1e9cd5f54d14_3.matter = .yes ∧
      allocation check_1e9cd5f54d14_3 x = .yes ∧ x.performed check_1e9cd5f54d14_3.office check_1e9cd5f54d14_3.matter = .no :=
  missing_iff _ _
example : tests check_1e9cd5f54d14_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第五条（节选）　县级以上地方著作权主管部门负责著作权的保护和促进工作。
直接负责事项
-/
def check_679f42f8e08b_5 : Rule := ⟨.direct, "县级以上地方著作权主管部门", "著作权的保护和促进工作"⟩
theorem rule_679f42f8e08b_5 (x : Record) :
    assess check_679f42f8e08b_5 x = .missing ↔
      x.inScope check_679f42f8e08b_5.office check_679f42f8e08b_5.matter = .yes ∧
      allocation check_679f42f8e08b_5 x = .yes ∧ x.performed check_679f42f8e08b_5.office check_679f42f8e08b_5.matter = .no :=
  missing_iff _ _
example : tests check_679f42f8e08b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十七条（节选）　省矿产储量审批机构负责审批供矿山建设使用的一般大型、中型、小型矿床矿产储量勘查报告。
直接负责事项
-/
def check_0f49f4e0d995_17 : Rule := ⟨.direct, "省矿产储量审批机构", "审批供矿山建设使用的一般大型、中型、小型矿床矿产储量勘查报告"⟩
theorem rule_0f49f4e0d995_17 (x : Record) :
    assess check_0f49f4e0d995_17 x = .missing ↔
      x.inScope check_0f49f4e0d995_17.office check_0f49f4e0d995_17.matter = .yes ∧
      allocation check_0f49f4e0d995_17 x = .yes ∧ x.performed check_0f49f4e0d995_17.office check_0f49f4e0d995_17.matter = .no :=
  missing_iff _ _
example : tests check_0f49f4e0d995_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第六条（节选）　市（州）、县（市、区）人民政府发展改革部门负责指导、协调、监督、管理本行政区域内社会信用体系建设工作。
直接负责事项
-/
def check_cce8bf4aba01_6 : Rule := ⟨.direct, "市（州）、县（市、区）人民政府发展改革部门", "指导、协调、监督、管理本行政区域内社会信用体系建设工作"⟩
theorem rule_cce8bf4aba01_6 (x : Record) :
    assess check_cce8bf4aba01_6 x = .missing ↔
      x.inScope check_cce8bf4aba01_6.office check_cce8bf4aba01_6.matter = .yes ∧
      allocation check_cce8bf4aba01_6 x = .yes ∧ x.performed check_cce8bf4aba01_6.office check_cce8bf4aba01_6.matter = .no :=
  missing_iff _ _
example : tests check_cce8bf4aba01_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第五条（节选）　禁毒委员会办公室负责禁毒委员会的日常工作。
直接负责事项
-/
def check_7458e3c7f8a3_5 : Rule := ⟨.direct, "禁毒委员会办公室", "禁毒委员会的日常工作"⟩
theorem rule_7458e3c7f8a3_5 (x : Record) :
    assess check_7458e3c7f8a3_5 x = .missing ↔
      x.inScope check_7458e3c7f8a3_5.office check_7458e3c7f8a3_5.matter = .yes ∧
      allocation check_7458e3c7f8a3_5 x = .yes ∧ x.performed check_7458e3c7f8a3_5.office check_7458e3c7f8a3_5.matter = .no :=
  missing_iff _ _
example : tests check_7458e3c7f8a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五条（节选）　省人民政府科学技术行政部门负责全省科学技术进步工作的统筹管理、组织协调、服务保障和监督实施。
直接负责事项
-/
def check_f741a7a60715_5 : Rule := ⟨.direct, "省人民政府科学技术行政部门", "全省科学技术进步工作的统筹管理、组织协调、服务保障和监督实施"⟩
theorem rule_f741a7a60715_5 (x : Record) :
    assess check_f741a7a60715_5 x = .missing ↔
      x.inScope check_f741a7a60715_5.office check_f741a7a60715_5.matter = .yes ∧
      allocation check_f741a7a60715_5 x = .yes ∧ x.performed check_f741a7a60715_5.office check_f741a7a60715_5.matter = .no :=
  missing_iff _ _
example : tests check_f741a7a60715_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第六条（节选）　县级以上地方人民政府发展改革、教育、公安、民政、司法行政、财政、人力资源社会保障、市场监督管理、医疗保障等部门在各自职责范围内负责有关精神卫生工作。
职责分工事项
-/
def check_04f118b6afa8_6 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、教育、公安、民政、司法行政、财政、人力资源社会保障、市场监督管理、医疗保障等部门", "负责有关精神卫生工作"⟩
theorem rule_04f118b6afa8_6 (x : Record) :
    assess check_04f118b6afa8_6 x = .missing ↔
      x.inScope check_04f118b6afa8_6.office check_04f118b6afa8_6.matter = .yes ∧
      allocation check_04f118b6afa8_6 x = .yes ∧ x.performed check_04f118b6afa8_6.office check_04f118b6afa8_6.matter = .no :=
  missing_iff _ _
example : tests check_04f118b6afa8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第六条（节选）　县级以上地方人民政府文化和旅游、退役军人事务、住房城乡建设、自然资源、文物等主管部门按照各自职责，负责红色资源保护传承的具体工作。
职责分工事项
-/
def check_0896c3aaf8a9_6 : Rule := ⟨.allocated, "县级以上地方人民政府文化和旅游、退役军人事务、住房城乡建设、自然资源、文物等主管部门", "负责红色资源保护传承的具体工作"⟩
theorem rule_0896c3aaf8a9_6 (x : Record) :
    assess check_0896c3aaf8a9_6 x = .missing ↔
      x.inScope check_0896c3aaf8a9_6.office check_0896c3aaf8a9_6.matter = .yes ∧
      allocation check_0896c3aaf8a9_6 x = .yes ∧ x.performed check_0896c3aaf8a9_6.office check_0896c3aaf8a9_6.matter = .no :=
  missing_iff _ _
example : tests check_0896c3aaf8a9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第七条（节选）　县级以上环境保护行政主管部门负责本行政区域内自然保护区的综合管理。
直接负责事项
-/
def check_b90efb018fd0_7 : Rule := ⟨.direct, "县级以上环境保护行政主管部门", "本行政区域内自然保护区的综合管理"⟩
theorem rule_b90efb018fd0_7 (x : Record) :
    assess check_b90efb018fd0_7 x = .missing ↔
      x.inScope check_b90efb018fd0_7.office check_b90efb018fd0_7.matter = .yes ∧
      allocation check_b90efb018fd0_7 x = .yes ∧ x.performed check_b90efb018fd0_7.office check_b90efb018fd0_7.matter = .no :=
  missing_iff _ _
example : tests check_b90efb018fd0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三条（节选）　县级以上地方人民政府计量行政部门负责对本行政区域内的计量工作进行监督管理。
直接负责事项
-/
def check_1cb93e0d50bb_3 : Rule := ⟨.direct, "县级以上地方人民政府计量行政部门", "对本行政区域内的计量工作进行监督管理"⟩
theorem rule_1cb93e0d50bb_3 (x : Record) :
    assess check_1cb93e0d50bb_3 x = .missing ↔
      x.inScope check_1cb93e0d50bb_3.office check_1cb93e0d50bb_3.matter = .yes ∧
      allocation check_1cb93e0d50bb_3 x = .yes ∧ x.performed check_1cb93e0d50bb_3.office check_1cb93e0d50bb_3.matter = .no :=
  missing_iff _ _
example : tests check_1cb93e0d50bb_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第八条（节选）　自然资源、住房城乡建设等有关资产评估行政管理部门按照各自职责，对本行政区域内的资产评估行业进行监督管理。
职责分工事项
-/
def check_5fe52c96f18d_8 : Rule := ⟨.allocated, "自然资源、住房城乡建设等有关资产评估行政管理部门", "对本行政区域内的资产评估行业进行监督管理"⟩
theorem rule_5fe52c96f18d_8 (x : Record) :
    assess check_5fe52c96f18d_8 x = .missing ↔
      x.inScope check_5fe52c96f18d_8.office check_5fe52c96f18d_8.matter = .yes ∧
      allocation check_5fe52c96f18d_8 x = .yes ∧ x.performed check_5fe52c96f18d_8.office check_5fe52c96f18d_8.matter = .no :=
  missing_iff _ _
example : tests check_5fe52c96f18d_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第六条（节选）　县级以上道路运输管理机构负责具体实施道路运输管理工作。
直接负责事项
-/
def check_64d4165d6897_6 : Rule := ⟨.direct, "县级以上道路运输管理机构", "具体实施道路运输管理工作"⟩
theorem rule_64d4165d6897_6 (x : Record) :
    assess check_64d4165d6897_6 x = .missing ↔
      x.inScope check_64d4165d6897_6.office check_64d4165d6897_6.matter = .yes ∧
      allocation check_64d4165d6897_6 x = .yes ∧ x.performed check_64d4165d6897_6.office check_64d4165d6897_6.matter = .no :=
  missing_iff _ _
example : tests check_64d4165d6897_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第五条（节选）　县级以上地方人民政府食品安全监督管理部门负责酒类生产经营的监督管理工作。
直接负责事项
-/
def check_c970b2b2d406_5 : Rule := ⟨.direct, "县级以上地方人民政府食品安全监督管理部门", "酒类生产经营的监督管理工作"⟩
theorem rule_c970b2b2d406_5 (x : Record) :
    assess check_c970b2b2d406_5 x = .missing ↔
      x.inScope check_c970b2b2d406_5.office check_c970b2b2d406_5.matter = .yes ∧
      allocation check_c970b2b2d406_5 x = .yes ∧ x.performed check_c970b2b2d406_5.office check_c970b2b2d406_5.matter = .no :=
  missing_iff _ _
example : tests check_c970b2b2d406_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第四条（节选）　省人民政府林业草原、农业农村主管部门在各自职责范围内分别主管全省野生植物保护和监督管理工作。
职责分工事项
-/
def check_8672e15a2269_4 : Rule := ⟨.allocated, "省人民政府林业草原、农业农村主管部门", "分别主管全省野生植物保护和监督管理工作"⟩
theorem rule_8672e15a2269_4 (x : Record) :
    assess check_8672e15a2269_4 x = .missing ↔
      x.inScope check_8672e15a2269_4.office check_8672e15a2269_4.matter = .yes ∧
      allocation check_8672e15a2269_4 x = .yes ∧ x.performed check_8672e15a2269_4.office check_8672e15a2269_4.matter = .no :=
  missing_iff _ _
example : tests check_8672e15a2269_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第五条（节选）　阆中市人民政府负责阆中古城保护工作。
直接负责事项
-/
def check_0ee331bcb530_5 : Rule := ⟨.direct, "阆中市人民政府", "阆中古城保护工作"⟩
theorem rule_0ee331bcb530_5 (x : Record) :
    assess check_0ee331bcb530_5 x = .missing ↔
      x.inScope check_0ee331bcb530_5.office check_0ee331bcb530_5.matter = .yes ∧
      allocation check_0ee331bcb530_5 x = .yes ∧ x.performed check_0ee331bcb530_5.office check_0ee331bcb530_5.matter = .no :=
  missing_iff _ _
example : tests check_0ee331bcb530_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第七条（节选）　县（市、区）人民政府应急管理、自然资源、水行政等部门应当按照各自职责，指导乡（镇）人民政府、街道办事处、村（居）民委员会以及相关单位细化避险转移措施。
职责分工事项
-/
def check_56826fc4c561_7 : Rule := ⟨.allocated, "县（市、区）人民政府应急管理、自然资源、水行政等部门", "指导乡（镇）人民政府、街道办事处、村（居）民委员会以及相关单位细化避险转移措施"⟩
theorem rule_56826fc4c561_7 (x : Record) :
    assess check_56826fc4c561_7 x = .missing ↔
      x.inScope check_56826fc4c561_7.office check_56826fc4c561_7.matter = .yes ∧
      allocation check_56826fc4c561_7 x = .yes ∧ x.performed check_56826fc4c561_7.office check_56826fc4c561_7.matter = .no :=
  missing_iff _ _
example : tests check_56826fc4c561_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十条（节选）　省防震减灾工作主管部门负责监测信息共享的管理与服务。
直接负责事项
-/
def check_e6dde9287e30_20 : Rule := ⟨.direct, "省防震减灾工作主管部门", "监测信息共享的管理与服务"⟩
theorem rule_e6dde9287e30_20 (x : Record) :
    assess check_e6dde9287e30_20 x = .missing ↔
      x.inScope check_e6dde9287e30_20.office check_e6dde9287e30_20.matter = .yes ∧
      allocation check_e6dde9287e30_20 x = .yes ∧ x.performed check_e6dde9287e30_20.office check_e6dde9287e30_20.matter = .no :=
  missing_iff _ _
example : tests check_e6dde9287e30_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三十条（节选）　县级以上地方人民政府防震减灾工作主管部门或者机构负责本行政区域内抗震设防要求的监督管理工作。
直接负责事项
-/
def check_e6dde9287e30_30 : Rule := ⟨.direct, "县级以上地方人民政府防震减灾工作主管部门或者机构", "本行政区域内抗震设防要求的监督管理工作"⟩
theorem rule_e6dde9287e30_30 (x : Record) :
    assess check_e6dde9287e30_30 x = .missing ↔
      x.inScope check_e6dde9287e30_30.office check_e6dde9287e30_30.matter = .yes ∧
      allocation check_e6dde9287e30_30 x = .yes ∧ x.performed check_e6dde9287e30_30.office check_e6dde9287e30_30.matter = .no :=
  missing_iff _ _
example : tests check_e6dde9287e30_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十六条（节选）　省防震减灾工作主管部门负责会同有关部门对各类救援队伍的地震灾害紧急救援能力进行测评。
直接负责事项
-/
def check_e6dde9287e30_46 : Rule := ⟨.direct, "省防震减灾工作主管部门", "会同有关部门对各类救援队伍的地震灾害紧急救援能力进行测评"⟩
theorem rule_e6dde9287e30_46 (x : Record) :
    assess check_e6dde9287e30_46 x = .missing ↔
      x.inScope check_e6dde9287e30_46.office check_e6dde9287e30_46.matter = .yes ∧
      allocation check_e6dde9287e30_46 x = .yes ∧ x.performed check_e6dde9287e30_46.office check_e6dde9287e30_46.matter = .no :=
  missing_iff _ _
example : tests check_e6dde9287e30_46 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第七条（节选）　县级以上地方人民政府文化主管部门负责本行政区域内的非物质文化遗产保护、保存工作。
直接负责事项
-/
def check_250e377c926c_7 : Rule := ⟨.direct, "县级以上地方人民政府文化主管部门", "本行政区域内的非物质文化遗产保护、保存工作"⟩
theorem rule_250e377c926c_7 (x : Record) :
    assess check_250e377c926c_7 x = .missing ↔
      x.inScope check_250e377c926c_7.office check_250e377c926c_7.matter = .yes ∧
      allocation check_250e377c926c_7 x = .yes ∧ x.performed check_250e377c926c_7.office check_250e377c926c_7.matter = .no :=
  missing_iff _ _
example : tests check_250e377c926c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第五条（节选）　省人民政府林业草原主管部门负责全省风景名胜区的监督管理工作；
直接负责事项
-/
def check_176ca4b79cef_5 : Rule := ⟨.direct, "省人民政府林业草原主管部门", "全省风景名胜区的监督管理工作"⟩
theorem rule_176ca4b79cef_5 (x : Record) :
    assess check_176ca4b79cef_5 x = .missing ↔
      x.inScope check_176ca4b79cef_5.office check_176ca4b79cef_5.matter = .yes ∧
      allocation check_176ca4b79cef_5 x = .yes ∧ x.performed check_176ca4b79cef_5.office check_176ca4b79cef_5.matter = .no :=
  missing_iff _ _
example : tests check_176ca4b79cef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三十条（节选）　县级以上地方人民政府林业草原主管部门负责饮用水水源保护区的水源涵养林及相关植被保护的监督管理。
直接负责事项
-/
def check_9a7ad601dfb4_30 : Rule := ⟨.direct, "县级以上地方人民政府林业草原主管部门", "饮用水水源保护区的水源涵养林及相关植被保护的监督管理"⟩
theorem rule_9a7ad601dfb4_30 (x : Record) :
    assess check_9a7ad601dfb4_30 x = .missing ↔
      x.inScope check_9a7ad601dfb4_30.office check_9a7ad601dfb4_30.matter = .yes ∧
      allocation check_9a7ad601dfb4_30 x = .yes ∧ x.performed check_9a7ad601dfb4_30.office check_9a7ad601dfb4_30.matter = .no :=
  missing_iff _ _
example : tests check_9a7ad601dfb4_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第五条（节选）　县级以上地方人民政府发展改革、财政、自然资源、生态环境、交通运输、水行政、文化和旅游、审计、市场监管、林业草原等主管部门按照各自职责，共同做好高标准农田有关工作。
职责分工事项
-/
def check_fb28649ae4bb_5 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、财政、自然资源、生态环境、交通运输、水行政、文化和旅游、审计、市场监管、林业草原等主管部门", "共同做好高标准农田有关工作"⟩
theorem rule_fb28649ae4bb_5 (x : Record) :
    assess check_fb28649ae4bb_5 x = .missing ↔
      x.inScope check_fb28649ae4bb_5.office check_fb28649ae4bb_5.matter = .yes ∧
      allocation check_fb28649ae4bb_5 x = .yes ∧ x.performed check_fb28649ae4bb_5.office check_fb28649ae4bb_5.matter = .no :=
  missing_iff _ _
example : tests check_fb28649ae4bb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四条（节选）　省人民政府、成都市人民政府有关部门按照各自职责，支持和推进示范区的建设和发展。
职责分工事项
-/
def check_98d30541d00d_4 : Rule := ⟨.allocated, "省人民政府、成都市人民政府有关部门", "支持和推进示范区的建设和发展"⟩
theorem rule_98d30541d00d_4 (x : Record) :
    assess check_98d30541d00d_4 x = .missing ↔
      x.inScope check_98d30541d00d_4.office check_98d30541d00d_4.matter = .yes ∧
      allocation check_98d30541d00d_4 x = .yes ∧ x.performed check_98d30541d00d_4.office check_98d30541d00d_4.matter = .no :=
  missing_iff _ _
example : tests check_98d30541d00d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
