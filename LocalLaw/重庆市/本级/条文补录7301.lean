import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第三条（节选）　本条例所称人民调解，是指人民调解委员会以法律、法规、规章和政策为依据，遵循社会公德，通过规劝疏导等方式，促使民间纠纷当事人平等协商、互谅互让、消除纷争，自愿达成协议的群众自治活动。
定义的属类与限定语核对
-/
def check_d7c2c61d3d90_3 : Rule :=
  ⟨"人民调解", "人民调解委员会以法律、法规、规章和政策为依据，遵循社会公德，通过规劝疏导等方式，促使民间纠纷当事人平等协商、互谅互让、消除纷争，自愿达成协议", "群众自治活动", []⟩
theorem rule_d7c2c61d3d90_3 (e : Evidence) :
    review check_d7c2c61d3d90_3 e = .matched ↔ fits check_d7c2c61d3d90_3 e :=
  matched_iff check_d7c2c61d3d90_3 e
example : tests check_d7c2c61d3d90_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十八条（节选）　本条例所称公立非营利机构，是指由政府出资兴办、向社会提供公共服务且不以营利为目的的国家机关以外的组织。
定义的属类与限定语核对
-/
def check_6021afe05ab6_48 : Rule :=
  ⟨"公立非营利机构", "由政府出资兴办、向社会提供公共服务且不以营利为目的的国家机关以外", "组织", []⟩
theorem rule_6021afe05ab6_48 (e : Evidence) :
    review check_6021afe05ab6_48 e = .matched ↔ fits check_6021afe05ab6_48 e :=
  matched_iff check_6021afe05ab6_48 e
example : tests check_6021afe05ab6_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第三条（节选）　本条例所称厂务公开，是指企业事业单位和民办非企业单位依照本条例规定，向职工公开本单位的重大决策，生产、经营、建设、管理的重大事项，涉及职工切身利益和廉政建设的事项，接受职工监督的民主管理制度。
定义的属类与限定语核对
-/
def check_1a19c28aa345_3 : Rule :=
  ⟨"厂务公开", "企业事业单位和民办非企业单位依照本条例规定，向职工公开本单位的重大决策，生产、经营、建设、管理的重大事项，涉及职工切身利益和廉政建设的事项，接受职工监督", "民主管理制度", []⟩
theorem rule_1a19c28aa345_3 (e : Evidence) :
    review check_1a19c28aa345_3 e = .matched ↔ fits check_1a19c28aa345_3 e :=
  matched_iff check_1a19c28aa345_3 e
example : tests check_1a19c28aa345_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三条（节选）　本条例所称基层法律服务工作者，是指依据本条例取得法律服务工作者执业证，从事基层法律服务的执业人员。
定义的属类与限定语核对
-/
def check_6ddbca4bca15_3 : Rule :=
  ⟨"基层法律服务工作者", "依据本条例取得法律服务工作者执业证，从事基层法律服务", "执业人员", []⟩
theorem rule_6ddbca4bca15_3 (e : Evidence) :
    review check_6ddbca4bca15_3 e = .matched ↔ fits check_6ddbca4bca15_3 e :=
  matched_iff check_6ddbca4bca15_3 e
example : tests check_6ddbca4bca15_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十九条（节选）　本办法所称的市、区县（自治县）国家农业技术推广机构，是指市、区县（自治县）农业技术推广行政部门所属的从事农业技术推广工作的事业单位。
定义的属类与限定语核对
-/
def check_103868b70616_39 : Rule :=
  ⟨"市、区县（自治县）国家农业技术推广机构", "市、区县（自治县）农业技术推广行政部门所属的从事农业技术推广工作", "事业单位", []⟩
theorem rule_103868b70616_39 (e : Evidence) :
    review check_103868b70616_39 e = .matched ↔ fits check_103868b70616_39 e :=
  matched_iff check_103868b70616_39 e
example : tests check_103868b70616_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第三十九条（节选）　本条例所称的水域是指本条例适用范围内的江河、湖泊、水库等岸线内由水体、滩涂和岸坡等组成的区域。
定义的属类与限定语核对
-/
def check_2d3be3925d68_39 : Rule :=
  ⟨"水域", "本条例适用范围内的江河、湖泊、水库等岸线内由水体、滩涂和岸坡等组成", "区域", []⟩
theorem rule_2d3be3925d68_39 (e : Evidence) :
    review check_2d3be3925d68_39 e = .matched ↔ fits check_2d3be3925d68_39 e :=
  matched_iff check_2d3be3925d68_39 e
