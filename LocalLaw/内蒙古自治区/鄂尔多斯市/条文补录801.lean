import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第四条（节选）　教育主管部门负责组织实施中小学校、幼儿园的规划和建设工作。
直接负责事项
-/
def check_b76a7efce8a9_4 : Rule := ⟨.direct, "教育主管部门", "组织实施中小学校、幼儿园的规划和建设工作"⟩
theorem rule_b76a7efce8a9_4 (x : Record) :
    assess check_b76a7efce8a9_4 x = .missing ↔
      x.inScope check_b76a7efce8a9_4.office check_b76a7efce8a9_4.matter = .yes ∧
      allocation check_b76a7efce8a9_4 x = .yes ∧ x.performed check_b76a7efce8a9_4.office check_b76a7efce8a9_4.matter = .no :=
  missing_iff _ _
example : tests check_b76a7efce8a9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第六条（节选）　市人民政府住房和城乡建设部门负责停车场管理的统筹、协调、监督、指导工作。
直接负责事项
-/
def check_445459cded0a_6 : Rule := ⟨.direct, "市人民政府住房和城乡建设部门", "停车场管理的统筹、协调、监督、指导工作"⟩
theorem rule_445459cded0a_6 (x : Record) :
    assess check_445459cded0a_6 x = .missing ↔
      x.inScope check_445459cded0a_6.office check_445459cded0a_6.matter = .yes ∧
      allocation check_445459cded0a_6 x = .yes ∧ x.performed check_445459cded0a_6.office check_445459cded0a_6.matter = .no :=
  missing_iff _ _
example : tests check_445459cded0a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第四条（节选）　城市管理综合执法、农牧、卫生健康、财政、发展改革、市场监督管理、自然资源、生态环境等部门应当按照各自职责做好养犬管理工作。
职责分工事项
-/
def check_aa6199ec458d_4 : Rule := ⟨.allocated, "城市管理综合执法、农牧、卫生健康、财政、发展改革、市场监督管理、自然资源、生态环境等部门", "做好养犬管理工作"⟩
theorem rule_aa6199ec458d_4 (x : Record) :
    assess check_aa6199ec458d_4 x = .missing ↔
      x.inScope check_aa6199ec458d_4.office check_aa6199ec458d_4.matter = .yes ∧
      allocation check_aa6199ec458d_4 x = .yes ∧ x.performed check_aa6199ec458d_4.office check_aa6199ec458d_4.matter = .no :=
  missing_iff _ _
example : tests check_aa6199ec458d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五条（节选）　卫生健康部门负责医养结合和老年人健康服务工作；
直接负责事项
-/
def check_9f28d338bd12_5 : Rule := ⟨.direct, "卫生健康部门", "医养结合和老年人健康服务工作"⟩
theorem rule_9f28d338bd12_5 (x : Record) :
    assess check_9f28d338bd12_5 x = .missing ↔
      x.inScope check_9f28d338bd12_5.office check_9f28d338bd12_5.matter = .yes ∧
      allocation check_9f28d338bd12_5 x = .yes ∧ x.performed check_9f28d338bd12_5.office check_9f28d338bd12_5.matter = .no :=
  missing_iff _ _
example : tests check_9f28d338bd12_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四条（节选）　市、旗区人民政府农村牧区人居环境治理业务主管部门负责本行政区域内农村牧区人居环境治理工作。
直接负责事项
-/
def check_1a31f5ffe9b1_4 : Rule := ⟨.direct, "市、旗区人民政府农村牧区人居环境治理业务主管部门", "本行政区域内农村牧区人居环境治理工作"⟩
theorem rule_1a31f5ffe9b1_4 (x : Record) :
    assess check_1a31f5ffe9b1_4 x = .missing ↔
      x.inScope check_1a31f5ffe9b1_4.office check_1a31f5ffe9b1_4.matter = .yes ∧
      allocation check_1a31f5ffe9b1_4 x = .yes ∧ x.performed check_1a31f5ffe9b1_4.office check_1a31f5ffe9b1_4.matter = .no :=
  missing_iff _ _
