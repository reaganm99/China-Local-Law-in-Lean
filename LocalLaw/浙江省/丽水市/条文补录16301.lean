import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十二条（节选）　传统村落保护发展规划内容应当包括：（一）村落传统资源状况评估，保护原则、保护范围和保护内容；（二）保护和利用方向、发展定位和发展途径；
按引导语核对前两项的归属
-/
def check_7902e4e621f0_12 : Rule :=
  ⟨"传统村落保护发展规划内容应当包括", .member, "村落传统资源状况评估，保护原则、保护范围和保护内容", "保护和利用方向、发展定位和发展途径"⟩
theorem rule_7902e4e621f0_12 (e : Evidence) (i : Position) :
    review check_7902e4e621f0_12 e i = .listed ↔
    e.applies check_7902e4e621f0_12 i (words check_7902e4e621f0_12 i) = .yes ∧
    e.fact check_7902e4e621f0_12 i (words check_7902e4e621f0_12 i) = .yes :=
  positive_iff check_7902e4e621f0_12 e i
example : tests check_7902e4e621f0_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十六条（节选）　传统村落保护范围内，禁止进行下列活动：（一）破坏传统格局和传统风貌的开山采石、山地开发、垦造耕地等活动；（二）破坏、占用传统村落保护发展规划确定保留的森林、耕地、湿地、园林绿地、河湖水系、路桥涵垣等自然景观和历史环境要素；
按引导语核对前两项禁止事项
-/
def check_7902e4e621f0_16 : Rule :=
  ⟨"传统村落保护范围内，禁止进行下列活动", .ban, "破坏传统格局和传统风貌的开山采石、山地开发、垦造耕地等活动", "破坏、占用传统村落保护发展规划确定保留的森林、耕地、湿地、园林绿地、河湖水系、路桥涵垣等自然景观和历史环境要素"⟩
theorem rule_7902e4e621f0_16 (e : Evidence) (i : Position) :
    review check_7902e4e621f0_16 e i = .prohibited ↔
    e.applies check_7902e4e621f0_16 i (words check_7902e4e621f0_16 i) = .yes ∧
    e.fact check_7902e4e621f0_16 i (words check_7902e4e621f0_16 i) = .yes :=
  positive_iff check_7902e4e621f0_16 e i
example : tests check_7902e4e621f0_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十四条（节选）　禁止任何单位和个人进行下列损坏传统建筑的行为：（一）擅自拆除、迁建传统建筑；（二）转让传统建筑的构件；
按引导语核对前两项禁止事项
-/
def check_7902e4e621f0_24 : Rule :=
  ⟨"禁止任何单位和个人进行下列损坏传统建筑的行为", .ban, "擅自拆除、迁建传统建筑", "转让传统建筑的构件"⟩
theorem rule_7902e4e621f0_24 (e : Evidence) (i : Position) :
    review check_7902e4e621f0_24 e i = .prohibited ↔
    e.applies check_7902e4e621f0_24 i (words check_7902e4e621f0_24 i) = .yes ∧
    e.fact check_7902e4e621f0_24 i (words check_7902e4e621f0_24 i) = .yes :=
  positive_iff check_7902e4e621f0_24 e i
example : tests check_7902e4e621f0_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第四十四条（节选）　本条例中下列用语的含义:（一）本条例所称养老服务机构，是指包括为老年人提供全日集中住宿和照料护理服务的养老服务机构，以及为老年人提供居家和社区养老服务的养老服务机构。（二）本条例所称居家养老服务机构,是指从事居家养老服务的法人或者非法人组织，包括乡镇（街道）居家养老服务中心与社区（村）居家养老服务照料中心等。
按引导语核对前两项的归属
-/
def check_30d928cca349_44 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "本条例所称养老服务机构，是指包括为老年人提供全日集中住宿和照料护理服务的养老服务机构，以及为老年人提供居家和社区养老服务的养老服务机构", "本条例所称居家养老服务机构,是指从事居家养老服务的法人或者非法人组织，包括乡镇（街道）居家养老服务中心与社区（村）居家养老服务照料中心等"⟩
theorem rule_30d928cca349_44 (e : Evidence) (i : Position) :
    review check_30d928cca349_44 e i = .listed ↔
    e.applies check_30d928cca349_44 i (words check_30d928cca349_44 i) = .yes ∧
    e.fact check_30d928cca349_44 i (words check_30d928cca349_44 i) = .yes :=
  positive_iff check_30d928cca349_44 e i
example : tests check_30d928cca349_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第六条（节选）　倡导下列文明行为；其中，法律法规规定应当遵守的，从其规定：（一）保护生态，节约资源，践行文明健康、绿色环保的生活方式；（二）尊师重教，崇智尚学，提升师德，培育优良学风、教风、校风；
按引导语核对前两项的归属
-/
def check_7526da03158f_6 : Rule :=
  ⟨"倡导下列文明行为；其中，法律法规规定应当遵守的，从其规定", .member, "保护生态，节约资源，践行文明健康、绿色环保的生活方式", "尊师重教，崇智尚学，提升师德，培育优良学风、教风、校风"⟩
theorem rule_7526da03158f_6 (e : Evidence) (i : Position) :
    review check_7526da03158f_6 e i = .listed ↔
    e.applies check_7526da03158f_6 i (words check_7526da03158f_6 i) = .yes ∧
    e.fact check_7526da03158f_6 i (words check_7526da03158f_6 i) = .yes :=
  positive_iff check_7526da03158f_6 e i
