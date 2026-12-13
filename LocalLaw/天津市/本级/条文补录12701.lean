import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第三条（节选）　本条例所称义务植树，是指单位和适龄公民按照各级人民政府义务植树主管部门安排的任务，在指定场地无报酬参加的植树、种花、种草或者其它绿化劳动。
本法规术语与完整定义的双向比对
-/
def check_89eb8488d368_3 : Rule :=
  ⟨"义务植树", "单位和适龄公民按照各级人民政府义务植树主管部门安排的任务，在指定场地无报酬参加的植树、种花、种草或者其它绿化劳动"⟩
theorem rule_89eb8488d368_3 (e : Review) :
    assess check_89eb8488d368_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89eb8488d368_3.term = .yes ∧
      ((e.description check_89eb8488d368_3.meaning = .yes ∧ e.usage check_89eb8488d368_3.term = .no) ∨
       (e.description check_89eb8488d368_3.meaning = .no ∧ e.usage check_89eb8488d368_3.term = .yes)) :=
  conflict_iff check_89eb8488d368_3 e
example : tests check_89eb8488d368_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二条（节选）　本条例所称代表议案，是指市人民代表大会代表团或者代表联名向市人民代表大会提出的符合本条例规定基本要求的议事原案。
本法规术语与完整定义的双向比对
-/
def check_8b7fb74b7800_2 : Rule :=
  ⟨"代表议案", "市人民代表大会代表团或者代表联名向市人民代表大会提出的符合本条例规定基本要求的议事原案"⟩
theorem rule_8b7fb74b7800_2 (e : Review) :
    assess check_8b7fb74b7800_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b7fb74b7800_2.term = .yes ∧
      ((e.description check_8b7fb74b7800_2.meaning = .yes ∧ e.usage check_8b7fb74b7800_2.term = .no) ∨
       (e.description check_8b7fb74b7800_2.meaning = .no ∧ e.usage check_8b7fb74b7800_2.term = .yes)) :=
  conflict_iff check_8b7fb74b7800_2 e
example : tests check_8b7fb74b7800_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二条（节选）　本条例所称中小企业，是指在本市依法设立，生产经营规模符合国家中小企业划型标准的各类所有制和各种组织形式的企业，包括中型企业、小型企业和微型企业。
本法规术语与完整定义的双向比对
-/
def check_fd08311c2ccb_2 : Rule :=
  ⟨"中小企业", "在本市依法设立，生产经营规模符合国家中小企业划型标准的各类所有制和各种组织形式的企业，包括中型企业、小型企业和微型企业"⟩
theorem rule_fd08311c2ccb_2 (e : Review) :
    assess check_fd08311c2ccb_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fd08311c2ccb_2.term = .yes ∧
      ((e.description check_fd08311c2ccb_2.meaning = .yes ∧ e.usage check_fd08311c2ccb_2.term = .no) ∨
       (e.description check_fd08311c2ccb_2.meaning = .no ∧ e.usage check_fd08311c2ccb_2.term = .yes)) :=
  conflict_iff check_fd08311c2ccb_2 e
example : tests check_fd08311c2ccb_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第三十三条（节选）　本条例所称的全民阅读设施，是指各级人民政府或者社会力量举办的，向社会公众开放并提供阅读服务的公共图书馆、青少年宫、儿童之家、社区书屋、农家书屋、城市书吧、阅读新空间、实体书店、智慧书房、职工书屋、书报刊亭、基层综合性文化服务中心以及自动售（借）书机、数字阅读设备、公共阅报栏（屏）等场所和设备。
本法规术语与完整定义的双向比对
-/
def check_9bfd96fc31c7_33 : Rule :=
  ⟨"全民阅读设施", "各级人民政府或者社会力量举办的，向社会公众开放并提供阅读服务的公共图书馆、青少年宫、儿童之家、社区书屋、农家书屋、城市书吧、阅读新空间、实体书店、智慧书房、职工书屋、书报刊亭、基层综合性文化服务中心以及自动售（借）书机、数字阅读设备、公共阅报栏（屏）等场所和设备"⟩
theorem rule_9bfd96fc31c7_33 (e : Review) :
    assess check_9bfd96fc31c7_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9bfd96fc31c7_33.term = .yes ∧
      ((e.description check_9bfd96fc31c7_33.meaning = .yes ∧ e.usage check_9bfd96fc31c7_33.term = .no) ∨
       (e.description check_9bfd96fc31c7_33.meaning = .no ∧ e.usage check_9bfd96fc31c7_33.term = .yes)) :=
  conflict_iff check_9bfd96fc31c7_33 e