example : tests check_1a31f5ffe9b1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第五条（节选）　市、旗区人民政府城市园林绿化主管部门负责本行政区域内城市园林绿化工作。
直接负责事项
-/
def check_0e45be31b32d_5 : Rule := ⟨.direct, "市、旗区人民政府城市园林绿化主管部门", "本行政区域内城市园林绿化工作"⟩
theorem rule_0e45be31b32d_5 (x : Record) :
    assess check_0e45be31b32d_5 x = .missing ↔
      x.inScope check_0e45be31b32d_5.office check_0e45be31b32d_5.matter = .yes ∧
      allocation check_0e45be31b32d_5 x = .yes ∧ x.performed check_0e45be31b32d_5.office check_0e45be31b32d_5.matter = .no :=
  missing_iff _ _
example : tests check_0e45be31b32d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第五条（节选）　市、旗区人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_b092dfed780c_5 : Rule := ⟨.allocated, "市、旗区人民政府其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_b092dfed780c_5 (x : Record) :
    assess check_b092dfed780c_5 x = .missing ↔
      x.inScope check_b092dfed780c_5.office check_b092dfed780c_5.matter = .yes ∧
      allocation check_b092dfed780c_5 x = .yes ∧ x.performed check_b092dfed780c_5.office check_b092dfed780c_5.matter = .no :=
  missing_iff _ _
example : tests check_b092dfed780c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十八条（节选）　自然资源、生态环境、能源等主管部门应当按照各自职责加强对矿山企业生态修复的监督管理。
职责分工事项
-/
def check_b092dfed780c_28 : Rule := ⟨.allocated, "自然资源、生态环境、能源等主管部门", "加强对矿山企业生态修复的监督管理"⟩
theorem rule_b092dfed780c_28 (x : Record) :
    assess check_b092dfed780c_28 x = .missing ↔
      x.inScope check_b092dfed780c_28.office check_b092dfed780c_28.matter = .yes ∧
      allocation check_b092dfed780c_28 x = .yes ∧ x.performed check_b092dfed780c_28.office check_b092dfed780c_28.matter = .no :=
  missing_iff _ _
example : tests check_b092dfed780c_28 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第五条（节选）　市、旗区人民政府林业草原行政主管部门负责组织、协调、指导本行政区域内的库布其沙漠毛乌素沙地治理工作。
直接负责事项
-/
def check_d1405020d9d6_5 : Rule := ⟨.direct, "市、旗区人民政府林业草原行政主管部门", "组织、协调、指导本行政区域内的库布其沙漠毛乌素沙地治理工作"⟩
theorem rule_d1405020d9d6_5 (x : Record) :
    assess check_d1405020d9d6_5 x = .missing ↔
      x.inScope check_d1405020d9d6_5.office check_d1405020d9d6_5.matter = .yes ∧
      allocation check_d1405020d9d6_5 x = .yes ∧ x.performed check_d1405020d9d6_5.office check_d1405020d9d6_5.matter = .no :=
  missing_iff _ _
example : tests check_d1405020d9d6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第五条（节选）　市、旗区人民政府政务服务管理部门负责统筹、协调、指导、管理和监督本行政区域的政务服务工作。
直接负责事项
-/
def check_6e673c210492_5 : Rule := ⟨.direct, "市、旗区人民政府政务服务管理部门", "统筹、协调、指导、管理和监督本行政区域的政务服务工作"⟩
theorem rule_6e673c210492_5 (x : Record) :
    assess check_6e673c210492_5 x = .missing ↔
      x.inScope check_6e673c210492_5.office check_6e673c210492_5.matter = .yes ∧
      allocation check_6e673c210492_5 x = .yes ∧ x.performed check_6e673c210492_5.office check_6e673c210492_5.matter = .no :=
  missing_iff _ _
