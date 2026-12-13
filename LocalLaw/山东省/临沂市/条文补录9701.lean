import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三条（节选）　临沂商城国际化促进工作应当坚持政府引导、市场主导，创新驱动、数字赋能，绿色低碳、安全有序的原则。
应为事项正反记录核对
-/
def check_83876447cc30_3 : Rule :=
  ⟨"临沂商城国际化促进工作", .duty, "坚持政府引导、市场主导，创新驱动、数字赋能，绿色低碳、安全有序的原则"⟩
theorem rule_83876447cc30_3 (e : Evidence) :
    (review check_83876447cc30_3 e = present check_83876447cc30_3.mode ↔ eligible check_83876447cc30_3 e ∧
      e.confirms check_83876447cc30_3.conduct = .yes ∧ e.refutes check_83876447cc30_3.conduct = .no) ∧
    (review check_83876447cc30_3 e = absent check_83876447cc30_3.mode ↔ eligible check_83876447cc30_3 e ∧
      e.confirms check_83876447cc30_3.conduct = .no ∧ e.refutes check_83876447cc30_3.conduct = .yes) ∧
    (review check_83876447cc30_3 e = .conflict ↔ eligible check_83876447cc30_3 e ∧
      e.confirms check_83876447cc30_3.conduct = .yes ∧ e.refutes check_83876447cc30_3.conduct = .yes) :=
  outcomes check_83876447cc30_3 e
example : tests check_83876447cc30_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行法定义务，共同营造健康有序的营商环境。
应为事项正反记录核对
-/
def check_4042fff46363_5 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行法定义务，共同营造健康有序的营商环境"⟩
theorem rule_4042fff46363_5 (e : Evidence) :
    (review check_4042fff46363_5 e = present check_4042fff46363_5.mode ↔ eligible check_4042fff46363_5 e ∧
      e.confirms check_4042fff46363_5.conduct = .yes ∧ e.refutes check_4042fff46363_5.conduct = .no) ∧
    (review check_4042fff46363_5 e = absent check_4042fff46363_5.mode ↔ eligible check_4042fff46363_5 e ∧
      e.confirms check_4042fff46363_5.conduct = .no ∧ e.refutes check_4042fff46363_5.conduct = .yes) ∧
    (review check_4042fff46363_5 e = .conflict ↔ eligible check_4042fff46363_5 e ∧
      e.confirms check_4042fff46363_5.conduct = .yes ∧ e.refutes check_4042fff46363_5.conduct = .yes) :=
  outcomes check_4042fff46363_5 e
example : tests check_4042fff46363_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第七十一条（节选）　各级监察委员会应当依法对优化营商环境工作中有关公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查。
应为事项正反记录核对
-/
def check_4042fff46363_71 : Rule :=
  ⟨"各级监察委员会", .duty, "依法对优化营商环境工作中有关公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查"⟩
theorem rule_4042fff46363_71 (e : Evidence) :
    (review check_4042fff46363_71 e = present check_4042fff46363_71.mode ↔ eligible check_4042fff46363_71 e ∧
      e.confirms check_4042fff46363_71.conduct = .yes ∧ e.refutes check_4042fff46363_71.conduct = .no) ∧
    (review check_4042fff46363_71 e = absent check_4042fff46363_71.mode ↔ eligible check_4042fff46363_71 e ∧
      e.confirms check_4042fff46363_71.conduct = .no ∧ e.refutes check_4042fff46363_71.conduct = .yes) ∧
    (review check_4042fff46363_71 e = .conflict ↔ eligible check_4042fff46363_71 e ∧
      e.confirms check_4042fff46363_71.conduct = .yes ∧ e.refutes check_4042fff46363_71.conduct = .yes) :=
  outcomes check_4042fff46363_71 e
example : tests check_4042fff46363_71 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十七条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证供热期内用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_48a761f06ac4_17 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证供热期内用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_48a761f06ac4_17 (e : Evidence) :
    (review check_48a761f06ac4_17 e = present check_48a761f06ac4_17.mode ↔ eligible check_48a761f06ac4_17 e ∧
      e.confirms check_48a761f06ac4_17.conduct = .yes ∧ e.refutes check_48a761f06ac4_17.conduct = .no) ∧
    (review check_48a761f06ac4_17 e = absent check_48a761f06ac4_17.mode ↔ eligible check_48a761f06ac4_17 e ∧
      e.confirms check_48a761f06ac4_17.conduct = .no ∧ e.refutes check_48a761f06ac4_17.conduct = .yes) ∧
    (review check_48a761f06ac4_17 e = .conflict ↔ eligible check_48a761f06ac4_17 e ∧
      e.confirms check_48a761f06ac4_17.conduct = .yes ∧ e.refutes check_48a761f06ac4_17.conduct = .yes) :=
  outcomes check_48a761f06ac4_17 e