example : tests check_2d3be3925d68_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三条（节选）　本条例所称建筑节能，是指在保证建筑物使用功能和室内热环境质量的前提下，在建筑物的规划、设计、建造和使用过程中采用节能型的建筑技术和材料，降低建筑能源消耗，合理、有效地利用能源的活动。
定义的属类与限定语核对
-/
def check_16d9b2888cc0_3 : Rule :=
  ⟨"建筑节能", "在保证建筑物使用功能和室内热环境质量的前提下，在建筑物的规划、设计、建造和使用过程中采用节能型的建筑技术和材料，降低建筑能源消耗，合理、有效地利用能源", "活动", []⟩
theorem rule_16d9b2888cc0_3 (e : Evidence) :
    review check_16d9b2888cc0_3 e = .matched ↔ fits check_16d9b2888cc0_3 e :=
  matched_iff check_16d9b2888cc0_3 e
example : tests check_16d9b2888cc0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三条（节选）　本条例所称志愿服务，是指自愿、无偿帮助他人和服务社会的公益行为。
定义的属类与限定语核对
-/
def check_b0e86174e2ee_3 : Rule :=
  ⟨"志愿服务", "自愿、无偿帮助他人和服务社会", "公益行为", []⟩
theorem rule_b0e86174e2ee_3 (e : Evidence) :
    review check_b0e86174e2ee_3 e = .matched ↔ fits check_b0e86174e2ee_3 e :=
  matched_iff check_b0e86174e2ee_3 e
example : tests check_b0e86174e2ee_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三条（节选）　本条例所称村镇供水，是指利用村镇供水工程向村镇居民和单位等用水户供应生活用水和生产用水的活动。
定义的属类与限定语核对
-/
def check_c4c5ea623b58_3 : Rule :=
  ⟨"村镇供水", "利用村镇供水工程向村镇居民和单位等用水户供应生活用水和生产用水", "活动", []⟩
theorem rule_c4c5ea623b58_3 (e : Evidence) :
    review check_c4c5ea623b58_3 e = .matched ↔ fits check_c4c5ea623b58_3 e :=
  matched_iff check_c4c5ea623b58_3 e
example : tests check_c4c5ea623b58_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四十三条（节选）　本条例所称地方标准化指导性技术文件，是指为仍处于技术发展过程中的标准化工作提供指南，供科研、设计、生产、使用和管理等人员参考使用的文件。
定义的属类与限定语核对
-/
def check_3439c55e06f6_43 : Rule :=
  ⟨"地方标准化指导性技术文件", "为仍处于技术发展过程中的标准化工作提供指南，供科研、设计、生产、使用和管理等人员参考使用", "文件", []⟩
theorem rule_3439c55e06f6_43 (e : Evidence) :
    review check_3439c55e06f6_43 e = .matched ↔ fits check_3439c55e06f6_43 e :=
  matched_iff check_3439c55e06f6_43 e
example : tests check_3439c55e06f6_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第三条（节选）　本条例所称河长制，是指按行政区域设立总河长，在所有河流设立河长，负责组织领导、统筹协调水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等河流管理保护工作，监督政府相关部门依法履行职责的制度。
定义的属类与限定语核对
-/
def check_f39c581669da_3 : Rule :=
  ⟨"河长制", "按行政区域设立总河长，在所有河流设立河长，负责组织领导、统筹协调水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等河流管理保护工作，监督政府相关部门依法履行职责", "制度", []⟩
theorem rule_f39c581669da_3 (e : Evidence) :
    review check_f39c581669da_3 e = .matched ↔ fits check_f39c581669da_3 e :=
  matched_iff check_f39c581669da_3 e
example : tests check_f39c581669da_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二条（节选）　本条例所称非法增加企业负担，是指任何单位及其工作人员违反本条例规定要求企业提供人力、财力和物力的行为。
定义的属类与限定语核对
-/
def check_e2af3ded93f5_2 : Rule :=
  ⟨"非法增加企业负担", "任何单位及其工作人员违反本条例规定要求企业提供人力、财力和物力", "行为", []⟩
theorem rule_e2af3ded93f5_2 (e : Evidence) :
    review check_e2af3ded93f5_2 e = .matched ↔ fits check_e2af3ded93f5_2 e :=
  matched_iff check_e2af3ded93f5_2 e