example : tests check_6e673c210492_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第五条（节选）　交通运输主管部门负责智能网联汽车公路应用路段交通标志设置、智能化路侧基础设施建设的组织协调和道路运输经营管理等工作。
直接负责事项
-/
def check_f34818534d4b_5 : Rule := ⟨.direct, "交通运输主管部门", "智能网联汽车公路应用路段交通标志设置、智能化路侧基础设施建设的组织协调和道路运输经营管理等工作"⟩
theorem rule_f34818534d4b_5 (x : Record) :
    assess check_f34818534d4b_5 x = .missing ↔
      x.inScope check_f34818534d4b_5.office check_f34818534d4b_5.matter = .yes ∧
      allocation check_f34818534d4b_5 x = .yes ∧ x.performed check_f34818534d4b_5.office check_f34818534d4b_5.matter = .no :=
  missing_iff _ _
example : tests check_f34818534d4b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第五条（节选）　市、旗区人民政府发展和改革部门负责本行政区域内民营经济发展促进相关工作的综合协调和服务指导。
直接负责事项
-/
def check_031a5ec38e46_5 : Rule := ⟨.direct, "市、旗区人民政府发展和改革部门", "本行政区域内民营经济发展促进相关工作的综合协调和服务指导"⟩
theorem rule_031a5ec38e46_5 (x : Record) :
    assess check_031a5ec38e46_5 x = .missing ↔
      x.inScope check_031a5ec38e46_5.office check_031a5ec38e46_5.matter = .yes ∧
      allocation check_031a5ec38e46_5 x = .yes ∧ x.performed check_031a5ec38e46_5.office check_031a5ec38e46_5.matter = .no :=
  missing_iff _ _
example : tests check_031a5ec38e46_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第六条（节选）　发展改革、自然资源、住房和城乡建设、生态环境、工业和信息化、能源、农牧、林业和草原等主管部门按照各自职责，负责水资源开发、利用、节约和保护等相关工作。
职责分工事项
-/
def check_50b22565abb8_6 : Rule := ⟨.allocated, "发展改革、自然资源、住房和城乡建设、生态环境、工业和信息化、能源、农牧、林业和草原等主管部门", "负责水资源开发、利用、节约和保护等相关工作"⟩
theorem rule_50b22565abb8_6 (x : Record) :
    assess check_50b22565abb8_6 x = .missing ↔
      x.inScope check_50b22565abb8_6.office check_50b22565abb8_6.matter = .yes ∧
      allocation check_50b22565abb8_6 x = .yes ∧ x.performed check_50b22565abb8_6.office check_50b22565abb8_6.matter = .no :=
  missing_iff _ _
example : tests check_50b22565abb8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十五条（节选）　市人民政府水行政主管部门负责对旗区人民政府水行政主管部门闲置水指标的认定和处置工作进行监督。
直接负责事项
-/
def check_50b22565abb8_25 : Rule := ⟨.direct, "市人民政府水行政主管部门", "对旗区人民政府水行政主管部门闲置水指标的认定和处置工作进行监督"⟩
theorem rule_50b22565abb8_25 (x : Record) :
    assess check_50b22565abb8_25 x = .missing ↔
      x.inScope check_50b22565abb8_25.office check_50b22565abb8_25.matter = .yes ∧
      allocation check_50b22565abb8_25 x = .yes ∧ x.performed check_50b22565abb8_25.office check_50b22565abb8_25.matter = .no :=
  missing_iff _ _
example : tests check_50b22565abb8_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第四条（节选）　市、旗区人民政府市场监督管理部门负责对电梯安全实施监督管理。
直接负责事项
-/
def check_7071c553e9c2_4 : Rule := ⟨.direct, "市、旗区人民政府市场监督管理部门", "对电梯安全实施监督管理"⟩
theorem rule_7071c553e9c2_4 (x : Record) :
    assess check_7071c553e9c2_4 x = .missing ↔
      x.inScope check_7071c553e9c2_4.office check_7071c553e9c2_4.matter = .yes ∧
      allocation check_7071c553e9c2_4 x = .yes ∧ x.performed check_7071c553e9c2_4.office check_7071c553e9c2_4.matter = .no :=
  missing_iff _ _