example : tests check_48a761f06ac4_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十二条（节选）　地方性法规被修改的，经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_a839ff582847_42 : Rule :=
  ⟨"地方性法规被修改的，经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_a839ff582847_42 (e : Evidence) :
    (review check_a839ff582847_42 e = present check_a839ff582847_42.mode ↔ eligible check_a839ff582847_42 e ∧
      e.confirms check_a839ff582847_42.conduct = .yes ∧ e.refutes check_a839ff582847_42.conduct = .no) ∧
    (review check_a839ff582847_42 e = absent check_a839ff582847_42.mode ↔ eligible check_a839ff582847_42 e ∧
      e.confirms check_a839ff582847_42.conduct = .no ∧ e.refutes check_a839ff582847_42.conduct = .yes) ∧
    (review check_a839ff582847_42 e = .conflict ↔ eligible check_a839ff582847_42 e ∧
      e.confirms check_a839ff582847_42.conduct = .yes ∧ e.refutes check_a839ff582847_42.conduct = .yes) :=
  outcomes check_a839ff582847_42 e
example : tests check_a839ff582847_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十七条（节选）　建设单位或者个人应当在项目建设周期内，按照规划对配套基础设施、公共服务设施与主体工程同步设计、同步报批、同步建设、同步竣工验收、同步交付使用。
应为事项正反记录核对
-/
def check_d85671a16a8c_47 : Rule :=
  ⟨"建设单位或者个人", .duty, "在项目建设周期内，按照规划对配套基础设施、公共服务设施与主体工程同步设计、同步报批、同步建设、同步竣工验收、同步交付使用"⟩
theorem rule_d85671a16a8c_47 (e : Evidence) :
    (review check_d85671a16a8c_47 e = present check_d85671a16a8c_47.mode ↔ eligible check_d85671a16a8c_47 e ∧
      e.confirms check_d85671a16a8c_47.conduct = .yes ∧ e.refutes check_d85671a16a8c_47.conduct = .no) ∧
    (review check_d85671a16a8c_47 e = absent check_d85671a16a8c_47.mode ↔ eligible check_d85671a16a8c_47 e ∧
      e.confirms check_d85671a16a8c_47.conduct = .no ∧ e.refutes check_d85671a16a8c_47.conduct = .yes) ∧
    (review check_d85671a16a8c_47 e = .conflict ↔ eligible check_d85671a16a8c_47 e ∧
      e.confirms check_d85671a16a8c_47.conduct = .yes ∧ e.refutes check_d85671a16a8c_47.conduct = .yes) :=
  outcomes check_d85671a16a8c_47 e
example : tests check_d85671a16a8c_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十二条（节选）　对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门可以通过报纸、广播、电视、网络等公共媒体依法予以舆论监督。
可选事项正反记录核对
-/
def check_73eaa93fea6d_42 : Rule :=
  ⟨"对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门", .choice, "通过报纸、广播、电视、网络等公共媒体依法予以舆论监督"⟩
theorem rule_73eaa93fea6d_42 (e : Evidence) :
    (review check_73eaa93fea6d_42 e = present check_73eaa93fea6d_42.mode ↔ eligible check_73eaa93fea6d_42 e ∧
      e.confirms check_73eaa93fea6d_42.conduct = .yes ∧ e.refutes check_73eaa93fea6d_42.conduct = .no) ∧
    (review check_73eaa93fea6d_42 e = absent check_73eaa93fea6d_42.mode ↔ eligible check_73eaa93fea6d_42 e ∧
      e.confirms check_73eaa93fea6d_42.conduct = .no ∧ e.refutes check_73eaa93fea6d_42.conduct = .yes) ∧
    (review check_73eaa93fea6d_42 e = .conflict ↔ eligible check_73eaa93fea6d_42 e ∧
      e.confirms check_73eaa93fea6d_42.conduct = .yes ∧ e.refutes check_73eaa93fea6d_42.conduct = .yes) :=
  outcomes check_73eaa93fea6d_42 e