example : tests check_7526da03158f_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第七条（节选）　鼓励下列行为：（一）见义勇为；（二）紧急现场救护；
按引导语核对前两项的归属
-/
def check_7526da03158f_7 : Rule :=
  ⟨"鼓励下列行为", .member, "见义勇为", "紧急现场救护"⟩
theorem rule_7526da03158f_7 (e : Evidence) (i : Position) :
    review check_7526da03158f_7 e i = .listed ↔
    e.applies check_7526da03158f_7 i (words check_7526da03158f_7 i) = .yes ∧
    e.fact check_7526da03158f_7 i (words check_7526da03158f_7 i) = .yes :=
  positive_iff check_7526da03158f_7 e i
example : tests check_7526da03158f_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十三条（节选）　重点治理以下影响交通出行的不文明行为：（一）市、县人民政府划定并公布的主要街道和重点公共区域内，机动车不按停车位的指示方向停放；（二）机动车行经积水路段未低速通行，影响其他车辆通行或者致使积水飞溅行人；
按引导语核对前两项的归属
-/
def check_7526da03158f_13 : Rule :=
  ⟨"重点治理以下影响交通出行的不文明行为", .member, "市、县人民政府划定并公布的主要街道和重点公共区域内，机动车不按停车位的指示方向停放", "机动车行经积水路段未低速通行，影响其他车辆通行或者致使积水飞溅行人"⟩
theorem rule_7526da03158f_13 (e : Evidence) (i : Position) :
    review check_7526da03158f_13 e i = .listed ↔
    e.applies check_7526da03158f_13 i (words check_7526da03158f_13 i) = .yes ∧
    e.fact check_7526da03158f_13 i (words check_7526da03158f_13 i) = .yes :=
  positive_iff check_7526da03158f_13 e i
example : tests check_7526da03158f_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十三条（节选）　电梯使用单位是电梯安全管理的责任人，按照下列规定予以确定，但法律、法规另有规定或者当事人已有约定的除外：（一）电梯新安装未移交所有权人的，建设单位为电梯使用单位；（二）电梯自行管理的，所有权人为电梯使用单位，多个所有权人共有的，应当由全体所有权人协商确定电梯使用单位；
按引导语核对前两项的归属
-/
def check_3a127ea42977_13 : Rule :=
  ⟨"电梯使用单位是电梯安全管理的责任人，按照下列规定予以确定，但法律、法规另有规定或者当事人已有约定的除外", .member, "电梯新安装未移交所有权人的，建设单位为电梯使用单位", "电梯自行管理的，所有权人为电梯使用单位，多个所有权人共有的，应当由全体所有权人协商确定电梯使用单位"⟩
theorem rule_3a127ea42977_13 (e : Evidence) (i : Position) :
    review check_3a127ea42977_13 e i = .listed ↔
    e.applies check_3a127ea42977_13 i (words check_3a127ea42977_13 i) = .yes ∧
    e.fact check_3a127ea42977_13 i (words check_3a127ea42977_13 i) = .yes :=
  positive_iff check_3a127ea42977_13 e i
example : tests check_3a127ea42977_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第十一条（节选）　青田稻鱼共生系统的保护重点包括：（一）遗产的空间格局以及与保持农业生态系统功能相关的水源涵养、灌溉系统、生物多样性等；（二）传统的稻鱼共生种养技术；
按引导语核对前两项的归属
-/
def check_5fe519a4b377_11 : Rule :=
  ⟨"青田稻鱼共生系统的保护重点包括", .member, "遗产的空间格局以及与保持农业生态系统功能相关的水源涵养、灌溉系统、生物多样性等", "传统的稻鱼共生种养技术"⟩
theorem rule_5fe519a4b377_11 (e : Evidence) (i : Position) :
    review check_5fe519a4b377_11 e i = .listed ↔
    e.applies check_5fe519a4b377_11 i (words check_5fe519a4b377_11 i) = .yes ∧
    e.fact check_5fe519a4b377_11 i (words check_5fe519a4b377_11 i) = .yes :=
  positive_iff check_5fe519a4b377_11 e i
example : tests check_5fe519a4b377_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十一条（节选）　青田县人民政府应当组织开展青田稻鱼共生系统资源的整理、研究工作，采取下列方式挖掘其深层价值：（一）以粮食产业、淡水渔业以及文旅融合为重点，挖掘经济价值；（二）以互助合作、就业保障、乡村治理为重点，挖掘社会价值；
按引导语核对前两项义务
-/
def check_5fe519a4b377_21 : Rule :=
  ⟨"青田县人民政府应当组织开展青田稻鱼共生系统资源的整理、研究工作，采取下列方式挖掘其深层价值", .must, "以粮食产业、淡水渔业以及文旅融合为重点，挖掘经济价值", "以互助合作、就业保障、乡村治理为重点，挖掘社会价值"⟩
theorem rule_5fe519a4b377_21 (e : Evidence) (i : Position) :
    review check_5fe519a4b377_21 e i = .fulfilled ↔
    e.applies check_5fe519a4b377_21 i (words check_5fe519a4b377_21 i) = .yes ∧
    e.fact check_5fe519a4b377_21 i (words check_5fe519a4b377_21 i) = .yes :=
  positive_iff check_5fe519a4b377_21 e i
example : tests check_5fe519a4b377_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