example : tests check_7071c553e9c2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十五条（节选）　市人民政府住房和城乡建设部门负责既有住宅加装电梯工作的政策制定、指导协调、督查考核等工作。
直接负责事项
-/
def check_7071c553e9c2_25 : Rule := ⟨.direct, "市人民政府住房和城乡建设部门", "既有住宅加装电梯工作的政策制定、指导协调、督查考核等工作"⟩
theorem rule_7071c553e9c2_25 (x : Record) :
    assess check_7071c553e9c2_25 x = .missing ↔
      x.inScope check_7071c553e9c2_25.office check_7071c553e9c2_25.matter = .yes ∧
      allocation check_7071c553e9c2_25 x = .yes ∧ x.performed check_7071c553e9c2_25.office check_7071c553e9c2_25.matter = .no :=
  missing_iff _ _
example : tests check_7071c553e9c2_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第六条（节选）　生态环境、应急管理、能源、财政、水行政、林业草原等相关部门依照各自职责对绿色矿山建设实施监督管理。
职责分工事项
-/
def check_4a2dd4f781f3_6 : Rule := ⟨.allocated, "生态环境、应急管理、能源、财政、水行政、林业草原等相关部门", "对绿色矿山建设实施监督管理"⟩
theorem rule_4a2dd4f781f3_6 (x : Record) :
    assess check_4a2dd4f781f3_6 x = .missing ↔
      x.inScope check_4a2dd4f781f3_6.office check_4a2dd4f781f3_6.matter = .yes ∧
      allocation check_4a2dd4f781f3_6 x = .yes ∧ x.performed check_4a2dd4f781f3_6.office check_4a2dd4f781f3_6.matter = .no :=
  missing_iff _ _
example : tests check_4a2dd4f781f3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第五条（节选）　市、有关旗区人民政府农牧主管部门负责本行政区域内阿尔巴斯绒山羊遗传资源保护、利用和推广等的监督管理和技术指导。
直接负责事项
-/
def check_64b1d751ff19_5 : Rule := ⟨.direct, "市、有关旗区人民政府农牧主管部门", "本行政区域内阿尔巴斯绒山羊遗传资源保护、利用和推广等的监督管理和技术指导"⟩
theorem rule_64b1d751ff19_5 (x : Record) :
    assess check_64b1d751ff19_5 x = .missing ↔
      x.inScope check_64b1d751ff19_5.office check_64b1d751ff19_5.matter = .yes ∧
      allocation check_64b1d751ff19_5 x = .yes ∧ x.performed check_64b1d751ff19_5.office check_64b1d751ff19_5.matter = .no :=
  missing_iff _ _
example : tests check_64b1d751ff19_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第四条（节选）　市、旗区人民政府负责本行政区域内的集中式饮用水水源保护和管理。
直接负责事项
-/
def check_97982fe04933_4 : Rule := ⟨.direct, "市、旗区人民政府", "本行政区域内的集中式饮用水水源保护和管理"⟩
theorem rule_97982fe04933_4 (x : Record) :
    assess check_97982fe04933_4 x = .missing ↔
      x.inScope check_97982fe04933_4.office check_97982fe04933_4.matter = .yes ∧
      allocation check_97982fe04933_4 x = .yes ∧ x.performed check_97982fe04933_4.office check_97982fe04933_4.matter = .no :=
  missing_iff _ _
example : tests check_97982fe04933_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第五条（节选）　市人民政府生态环境主管部门负责本行政区域内集中式饮用水水源污染防治的统一监督管理。
直接负责事项
-/
def check_97982fe04933_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本行政区域内集中式饮用水水源污染防治的统一监督管理"⟩
theorem rule_97982fe04933_5 (x : Record) :
    assess check_97982fe04933_5 x = .missing ↔
      x.inScope check_97982fe04933_5.office check_97982fe04933_5.matter = .yes ∧
      allocation check_97982fe04933_5 x = .yes ∧ x.performed check_97982fe04933_5.office check_97982fe04933_5.matter = .no :=
  missing_iff _ _
example : tests check_97982fe04933_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
