import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第三条（节选）　本条例所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_e841f9f58b3b_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_e841f9f58b3b_3 (e : Evidence) :
    review check_e841f9f58b3b_3 e = .matched ↔ fits check_e841f9f58b3b_3 e :=
  matched_iff check_e841f9f58b3b_3 e
example : tests check_e841f9f58b3b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二条（节选）　本条例所称规划区，是指城市、镇、村庄的建成区以及因城乡发展和建设需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_a3a759068a4b_2 : Rule :=
  ⟨"规划区", "城市、镇、村庄的建成区以及因城乡发展和建设需要实行规划控制", "区域", []⟩
theorem rule_a3a759068a4b_2 (e : Evidence) :
    review check_a3a759068a4b_2 e = .matched ↔ fits check_a3a759068a4b_2 e :=
  matched_iff check_a3a759068a4b_2 e
example : tests check_a3a759068a4b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第四十六条（节选）　本条例所称大型户外广告（含大型招牌广告）是指任一边长大于等于4米，或者单面面积大于等于10平方米的广告设施。
定义的属类与限定语核对
-/
def check_093afb1bf54f_46 : Rule :=
  ⟨"大型户外广告（含大型招牌广告）", "任一边长大于等于4米，或者单面面积大于等于10平方米", "广告设施", []⟩
theorem rule_093afb1bf54f_46 (e : Evidence) :
    review check_093afb1bf54f_46 e = .matched ↔ fits check_093afb1bf54f_46 e :=
  matched_iff check_093afb1bf54f_46 e
example : tests check_093afb1bf54f_46 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十七条（节选）　本条例所称绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_c00ed16539d1_47 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_c00ed16539d1_47 (e : Evidence) :
    review check_c00ed16539d1_47 e = .matched ↔ fits check_c00ed16539d1_47 e :=
  matched_iff check_c00ed16539d1_47 e
example : tests check_c00ed16539d1_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十八条（节选）　本条例所称古树名木，是指树龄在百年以上的树木，以及珍贵、稀有或者具有历史、科学、文化价值，重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_c00ed16539d1_48 : Rule :=
  ⟨"古树名木", "树龄在百年以上的树木，以及珍贵、稀有或者具有历史、科学、文化价值，重要纪念意义", "树木", []⟩
theorem rule_c00ed16539d1_48 (e : Evidence) :
    review check_c00ed16539d1_48 e = .matched ↔ fits check_c00ed16539d1_48 e :=
  matched_iff check_c00ed16539d1_48 e
example : tests check_c00ed16539d1_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二条（节选）　本条例所称市本级政府投资项目，是指使用公共财政预算资金、政府性基金、财政专户管理的资金、政府融资资金以及法律、法规规定的其他财政性资金所建设的固定资产投资项目。
定义的属类与限定语核对
-/
def check_7af87f512e5e_2 : Rule :=
  ⟨"市本级政府投资项目", "使用公共财政预算资金、政府性基金、财政专户管理的资金、政府融资资金以及法律、法规规定的其他财政性资金所建设", "固定资产投资项目", []⟩
theorem rule_7af87f512e5e_2 (e : Evidence) :
    review check_7af87f512e5e_2 e = .matched ↔ fits check_7af87f512e5e_2 e :=
  matched_iff check_7af87f512e5e_2 e
example : tests check_7af87f512e5e_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第三条（节选）　本条例所称民宿，是指利用当地民居或者其他资源开办的，为消费者提供体验当地自然景观、历史文化及生产生活方式的小型住宿场所。
定义的属类与限定语核对
-/
def check_b15aa76890a7_3 : Rule :=
  ⟨"民宿", "利用当地民居或者其他资源开办的，为消费者提供体验当地自然景观、历史文化及生产生活方式", "小型住宿场所", []⟩
theorem rule_b15aa76890a7_3 (e : Evidence) :
    review check_b15aa76890a7_3 e = .matched ↔ fits check_b15aa76890a7_3 e :=
  matched_iff check_b15aa76890a7_3 e
example : tests check_b15aa76890a7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第三条（节选）　本条例所称环境保护教育，是指通过多种形式普及环境保护知识，培养环境保护意识，提高环境保护技能，树立正确环境价值观，履行环境保护义务的活动。
定义的属类与限定语核对
-/
def check_bc61a6a7e48a_3 : Rule :=
  ⟨"环境保护教育", "通过多种形式普及环境保护知识，培养环境保护意识，提高环境保护技能，树立正确环境价值观，履行环境保护义务", "活动", []⟩
theorem rule_bc61a6a7e48a_3 (e : Evidence) :
    review check_bc61a6a7e48a_3 e = .matched ↔ fits check_bc61a6a7e48a_3 e :=
  matched_iff check_bc61a6a7e48a_3 e
example : tests check_bc61a6a7e48a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二条（节选）　本办法所称的社会团体，是指中国公民自愿组成，为实现会员共同意愿，按照其章程开展活动的协会、学会、研究会、联合会、基金会、联谊会、促进会、商会等具备法人条件的非营利性社会组织。
定义的属类与限定语核对
-/
def check_9c37f08165b3_2 : Rule :=
  ⟨"社会团体", "中国公民自愿组成，为实现会员共同意愿，按照其章程开展活动的协会、学会、研究会、联合会、基金会、联谊会、促进会、商会等具备法人条件", "非营利性社会组织", []⟩
theorem rule_9c37f08165b3_2 (e : Evidence) :
    review check_9c37f08165b3_2 e = .matched ↔ fits check_9c37f08165b3_2 e :=
  matched_iff check_9c37f08165b3_2 e
example : tests check_9c37f08165b3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四十七条（节选）　本条例所称中水设施，是指通过收集各种（冷凝冷却、洗浴、洗衣等）杂排水，就地进行再生处理和利用的设施。
定义的属类与限定语核对
-/
def check_e0e9044255aa_47 : Rule :=
  ⟨"中水设施", "通过收集各种（冷凝冷却、洗浴、洗衣等）杂排水，就地进行再生处理和利用", "设施", []⟩
theorem rule_e0e9044255aa_47 (e : Evidence) :
    review check_e0e9044255aa_47 e = .matched ↔ fits check_e0e9044255aa_47 e :=
  matched_iff check_e0e9044255aa_47 e
example : tests check_e0e9044255aa_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第五十一条（节选）　本条例所称热生产企业，是指向热经营企业提供热能的热源单位。
定义的属类与限定语核对
-/
def check_1a591a385af0_51 : Rule :=
  ⟨"热生产企业", "向热经营企业提供热能", "热源单位", []⟩
theorem rule_1a591a385af0_51 (e : Evidence) :
    review check_1a591a385af0_51 e = .matched ↔ fits check_1a591a385af0_51 e :=
  matched_iff check_1a591a385af0_51 e
example : tests check_1a591a385af0_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
