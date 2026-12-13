import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第二十三条（节选）　保护中药饮片传统炮制技术和工艺，支持应用传统工艺炮制中药饮片。
制度和政策行动的记录与成效分核
-/
def check_67c369af68a3_23 : Rule :=
  ⟨"保护中药饮片传统炮制技术和工艺，", ["支持"], "应用传统工艺炮制中药饮片"⟩
theorem rule_67c369af68a3_23 (e : Evidence) (f : String → Fact) :
    ((review check_67c369af68a3_23 e).1 = .recorded ↔
      check_67c369af68a3_23.verbs ≠ [] ∧ e.scope check_67c369af68a3_23.context = .yes ∧
      e.sameSubject check_67c369af68a3_23.subject = .yes ∧
      ∀ v ∈ check_67c369af68a3_23.verbs, e.measure v check_67c369af68a3_23.subject = .yes) ∧
    review check_67c369af68a3_23 {e with outcome := f} = ((review check_67c369af68a3_23 e).1, f check_67c369af68a3_23.subject) :=
  ⟨recorded_iff check_67c369af68a3_23 e, outcome_independent check_67c369af68a3_23 e f⟩
example : tests check_67c369af68a3_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十三条（节选）　指导学校制定突发公共卫生事件应急预案，依法调查处理学校突发公共卫生事件；
制度和政策行动的记录与成效分核
-/
def check_a5c6ea98f137_13 : Rule :=
  ⟨"指导学校", ["制定"], "突发公共卫生事件应急预案，依法调查处理学校突发公共卫生事件"⟩
theorem rule_a5c6ea98f137_13 (e : Evidence) (f : String → Fact) :
    ((review check_a5c6ea98f137_13 e).1 = .recorded ↔
      check_a5c6ea98f137_13.verbs ≠ [] ∧ e.scope check_a5c6ea98f137_13.context = .yes ∧
      e.sameSubject check_a5c6ea98f137_13.subject = .yes ∧
      ∀ v ∈ check_a5c6ea98f137_13.verbs, e.measure v check_a5c6ea98f137_13.subject = .yes) ∧
    review check_a5c6ea98f137_13 {e with outcome := f} = ((review check_a5c6ea98f137_13 e).1, f check_a5c6ea98f137_13.subject) :=
  ⟨recorded_iff check_a5c6ea98f137_13 e, outcome_independent check_a5c6ea98f137_13 e f⟩
example : tests check_a5c6ea98f137_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四条（节选）　常务委员会议事实行民主集中制原则，充分发扬民主，集体行使职权。
制度和政策行动的记录与成效分核
-/
def check_98e040e8498d_4 : Rule :=
  ⟨"常务委员会议事", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_98e040e8498d_4 (e : Evidence) (f : String → Fact) :
    ((review check_98e040e8498d_4 e).1 = .recorded ↔
      check_98e040e8498d_4.verbs ≠ [] ∧ e.scope check_98e040e8498d_4.context = .yes ∧
      e.sameSubject check_98e040e8498d_4.subject = .yes ∧
      ∀ v ∈ check_98e040e8498d_4.verbs, e.measure v check_98e040e8498d_4.subject = .yes) ∧
    review check_98e040e8498d_4 {e with outcome := f} = ((review check_98e040e8498d_4 e).1, f check_98e040e8498d_4.subject) :=
  ⟨recorded_iff check_98e040e8498d_4 e, outcome_independent check_98e040e8498d_4 e f⟩
example : tests check_98e040e8498d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十八条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_98e040e8498d_18 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_98e040e8498d_18 (e : Evidence) (f : String → Fact) :
    ((review check_98e040e8498d_18 e).1 = .recorded ↔
      check_98e040e8498d_18.verbs ≠ [] ∧ e.scope check_98e040e8498d_18.context = .yes ∧
      e.sameSubject check_98e040e8498d_18.subject = .yes ∧
      ∀ v ∈ check_98e040e8498d_18.verbs, e.measure v check_98e040e8498d_18.subject = .yes) ∧
    review check_98e040e8498d_18 {e with outcome := f} = ((review check_98e040e8498d_18 e).1, f check_98e040e8498d_18.subject) :=
  ⟨recorded_iff check_98e040e8498d_18 e, outcome_independent check_98e040e8498d_18 e f⟩
