import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三条（节选）　本条例所称警务辅助人员，是指根据社会治安形势发展和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_78a7762085a8_3 : Rule :=
  ⟨"警务辅助人员", "根据社会治安形势发展和公安工作实际需要，面向社会公开招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_78a7762085a8_3 (e : Review) :
    assess check_78a7762085a8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_78a7762085a8_3.term = .yes ∧
      ((e.description check_78a7762085a8_3.meaning = .yes ∧ e.usage check_78a7762085a8_3.term = .no) ∨
       (e.description check_78a7762085a8_3.meaning = .no ∧ e.usage check_78a7762085a8_3.term = .yes)) :=
  conflict_iff check_78a7762085a8_3 e
example : tests check_78a7762085a8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二条（节选）　本条例所称的农业机械，是指用于种植业、养殖业和农村的农副产品加工业的动力机械、作业机械和农用运输机械。
地方用语在完整释义下的个案归类
-/
def check_20cb3e65ad13_2 : Rule :=
  ⟨"农业机械", "用于种植业、养殖业和农村的农副产品加工业的动力机械、作业机械和农用运输机械"⟩
theorem rule_20cb3e65ad13_2 (e : Review) :
    assess check_20cb3e65ad13_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20cb3e65ad13_2.term = .yes ∧
      ((e.description check_20cb3e65ad13_2.meaning = .yes ∧ e.usage check_20cb3e65ad13_2.term = .no) ∨
       (e.description check_20cb3e65ad13_2.meaning = .no ∧ e.usage check_20cb3e65ad13_2.term = .yes)) :=
  conflict_iff check_20cb3e65ad13_2 e
example : tests check_20cb3e65ad13_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二条（节选）　本条例所称的农业机械，是指用于种植业、养殖业和农村的农副产品加工业的动力机械、作业机械和农用运输机械。
地方用语在完整释义下的个案归类
-/
def check_98bcad48424e_2 : Rule :=
  ⟨"农业机械", "用于种植业、养殖业和农村的农副产品加工业的动力机械、作业机械和农用运输机械"⟩
theorem rule_98bcad48424e_2 (e : Review) :
    assess check_98bcad48424e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_98bcad48424e_2.term = .yes ∧
      ((e.description check_98bcad48424e_2.meaning = .yes ∧ e.usage check_98bcad48424e_2.term = .no) ∨
       (e.description check_98bcad48424e_2.meaning = .no ∧ e.usage check_98bcad48424e_2.term = .yes)) :=
  conflict_iff check_98bcad48424e_2 e
example : tests check_98bcad48424e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二条（节选）　本条例所称农业环境保护，是指对影响农业生产和发展的土地、水、大气、生物等生态环境的保护。
地方用语在完整释义下的个案归类
-/
def check_5daa6db1bd0f_2 : Rule :=
  ⟨"农业环境保护", "对影响农业生产和发展的土地、水、大气、生物等生态环境的保护"⟩
theorem rule_5daa6db1bd0f_2 (e : Review) :
    assess check_5daa6db1bd0f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5daa6db1bd0f_2.term = .yes ∧
      ((e.description check_5daa6db1bd0f_2.meaning = .yes ∧ e.usage check_5daa6db1bd0f_2.term = .no) ∨
       (e.description check_5daa6db1bd0f_2.meaning = .no ∧ e.usage check_5daa6db1bd0f_2.term = .yes)) :=
  conflict_iff check_5daa6db1bd0f_2 e
example : tests check_5daa6db1bd0f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第四十一条（节选）　本条例所称的动物，是指家畜家禽和人工饲养、合法捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_423421a802a5_41 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、合法捕获的其他动物"⟩
theorem rule_423421a802a5_41 (e : Review) :
    assess check_423421a802a5_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_423421a802a5_41.term = .yes ∧
      ((e.description check_423421a802a5_41.meaning = .yes ∧ e.usage check_423421a802a5_41.term = .no) ∨
       (e.description check_423421a802a5_41.meaning = .no ∧ e.usage check_423421a802a5_41.term = .yes)) :=
  conflict_iff check_423421a802a5_41 e
example : tests check_423421a802a5_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第三条（节选）　本条例所称劳动监察，是指县级以上人民政府人力资源和社会保障行政部门（以下简称人力资源社会保障行政部门）依法对用人单位和中介服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，和对违法行为进行查处的行政行为。
地方用语在完整释义下的个案归类
-/
def check_3721f41a2614_3 : Rule :=
  ⟨"劳动监察", "县级以上人民政府人力资源和社会保障行政部门（以下简称人力资源社会保障行政部门）依法对用人单位和中介服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，和对违法行为进行查处的行政行为"⟩
theorem rule_3721f41a2614_3 (e : Review) :
    assess check_3721f41a2614_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3721f41a2614_3.term = .yes ∧
      ((e.description check_3721f41a2614_3.meaning = .yes ∧ e.usage check_3721f41a2614_3.term = .no) ∨
       (e.description check_3721f41a2614_3.meaning = .no ∧ e.usage check_3721f41a2614_3.term = .yes)) :=
  conflict_iff check_3721f41a2614_3 e
