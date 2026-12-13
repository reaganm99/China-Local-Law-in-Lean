import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二条（节选）　本条例所称土地监察，是指县级以上人民政府土地行政主管部门和乡（镇）人民政府，依法对单位和个人执行、遵守土地法律、法规、规章（以下简称土地法规）情况进行监督检查，并对违反土地法规的行为进行查处的活动。
地方用语在完整释义下的个案归类
-/
def check_f912aa76fab2_2 : Rule :=
  ⟨"土地监察", "县级以上人民政府土地行政主管部门和乡（镇）人民政府，依法对单位和个人执行、遵守土地法律、法规、规章（以下简称土地法规）情况进行监督检查，并对违反土地法规的行为进行查处的活动"⟩
theorem rule_f912aa76fab2_2 (e : Review) :
    assess check_f912aa76fab2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f912aa76fab2_2.term = .yes ∧
      ((e.description check_f912aa76fab2_2.meaning = .yes ∧ e.usage check_f912aa76fab2_2.term = .no) ∨
       (e.description check_f912aa76fab2_2.meaning = .no ∧ e.usage check_f912aa76fab2_2.term = .yes)) :=
  conflict_iff check_f912aa76fab2_2 e
example : tests check_f912aa76fab2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二条（节选）　本办法所称农业技术，是指应用于种植业、林业、畜牧业、特产业、渔业的科研成果和实用技术。
地方用语在完整释义下的个案归类
-/
def check_d713a09afa9a_2 : Rule :=
  ⟨"农业技术", "应用于种植业、林业、畜牧业、特产业、渔业的科研成果和实用技术"⟩
theorem rule_d713a09afa9a_2 (e : Review) :
    assess check_d713a09afa9a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d713a09afa9a_2.term = .yes ∧
      ((e.description check_d713a09afa9a_2.meaning = .yes ∧ e.usage check_d713a09afa9a_2.term = .no) ∨
       (e.description check_d713a09afa9a_2.meaning = .no ∧ e.usage check_d713a09afa9a_2.term = .yes)) :=
  conflict_iff check_d713a09afa9a_2 e
example : tests check_d713a09afa9a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三条（节选）　本条例所称动物，是指家畜家禽和人工饲养、捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_788e56ce49a4_3 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、捕获的其他动物"⟩
theorem rule_788e56ce49a4_3 (e : Review) :
    assess check_788e56ce49a4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_788e56ce49a4_3.term = .yes ∧
      ((e.description check_788e56ce49a4_3.meaning = .yes ∧ e.usage check_788e56ce49a4_3.term = .no) ∨
       (e.description check_788e56ce49a4_3.meaning = .no ∧ e.usage check_788e56ce49a4_3.term = .yes)) :=
  conflict_iff check_788e56ce49a4_3 e
example : tests check_788e56ce49a4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三条（节选）　本条例所称红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的物质资源和非物质资源。
地方用语在完整释义下的个案归类
-/
def check_72d025b3457e_3 : Rule :=
  ⟨"红色资源", "中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的物质资源和非物质资源"⟩
theorem rule_72d025b3457e_3 (e : Review) :
    assess check_72d025b3457e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_72d025b3457e_3.term = .yes ∧
      ((e.description check_72d025b3457e_3.meaning = .yes ∧ e.usage check_72d025b3457e_3.term = .no) ∨
       (e.description check_72d025b3457e_3.meaning = .no ∧ e.usage check_72d025b3457e_3.term = .yes)) :=
  conflict_iff check_72d025b3457e_3 e
example : tests check_72d025b3457e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二条（节选）　本条例所称罚没财物是指行政机关、司法机关、法律、法规授权的具有管理公共事务职能的组织以及行政机关依据法律、法规或者规章的规定委托的组织（以下统称执法机关）依法对自然人、法人或者其他组织（以下统称当事人）实施罚金、罚款和没收违法所得、非法财物以及其他财产所取得的款项和物品。
地方用语在完整释义下的个案归类
-/
def check_f01f6b2c7517_2 : Rule :=
  ⟨"罚没财物", "行政机关、司法机关、法律、法规授权的具有管理公共事务职能的组织以及行政机关依据法律、法规或者规章的规定委托的组织（以下统称执法机关）依法对自然人、法人或者其他组织（以下统称当事人）实施罚金、罚款和没收违法所得、非法财物以及其他财产所取得的款项和物品"⟩
theorem rule_f01f6b2c7517_2 (e : Review) :
    assess check_f01f6b2c7517_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f01f6b2c7517_2.term = .yes ∧
      ((e.description check_f01f6b2c7517_2.meaning = .yes ∧ e.usage check_f01f6b2c7517_2.term = .no) ∨
       (e.description check_f01f6b2c7517_2.meaning = .no ∧ e.usage check_f01f6b2c7517_2.term = .yes)) :=
  conflict_iff check_f01f6b2c7517_2 e