example : tests check_98e040e8498d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十六条（节选）　对研究开发机构、高等院校以科技成果作价入股的企业，放宽股权激励、股权出售对企业设立年限和盈利水平的限制。
制度和政策行动的记录与成效分核
-/
def check_b231509666f4_16 : Rule :=
  ⟨"对研究开发机构、高等院校以科技成果作价入股的企业，放宽股权激励、股权出售对企业", ["设立"], "年限和盈利水平的限制"⟩
theorem rule_b231509666f4_16 (e : Evidence) (f : String → Fact) :
    ((review check_b231509666f4_16 e).1 = .recorded ↔
      check_b231509666f4_16.verbs ≠ [] ∧ e.scope check_b231509666f4_16.context = .yes ∧
      e.sameSubject check_b231509666f4_16.subject = .yes ∧
      ∀ v ∈ check_b231509666f4_16.verbs, e.measure v check_b231509666f4_16.subject = .yes) ∧
    review check_b231509666f4_16 {e with outcome := f} = ((review check_b231509666f4_16 e).1, f check_b231509666f4_16.subject) :=
  ⟨recorded_iff check_b231509666f4_16 e, outcome_independent check_b231509666f4_16 e f⟩
example : tests check_b231509666f4_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第三条（节选）　全民健身工作坚持党的领导，坚持以人民为中心，遵循政府主导、社会支持、全民参与、科学文明、保障安全的原则。
制度和政策行动的记录与成效分核
-/
def check_646e60b1800d_3 : Rule :=
  ⟨"全民健身工作", ["坚持"], "党的领导，坚持以人民为中心，遵循政府主导、社会支持、全民参与、科学文明、保障安全的原则"⟩
theorem rule_646e60b1800d_3 (e : Evidence) (f : String → Fact) :
    ((review check_646e60b1800d_3 e).1 = .recorded ↔
      check_646e60b1800d_3.verbs ≠ [] ∧ e.scope check_646e60b1800d_3.context = .yes ∧
      e.sameSubject check_646e60b1800d_3.subject = .yes ∧
      ∀ v ∈ check_646e60b1800d_3.verbs, e.measure v check_646e60b1800d_3.subject = .yes) ∧
    review check_646e60b1800d_3 {e with outcome := f} = ((review check_646e60b1800d_3 e).1, f check_646e60b1800d_3.subject) :=
  ⟨recorded_iff check_646e60b1800d_3 e, outcome_independent check_646e60b1800d_3 e f⟩
example : tests check_646e60b1800d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十七条（节选）　兰白自创区在科技创新项目实施、财政科技资金管理、科技成果转移转化等方面，建立区别于其他领域的评价监管机制，赋予科研单位和科研人员更大的自主权；
制度和政策行动的记录与成效分核
-/
def check_32685eeb93e6_47 : Rule :=
  ⟨"兰白自创区在科技创新项目实施、财政科技资金管理、科技成果转移转化等方面，", ["建立"], "区别于其他领域的评价监管机制，赋予科研单位和科研人员更大的自主权"⟩
theorem rule_32685eeb93e6_47 (e : Evidence) (f : String → Fact) :
    ((review check_32685eeb93e6_47 e).1 = .recorded ↔
      check_32685eeb93e6_47.verbs ≠ [] ∧ e.scope check_32685eeb93e6_47.context = .yes ∧
      e.sameSubject check_32685eeb93e6_47.subject = .yes ∧
      ∀ v ∈ check_32685eeb93e6_47.verbs, e.measure v check_32685eeb93e6_47.subject = .yes) ∧
    review check_32685eeb93e6_47 {e with outcome := f} = ((review check_32685eeb93e6_47 e).1, f check_32685eeb93e6_47.subject) :=
  ⟨recorded_iff check_32685eeb93e6_47 e, outcome_independent check_32685eeb93e6_47 e f⟩
