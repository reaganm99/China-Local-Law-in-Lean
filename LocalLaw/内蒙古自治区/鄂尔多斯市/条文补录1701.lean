import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十五条（节选）　市、旗区人民政府及其有关部门应当加强对本行政区域不可移动革命文物的研究，
加强工作
-/
def check_d45f46b5e009_25 : Rule := ⟨"市、旗区人民政府及其有关部门", .strengthen, "对本行政区域不可移动革命文物的研究"⟩
theorem rule_d45f46b5e009_25 (e : Evidence) :
    review check_d45f46b5e009_25 e = .missing ↔ gap check_d45f46b5e009_25 e :=
  gap_iff check_d45f46b5e009_25 e
example : tests check_d45f46b5e009_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十七条（节选）　市、旗区人民政府文物行政部门应当加强信息平台建设，
加强工作
-/
def check_d45f46b5e009_27 : Rule := ⟨"市、旗区人民政府文物行政部门", .strengthen, "信息平台建设"⟩
theorem rule_d45f46b5e009_27 (e : Evidence) :
    review check_d45f46b5e009_27 e = .missing ↔ gap check_d45f46b5e009_27 e :=
  gap_iff check_d45f46b5e009_27 e
example : tests check_d45f46b5e009_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十一条（节选）　市、旗区人民政府应当组织住房和城乡建设、自然资源、市场监督管理、城市管理综合执法等相关部门对停车场建设项目以及附属设施含有停车场的建设项目开展竣工联合验收。
组织活动
-/
def check_445459cded0a_11 : Rule := ⟨"市、旗区人民政府", .organize, "住房和城乡建设、自然资源、市场监督管理、城市管理综合执法等相关部门对停车场建设项目以及附属设施含有停车场的建设项目开展竣工联合验收"⟩
theorem rule_445459cded0a_11 (e : Evidence) :
    review check_445459cded0a_11 e = .missing ↔ gap check_445459cded0a_11 e :=
  gap_iff check_445459cded0a_11 e
example : tests check_445459cded0a_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十一条（节选）　市、旗区人民政府应当加强停车场智能化系统建设。
加强工作
-/
def check_445459cded0a_21 : Rule := ⟨"市、旗区人民政府", .strengthen, "停车场智能化系统建设"⟩
theorem rule_445459cded0a_21 (e : Evidence) :
    review check_445459cded0a_21 e = .missing ↔ gap check_445459cded0a_21 e :=
  gap_iff check_445459cded0a_21 e
example : tests check_445459cded0a_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三十三条（节选）　市、旗区人民政府城市园林绿化主管部门应当加强绿化智慧建设，
加强工作
-/
def check_0e45be31b32d_33 : Rule := ⟨"市、旗区人民政府城市园林绿化主管部门", .strengthen, "绿化智慧建设"⟩
theorem rule_0e45be31b32d_33 (e : Evidence) :
    review check_0e45be31b32d_33 e = .missing ↔ gap check_0e45be31b32d_33 e :=
  gap_iff check_0e45be31b32d_33 e
example : tests check_0e45be31b32d_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十三条（节选）　市、旗区人民政府及其有关部门应当加强消防安全信用体系建设，
加强工作
-/
def check_15495d608bd7_33 : Rule := ⟨"市、旗区人民政府及其有关部门", .strengthen, "消防安全信用体系建设"⟩
theorem rule_15495d608bd7_33 (e : Evidence) :
    review check_15495d608bd7_33 e = .missing ↔ gap check_15495d608bd7_33 e :=
  gap_iff check_15495d608bd7_33 e
example : tests check_15495d608bd7_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十七条（节选）　监察委员会、人民法院、人民检察院、公安机关应当加强常态化扫黑除恶工作，
加强工作
-/
def check_3d709e33ad1e_27 : Rule := ⟨"监察委员会、人民法院、人民检察院、公安机关", .strengthen, "常态化扫黑除恶工作"⟩
theorem rule_3d709e33ad1e_27 (e : Evidence) :
    review check_3d709e33ad1e_27 e = .missing ↔ gap check_3d709e33ad1e_27 e :=
  gap_iff check_3d709e33ad1e_27 e