example : tests check_3721f41a2614_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第三条（节选）　本条例所称的园艺植物新品种，是指经过人工培育或者对发现的野生植物加以开发，具备新颖性、特异性、一致性和稳定性并有适当命名、尚未授予中华人民共和国植物新品种权的园艺植物品种。
地方用语在完整释义下的个案归类
-/
def check_d5fb545428a6_3 : Rule :=
  ⟨"园艺植物新品种", "经过人工培育或者对发现的野生植物加以开发，具备新颖性、特异性、一致性和稳定性并有适当命名、尚未授予中华人民共和国植物新品种权的园艺植物品种"⟩
theorem rule_d5fb545428a6_3 (e : Review) :
    assess check_d5fb545428a6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d5fb545428a6_3.term = .yes ∧
      ((e.description check_d5fb545428a6_3.meaning = .yes ∧ e.usage check_d5fb545428a6_3.term = .no) ∨
       (e.description check_d5fb545428a6_3.meaning = .no ∧ e.usage check_d5fb545428a6_3.term = .yes)) :=
  conflict_iff check_d5fb545428a6_3 e
example : tests check_d5fb545428a6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三条（节选）　本条例所称征兵工作，是指平时依照法律、法规规定，将适龄公民征集到部队服现役所进行的宣传教育、兵役登记、体格检查、政治审查和对新兵的审定、交接、运送等工作。
地方用语在完整释义下的个案归类
-/
def check_4cf538d97d2c_3 : Rule :=
  ⟨"征兵工作", "平时依照法律、法规规定，将适龄公民征集到部队服现役所进行的宣传教育、兵役登记、体格检查、政治审查和对新兵的审定、交接、运送等工作"⟩
theorem rule_4cf538d97d2c_3 (e : Review) :
    assess check_4cf538d97d2c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4cf538d97d2c_3.term = .yes ∧
      ((e.description check_4cf538d97d2c_3.meaning = .yes ∧ e.usage check_4cf538d97d2c_3.term = .no) ∨
       (e.description check_4cf538d97d2c_3.meaning = .no ∧ e.usage check_4cf538d97d2c_3.term = .yes)) :=
  conflict_iff check_4cf538d97d2c_3 e
example : tests check_4cf538d97d2c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三条（节选）　本条例所称无线电台，是指开展固定、移动、广播电视、航空、气象、空间、射电天文等无线电业务所需的发射设备、发射与接收的组合设备及其网络。
地方用语在完整释义下的个案归类
-/
def check_aeea00442006_3 : Rule :=
  ⟨"无线电台", "开展固定、移动、广播电视、航空、气象、空间、射电天文等无线电业务所需的发射设备、发射与接收的组合设备及其网络"⟩
theorem rule_aeea00442006_3 (e : Review) :
    assess check_aeea00442006_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aeea00442006_3.term = .yes ∧
      ((e.description check_aeea00442006_3.meaning = .yes ∧ e.usage check_aeea00442006_3.term = .no) ∨
       (e.description check_aeea00442006_3.meaning = .no ∧ e.usage check_aeea00442006_3.term = .yes)) :=
  conflict_iff check_aeea00442006_3 e
example : tests check_aeea00442006_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第三十四条（节选）　本条例所称澄江化石，是指蕴含在澄江化石地中，在寒武纪早期形成并赋存于地层中动物和植物的实体化石及其遗迹化石。
地方用语在完整释义下的个案归类
-/
def check_f3783eef4937_34 : Rule :=
  ⟨"澄江化石", "蕴含在澄江化石地中，在寒武纪早期形成并赋存于地层中动物和植物的实体化石及其遗迹化石"⟩
theorem rule_f3783eef4937_34 (e : Review) :
    assess check_f3783eef4937_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f3783eef4937_34.term = .yes ∧
      ((e.description check_f3783eef4937_34.meaning = .yes ∧ e.usage check_f3783eef4937_34.term = .no) ∨
       (e.description check_f3783eef4937_34.meaning = .no ∧ e.usage check_f3783eef4937_34.term = .yes)) :=
  conflict_iff check_f3783eef4937_34 e
example : tests check_f3783eef4937_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三条（节选）　本条例所称的非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_f5ea3bef7e3b_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_f5ea3bef7e3b_3 (e : Review) :
    assess check_f5ea3bef7e3b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f5ea3bef7e3b_3.term = .yes ∧
      ((e.description check_f5ea3bef7e3b_3.meaning = .yes ∧ e.usage check_f5ea3bef7e3b_3.term = .no) ∨
       (e.description check_f5ea3bef7e3b_3.meaning = .no ∧ e.usage check_f5ea3bef7e3b_3.term = .yes)) :=
  conflict_iff check_f5ea3bef7e3b_3 e
example : tests check_f5ea3bef7e3b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