example : tests check_32685eeb93e6_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第三条（节选）　农村生活垃圾管理坚持政府主导、公众参与、因地制宜、注重长效、综合利用、统筹推进的原则。
制度和政策行动的记录与成效分核
-/
def check_fb350007d8fa_3 : Rule :=
  ⟨"农村生活垃圾管理", ["坚持"], "政府主导、公众参与、因地制宜、注重长效、综合利用、统筹推进的原则"⟩
theorem rule_fb350007d8fa_3 (e : Evidence) (f : String → Fact) :
    ((review check_fb350007d8fa_3 e).1 = .recorded ↔
      check_fb350007d8fa_3.verbs ≠ [] ∧ e.scope check_fb350007d8fa_3.context = .yes ∧
      e.sameSubject check_fb350007d8fa_3.subject = .yes ∧
      ∀ v ∈ check_fb350007d8fa_3.verbs, e.measure v check_fb350007d8fa_3.subject = .yes) ∧
    review check_fb350007d8fa_3 {e with outcome := f} = ((review check_fb350007d8fa_3 e).1, f check_fb350007d8fa_3.subject) :=
  ⟨recorded_iff check_fb350007d8fa_3 e, outcome_independent check_fb350007d8fa_3 e f⟩
example : tests check_fb350007d8fa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三条（节选）　坚持中国共产党对妇女权益保障工作的领导，贯彻落实男女平等基本国策，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_572ccde5d809_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的领导，贯彻落实男女平等基本国策，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_572ccde5d809_3 (e : Evidence) (f : String → Fact) :
    ((review check_572ccde5d809_3 e).1 = .recorded ↔
      check_572ccde5d809_3.verbs ≠ [] ∧ e.scope check_572ccde5d809_3.context = .yes ∧
      e.sameSubject check_572ccde5d809_3.subject = .yes ∧
      ∀ v ∈ check_572ccde5d809_3.verbs, e.measure v check_572ccde5d809_3.subject = .yes) ∧
    review check_572ccde5d809_3 {e with outcome := f} = ((review check_572ccde5d809_3 e).1, f check_572ccde5d809_3.subject) :=
  ⟨recorded_iff check_572ccde5d809_3 e, outcome_independent check_572ccde5d809_3 e f⟩
example : tests check_572ccde5d809_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第六条（节选）　义务教育实行分级管理、分级办学的体制。
制度和政策行动的记录与成效分核
-/
def check_8ea3a0226edc_6 : Rule :=
  ⟨"义务教育", ["实行"], "分级管理、分级办学的体制"⟩
