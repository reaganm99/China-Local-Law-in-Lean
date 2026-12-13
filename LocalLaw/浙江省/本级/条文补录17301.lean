import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三条（节选）　本条例所称辅警，是指纳入核定的用人额度管理并面向社会公开招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_27ae4f0e088d_3 : Rule :=
  ⟨"辅警", "纳入核定的用人额度管理并面向社会公开招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_27ae4f0e088d_3 (e : Review) :
    assess check_27ae4f0e088d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27ae4f0e088d_3.term = .yes ∧
      ((e.description check_27ae4f0e088d_3.meaning = .yes ∧ e.usage check_27ae4f0e088d_3.term = .no) ∨
       (e.description check_27ae4f0e088d_3.meaning = .no ∧ e.usage check_27ae4f0e088d_3.term = .yes)) :=
  conflict_iff check_27ae4f0e088d_3 e
example : tests check_27ae4f0e088d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二条（节选）　本条例所称农作物，是指粮食、棉花、油料（木本油料除外）、麻料、糖料、蔬菜、茶树、桑树、烟草、草类、绿肥、食用菌等作物，以及按照国家规定列入农作物范围的果树、花卉和中药材。
地方用语在完整释义下的个案归类
-/
def check_25fcea670052_2 : Rule :=
  ⟨"农作物", "粮食、棉花、油料（木本油料除外）、麻料、糖料、蔬菜、茶树、桑树、烟草、草类、绿肥、食用菌等作物，以及按照国家规定列入农作物范围的果树、花卉和中药材"⟩
theorem rule_25fcea670052_2 (e : Review) :
    assess check_25fcea670052_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_25fcea670052_2.term = .yes ∧
      ((e.description check_25fcea670052_2.meaning = .yes ∧ e.usage check_25fcea670052_2.term = .no) ∨
       (e.description check_25fcea670052_2.meaning = .no ∧ e.usage check_25fcea670052_2.term = .yes)) :=
  conflict_iff check_25fcea670052_2 e
example : tests check_25fcea670052_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二条（节选）　本条例所称土地监察，是指县级以上人民政府土地管理部门（以下简称土地管理部门）依法对本行政区域内土地管理法律、法规的贯彻实施情况进行监督检查，以及对土地违法行为进行处罚的行政执法活动。
地方用语在完整释义下的个案归类
-/
def check_148161758c79_2 : Rule :=
  ⟨"土地监察", "县级以上人民政府土地管理部门（以下简称土地管理部门）依法对本行政区域内土地管理法律、法规的贯彻实施情况进行监督检查，以及对土地违法行为进行处罚的行政执法活动"⟩
theorem rule_148161758c79_2 (e : Review) :
    assess check_148161758c79_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_148161758c79_2.term = .yes ∧
      ((e.description check_148161758c79_2.meaning = .yes ∧ e.usage check_148161758c79_2.term = .no) ∨
       (e.description check_148161758c79_2.meaning = .no ∧ e.usage check_148161758c79_2.term = .yes)) :=
  conflict_iff check_148161758c79_2 e
example : tests check_148161758c79_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_f05d2daff2d5_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动"⟩
theorem rule_f05d2daff2d5_2 (e : Review) :
    assess check_f05d2daff2d5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f05d2daff2d5_2.term = .yes ∧
      ((e.description check_f05d2daff2d5_2.meaning = .yes ∧ e.usage check_f05d2daff2d5_2.term = .no) ∨
       (e.description check_f05d2daff2d5_2.meaning = .no ∧ e.usage check_f05d2daff2d5_2.term = .yes)) :=
  conflict_iff check_f05d2daff2d5_2 e
example : tests check_f05d2daff2d5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第二条（节选）　本规定所称长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通），是指在长三角区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域，实现社会保障卡一卡多用、跨省通用。
地方用语在完整释义下的个案归类
-/
def check_5b730631ccdc_2 : Rule :=
  ⟨"长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通）", "在长三角区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域，实现社会保障卡一卡多用、跨省通用"⟩
theorem rule_5b730631ccdc_2 (e : Review) :
    assess check_5b730631ccdc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5b730631ccdc_2.term = .yes ∧
      ((e.description check_5b730631ccdc_2.meaning = .yes ∧ e.usage check_5b730631ccdc_2.term = .no) ∨
       (e.description check_5b730631ccdc_2.meaning = .no ∧ e.usage check_5b730631ccdc_2.term = .yes)) :=
  conflict_iff check_5b730631ccdc_2 e
example : tests check_5b730631ccdc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十条（节选）　本条例所称数字基础设施，是指以信息技术为支撑、以信息网络为基础，为经济、社会发展及居民生活提供感知、传输、存储、计算及融合应用等基础性信息服务的公共设施体系，主要包括信息网络基础设施、算力基础设施、新技术基础设施、融合基础设施、信息安全基础设施等。
地方用语在完整释义下的个案归类
-/
def check_8874c67ea657_10 : Rule :=
  ⟨"数字基础设施", "以信息技术为支撑、以信息网络为基础，为经济、社会发展及居民生活提供感知、传输、存储、计算及融合应用等基础性信息服务的公共设施体系，主要包括信息网络基础设施、算力基础设施、新技术基础设施、融合基础设施、信息安全基础设施等"⟩
theorem rule_8874c67ea657_10 (e : Review) :
    assess check_8874c67ea657_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8874c67ea657_10.term = .yes ∧
      ((e.description check_8874c67ea657_10.meaning = .yes ∧ e.usage check_8874c67ea657_10.term = .no) ∨
       (e.description check_8874c67ea657_10.meaning = .no ∧ e.usage check_8874c67ea657_10.term = .yes)) :=
  conflict_iff check_8874c67ea657_10 e
