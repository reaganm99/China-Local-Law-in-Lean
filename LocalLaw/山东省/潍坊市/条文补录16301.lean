import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第四十五条（节选）　本条例下列用语的含义：（一）供热设施，是指用于供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具及附件等。（二）用热设施，是指用户室内供热管道、散热设备及附件等。
按引导语核对前两项的归属
-/
def check_b895a1a5951d_45 : Rule :=
  ⟨"本条例下列用语的含义", .member, "供热设施，是指用于供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具及附件等", "用热设施，是指用户室内供热管道、散热设备及附件等"⟩
theorem rule_b895a1a5951d_45 (e : Evidence) (i : Position) :
    review check_b895a1a5951d_45 e i = .listed ↔
    e.applies check_b895a1a5951d_45 i (words check_b895a1a5951d_45 i) = .yes ∧
    e.fact check_b895a1a5951d_45 i (words check_b895a1a5951d_45 i) = .yes :=
  positive_iff check_b895a1a5951d_45 e i
example : tests check_b895a1a5951d_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十四条（节选）　在历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段保护范围内，禁止下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等；
按引导语核对前两项禁止事项
-/
def check_25ca18dd5896_24 : Rule :=
  ⟨"在历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段保护范围内，禁止下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等"⟩
theorem rule_25ca18dd5896_24 (e : Evidence) (i : Position) :
    review check_25ca18dd5896_24 e i = .prohibited ↔
    e.applies check_25ca18dd5896_24 i (words check_25ca18dd5896_24 i) = .yes ∧
    e.fact check_25ca18dd5896_24 i (words check_25ca18dd5896_24 i) = .yes :=
  positive_iff check_25ca18dd5896_24 e i
example : tests check_25ca18dd5896_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十四条（节选）　在公共卫生环境方面，重点治理下列不文明行为：（一）随地吐痰、便溺；（二）乱丢烟头、纸屑、果皮、包装盒（袋）等废弃物；
按引导语核对前两项的归属
-/
def check_13f2540452ed_24 : Rule :=
  ⟨"在公共卫生环境方面，重点治理下列不文明行为", .member, "随地吐痰、便溺", "乱丢烟头、纸屑、果皮、包装盒（袋）等废弃物"⟩
theorem rule_13f2540452ed_24 (e : Evidence) (i : Position) :
    review check_13f2540452ed_24 e i = .listed ↔
    e.applies check_13f2540452ed_24 i (words check_13f2540452ed_24 i) = .yes ∧
    e.fact check_13f2540452ed_24 i (words check_13f2540452ed_24 i) = .yes :=
  positive_iff check_13f2540452ed_24 e i
example : tests check_13f2540452ed_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十五条（节选）　在公共场所秩序方面，重点治理下列不文明行为：（一）从建筑物、构筑物内向外抛撒物品；（二）在街道、广场、公园等公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量；
按引导语核对前两项的归属
-/
def check_13f2540452ed_25 : Rule :=
  ⟨"在公共场所秩序方面，重点治理下列不文明行为", .member, "从建筑物、构筑物内向外抛撒物品", "在街道、广场、公园等公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量"⟩
theorem rule_13f2540452ed_25 (e : Evidence) (i : Position) :
    review check_13f2540452ed_25 e i = .listed ↔
    e.applies check_13f2540452ed_25 i (words check_13f2540452ed_25 i) = .yes ∧
    e.fact check_13f2540452ed_25 i (words check_13f2540452ed_25 i) = .yes :=
  positive_iff check_13f2540452ed_25 e i
example : tests check_13f2540452ed_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十八条（节选）　在城区养犬方面，重点治理下列不文明行为：（一）携犬出行不用犬绳（链）牵领，任由犬只乱窜，影响市容环境；（二）驱使、放任犬只伤害、恐吓他人，或者犬吠影响他人时未采取有效措施制止；
按引导语核对前两项的归属
-/
def check_13f2540452ed_28 : Rule :=
  ⟨"在城区养犬方面，重点治理下列不文明行为", .member, "携犬出行不用犬绳（链）牵领，任由犬只乱窜，影响市容环境", "驱使、放任犬只伤害、恐吓他人，或者犬吠影响他人时未采取有效措施制止"⟩