example : tests check_9bfd96fc31c7_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第三条（节选）　本条例所称公共电信基础设施，是指为保障电信网络和信息的畅通与安全，向社会公众提供电信服务的通信光缆电缆、机房、基站、铁塔、管道线路及其配套供电设施等。
本法规术语与完整定义的双向比对
-/
def check_ee90328799ee_3 : Rule :=
  ⟨"公共电信基础设施", "为保障电信网络和信息的畅通与安全，向社会公众提供电信服务的通信光缆电缆、机房、基站、铁塔、管道线路及其配套供电设施等"⟩
theorem rule_ee90328799ee_3 (e : Review) :
    assess check_ee90328799ee_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee90328799ee_3.term = .yes ∧
      ((e.description check_ee90328799ee_3.meaning = .yes ∧ e.usage check_ee90328799ee_3.term = .no) ∨
       (e.description check_ee90328799ee_3.meaning = .no ∧ e.usage check_ee90328799ee_3.term = .yes)) :=
  conflict_iff check_ee90328799ee_3 e
example : tests check_ee90328799ee_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第五十三条（节选）　本条例所称失能半失能老年人，是指经评估确认的生活不能自理或者不能完全自理的老年人，包含失智老年人。
本法规术语与完整定义的双向比对
-/
def check_c1f051990a50_53 : Rule :=
  ⟨"失能半失能老年人", "经评估确认的生活不能自理或者不能完全自理的老年人，包含失智老年人"⟩
theorem rule_c1f051990a50_53 (e : Review) :
    assess check_c1f051990a50_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c1f051990a50_53.term = .yes ∧
      ((e.description check_c1f051990a50_53.meaning = .yes ∧ e.usage check_c1f051990a50_53.term = .no) ∨
       (e.description check_c1f051990a50_53.meaning = .no ∧ e.usage check_c1f051990a50_53.term = .yes)) :=
  conflict_iff check_c1f051990a50_53 e
example : tests check_c1f051990a50_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三条（节选）　本条例所称的城市道路，是指本市市区、建制镇和独立工业区范围内的主干路、次干路、支路、街坊路等道路设施和桥梁设施。
本法规术语与完整定义的双向比对
-/
def check_8bb03f697d33_3 : Rule :=
  ⟨"城市道路", "本市市区、建制镇和独立工业区范围内的主干路、次干路、支路、街坊路等道路设施和桥梁设施"⟩
theorem rule_8bb03f697d33_3 (e : Review) :
    assess check_8bb03f697d33_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8bb03f697d33_3.term = .yes ∧
      ((e.description check_8bb03f697d33_3.meaning = .yes ∧ e.usage check_8bb03f697d33_3.term = .no) ∨
       (e.description check_8bb03f697d33_3.meaning = .no ∧ e.usage check_8bb03f697d33_3.term = .yes)) :=
  conflict_iff check_8bb03f697d33_3 e
example : tests check_8bb03f697d33_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十五条（节选）　本条例所称非道路移动机械，是指不在道路上行驶的以汽油或者柴油为燃料的施工工程机械、农业机械等机械，如拖拉机、打桩机、发电机等。
本法规术语与完整定义的双向比对
-/
def check_9a0d228dba15_95 : Rule :=
  ⟨"非道路移动机械", "不在道路上行驶的以汽油或者柴油为燃料的施工工程机械、农业机械等机械，如拖拉机、打桩机、发电机等"⟩
theorem rule_9a0d228dba15_95 (e : Review) :
    assess check_9a0d228dba15_95 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9a0d228dba15_95.term = .yes ∧
      ((e.description check_9a0d228dba15_95.meaning = .yes ∧ e.usage check_9a0d228dba15_95.term = .no) ∨
       (e.description check_9a0d228dba15_95.meaning = .no ∧ e.usage check_9a0d228dba15_95.term = .yes)) :=
  conflict_iff check_9a0d228dba15_95 e
example : tests check_9a0d228dba15_95 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第五十条（节选）　本条例所称学校，是指普通中小学校、中等职业学校、特殊教育学校。
本法规术语与完整定义的双向比对
-/
def check_c3fd5a83cc88_50 : Rule :=
  ⟨"学校", "普通中小学校、中等职业学校、特殊教育学校"⟩
theorem rule_c3fd5a83cc88_50 (e : Review) :
    assess check_c3fd5a83cc88_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c3fd5a83cc88_50.term = .yes ∧
      ((e.description check_c3fd5a83cc88_50.meaning = .yes ∧ e.usage check_c3fd5a83cc88_50.term = .no) ∨
       (e.description check_c3fd5a83cc88_50.meaning = .no ∧ e.usage check_c3fd5a83cc88_50.term = .yes)) :=
  conflict_iff check_c3fd5a83cc88_50 e