example : tests check_73eaa93fea6d_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环，规划引领、统筹推进，政府引导、社会参与的原则。
应为事项正反记录核对
-/
def check_8e079a8d6a6a_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, "坚持生态为本、自然循环，规划引领、统筹推进，政府引导、社会参与的原则"⟩
theorem rule_8e079a8d6a6a_3 (e : Evidence) :
    (review check_8e079a8d6a6a_3 e = present check_8e079a8d6a6a_3.mode ↔ eligible check_8e079a8d6a6a_3 e ∧
      e.confirms check_8e079a8d6a6a_3.conduct = .yes ∧ e.refutes check_8e079a8d6a6a_3.conduct = .no) ∧
    (review check_8e079a8d6a6a_3 e = absent check_8e079a8d6a6a_3.mode ↔ eligible check_8e079a8d6a6a_3 e ∧
      e.confirms check_8e079a8d6a6a_3.conduct = .no ∧ e.refutes check_8e079a8d6a6a_3.conduct = .yes) ∧
    (review check_8e079a8d6a6a_3 e = .conflict ↔ eligible check_8e079a8d6a6a_3 e ∧
      e.confirms check_8e079a8d6a6a_3.conduct = .yes ∧ e.refutes check_8e079a8d6a6a_3.conduct = .yes) :=
  outcomes check_8e079a8d6a6a_3 e
example : tests check_8e079a8d6a6a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十七条（节选）　业主应当按照约定向物业服务人支付物业服务费。
应为事项正反记录核对
-/
def check_690be2bd64f6_27 : Rule :=
  ⟨"业主", .duty, "按照约定向物业服务人支付物业服务费"⟩
theorem rule_690be2bd64f6_27 (e : Evidence) :
    (review check_690be2bd64f6_27 e = present check_690be2bd64f6_27.mode ↔ eligible check_690be2bd64f6_27 e ∧
      e.confirms check_690be2bd64f6_27.conduct = .yes ∧ e.refutes check_690be2bd64f6_27.conduct = .no) ∧
    (review check_690be2bd64f6_27 e = absent check_690be2bd64f6_27.mode ↔ eligible check_690be2bd64f6_27 e ∧
      e.confirms check_690be2bd64f6_27.conduct = .no ∧ e.refutes check_690be2bd64f6_27.conduct = .yes) ∧
    (review check_690be2bd64f6_27 e = .conflict ↔ eligible check_690be2bd64f6_27 e ∧
      e.confirms check_690be2bd64f6_27.conduct = .yes ∧ e.refutes check_690be2bd64f6_27.conduct = .yes) :=
  outcomes check_690be2bd64f6_27 e
example : tests check_690be2bd64f6_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十五条（节选）　储能发展应当根据提高电力系统调节能力的要求，结合地区资源优势合理布局抽水蓄能电站和各类新型储能项目，引导储能安全、有序、市场化发展。
应为事项正反记录核对
-/
def check_a47a0798b4f2_15 : Rule :=
  ⟨"储能发展", .duty, "根据提高电力系统调节能力的要求，结合地区资源优势合理布局抽水蓄能电站和各类新型储能项目，引导储能安全、有序、市场化发展"⟩
theorem rule_a47a0798b4f2_15 (e : Evidence) :
    (review check_a47a0798b4f2_15 e = present check_a47a0798b4f2_15.mode ↔ eligible check_a47a0798b4f2_15 e ∧
      e.confirms check_a47a0798b4f2_15.conduct = .yes ∧ e.refutes check_a47a0798b4f2_15.conduct = .no) ∧
    (review check_a47a0798b4f2_15 e = absent check_a47a0798b4f2_15.mode ↔ eligible check_a47a0798b4f2_15 e ∧
      e.confirms check_a47a0798b4f2_15.conduct = .no ∧ e.refutes check_a47a0798b4f2_15.conduct = .yes) ∧
    (review check_a47a0798b4f2_15 e = .conflict ↔ eligible check_a47a0798b4f2_15 e ∧
      e.confirms check_a47a0798b4f2_15.conduct = .yes ∧ e.refutes check_a47a0798b4f2_15.conduct = .yes) :=
  outcomes check_a47a0798b4f2_15 e
example : tests check_a47a0798b4f2_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第十二条（节选）　新安装的电梯，建设单位应当实现电梯机房、井道、轿厢通信和无线信号覆盖。
应为事项正反记录核对
-/
def check_43edd8188fe4_12 : Rule :=
  ⟨"新安装的电梯，建设单位", .duty, "实现电梯机房、井道、轿厢通信和无线信号覆盖"⟩
theorem rule_43edd8188fe4_12 (e : Evidence) :
    (review check_43edd8188fe4_12 e = present check_43edd8188fe4_12.mode ↔ eligible check_43edd8188fe4_12 e ∧
      e.confirms check_43edd8188fe4_12.conduct = .yes ∧ e.refutes check_43edd8188fe4_12.conduct = .no) ∧
    (review check_43edd8188fe4_12 e = absent check_43edd8188fe4_12.mode ↔ eligible check_43edd8188fe4_12 e ∧
      e.confirms check_43edd8188fe4_12.conduct = .no ∧ e.refutes check_43edd8188fe4_12.conduct = .yes) ∧
    (review check_43edd8188fe4_12 e = .conflict ↔ eligible check_43edd8188fe4_12 e ∧
      e.confirms check_43edd8188fe4_12.conduct = .yes ∧ e.refutes check_43edd8188fe4_12.conduct = .yes) :=
  outcomes check_43edd8188fe4_12 e