theorem rule_8ea3a0226edc_6 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_6 e).1 = .recorded ↔
      check_8ea3a0226edc_6.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_6.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_6.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_6.verbs, e.measure v check_8ea3a0226edc_6.subject = .yes) ∧
    review check_8ea3a0226edc_6 {e with outcome := f} = ((review check_8ea3a0226edc_6 e).1, f check_8ea3a0226edc_6.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_6 e, outcome_independent check_8ea3a0226edc_6 e f⟩
example : tests check_8ea3a0226edc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十八条（节选）　县、乡人民政府要为农村中小学划拔一定数量的校田或者采取其它方式，为学校开展勤工俭学活动创造条件。
制度和政策行动的记录与成效分核
-/
def check_8ea3a0226edc_28 : Rule :=
  ⟨"县、乡人民政府要为农村中小学划拔一定数量的校田或者采取其它方式，为学校", ["开展"], "勤工俭学活动创造条件"⟩
theorem rule_8ea3a0226edc_28 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_28 e).1 = .recorded ↔
      check_8ea3a0226edc_28.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_28.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_28.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_28.verbs, e.measure v check_8ea3a0226edc_28.subject = .yes) ∧
    review check_8ea3a0226edc_28 {e with outcome := f} = ((review check_8ea3a0226edc_28 e).1, f check_8ea3a0226edc_28.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_28 e, outcome_independent check_8ea3a0226edc_28 e f⟩
example : tests check_8ea3a0226edc_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十七条（节选）　医疗保健机构为产妇提供科学育儿、合理营养的指导，积极推行母乳喂养，提高婴儿的母乳喂养率。
制度和政策行动的记录与成效分核
-/
def check_27584b7c4922_17 : Rule :=
  ⟨"医疗保健机构为产妇提供科学育儿、合理营养的指导，积极", ["推行"], "母乳喂养，提高婴儿的母乳喂养率"⟩
theorem rule_27584b7c4922_17 (e : Evidence) (f : String → Fact) :
    ((review check_27584b7c4922_17 e).1 = .recorded ↔
      check_27584b7c4922_17.verbs ≠ [] ∧ e.scope check_27584b7c4922_17.context = .yes ∧
      e.sameSubject check_27584b7c4922_17.subject = .yes ∧
      ∀ v ∈ check_27584b7c4922_17.verbs, e.measure v check_27584b7c4922_17.subject = .yes) ∧
    review check_27584b7c4922_17 {e with outcome := f} = ((review check_27584b7c4922_17 e).1, f check_27584b7c4922_17.subject) :=
  ⟨recorded_iff check_27584b7c4922_17 e, outcome_independent check_27584b7c4922_17 e f⟩
example : tests check_27584b7c4922_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三条（节选）　民族自治地方的自治机关及其上级国家机关要促进各民族共同团结奋斗、共同繁荣发展，依法保障民族自治地方各民族的合法权益，巩固和发展平等、团结、互助、和谐的社会主义民族关系，推进社会主义和谐社会建设。
制度和政策行动的记录与成效分核
-/
def check_7db03e26753f_3 : Rule :=
  ⟨"民族自治地方的自治机关及其上级国家机关要促进各民族共同团结奋斗、共同繁荣发展，依法保障民族自治地方各民族的合法权益，巩固和发展平等、团结、互助、和谐的社会主义民族关系，", ["推进"], "社会主义和谐社会建设"⟩
theorem rule_7db03e26753f_3 (e : Evidence) (f : String → Fact) :
    ((review check_7db03e26753f_3 e).1 = .recorded ↔
      check_7db03e26753f_3.verbs ≠ [] ∧ e.scope check_7db03e26753f_3.context = .yes ∧
      e.sameSubject check_7db03e26753f_3.subject = .yes ∧
      ∀ v ∈ check_7db03e26753f_3.verbs, e.measure v check_7db03e26753f_3.subject = .yes) ∧
    review check_7db03e26753f_3 {e with outcome := f} = ((review check_7db03e26753f_3 e).1, f check_7db03e26753f_3.subject) :=
  ⟨recorded_iff check_7db03e26753f_3 e, outcome_independent check_7db03e26753f_3 e f⟩
example : tests check_7db03e26753f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第四条（节选）　民族自治地方的自治机关要保障各民族公民宗教信仰自由，依法加强对宗教事务的管理，保护正常的宗教活动，维护宗教团体、宗教活动场所、信教公民的合法权益，促进宗教和顺。
制度和政策行动的记录与成效分核
-/
def check_7db03e26753f_4 : Rule :=
  ⟨"民族自治地方的自治机关要保障各民族公民宗教信仰自由，依法", ["加强"], "对宗教事务的管理，保护正常的宗教活动，维护宗教团体、宗教活动场所、信教公民的合法权益，促进宗教和顺"⟩
theorem rule_7db03e26753f_4 (e : Evidence) (f : String → Fact) :
    ((review check_7db03e26753f_4 e).1 = .recorded ↔
      check_7db03e26753f_4.verbs ≠ [] ∧ e.scope check_7db03e26753f_4.context = .yes ∧
      e.sameSubject check_7db03e26753f_4.subject = .yes ∧
      ∀ v ∈ check_7db03e26753f_4.verbs, e.measure v check_7db03e26753f_4.subject = .yes) ∧
    review check_7db03e26753f_4 {e with outcome := f} = ((review check_7db03e26753f_4 e).1, f check_7db03e26753f_4.subject) :=
  ⟨recorded_iff check_7db03e26753f_4 e, outcome_independent check_7db03e26753f_4 e f⟩
example : tests check_7db03e26753f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第八条（节选）　各级人民政府创造公平就业的环境，消除就业歧视，制定政策并采取措施对就业困难人员给予扶持和援助。
制度和政策行动的记录与成效分核
-/
def check_dfe0c77d9a1e_8 : Rule :=
  ⟨"各级人民政府创造公平就业的环境，消除就业歧视，", ["制定"], "政策并采取措施对就业困难人员给予扶持和援助"⟩
theorem rule_dfe0c77d9a1e_8 (e : Evidence) (f : String → Fact) :
    ((review check_dfe0c77d9a1e_8 e).1 = .recorded ↔
      check_dfe0c77d9a1e_8.verbs ≠ [] ∧ e.scope check_dfe0c77d9a1e_8.context = .yes ∧
      e.sameSubject check_dfe0c77d9a1e_8.subject = .yes ∧
      ∀ v ∈ check_dfe0c77d9a1e_8.verbs, e.measure v check_dfe0c77d9a1e_8.subject = .yes) ∧
    review check_dfe0c77d9a1e_8 {e with outcome := f} = ((review check_dfe0c77d9a1e_8 e).1, f check_dfe0c77d9a1e_8.subject) :=
  ⟨recorded_iff check_dfe0c77d9a1e_8 e, outcome_independent check_dfe0c77d9a1e_8 e f⟩
example : tests check_dfe0c77d9a1e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三条（节选）　开发区建设发展坚持中国共产党的领导，完整、准确、全面贯彻新发展理念，坚持改革创新、规划引领、市场主导、集聚集约、绿色低碳、特色发展，将开发区建设成为高水平营商环境的示范区、深化改革的先行区和实体经济高质量发展的引领区。
制度和政策行动的记录与成效分核
-/
def check_a2f21c192f35_3 : Rule :=
  ⟨"开发区建设发展", ["坚持"], "中国共产党的领导，完整、准确、全面贯彻新发展理念，坚持改革创新、规划引领、市场主导、集聚集约、绿色低碳、特色发展，将开发区建设成为高水平营商环境的示范区、深化改革的先行区和实体经济高质量发展的引领区"⟩
theorem rule_a2f21c192f35_3 (e : Evidence) (f : String → Fact) :
    ((review check_a2f21c192f35_3 e).1 = .recorded ↔
      check_a2f21c192f35_3.verbs ≠ [] ∧ e.scope check_a2f21c192f35_3.context = .yes ∧
      e.sameSubject check_a2f21c192f35_3.subject = .yes ∧
      ∀ v ∈ check_a2f21c192f35_3.verbs, e.measure v check_a2f21c192f35_3.subject = .yes) ∧
    review check_a2f21c192f35_3 {e with outcome := f} = ((review check_a2f21c192f35_3 e).1, f check_a2f21c192f35_3.subject) :=
  ⟨recorded_iff check_a2f21c192f35_3 e, outcome_independent check_a2f21c192f35_3 e f⟩
example : tests check_a2f21c192f35_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十五条（节选）　开展公民征集条件审查，组织应征公民初步核查、初步体检等工作，按照国家有关规定执行。
制度和政策行动的记录与成效分核
-/
def check_f9888a05829f_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "公民征集条件审查，组织应征公民初步核查、初步体检等工作，按照国家有关规定执行"⟩
theorem rule_f9888a05829f_15 (e : Evidence) (f : String → Fact) :
    ((review check_f9888a05829f_15 e).1 = .recorded ↔
      check_f9888a05829f_15.verbs ≠ [] ∧ e.scope check_f9888a05829f_15.context = .yes ∧
      e.sameSubject check_f9888a05829f_15.subject = .yes ∧
      ∀ v ∈ check_f9888a05829f_15.verbs, e.measure v check_f9888a05829f_15.subject = .yes) ∧
    review check_f9888a05829f_15 {e with outcome := f} = ((review check_f9888a05829f_15 e).1, f check_f9888a05829f_15.subject) :=
  ⟨recorded_iff check_f9888a05829f_15 e, outcome_independent check_f9888a05829f_15 e f⟩
example : tests check_f9888a05829f_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四条（节选）　禁毒工作坚持预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_1856cfe5cbc9_4 : Rule :=
  ⟨"禁毒工作", ["坚持"], "预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_1856cfe5cbc9_4 (e : Evidence) (f : String → Fact) :
    ((review check_1856cfe5cbc9_4 e).1 = .recorded ↔
      check_1856cfe5cbc9_4.verbs ≠ [] ∧ e.scope check_1856cfe5cbc9_4.context = .yes ∧
      e.sameSubject check_1856cfe5cbc9_4.subject = .yes ∧
      ∀ v ∈ check_1856cfe5cbc9_4.verbs, e.measure v check_1856cfe5cbc9_4.subject = .yes) ∧
    review check_1856cfe5cbc9_4 {e with outcome := f} = ((review check_1856cfe5cbc9_4 e).1, f check_1856cfe5cbc9_4.subject) :=
  ⟨recorded_iff check_1856cfe5cbc9_4 e, outcome_independent check_1856cfe5cbc9_4 e f⟩
example : tests check_1856cfe5cbc9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十八条（节选）　精神障碍患者的住院治疗实行自愿原则。
制度和政策行动的记录与成效分核
-/
def check_306315bf40c7_18 : Rule :=
  ⟨"精神障碍患者的住院治疗", ["实行"], "自愿原则"⟩
theorem rule_306315bf40c7_18 (e : Evidence) (f : String → Fact) :
    ((review check_306315bf40c7_18 e).1 = .recorded ↔
      check_306315bf40c7_18.verbs ≠ [] ∧ e.scope check_306315bf40c7_18.context = .yes ∧
      e.sameSubject check_306315bf40c7_18.subject = .yes ∧
      ∀ v ∈ check_306315bf40c7_18.verbs, e.measure v check_306315bf40c7_18.subject = .yes) ∧
    review check_306315bf40c7_18 {e with outcome := f} = ((review check_306315bf40c7_18 e).1, f check_306315bf40c7_18.subject) :=
  ⟨recorded_iff check_306315bf40c7_18 e, outcome_independent check_306315bf40c7_18 e f⟩
example : tests check_306315bf40c7_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第十八条（节选）　省红十字会在中国红十字会总会指导下，市（州）、县（市、区）红十字会在省红十字会的协调和指导下，加强同香港、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，发展同各国红十字会和红新月会的友好合作关系。
制度和政策行动的记录与成效分核
-/
def check_1fd4b000f950_18 : Rule :=
  ⟨"省红十字会在中国红十字会总会指导下，市（州）、县（市、区）红十字会在省红十字会的协调和指导下，", ["加强"], "同香港、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，发展同各国红十字会和红新月会的友好合作关系"⟩
theorem rule_1fd4b000f950_18 (e : Evidence) (f : String → Fact) :
    ((review check_1fd4b000f950_18 e).1 = .recorded ↔
      check_1fd4b000f950_18.verbs ≠ [] ∧ e.scope check_1fd4b000f950_18.context = .yes ∧
      e.sameSubject check_1fd4b000f950_18.subject = .yes ∧
      ∀ v ∈ check_1fd4b000f950_18.verbs, e.measure v check_1fd4b000f950_18.subject = .yes) ∧
    review check_1fd4b000f950_18 {e with outcome := f} = ((review check_1fd4b000f950_18 e).1, f check_1fd4b000f950_18.subject) :=
  ⟨recorded_iff check_1fd4b000f950_18 e, outcome_independent check_1fd4b000f950_18 e f⟩
example : tests check_1fd4b000f950_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第三条（节选）　节约能源坚持政府引导、市场主导、科技推动、社会参与的原则，实行节约与开发并举、节约能源与环境保护共同推进的发展战略。
制度和政策行动的记录与成效分核
-/
def check_458f84237c09_3 : Rule :=
  ⟨"节约能源", ["坚持"], "政府引导、市场主导、科技推动、社会参与的原则，实行节约与开发并举、节约能源与环境保护共同推进的发展战略"⟩
theorem rule_458f84237c09_3 (e : Evidence) (f : String → Fact) :
    ((review check_458f84237c09_3 e).1 = .recorded ↔
      check_458f84237c09_3.verbs ≠ [] ∧ e.scope check_458f84237c09_3.context = .yes ∧
      e.sameSubject check_458f84237c09_3.subject = .yes ∧
      ∀ v ∈ check_458f84237c09_3.verbs, e.measure v check_458f84237c09_3.subject = .yes) ∧
    review check_458f84237c09_3 {e with outcome := f} = ((review check_458f84237c09_3 e).1, f check_458f84237c09_3.subject) :=
  ⟨recorded_iff check_458f84237c09_3 e, outcome_independent check_458f84237c09_3 e f⟩
example : tests check_458f84237c09_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十四条（节选）　机动车、非机动车实行右侧通行。
制度和政策行动的记录与成效分核
-/
def check_00d78b626194_54 : Rule :=
  ⟨"机动车、非机动车", ["实行"], "右侧通行"⟩
theorem rule_00d78b626194_54 (e : Evidence) (f : String → Fact) :
    ((review check_00d78b626194_54 e).1 = .recorded ↔
      check_00d78b626194_54.verbs ≠ [] ∧ e.scope check_00d78b626194_54.context = .yes ∧
      e.sameSubject check_00d78b626194_54.subject = .yes ∧
      ∀ v ∈ check_00d78b626194_54.verbs, e.measure v check_00d78b626194_54.subject = .yes) ∧
    review check_00d78b626194_54 {e with outcome := f} = ((review check_00d78b626194_54 e).1, f check_00d78b626194_54.subject) :=
  ⟨recorded_iff check_00d78b626194_54 e, outcome_independent check_00d78b626194_54 e f⟩
example : tests check_00d78b626194_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三条（节选）　防震减灾工作，坚持以防为主、防抗救相结合，常态减灾和非常态救灾相统一的方针。
制度和政策行动的记录与成效分核
-/
def check_6f8d478bc6cb_3 : Rule :=
  ⟨"防震减灾工作，", ["坚持"], "以防为主、防抗救相结合，常态减灾和非常态救灾相统一的方针"⟩
theorem rule_6f8d478bc6cb_3 (e : Evidence) (f : String → Fact) :
    ((review check_6f8d478bc6cb_3 e).1 = .recorded ↔
      check_6f8d478bc6cb_3.verbs ≠ [] ∧ e.scope check_6f8d478bc6cb_3.context = .yes ∧
      e.sameSubject check_6f8d478bc6cb_3.subject = .yes ∧
      ∀ v ∈ check_6f8d478bc6cb_3.verbs, e.measure v check_6f8d478bc6cb_3.subject = .yes) ∧
    review check_6f8d478bc6cb_3 {e with outcome := f} = ((review check_6f8d478bc6cb_3 e).1, f check_6f8d478bc6cb_3.subject) :=
  ⟨recorded_iff check_6f8d478bc6cb_3 e, outcome_independent check_6f8d478bc6cb_3 e f⟩
example : tests check_6f8d478bc6cb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