example : tests check_c3fd5a83cc88_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第三十二条（节选）　本条例所称基层工会是指企业、事业单位、机关和其他社会组织等单位单独或者联合建立的工会组织，以及区域性、行业性工会联合会，开发区（工业园区）工会，乡镇（街道）工会，村（社区）工会等。
本法规术语与完整定义的双向比对
-/
def check_6583d99f1c45_32 : Rule :=
  ⟨"基层工会", "企业、事业单位、机关和其他社会组织等单位单独或者联合建立的工会组织，以及区域性、行业性工会联合会，开发区（工业园区）工会，乡镇（街道）工会，村（社区）工会等"⟩
theorem rule_6583d99f1c45_32 (e : Review) :
    assess check_6583d99f1c45_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6583d99f1c45_32.term = .yes ∧
      ((e.description check_6583d99f1c45_32.meaning = .yes ∧ e.usage check_6583d99f1c45_32.term = .no) ∨
       (e.description check_6583d99f1c45_32.meaning = .no ∧ e.usage check_6583d99f1c45_32.term = .yes)) :=
  conflict_iff check_6583d99f1c45_32 e
example : tests check_6583d99f1c45_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十七条（节选）　本条例所称污水集中处理设施，是指收集、接纳、输送、处理、处置及利用城市污水的设施的总称，包括城镇污水处理厂、工业园区污水处理厂和农村污水处理站等。
本法规术语与完整定义的双向比对
-/
def check_6796228f520e_97 : Rule :=
  ⟨"污水集中处理设施", "收集、接纳、输送、处理、处置及利用城市污水的设施的总称，包括城镇污水处理厂、工业园区污水处理厂和农村污水处理站等"⟩
theorem rule_6796228f520e_97 (e : Review) :
    assess check_6796228f520e_97 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6796228f520e_97.term = .yes ∧
      ((e.description check_6796228f520e_97.meaning = .yes ∧ e.usage check_6796228f520e_97.term = .no) ∨
       (e.description check_6796228f520e_97.meaning = .no ∧ e.usage check_6796228f520e_97.term = .yes)) :=
  conflict_iff check_6796228f520e_97 e
example : tests check_6796228f520e_97 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第三十七条（节选）　本条例所称家庭成员是指公民的配偶和直系亲属。
本法规术语与完整定义的双向比对
-/
def check_56e5d664e1ad_37 : Rule :=
  ⟨"家庭成员", "公民的配偶和直系亲属"⟩
theorem rule_56e5d664e1ad_37 (e : Review) :
    assess check_56e5d664e1ad_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_56e5d664e1ad_37.term = .yes ∧
      ((e.description check_56e5d664e1ad_37.meaning = .yes ∧ e.usage check_56e5d664e1ad_37.term = .no) ∨
       (e.description check_56e5d664e1ad_37.meaning = .no ∧ e.usage check_56e5d664e1ad_37.term = .yes)) :=
  conflict_iff check_56e5d664e1ad_37 e
example : tests check_56e5d664e1ad_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二条（节选）　本条例所称蓄滞洪区，是指本市行政区域内临时贮存和调蓄洪水的青甸洼、盛庄洼、黄庄洼、大黄堡洼、永定河泛区、三角淀、七里海、东淀、文安洼、贾口洼、团泊洼、大港行洪道、淀北等十三处低洼地区。
本法规术语与完整定义的双向比对
-/
def check_0445e0254d69_2 : Rule :=
  ⟨"蓄滞洪区", "本市行政区域内临时贮存和调蓄洪水的青甸洼、盛庄洼、黄庄洼、大黄堡洼、永定河泛区、三角淀、七里海、东淀、文安洼、贾口洼、团泊洼、大港行洪道、淀北等十三处低洼地区"⟩
theorem rule_0445e0254d69_2 (e : Review) :
    assess check_0445e0254d69_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0445e0254d69_2.term = .yes ∧
      ((e.description check_0445e0254d69_2.meaning = .yes ∧ e.usage check_0445e0254d69_2.term = .no) ∨
       (e.description check_0445e0254d69_2.meaning = .no ∧ e.usage check_0445e0254d69_2.term = .yes)) :=
  conflict_iff check_0445e0254d69_2 e
example : tests check_0445e0254d69_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十五条（节选）　本条例所称港区，是指根据天津港口总体规划划定，用于港口建设、维护、经营、服务、管理等活动的水域和陆域。
本法规术语与完整定义的双向比对
-/
def check_82fe368a224f_35 : Rule :=
  ⟨"港区", "根据天津港口总体规划划定，用于港口建设、维护、经营、服务、管理等活动的水域和陆域"⟩
theorem rule_82fe368a224f_35 (e : Review) :
    assess check_82fe368a224f_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_82fe368a224f_35.term = .yes ∧
      ((e.description check_82fe368a224f_35.meaning = .yes ∧ e.usage check_82fe368a224f_35.term = .no) ∨
       (e.description check_82fe368a224f_35.meaning = .no ∧ e.usage check_82fe368a224f_35.term = .yes)) :=
  conflict_iff check_82fe368a224f_35 e
example : tests check_82fe368a224f_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