example : tests check_f01f6b2c7517_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二条（节选）　本条例所称自然保护区，是指对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体，依法划出一定面积予以特殊保护和管理的区域。
地方用语在完整释义下的个案归类
-/
def check_28637dc7c46c_2 : Rule :=
  ⟨"自然保护区", "对有代表性的自然生态系统、珍稀濒危野生动植物物种的天然集中分布区、有特殊意义的自然遗迹等保护对象所在的陆地、陆地水体，依法划出一定面积予以特殊保护和管理的区域"⟩
theorem rule_28637dc7c46c_2 (e : Review) :
    assess check_28637dc7c46c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28637dc7c46c_2.term = .yes ∧
      ((e.description check_28637dc7c46c_2.meaning = .yes ∧ e.usage check_28637dc7c46c_2.term = .no) ∨
       (e.description check_28637dc7c46c_2.meaning = .no ∧ e.usage check_28637dc7c46c_2.term = .yes)) :=
  conflict_iff check_28637dc7c46c_2 e
example : tests check_28637dc7c46c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第六十一条（节选）　本条例所称城市公共供水，是指城市自来水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水。
地方用语在完整释义下的个案归类
-/
def check_79cf5b887d7a_61 : Rule :=
  ⟨"城市公共供水", "城市自来水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水"⟩
theorem rule_79cf5b887d7a_61 (e : Review) :
    assess check_79cf5b887d7a_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_79cf5b887d7a_61.term = .yes ∧
      ((e.description check_79cf5b887d7a_61.meaning = .yes ∧ e.usage check_79cf5b887d7a_61.term = .no) ∨
       (e.description check_79cf5b887d7a_61.meaning = .no ∧ e.usage check_79cf5b887d7a_61.term = .yes)) :=
  conflict_iff check_79cf5b887d7a_61 e
example : tests check_79cf5b887d7a_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二条（节选）　本条例所称见义勇为是指公民在法定职责或者约定义务之外，为维护公共利益和他人人身、财产安全，不顾个人安危，与正在发生的违法犯罪行为做斗争或者抢险救灾、救人等行为。
地方用语在完整释义下的个案归类
-/
def check_3fee857051a3_2 : Rule :=
  ⟨"见义勇为", "公民在法定职责或者约定义务之外，为维护公共利益和他人人身、财产安全，不顾个人安危，与正在发生的违法犯罪行为做斗争或者抢险救灾、救人等行为"⟩
theorem rule_3fee857051a3_2 (e : Review) :
    assess check_3fee857051a3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3fee857051a3_2.term = .yes ∧
      ((e.description check_3fee857051a3_2.meaning = .yes ∧ e.usage check_3fee857051a3_2.term = .no) ∨
       (e.description check_3fee857051a3_2.meaning = .no ∧ e.usage check_3fee857051a3_2.term = .yes)) :=
  conflict_iff check_3fee857051a3_2 e
example : tests check_3fee857051a3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_fbe185460fad_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_fbe185460fad_3 (e : Review) :
    assess check_fbe185460fad_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fbe185460fad_3.term = .yes ∧
      ((e.description check_fbe185460fad_3.meaning = .yes ∧ e.usage check_fbe185460fad_3.term = .no) ∨
       (e.description check_fbe185460fad_3.meaning = .no ∧ e.usage check_fbe185460fad_3.term = .yes)) :=
  conflict_iff check_fbe185460fad_3 e
example : tests check_fbe185460fad_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第三条（节选）　本条例所称预防职务犯罪工作，是指为防止国家工作人员贪污贿赂犯罪、渎职侵权犯罪，以及其他职务犯罪所开展的工作。
地方用语在完整释义下的个案归类
-/
def check_8459f33416d3_3 : Rule :=
  ⟨"预防职务犯罪工作", "为防止国家工作人员贪污贿赂犯罪、渎职侵权犯罪，以及其他职务犯罪所开展的工作"⟩
theorem rule_8459f33416d3_3 (e : Review) :
    assess check_8459f33416d3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8459f33416d3_3.term = .yes ∧
      ((e.description check_8459f33416d3_3.meaning = .yes ∧ e.usage check_8459f33416d3_3.term = .no) ∨
       (e.description check_8459f33416d3_3.meaning = .no ∧ e.usage check_8459f33416d3_3.term = .yes)) :=
  conflict_iff check_8459f33416d3_3 e
example : tests check_8459f33416d3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第二条（节选）　本条例所称珲春边境经济合作区（以下简称合作区），是指经中华人民共和国国务院批准设立的珲春边境经济合作区。
地方用语在完整释义下的个案归类
-/
def check_5f28983519d0_2 : Rule :=
  ⟨"珲春边境经济合作区（以下简称合作区）", "经中华人民共和国国务院批准设立的珲春边境经济合作区"⟩
theorem rule_5f28983519d0_2 (e : Review) :
    assess check_5f28983519d0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5f28983519d0_2.term = .yes ∧
      ((e.description check_5f28983519d0_2.meaning = .yes ∧ e.usage check_5f28983519d0_2.term = .no) ∨
       (e.description check_5f28983519d0_2.meaning = .no ∧ e.usage check_5f28983519d0_2.term = .yes)) :=
  conflict_iff check_5f28983519d0_2 e
example : tests check_5f28983519d0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