example : tests check_3d709e33ad1e_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十五条（节选）　市、旗区人民政府应当加强退化林修复、低质低效林改造和退化草原改良，
加强工作
-/
def check_d1405020d9d6_15 : Rule := ⟨"市、旗区人民政府", .strengthen, "退化林修复、低质低效林改造和退化草原改良"⟩
theorem rule_d1405020d9d6_15 (e : Evidence) :
    review check_d1405020d9d6_15 e = .missing ↔ gap check_d1405020d9d6_15 e :=
  gap_iff check_d1405020d9d6_15 e
example : tests check_d1405020d9d6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十一条（节选）　市、旗区人民政府林业草原行政主管部门应当加强林草种质资源保护和利用，
加强工作
-/
def check_d1405020d9d6_21 : Rule := ⟨"市、旗区人民政府林业草原行政主管部门", .strengthen, "林草种质资源保护和利用"⟩
theorem rule_d1405020d9d6_21 (e : Evidence) :
    review check_d1405020d9d6_21 e = .missing ↔ gap check_d1405020d9d6_21 e :=
  gap_iff check_d1405020d9d6_21 e
example : tests check_d1405020d9d6_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第四条（节选）　市、旗区人民政府应当加强对本行政区域内政务服务工作的领导，
加强工作
-/
def check_6e673c210492_4 : Rule := ⟨"市、旗区人民政府", .strengthen, "对本行政区域内政务服务工作的领导"⟩
theorem rule_6e673c210492_4 (e : Evidence) :
    review check_6e673c210492_4 e = .missing ↔ gap check_6e673c210492_4 e :=
  gap_iff check_6e673c210492_4 e
example : tests check_6e673c210492_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十三条（节选）　市、旗区人民政府有关部门应当加强车站、服务区、旅游景区、医疗机构、公园、广场、大型商场等人员密集的公共场所文明行为的宣传教育和监督管理。
加强工作
-/
def check_23258f84f155_33 : Rule := ⟨"市、旗区人民政府有关部门", .strengthen, "车站、服务区、旅游景区、医疗机构、公园、广场、大型商场等人员密集的公共场所文明行为的宣传教育和监督管理"⟩
theorem rule_23258f84f155_33 (e : Evidence) :
    review check_23258f84f155_33 e = .missing ↔ gap check_23258f84f155_33 e :=
  gap_iff check_23258f84f155_33 e
example : tests check_23258f84f155_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第四条（节选）　市、旗区人民政府应当加强对民营经济发展促进工作的领导，
加强工作
-/
def check_031a5ec38e46_4 : Rule := ⟨"市、旗区人民政府", .strengthen, "对民营经济发展促进工作的领导"⟩
theorem rule_031a5ec38e46_4 (e : Evidence) :
    review check_031a5ec38e46_4 e = .missing ↔ gap check_031a5ec38e46_4 e :=
  gap_iff check_031a5ec38e46_4 e
example : tests check_031a5ec38e46_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十二条（节选）　市、旗区人民政府及其有关部门应当加强科技基础条件平台、行业创新平台、区域创新平台的建设和管理，
加强工作
-/
def check_031a5ec38e46_12 : Rule := ⟨"市、旗区人民政府及其有关部门", .strengthen, "科技基础条件平台、行业创新平台、区域创新平台的建设和管理"⟩
theorem rule_031a5ec38e46_12 (e : Evidence) :
    review check_031a5ec38e46_12 e = .missing ↔ gap check_031a5ec38e46_12 e :=
  gap_iff check_031a5ec38e46_12 e