theorem rule_13f2540452ed_28 (e : Evidence) (i : Position) :
    review check_13f2540452ed_28 e i = .listed ↔
    e.applies check_13f2540452ed_28 i (words check_13f2540452ed_28 i) = .yes ∧
    e.fact check_13f2540452ed_28 i (words check_13f2540452ed_28 i) = .yes :=
  positive_iff check_13f2540452ed_28 e i
example : tests check_13f2540452ed_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十二条（节选）　在文物保护单位的保护范围内，禁止下列行为：（一）擅自设置户外广告设施、修建构筑物或者栽植移植大型乔木;（二）修建人造景点;
按引导语核对前两项禁止事项
-/
def check_5ff8c5397f83_12 : Rule :=
  ⟨"在文物保护单位的保护范围内，禁止下列行为", .ban, "擅自设置户外广告设施、修建构筑物或者栽植移植大型乔木", "修建人造景点"⟩
theorem rule_5ff8c5397f83_12 (e : Evidence) (i : Position) :
    review check_5ff8c5397f83_12 e i = .prohibited ↔
    e.applies check_5ff8c5397f83_12 i (words check_5ff8c5397f83_12 i) = .yes ∧
    e.fact check_5ff8c5397f83_12 i (words check_5ff8c5397f83_12 i) = .yes :=
  positive_iff check_5ff8c5397f83_12 e i
example : tests check_5ff8c5397f83_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十六条（节选）　在海岸带范围内，下列区域应当划定为严格保护区域：（一）自然保护区和海洋特别保护区；（二）饮用水水源一级保护区；
按引导语核对前两项的归属
-/
def check_52b38420a9d9_16 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划定为严格保护区域", .member, "自然保护区和海洋特别保护区", "饮用水水源一级保护区"⟩
theorem rule_52b38420a9d9_16 (e : Evidence) (i : Position) :
    review check_52b38420a9d9_16 e i = .listed ↔
    e.applies check_52b38420a9d9_16 i (words check_52b38420a9d9_16 i) = .yes ∧
    e.fact check_52b38420a9d9_16 i (words check_52b38420a9d9_16 i) = .yes :=
  positive_iff check_52b38420a9d9_16 e i
example : tests check_52b38420a9d9_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十条（节选）　市、县（市、区）人民政府应当履行下列消防安全工作职责：（一）研究、指导本地区消防工作，协调解决消防工作重大问题；（二）落实消防安全责任制，对本级人民政府有关部门和下级人民政府及其有关部门履行消防安全职责情况进行督察；
按引导语核对前两项义务
-/
def check_7e65bc0b89c6_10 : Rule :=
  ⟨"市、县（市、区）人民政府应当履行下列消防安全工作职责", .must, "研究、指导本地区消防工作，协调解决消防工作重大问题", "落实消防安全责任制，对本级人民政府有关部门和下级人民政府及其有关部门履行消防安全职责情况进行督察"⟩
theorem rule_7e65bc0b89c6_10 (e : Evidence) (i : Position) :
    review check_7e65bc0b89c6_10 e i = .fulfilled ↔
    e.applies check_7e65bc0b89c6_10 i (words check_7e65bc0b89c6_10 i) = .yes ∧
    e.fact check_7e65bc0b89c6_10 i (words check_7e65bc0b89c6_10 i) = .yes :=
  positive_iff check_7e65bc0b89c6_10 e i
example : tests check_7e65bc0b89c6_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十七条（节选）　物业服务区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人绿地的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_979647aa11db_27 : Rule :=
  ⟨"物业服务区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人绿地的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_979647aa11db_27 (e : Evidence) (i : Position) :
    review check_979647aa11db_27 e i = .listed ↔
    e.applies check_979647aa11db_27 i (words check_979647aa11db_27 i) = .yes ∧
    e.fact check_979647aa11db_27 i (words check_979647aa11db_27 i) = .yes :=
  positive_iff check_979647aa11db_27 e i
