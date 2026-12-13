import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二条（节选）　本条例所称西安城墙是指明代城墙墙体、城门、附属建筑、护城河及其遗址遗迹。
本法规术语与完整定义的双向比对
-/
def check_277ff1d04d15_2 : Rule :=
  ⟨"西安城墙", "明代城墙墙体、城门、附属建筑、护城河及其遗址遗迹"⟩
theorem rule_277ff1d04d15_2 (e : Review) :
    assess check_277ff1d04d15_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_277ff1d04d15_2.term = .yes ∧
      ((e.description check_277ff1d04d15_2.meaning = .yes ∧ e.usage check_277ff1d04d15_2.term = .no) ∨
       (e.description check_277ff1d04d15_2.meaning = .no ∧ e.usage check_277ff1d04d15_2.term = .yes)) :=
  conflict_iff check_277ff1d04d15_2 e
example : tests check_277ff1d04d15_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二条（节选）　本条例所称公园，是指具有良好的园林景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩和防灾避险等功能，并向公众开放的场所，包括综合公园、专类公园和社区公园等。
本法规术语与完整定义的双向比对
-/
def check_429505fb179b_2 : Rule :=
  ⟨"公园", "具有良好的园林景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩和防灾避险等功能，并向公众开放的场所，包括综合公园、专类公园和社区公园等"⟩
theorem rule_429505fb179b_2 (e : Review) :
    assess check_429505fb179b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_429505fb179b_2.term = .yes ∧
      ((e.description check_429505fb179b_2.meaning = .yes ∧ e.usage check_429505fb179b_2.term = .no) ∨
       (e.description check_429505fb179b_2.meaning = .no ∧ e.usage check_429505fb179b_2.term = .yes)) :=
  conflict_iff check_429505fb179b_2 e
example : tests check_429505fb179b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第三条（节选）　本条例所称出租汽车，是指取得营运资格，可在道路上巡游揽客，根据乘客意愿提供客运服务，按照行驶里程、时间计价收费的五座小型客车。
本法规术语与完整定义的双向比对
-/
def check_64a2967834fa_3 : Rule :=
  ⟨"出租汽车", "取得营运资格，可在道路上巡游揽客，根据乘客意愿提供客运服务，按照行驶里程、时间计价收费的五座小型客车"⟩
theorem rule_64a2967834fa_3 (e : Review) :
    assess check_64a2967834fa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_64a2967834fa_3.term = .yes ∧
      ((e.description check_64a2967834fa_3.meaning = .yes ∧ e.usage check_64a2967834fa_3.term = .no) ∨
       (e.description check_64a2967834fa_3.meaning = .no ∧ e.usage check_64a2967834fa_3.term = .yes)) :=
  conflict_iff check_64a2967834fa_3 e
example : tests check_64a2967834fa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨等城市快速轨道公共客运系统。
本法规术语与完整定义的双向比对
-/
def check_8b2372de0ece_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨等城市快速轨道公共客运系统"⟩
theorem rule_8b2372de0ece_3 (e : Review) :
    assess check_8b2372de0ece_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b2372de0ece_3.term = .yes ∧
      ((e.description check_8b2372de0ece_3.meaning = .yes ∧ e.usage check_8b2372de0ece_3.term = .no) ∨
       (e.description check_8b2372de0ece_3.meaning = .no ∧ e.usage check_8b2372de0ece_3.term = .yes)) :=
  conflict_iff check_8b2372de0ece_3 e
example : tests check_8b2372de0ece_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第七十一条（节选）　本条例所称城市轨道交通设施，是指城市轨道交通的轨道、路基、隧道、高架、车站、控制中心、车辆段、停车场、车辆、机电设备、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施。
本法规术语与完整定义的双向比对
-/
def check_8b2372de0ece_71 : Rule :=
  ⟨"城市轨道交通设施", "城市轨道交通的轨道、路基、隧道、高架、车站、控制中心、车辆段、停车场、车辆、机电设备、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施"⟩
theorem rule_8b2372de0ece_71 (e : Review) :
    assess check_8b2372de0ece_71 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b2372de0ece_71.term = .yes ∧
      ((e.description check_8b2372de0ece_71.meaning = .yes ∧ e.usage check_8b2372de0ece_71.term = .no) ∨
       (e.description check_8b2372de0ece_71.meaning = .no ∧ e.usage check_8b2372de0ece_71.term = .yes)) :=
  conflict_iff check_8b2372de0ece_71 e
example : tests check_8b2372de0ece_71 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三条（节选）　本条例所称的外商投资企业是指中外合资经营企业、中外合作经营企业和外资企业。
本法规术语与完整定义的双向比对
-/
def check_8c883f548e4a_3 : Rule :=
  ⟨"外商投资企业", "中外合资经营企业、中外合作经营企业和外资企业"⟩
theorem rule_8c883f548e4a_3 (e : Review) :
    assess check_8c883f548e4a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8c883f548e4a_3.term = .yes ∧
      ((e.description check_8c883f548e4a_3.meaning = .yes ∧ e.usage check_8c883f548e4a_3.term = .no) ∨
       (e.description check_8c883f548e4a_3.meaning = .no ∧ e.usage check_8c883f548e4a_3.term = .yes)) :=
  conflict_iff check_8c883f548e4a_3 e