example : tests check_e2af3ded93f5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十五条（节选）　本条例所称企业是指依法在工商行政管理部门登记注册的企业。
定义的属类与限定语核对
-/
def check_e2af3ded93f5_35 : Rule :=
  ⟨"企业", "依法在工商行政管理部门登记注册", "企业", []⟩
theorem rule_e2af3ded93f5_35 (e : Evidence) :
    review check_e2af3ded93f5_35 e = .matched ↔ fits check_e2af3ded93f5_35 e :=
  matched_iff check_e2af3ded93f5_35 e
example : tests check_e2af3ded93f5_35 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第三条（节选）　本条例所称科普，是指采用公众易于理解、接受和参与的方式，向公众普及自然科学和社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神，推广科学技术知识应用的活动。
定义的属类与限定语核对
-/
def check_2d5068a3b091_3 : Rule :=
  ⟨"科普", "采用公众易于理解、接受和参与的方式，向公众普及自然科学和社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神，推广科学技术知识应用", "活动", []⟩
theorem rule_2d5068a3b091_3 (e : Evidence) :
    review check_2d5068a3b091_3 e = .matched ↔ fits check_2d5068a3b091_3 e :=
  matched_iff check_2d5068a3b091_3 e
example : tests check_2d5068a3b091_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三条（节选）　本条例所称老年人，是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_829fc067c267_3 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_829fc067c267_3 (e : Evidence) :
    review check_829fc067c267_3 e = .matched ↔ fits check_829fc067c267_3 e :=
  matched_iff check_829fc067c267_3 e
example : tests check_829fc067c267_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第二条（节选）　本条例所称行政执法主体，是指市和区县（自治县）、乡（镇）行政机关和法律、法规授权行使行政执法权的组织。
定义的属类与限定语核对
-/
def check_a1cf67ed8b99_2 : Rule :=
  ⟨"行政执法主体", "市和区县（自治县）、乡（镇）行政机关和法律、法规授权行使行政执法权", "组织", []⟩
theorem rule_a1cf67ed8b99_2 (e : Evidence) :
    review check_a1cf67ed8b99_2 e = .matched ↔ fits check_a1cf67ed8b99_2 e :=
  matched_iff check_a1cf67ed8b99_2 e
example : tests check_a1cf67ed8b99_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二十九条（节选）　本条例所称人体器官捐献协调员，是指经过国家人体器官捐献管理机构培训并获得资格认定，完成统一注册登记，从事人体器官捐献协调工作的人员。
定义的属类与限定语核对
-/
def check_68808a260b78_29 : Rule :=
  ⟨"人体器官捐献协调员", "经过国家人体器官捐献管理机构培训并获得资格认定，完成统一注册登记，从事人体器官捐献协调工作", "人员", []⟩
theorem rule_68808a260b78_29 (e : Evidence) :
    review check_68808a260b78_29 e = .matched ↔ fits check_68808a260b78_29 e :=
  matched_iff check_68808a260b78_29 e
example : tests check_68808a260b78_29 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十条（节选）　本条例所称区域性集体合同，是指区县（自治县）以下区域内的工会组织本区域职工代表与企业代表组织或者区域内用人单位，就劳动关系有关事项所订立的集体合同。
定义的属类与限定语核对
-/
def check_eb6d09f35f2d_40 : Rule :=
  ⟨"区域性集体合同", "区县（自治县）以下区域内的工会组织本区域职工代表与企业代表组织或者区域内用人单位，就劳动关系有关事项所订立", "集体合同", []⟩
theorem rule_eb6d09f35f2d_40 (e : Evidence) :
    review check_eb6d09f35f2d_40 e = .matched ↔ fits check_eb6d09f35f2d_40 e :=
  matched_iff check_eb6d09f35f2d_40 e
example : tests check_eb6d09f35f2d_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第六十一条（节选）　本条例所称食品小作坊是指有固定生产加工场所，从业人员较少，生产加工规模小，从事食品生产加工的生产经营者。
定义的属类与限定语核对
-/
def check_979be1d2888f_61 : Rule :=
  ⟨"食品小作坊", "有固定生产加工场所，从业人员较少，生产加工规模小，从事食品生产加工", "生产经营者", []⟩
theorem rule_979be1d2888f_61 (e : Evidence) :
    review check_979be1d2888f_61 e = .matched ↔ fits check_979be1d2888f_61 e :=
  matched_iff check_979be1d2888f_61 e
example : tests check_979be1d2888f_61 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