example : tests check_979647aa11db_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四十七条（节选）　物业服务人应当落实物业服务质量主体责任，按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供物业服务符合国家和省规定的标准、规范；（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_979647aa11db_47 : Rule :=
  ⟨"物业服务人应当落实物业服务质量主体责任，按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供物业服务符合国家和省规定的标准、规范", "及时向业主、物业使用人告知安全、合理使用物业的注意事项"⟩
theorem rule_979647aa11db_47 (e : Evidence) (i : Position) :
    review check_979647aa11db_47 e i = .listed ↔
    e.applies check_979647aa11db_47 i (words check_979647aa11db_47 i) = .yes ∧
    e.fact check_979647aa11db_47 i (words check_979647aa11db_47 i) = .yes :=
  positive_iff check_979647aa11db_47 e i
example : tests check_979647aa11db_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四十九条（节选）　物业服务人应当在物业服务区域内显著位置设置公示栏，如实公示并及时更新下列信息：（一）营业执照、项目负责人、二十四小时服务电话、物业服务人网址、投诉电话；（二）物业服务的等级标准、内容，收费的项目、标准，特约服务内容及收费标准等；
按引导语核对前两项的归属
-/
def check_979647aa11db_49 : Rule :=
  ⟨"物业服务人应当在物业服务区域内显著位置设置公示栏，如实公示并及时更新下列信息", .member, "营业执照、项目负责人、二十四小时服务电话、物业服务人网址、投诉电话", "物业服务的等级标准、内容，收费的项目、标准，特约服务内容及收费标准等"⟩
theorem rule_979647aa11db_49 (e : Evidence) (i : Position) :
    review check_979647aa11db_49 e i = .listed ↔
    e.applies check_979647aa11db_49 i (words check_979647aa11db_49 i) = .yes ∧
    e.fact check_979647aa11db_49 i (words check_979647aa11db_49 i) = .yes :=
  positive_iff check_979647aa11db_49 e i
example : tests check_979647aa11db_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十五条（节选）　不可移动红色文化资源应当保持庄严、肃穆、清净的环境和氛围，在不可移动红色文化资源保护范围内，禁止下列行为：（一）从事有损环境和氛围的娱乐、健身以及商业活动；（二）损坏、刻划、涂污本体及其附属设施；
按引导语核对前两项的归属
-/
def check_0aed0c475d80_15 : Rule :=
  ⟨"不可移动红色文化资源应当保持庄严、肃穆、清净的环境和氛围，在不可移动红色文化资源保护范围内，禁止下列行为", .member, "从事有损环境和氛围的娱乐、健身以及商业活动", "损坏、刻划、涂污本体及其附属设施"⟩
theorem rule_0aed0c475d80_15 (e : Evidence) (i : Position) :
    review check_0aed0c475d80_15 e i = .listed ↔
    e.applies check_0aed0c475d80_15 i (words check_0aed0c475d80_15 i) = .yes ∧
    e.fact check_0aed0c475d80_15 i (words check_0aed0c475d80_15 i) = .yes :=
  positive_iff check_0aed0c475d80_15 e i
example : tests check_0aed0c475d80_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十五条（节选）　在重点保护区域内禁止下列影响市容市貌、环境卫生的行为：（一）在建（构）筑物外墙和设施上乱写、乱画、乱贴、乱挂；（二）在街巷道路两侧建（构）筑物的顶部、阳台外、窗外堆放、吊挂或者晾晒影响市容市貌、环境卫生物品；
按引导语核对前两项禁止事项
-/
def check_b4d17d614b45_25 : Rule :=
  ⟨"在重点保护区域内禁止下列影响市容市貌、环境卫生的行为", .ban, "在建（构）筑物外墙和设施上乱写、乱画、乱贴、乱挂", "在街巷道路两侧建（构）筑物的顶部、阳台外、窗外堆放、吊挂或者晾晒影响市容市貌、环境卫生物品"⟩
theorem rule_b4d17d614b45_25 (e : Evidence) (i : Position) :
    review check_b4d17d614b45_25 e i = .prohibited ↔
    e.applies check_b4d17d614b45_25 i (words check_b4d17d614b45_25 i) = .yes ∧
    e.fact check_b4d17d614b45_25 i (words check_b4d17d614b45_25 i) = .yes :=
  positive_iff check_b4d17d614b45_25 e i
example : tests check_b4d17d614b45_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