example : tests check_031a5ec38e46_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第五条（节选）　市、旗区人民政府应当加强对水资源管理工作的领导，
加强工作
-/
def check_50b22565abb8_5 : Rule := ⟨"市、旗区人民政府", .strengthen, "对水资源管理工作的领导"⟩
theorem rule_50b22565abb8_5 (e : Evidence) :
    review check_50b22565abb8_5 e = .missing ↔ gap check_50b22565abb8_5 e :=
  gap_iff check_50b22565abb8_5 e
example : tests check_50b22565abb8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十五条（节选）　市、旗区人民政府应当加强水资源的保护工作，
加强工作
-/
def check_50b22565abb8_15 : Rule := ⟨"市、旗区人民政府", .strengthen, "水资源的保护工作"⟩
theorem rule_50b22565abb8_15 (e : Evidence) :
    review check_50b22565abb8_15 e = .missing ↔ gap check_50b22565abb8_15 e :=
  gap_iff check_50b22565abb8_15 e
example : tests check_50b22565abb8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十七条（节选）　市、旗区人民政府应当组织编制本行政区域地下水超采区治理方案，
组织活动
-/
def check_50b22565abb8_17 : Rule := ⟨"市、旗区人民政府", .organize, "编制本行政区域地下水超采区治理方案"⟩
theorem rule_50b22565abb8_17 (e : Evidence) :
    review check_50b22565abb8_17 e = .missing ↔ gap check_50b22565abb8_17 e :=
  gap_iff check_50b22565abb8_17 e
example : tests check_50b22565abb8_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第四条（节选）　市、旗区人民政府应当加强对海绵城市建设管理工作的领导，
加强工作
-/
def check_3c3d3079b2da_4 : Rule := ⟨"市、旗区人民政府", .strengthen, "对海绵城市建设管理工作的领导"⟩
theorem rule_3c3d3079b2da_4 (e : Evidence) :
    review check_3c3d3079b2da_4 e = .missing ↔ gap check_3c3d3079b2da_4 e :=
  gap_iff check_3c3d3079b2da_4 e
example : tests check_3c3d3079b2da_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十三条（节选）　各级人民政府应当加强草原保护和治理，
加强工作
-/
def check_acf0f3999ed2_43 : Rule := ⟨"各级人民政府", .strengthen, "草原保护和治理"⟩
theorem rule_acf0f3999ed2_43 (e : Evidence) :
    review check_acf0f3999ed2_43 e = .missing ↔ gap check_acf0f3999ed2_43 e :=
  gap_iff check_acf0f3999ed2_43 e
example : tests check_acf0f3999ed2_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十条（节选）　市、旗区人民政府交通运输等主管部门应当加强道路运输管理，
加强工作
-/
def check_acf0f3999ed2_50 : Rule := ⟨"市、旗区人民政府交通运输等主管部门", .strengthen, "道路运输管理"⟩
theorem rule_acf0f3999ed2_50 (e : Evidence) :
    review check_acf0f3999ed2_50 e = .missing ↔ gap check_acf0f3999ed2_50 e :=
  gap_iff check_acf0f3999ed2_50 e
example : tests check_acf0f3999ed2_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十三条（节选）　市、旗区人民政府农牧等主管部门应当加强土壤污染防治工作，
加强工作
-/
def check_acf0f3999ed2_53 : Rule := ⟨"市、旗区人民政府农牧等主管部门", .strengthen, "土壤污染防治工作"⟩
theorem rule_acf0f3999ed2_53 (e : Evidence) :
    review check_acf0f3999ed2_53 e = .missing ↔ gap check_acf0f3999ed2_53 e :=
  gap_iff check_acf0f3999ed2_53 e
example : tests check_acf0f3999ed2_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三条（节选）　市、旗区人民政府应当加强对本行政区域内电梯安全管理工作的领导，
加强工作
-/
def check_7071c553e9c2_3 : Rule := ⟨"市、旗区人民政府", .strengthen, "对本行政区域内电梯安全管理工作的领导"⟩
theorem rule_7071c553e9c2_3 (e : Evidence) :
    review check_7071c553e9c2_3 e = .missing ↔ gap check_7071c553e9c2_3 e :=
  gap_iff check_7071c553e9c2_3 e
