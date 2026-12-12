import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第六条（节选）　市、县（市、区）人民政府城市管理部门负责路外公共停车设施使用的监督管理和停车秩序管理工作。
直接负责事项
-/
def check_7701f799edc0_6 : Rule := ⟨.direct, "市、县（市、区）人民政府城市管理部门", "路外公共停车设施使用的监督管理和停车秩序管理工作"⟩
theorem rule_7701f799edc0_6 (x : Record) :
    assess check_7701f799edc0_6 x = .missing ↔
      x.inScope check_7701f799edc0_6.office check_7701f799edc0_6.matter = .yes ∧
      allocation check_7701f799edc0_6 x = .yes ∧ x.performed check_7701f799edc0_6.office check_7701f799edc0_6.matter = .no :=
  missing_iff _ _
example : tests check_7701f799edc0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第七条（节选）　发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、城市管理等部门应当按照各自职责，做好古码头保护利用工作。
职责分工事项
-/
def check_1956de628438_7 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、城市管理等部门", "做好古码头保护利用工作"⟩
theorem rule_1956de628438_7 (x : Record) :
    assess check_1956de628438_7 x = .missing ↔
      x.inScope check_1956de628438_7.office check_1956de628438_7.matter = .yes ∧
      allocation check_1956de628438_7 x = .yes ∧ x.performed check_1956de628438_7.office check_1956de628438_7.matter = .no :=
  missing_iff _ _
example : tests check_1956de628438_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第五条（节选）　市、县(市、区)城市市容和环境卫生行政主管部门负责本辖区内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_cb7414ef6d48_5 : Rule := ⟨.direct, "市、县(市、区)城市市容和环境卫生行政主管部门", "本辖区内的城市市容和环境卫生管理工作"⟩
theorem rule_cb7414ef6d48_5 (x : Record) :
    assess check_cb7414ef6d48_5 x = .missing ↔
      x.inScope check_cb7414ef6d48_5.office check_cb7414ef6d48_5.matter = .yes ∧
      allocation check_cb7414ef6d48_5 x = .yes ∧ x.performed check_cb7414ef6d48_5.office check_cb7414ef6d48_5.matter = .no :=
  missing_iff _ _
example : tests check_cb7414ef6d48_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第六条（节选）　市文物行政部门负责对金田起义遗址保护工作的指导、协调、监督。
直接负责事项
-/
def check_39860db91a69_6 : Rule := ⟨.direct, "市文物行政部门", "对金田起义遗址保护工作的指导、协调、监督"⟩
theorem rule_39860db91a69_6 (x : Record) :
    assess check_39860db91a69_6 x = .missing ↔
      x.inScope check_39860db91a69_6.office check_39860db91a69_6.matter = .yes ∧
      allocation check_39860db91a69_6 x = .yes ∧ x.performed check_39860db91a69_6.office check_39860db91a69_6.matter = .no :=
  missing_iff _ _
example : tests check_39860db91a69_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第五条（节选）　市、县园林行政主管部门负责组织、协调生态园规划、建设、保护和管理等工作。
直接负责事项
-/
def check_75bb43cd6416_5 : Rule := ⟨.direct, "市、县园林行政主管部门", "组织、协调生态园规划、建设、保护和管理等工作"⟩
theorem rule_75bb43cd6416_5 (x : Record) :
    assess check_75bb43cd6416_5 x = .missing ↔
      x.inScope check_75bb43cd6416_5.office check_75bb43cd6416_5.matter = .yes ∧
      allocation check_75bb43cd6416_5 x = .yes ∧ x.performed check_75bb43cd6416_5.office check_75bb43cd6416_5.matter = .no :=
  missing_iff _ _
example : tests check_75bb43cd6416_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第四条（节选）　市、县（市、区）城市市容和环境卫生行政主管部门负责本辖区内户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_25818a237a10_4 : Rule := ⟨.direct, "市、县（市、区）城市市容和环境卫生行政主管部门", "本辖区内户外广告和招牌设置的监督管理工作"⟩
theorem rule_25818a237a10_4 (x : Record) :
    assess check_25818a237a10_4 x = .missing ↔
      x.inScope check_25818a237a10_4.office check_25818a237a10_4.matter = .yes ∧
      allocation check_25818a237a10_4 x = .yes ∧ x.performed check_25818a237a10_4.office check_25818a237a10_4.matter = .no :=
  missing_iff _ _
example : tests check_25818a237a10_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文节选
第五条（节选）　应急管理、生态环境、住房和城乡建设、城市管理监督、民政、教育、市场监督管理、气象等主管部门应当按照各自职责，做好烟花爆竹燃放管理的相关工作。
职责分工事项
-/
def check_40c5c9fb2cc4_5 : Rule := ⟨.allocated, "应急管理、生态环境、住房和城乡建设、城市管理监督、民政、教育、市场监督管理、气象等主管部门", "做好烟花爆竹燃放管理的相关工作"⟩
theorem rule_40c5c9fb2cc4_5 (x : Record) :
    assess check_40c5c9fb2cc4_5 x = .missing ↔
      x.inScope check_40c5c9fb2cc4_5.office check_40c5c9fb2cc4_5.matter = .yes ∧
      allocation check_40c5c9fb2cc4_5 x = .yes ∧ x.performed check_40c5c9fb2cc4_5.office check_40c5c9fb2cc4_5.matter = .no :=
  missing_iff _ _
example : tests check_40c5c9fb2cc4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第五条（节选）　市人民政府生态环境主管部门负责本行政区域内畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_f912e94e4d4f_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本行政区域内畜禽养殖污染防治的统一监督管理"⟩
theorem rule_f912e94e4d4f_5 (x : Record) :
    assess check_f912e94e4d4f_5 x = .missing ↔
      x.inScope check_f912e94e4d4f_5.office check_f912e94e4d4f_5.matter = .yes ∧
      allocation check_f912e94e4d4f_5 x = .yes ∧ x.performed check_f912e94e4d4f_5.office check_f912e94e4d4f_5.matter = .no :=
  missing_iff _ _
example : tests check_f912e94e4d4f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十一条（节选）　市人民代表大会常务委员会法制工作机构负责本市地方性法规的印制、汇编工作。
直接负责事项
-/
def check_220289818c48_71 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "本市地方性法规的印制、汇编工作"⟩
theorem rule_220289818c48_71 (x : Record) :
    assess check_220289818c48_71 x = .missing ↔
      x.inScope check_220289818c48_71.office check_220289818c48_71.matter = .yes ∧
      allocation check_220289818c48_71 x = .yes ∧ x.performed check_220289818c48_71.office check_220289818c48_71.matter = .no :=
  missing_iff _ _
example : tests check_220289818c48_71 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第五条（节选）　县人民政府文化旅游主管部门负责鹏山保护的具体组织协调工作。
直接负责事项
-/
def check_9010004980d3_5 : Rule := ⟨.direct, "县人民政府文化旅游主管部门", "鹏山保护的具体组织协调工作"⟩
theorem rule_9010004980d3_5 (x : Record) :
    assess check_9010004980d3_5 x = .missing ↔
      x.inScope check_9010004980d3_5.office check_9010004980d3_5.matter = .yes ∧
      allocation check_9010004980d3_5 x = .yes ∧ x.performed check_9010004980d3_5.office check_9010004980d3_5.matter = .no :=
  missing_iff _ _
example : tests check_9010004980d3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