example : tests check_8874c67ea657_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第二十三条（节选）　本条例所称数字产业化，是指现代信息技术通过市场化应用，形成电子信息制造业、软件和信息技术服务业、电信广播卫星传输服务业和互联网服务业等数字产业。
地方用语在完整释义下的个案归类
-/
def check_8874c67ea657_23 : Rule :=
  ⟨"数字产业化", "现代信息技术通过市场化应用，形成电子信息制造业、软件和信息技术服务业、电信广播卫星传输服务业和互联网服务业等数字产业"⟩
theorem rule_8874c67ea657_23 (e : Review) :
    assess check_8874c67ea657_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8874c67ea657_23.term = .yes ∧
      ((e.description check_8874c67ea657_23.meaning = .yes ∧ e.usage check_8874c67ea657_23.term = .no) ∨
       (e.description check_8874c67ea657_23.meaning = .no ∧ e.usage check_8874c67ea657_23.term = .yes)) :=
  conflict_iff check_8874c67ea657_23 e
example : tests check_8874c67ea657_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第二十六条（节选）　本条例所称无线电管理技术设施，是指利用技术手段执行无线电管理任务的各类设施（含附属设施），包括固定、移动无线电监测台（站），无线电监测检测设备等。
地方用语在完整释义下的个案归类
-/
def check_733d5bc98035_26 : Rule :=
  ⟨"无线电管理技术设施", "利用技术手段执行无线电管理任务的各类设施（含附属设施），包括固定、移动无线电监测台（站），无线电监测检测设备等"⟩
theorem rule_733d5bc98035_26 (e : Review) :
    assess check_733d5bc98035_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_733d5bc98035_26.term = .yes ∧
      ((e.description check_733d5bc98035_26.meaning = .yes ∧ e.usage check_733d5bc98035_26.term = .no) ∨
       (e.description check_733d5bc98035_26.meaning = .no ∧ e.usage check_733d5bc98035_26.term = .yes)) :=
  conflict_iff check_733d5bc98035_26 e
example : tests check_733d5bc98035_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三条（节选）　本条例所称检验机构，是指向社会提供检验服务的技术服务组织及其分支机构。
地方用语在完整释义下的个案归类
-/
def check_07db8d648960_3 : Rule :=
  ⟨"检验机构", "向社会提供检验服务的技术服务组织及其分支机构"⟩
theorem rule_07db8d648960_3 (e : Review) :
    assess check_07db8d648960_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_07db8d648960_3.term = .yes ∧
      ((e.description check_07db8d648960_3.meaning = .yes ∧ e.usage check_07db8d648960_3.term = .no) ∨
       (e.description check_07db8d648960_3.meaning = .no ∧ e.usage check_07db8d648960_3.term = .yes)) :=
  conflict_iff check_07db8d648960_3 e
example : tests check_07db8d648960_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三条（节选）　本条例所称爱国卫生工作，是指为改善卫生环境和公民生活质量，预防和减少疾病，提高公民健康素养和健康水平而开展的社会性、群众性卫生活动，包括农村改水改厕、病媒生物预防控制、健康促进与教育、环境卫生治理、卫生创建等工作。
地方用语在完整释义下的个案归类
-/
def check_798d0aa54709_3 : Rule :=
  ⟨"爱国卫生工作", "为改善卫生环境和公民生活质量，预防和减少疾病，提高公民健康素养和健康水平而开展的社会性、群众性卫生活动，包括农村改水改厕、病媒生物预防控制、健康促进与教育、环境卫生治理、卫生创建等工作"⟩
theorem rule_798d0aa54709_3 (e : Review) :
    assess check_798d0aa54709_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_798d0aa54709_3.term = .yes ∧
      ((e.description check_798d0aa54709_3.meaning = .yes ∧ e.usage check_798d0aa54709_3.term = .no) ∨
       (e.description check_798d0aa54709_3.meaning = .no ∧ e.usage check_798d0aa54709_3.term = .yes)) :=
  conflict_iff check_798d0aa54709_3 e
example : tests check_798d0aa54709_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十八条（节选）　本条例所称业主，是指房屋等物业的所有权人。
地方用语在完整释义下的个案归类
-/
def check_5c9164b4ade8_58 : Rule :=
  ⟨"业主", "房屋等物业的所有权人"⟩
theorem rule_5c9164b4ade8_58 (e : Review) :
    assess check_5c9164b4ade8_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c9164b4ade8_58.term = .yes ∧
      ((e.description check_5c9164b4ade8_58.meaning = .yes ∧ e.usage check_5c9164b4ade8_58.term = .no) ∨
       (e.description check_5c9164b4ade8_58.meaning = .no ∧ e.usage check_5c9164b4ade8_58.term = .yes)) :=
  conflict_iff check_5c9164b4ade8_58 e
example : tests check_5c9164b4ade8_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十七条（节选）　本条例所称排污单位，是指排放污染物的企业事业单位和其他生产经营者。
地方用语在完整释义下的个案归类
-/
def check_2f965052cd82_67 : Rule :=
  ⟨"排污单位", "排放污染物的企业事业单位和其他生产经营者"⟩
theorem rule_2f965052cd82_67 (e : Review) :
    assess check_2f965052cd82_67 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2f965052cd82_67.term = .yes ∧
      ((e.description check_2f965052cd82_67.meaning = .yes ∧ e.usage check_2f965052cd82_67.term = .no) ∨
       (e.description check_2f965052cd82_67.meaning = .no ∧ e.usage check_2f965052cd82_67.term = .yes)) :=
  conflict_iff check_2f965052cd82_67 e
example : tests check_2f965052cd82_67 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