example : tests check_7071c553e9c2_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十二条（节选）　市、旗区人民政府及其有关部门应当加强电梯安全监管队伍建设和人员、装备保障，
加强工作
-/
def check_7071c553e9c2_32 : Rule := ⟨"市、旗区人民政府及其有关部门", .strengthen, "电梯安全监管队伍建设和人员、装备保障"⟩
theorem rule_7071c553e9c2_32 (e : Evidence) :
    review check_7071c553e9c2_32 e = .missing ↔ gap check_7071c553e9c2_32 e :=
  gap_iff check_7071c553e9c2_32 e
example : tests check_7071c553e9c2_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十七条（节选）　市、有关旗区人民政府应当加强阿尔巴斯绒山羊品牌建设，
加强工作
-/
def check_64b1d751ff19_17 : Rule := ⟨"市、有关旗区人民政府", .strengthen, "阿尔巴斯绒山羊品牌建设"⟩
theorem rule_64b1d751ff19_17 (e : Evidence) :
    review check_64b1d751ff19_17 e = .missing ↔ gap check_64b1d751ff19_17 e :=
  gap_iff check_64b1d751ff19_17 e
example : tests check_64b1d751ff19_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十八条（节选）　市、旗区人民政府农牧主管部门应当加强对阿尔巴斯绒山羊种羊质量、饲养环境、饲（草）料和兽药等投入品使用情况和屠宰环节的监督检查。
加强工作
-/
def check_64b1d751ff19_28 : Rule := ⟨"市、旗区人民政府农牧主管部门", .strengthen, "对阿尔巴斯绒山羊种羊质量、饲养环境、饲（草）料和兽药等投入品使用情况和屠宰环节的监督检查"⟩
theorem rule_64b1d751ff19_28 (e : Evidence) :
    review check_64b1d751ff19_28 e = .missing ↔ gap check_64b1d751ff19_28 e :=
  gap_iff check_64b1d751ff19_28 e
example : tests check_64b1d751ff19_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第四条（节选）　市、旗区人民政府应当加强对黄河河道管理工作的领导，
加强工作
-/
def check_149fc2916d13_4 : Rule := ⟨"市、旗区人民政府", .strengthen, "对黄河河道管理工作的领导"⟩
theorem rule_149fc2916d13_4 (e : Evidence) :
    review check_149fc2916d13_4 e = .missing ↔ gap check_149fc2916d13_4 e :=
  gap_iff check_149fc2916d13_4 e
example : tests check_149fc2916d13_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十五条（节选）　市、旗区人民政府自然资源、水行政主管部门应当加强河道管理范围内煤炭开采形成坑道的监督管理，
加强工作
-/
def check_149fc2916d13_15 : Rule := ⟨"市、旗区人民政府自然资源、水行政主管部门", .strengthen, "河道管理范围内煤炭开采形成坑道的监督管理"⟩
theorem rule_149fc2916d13_15 (e : Evidence) :
    review check_149fc2916d13_15 e = .missing ↔ gap check_149fc2916d13_15 e :=
  gap_iff check_149fc2916d13_15 e
example : tests check_149fc2916d13_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十九条（节选）　市、旗区人民政府应当加强对具有历史、文化、艺术、科学价值的涉及黄河河道的工程建筑物、构筑物、遗址等文物古迹的保护，
加强工作
-/
def check_149fc2916d13_29 : Rule := ⟨"市、旗区人民政府", .strengthen, "对具有历史、文化、艺术、科学价值的涉及黄河河道的工程建筑物、构筑物、遗址等文物古迹的保护"⟩
theorem rule_149fc2916d13_29 (e : Evidence) :
    review check_149fc2916d13_29 e = .missing ↔ gap check_149fc2916d13_29 e :=
  gap_iff check_149fc2916d13_29 e
example : tests check_149fc2916d13_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