example : tests check_8c883f548e4a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十九条（节选）　本规定所称物业服务人，是指物业服务企业和其他管理人。
本法规术语与完整定义的双向比对
-/
def check_077758eb21d3_29 : Rule :=
  ⟨"物业服务人", "物业服务企业和其他管理人"⟩
theorem rule_077758eb21d3_29 (e : Review) :
    assess check_077758eb21d3_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_077758eb21d3_29.term = .yes ∧
      ((e.description check_077758eb21d3_29.meaning = .yes ∧ e.usage check_077758eb21d3_29.term = .no) ∨
       (e.description check_077758eb21d3_29.meaning = .no ∧ e.usage check_077758eb21d3_29.term = .yes)) :=
  conflict_iff check_077758eb21d3_29 e
example : tests check_077758eb21d3_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第三条（节选）　本条例所称工业节能，是指通过加强工业用能管理，在工业领域各个环节采取降低能源消耗、减少污染物排放等措施，高效合理地利用能源。
本法规术语与完整定义的双向比对
-/
def check_a705fd01a9b7_3 : Rule :=
  ⟨"工业节能", "通过加强工业用能管理，在工业领域各个环节采取降低能源消耗、减少污染物排放等措施，高效合理地利用能源"⟩
theorem rule_a705fd01a9b7_3 (e : Review) :
    assess check_a705fd01a9b7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a705fd01a9b7_3.term = .yes ∧
      ((e.description check_a705fd01a9b7_3.meaning = .yes ∧ e.usage check_a705fd01a9b7_3.term = .no) ∨
       (e.description check_a705fd01a9b7_3.meaning = .no ∧ e.usage check_a705fd01a9b7_3.term = .yes)) :=
  conflict_iff check_a705fd01a9b7_3 e
example : tests check_a705fd01a9b7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二条（节选）　本条例所称开发区是指西安高新技术产业开发区和西安经济技术开发区。
本法规术语与完整定义的双向比对
-/
def check_55d766e71e23_2 : Rule :=
  ⟨"开发区", "西安高新技术产业开发区和西安经济技术开发区"⟩
theorem rule_55d766e71e23_2 (e : Review) :
    assess check_55d766e71e23_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_55d766e71e23_2.term = .yes ∧
      ((e.description check_55d766e71e23_2.meaning = .yes ∧ e.usage check_55d766e71e23_2.term = .no) ∨
       (e.description check_55d766e71e23_2.meaning = .no ∧ e.usage check_55d766e71e23_2.term = .yes)) :=
  conflict_iff check_55d766e71e23_2 e
example : tests check_55d766e71e23_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第五十九条（节选）　本条例所称门头牌匾，是指单位、个体工商户设置的与依法核准登记的名称相符的标牌、标志、指示牌、匾额、镂空字、霓虹灯、垂直灯箱等设施。
本法规术语与完整定义的双向比对
-/
def check_99a294d7202d_59 : Rule :=
  ⟨"门头牌匾", "单位、个体工商户设置的与依法核准登记的名称相符的标牌、标志、指示牌、匾额、镂空字、霓虹灯、垂直灯箱等设施"⟩
theorem rule_99a294d7202d_59 (e : Review) :
    assess check_99a294d7202d_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_99a294d7202d_59.term = .yes ∧
      ((e.description check_99a294d7202d_59.meaning = .yes ∧ e.usage check_99a294d7202d_59.term = .no) ∨
       (e.description check_99a294d7202d_59.meaning = .no ∧ e.usage check_99a294d7202d_59.term = .yes)) :=
  conflict_iff check_99a294d7202d_59 e
example : tests check_99a294d7202d_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三条（节选）　本条例所称停车场，是指供各类机动车停放的场所，包括公共停车场、专用停车场、道路路内停车泊位。
本法规术语与完整定义的双向比对
-/
def check_e298ba20766e_3 : Rule :=
  ⟨"停车场", "供各类机动车停放的场所，包括公共停车场、专用停车场、道路路内停车泊位"⟩
theorem rule_e298ba20766e_3 (e : Review) :
    assess check_e298ba20766e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e298ba20766e_3.term = .yes ∧
      ((e.description check_e298ba20766e_3.meaning = .yes ∧ e.usage check_e298ba20766e_3.term = .no) ∨
       (e.description check_e298ba20766e_3.meaning = .no ∧ e.usage check_e298ba20766e_3.term = .yes)) :=
  conflict_iff check_e298ba20766e_3 e
example : tests check_e298ba20766e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二条（节选）　本条例所称的黑河引水系统，是指通过黑河引水管渠向城市供水的引水、蓄水设施及水源保护区。
本法规术语与完整定义的双向比对
-/
def check_f1c3fa3435d7_2 : Rule :=
  ⟨"黑河引水系统", "通过黑河引水管渠向城市供水的引水、蓄水设施及水源保护区"⟩
theorem rule_f1c3fa3435d7_2 (e : Review) :
    assess check_f1c3fa3435d7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1c3fa3435d7_2.term = .yes ∧
      ((e.description check_f1c3fa3435d7_2.meaning = .yes ∧ e.usage check_f1c3fa3435d7_2.term = .no) ∨
       (e.description check_f1c3fa3435d7_2.meaning = .no ∧ e.usage check_f1c3fa3435d7_2.term = .yes)) :=
  conflict_iff check_f1c3fa3435d7_2 e
example : tests check_f1c3fa3435d7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