example : tests check_43edd8188fe4_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十四条（节选）　市人民政府应当建立红色文化物质资源保护名录管理制度，将具有纪念、教育意义或者史料价值的红色文化物质资源纳入保护名录并及时向社会公布。
应为事项正反记录核对
-/
def check_8f262eb76525_14 : Rule :=
  ⟨"市人民政府", .duty, "建立红色文化物质资源保护名录管理制度，将具有纪念、教育意义或者史料价值的红色文化物质资源纳入保护名录并及时向社会公布"⟩
theorem rule_8f262eb76525_14 (e : Evidence) :
    (review check_8f262eb76525_14 e = present check_8f262eb76525_14.mode ↔ eligible check_8f262eb76525_14 e ∧
      e.confirms check_8f262eb76525_14.conduct = .yes ∧ e.refutes check_8f262eb76525_14.conduct = .no) ∧
    (review check_8f262eb76525_14 e = absent check_8f262eb76525_14.mode ↔ eligible check_8f262eb76525_14 e ∧
      e.confirms check_8f262eb76525_14.conduct = .no ∧ e.refutes check_8f262eb76525_14.conduct = .yes) ∧
    (review check_8f262eb76525_14 e = .conflict ↔ eligible check_8f262eb76525_14 e ∧
      e.confirms check_8f262eb76525_14.conduct = .yes ∧ e.refutes check_8f262eb76525_14.conduct = .yes) :=
  outcomes check_8f262eb76525_14 e
example : tests check_8f262eb76525_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三条（节选）　美丽乡村建设应当以政府为主导、村民为主体，坚持生态优先、因地制宜、分类推进、建管并重、注重长效的原则。
应为事项正反记录核对
-/
def check_43f16a4da418_3 : Rule :=
  ⟨"美丽乡村建设", .duty, "以政府为主导、村民为主体，坚持生态优先、因地制宜、分类推进、建管并重、注重长效的原则"⟩
theorem rule_43f16a4da418_3 (e : Evidence) :
    (review check_43f16a4da418_3 e = present check_43f16a4da418_3.mode ↔ eligible check_43f16a4da418_3 e ∧
      e.confirms check_43f16a4da418_3.conduct = .yes ∧ e.refutes check_43f16a4da418_3.conduct = .no) ∧
    (review check_43f16a4da418_3 e = absent check_43f16a4da418_3.mode ↔ eligible check_43f16a4da418_3 e ∧
      e.confirms check_43f16a4da418_3.conduct = .no ∧ e.refutes check_43f16a4da418_3.conduct = .yes) ∧
    (review check_43f16a4da418_3 e = .conflict ↔ eligible check_43f16a4da418_3 e ∧
      e.confirms check_43f16a4da418_3.conduct = .yes ∧ e.refutes check_43f16a4da418_3.conduct = .yes) :=
  outcomes check_43f16a4da418_3 e
example : tests check_43f16a4da418_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第二十六条（节选）　农村新型社区的供水、供电、通信、供暖、供气、垃圾处理、污水治理等配套设施应当与主体工程同步规划、同步建设、同步交付使用。
应为事项正反记录核对
-/
def check_43f16a4da418_26 : Rule :=
  ⟨"农村新型社区的供水、供电、通信、供暖、供气、垃圾处理、污水治理等配套设施", .duty, "与主体工程同步规划、同步建设、同步交付使用"⟩
theorem rule_43f16a4da418_26 (e : Evidence) :
    (review check_43f16a4da418_26 e = present check_43f16a4da418_26.mode ↔ eligible check_43f16a4da418_26 e ∧
      e.confirms check_43f16a4da418_26.conduct = .yes ∧ e.refutes check_43f16a4da418_26.conduct = .no) ∧
    (review check_43f16a4da418_26 e = absent check_43f16a4da418_26.mode ↔ eligible check_43f16a4da418_26 e ∧
      e.confirms check_43f16a4da418_26.conduct = .no ∧ e.refutes check_43f16a4da418_26.conduct = .yes) ∧
    (review check_43f16a4da418_26 e = .conflict ↔ eligible check_43f16a4da418_26 e ∧
      e.confirms check_43f16a4da418_26.conduct = .yes ∧ e.refutes check_43f16a4da418_26.conduct = .yes) :=
  outcomes check_43f16a4da418_26 e
example : tests check_43f16a4da418_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
