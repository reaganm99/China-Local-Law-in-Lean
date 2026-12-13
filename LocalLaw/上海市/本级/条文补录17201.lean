import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十三条（节选）　公共卫生事件发生时，市中医药管理部门应当及时组织制定中医药防控方案，梳理中医经典名方，筛选有效技术和方法，制定中医药救治方案，指导医疗卫生机构在预防、救治和康复中全程运用中医药技术方法。
明确要求的办理场合与履行记录
-/
def check_081afdb5775d_23 : Rule :=
  ⟨"公共卫生事件发生时，市中医药管理部门", .event, "应当及时组织制定中医药防控方案，梳理中医经典名方，筛选有效技术和方法，制定中医药救治方案，指导医疗卫生机构在预防、救治和康复中全程运用中医药技术方法"⟩
theorem rule_081afdb5775d_23 (e : Evidence) :
    review check_081afdb5775d_23 e = .supports ↔ e.scope check_081afdb5775d_23.lead = .yes ∧
      e.subject check_081afdb5775d_23.lead = .yes ∧ frameMatches check_081afdb5775d_23 e = .yes ∧ e.excepted = .no ∧
      found check_081afdb5775d_23 e true = true ∧ found check_081afdb5775d_23 e false = false :=
  support_iff check_081afdb5775d_23 e
example : tests check_081afdb5775d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第十五条（节选）　控烟工作应当作为本市文明单位评比的内容之一。
明确要求的主语或事项与履行记录
-/
def check_e3130a318148_15 : Rule :=
  ⟨"控烟工作", .subject, "应当作为本市文明单位评比的内容之一"⟩
theorem rule_e3130a318148_15 (e : Evidence) :
    review check_e3130a318148_15 e = .supports ↔ e.scope check_e3130a318148_15.lead = .yes ∧
      e.subject check_e3130a318148_15.lead = .yes ∧ frameMatches check_e3130a318148_15 e = .yes ∧ e.excepted = .no ∧
      found check_e3130a318148_15 e true = true ∧ found check_e3130a318148_15 e false = false :=
  support_iff check_e3130a318148_15 e
example : tests check_e3130a318148_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二十三条（节选）　有关政府部门、受委托参与监督检查活动的中介机构、行业自律组织及其工作人员，对于履行职责中知悉的有关单位和个人的商业秘密、个人隐私等，应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_973b23b2ff80_23 : Rule :=
  ⟨"有关政府部门、受委托参与监督检查活动的中介机构、行业自律组织及其工作人员，对于履行职责中知悉的有关单位和个人的商业秘密、个人隐私等，", .subject, "应当予以保密"⟩
theorem rule_973b23b2ff80_23 (e : Evidence) :
    review check_973b23b2ff80_23 e = .supports ↔ e.scope check_973b23b2ff80_23.lead = .yes ∧
      e.subject check_973b23b2ff80_23.lead = .yes ∧ frameMatches check_973b23b2ff80_23 e = .yes ∧ e.excepted = .no ∧
      found check_973b23b2ff80_23 e true = true ∧ found check_973b23b2ff80_23 e false = false :=
  support_iff check_973b23b2ff80_23 e
example : tests check_973b23b2ff80_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十一条（节选）　本市开展青春期、更年期、老年期以及经期、孕期、产期、哺乳期的健康知识普及、卫生保健和疾病防治，有关部门、群团组织等应当为有需要的妇女提供生理健康指导、心理健康服务，保障妇女特殊生理时期的健康需求。
明确要求的主语或事项与履行记录
-/
def check_60170d42a2fb_31 : Rule :=
  ⟨"本市开展青春期、更年期、老年期以及经期、孕期、产期、哺乳期的健康知识普及、卫生保健和疾病防治，有关部门、群团组织等", .subject, "应当为有需要的妇女提供生理健康指导、心理健康服务，保障妇女特殊生理时期的健康需求"⟩
theorem rule_60170d42a2fb_31 (e : Evidence) :
    review check_60170d42a2fb_31 e = .supports ↔ e.scope check_60170d42a2fb_31.lead = .yes ∧
      e.subject check_60170d42a2fb_31.lead = .yes ∧ frameMatches check_60170d42a2fb_31 e = .yes ∧ e.excepted = .no ∧
      found check_60170d42a2fb_31 e true = true ∧ found check_60170d42a2fb_31 e false = false :=
  support_iff check_60170d42a2fb_31 e
example : tests check_60170d42a2fb_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第七条（节选）　市民应当尊重和配合院前急救机构、院内急救机构开展的急救医疗服务活动，合理、规范、有序使用急救医疗资源，自觉维护急救医疗秩序。
明确要求的主语或事项与履行记录
-/
def check_28c4a859cadc_7 : Rule :=
  ⟨"市民", .subject, "应当尊重和配合院前急救机构、院内急救机构开展的急救医疗服务活动，合理、规范、有序使用急救医疗资源，自觉维护急救医疗秩序"⟩
theorem rule_28c4a859cadc_7 (e : Evidence) :
    review check_28c4a859cadc_7 e = .supports ↔ e.scope check_28c4a859cadc_7.lead = .yes ∧
      e.subject check_28c4a859cadc_7.lead = .yes ∧ frameMatches check_28c4a859cadc_7 e = .yes ∧ e.excepted = .no ∧
      found check_28c4a859cadc_7 e true = true ∧ found check_28c4a859cadc_7 e false = false :=
  support_iff check_28c4a859cadc_7 e
example : tests check_28c4a859cadc_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十五条（节选）　每辆救护车应当至少配备急救医师一名，驾驶员、担架员等急救辅助人员两名。
明确要求的主语或事项与履行记录
-/
def check_28c4a859cadc_15 : Rule :=
  ⟨"每辆救护车", .subject, "应当至少配备急救医师一名，驾驶员、担架员等急救辅助人员两名"⟩
theorem rule_28c4a859cadc_15 (e : Evidence) :
    review check_28c4a859cadc_15 e = .supports ↔ e.scope check_28c4a859cadc_15.lead = .yes ∧
      e.subject check_28c4a859cadc_15.lead = .yes ∧ frameMatches check_28c4a859cadc_15 e = .yes ∧ e.excepted = .no ∧
      found check_28c4a859cadc_15 e true = true ∧ found check_28c4a859cadc_15 e false = false :=
  support_iff check_28c4a859cadc_15 e
example : tests check_28c4a859cadc_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第二十三条（节选）　院前急救人员在将患者送往院内急救机构的过程中，应当密切观察患者病情，进行生命体征监测，及时救治，并向患者或者其家属询问病史，做好相关记录。
明确要求的办理场合与履行记录
-/
def check_28c4a859cadc_23 : Rule :=
  ⟨"院前急救人员在将患者送往院内急救机构的过程中，", .event, "应当密切观察患者病情，进行生命体征监测，及时救治，并向患者或者其家属询问病史，做好相关记录"⟩
theorem rule_28c4a859cadc_23 (e : Evidence) :
    review check_28c4a859cadc_23 e = .supports ↔ e.scope check_28c4a859cadc_23.lead = .yes ∧
      e.subject check_28c4a859cadc_23.lead = .yes ∧ frameMatches check_28c4a859cadc_23 e = .yes ∧ e.excepted = .no ∧
      found check_28c4a859cadc_23 e true = true ∧ found check_28c4a859cadc_23 e false = false :=
  support_iff check_28c4a859cadc_23 e
example : tests check_28c4a859cadc_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十五条（节选）　公安、消防人员、公共交通工具的驾驶员和乘务员、学校教师、保安人员、导游以及自动体外除颤仪的使用人员，应当参加红十字会、院前急救机构等具备培训能力的组织所开展的急救知识和技能培训。
明确要求的主语或事项与履行记录
-/
def check_28c4a859cadc_45 : Rule :=
  ⟨"公安、消防人员、公共交通工具的驾驶员和乘务员、学校教师、保安人员、导游以及自动体外除颤仪的使用人员，", .subject, "应当参加红十字会、院前急救机构等具备培训能力的组织所开展的急救知识和技能培训"⟩
theorem rule_28c4a859cadc_45 (e : Evidence) :
    review check_28c4a859cadc_45 e = .supports ↔ e.scope check_28c4a859cadc_45.lead = .yes ∧
      e.subject check_28c4a859cadc_45.lead = .yes ∧ frameMatches check_28c4a859cadc_45 e = .yes ∧ e.excepted = .no ∧
      found check_28c4a859cadc_45 e true = true ∧ found check_28c4a859cadc_45 e false = false :=
  support_iff check_28c4a859cadc_45 e
example : tests check_28c4a859cadc_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十五条（节选）　应急避难场所的维护管理单位在制定和实施工作预案时，应当考虑社会成员的无障碍需求，视情况设置语音、文字、闪光等提示装置，设置无障碍标识，并完善集中场所和服务机构的安全保障、应急服务、消防安全功能，加强突发事件中对残疾人、老年人等的保护。
明确要求的办理场合与履行记录
-/
def check_8ffd735b1987_55 : Rule :=
  ⟨"应急避难场所的维护管理单位在制定和实施工作预案时，", .event, "应当考虑社会成员的无障碍需求，视情况设置语音、文字、闪光等提示装置，设置无障碍标识，并完善集中场所和服务机构的安全保障、应急服务、消防安全功能，加强突发事件中对残疾人、老年人等的保护"⟩
theorem rule_8ffd735b1987_55 (e : Evidence) :
    review check_8ffd735b1987_55 e = .supports ↔ e.scope check_8ffd735b1987_55.lead = .yes ∧
      e.subject check_8ffd735b1987_55.lead = .yes ∧ frameMatches check_8ffd735b1987_55 e = .yes ∧ e.excepted = .no ∧
      found check_8ffd735b1987_55 e true = true ∧ found check_8ffd735b1987_55 e false = false :=
  support_iff check_8ffd735b1987_55 e
example : tests check_8ffd735b1987_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十条（节选）　在本市暂住的外来流动人员中的婴幼儿，应当由其监护人到本市居住地的地段医院或者乡、镇卫生院为其登记，领取儿童保健卡，并且接受婴幼儿系统保健。
明确要求的主语或事项与履行记录
-/
def check_014077948906_40 : Rule :=
  ⟨"在本市暂住的外来流动人员中的婴幼儿，", .subject, "应当由其监护人到本市居住地的地段医院或者乡、镇卫生院为其登记，领取儿童保健卡，并且接受婴幼儿系统保健"⟩
theorem rule_014077948906_40 (e : Evidence) :
    review check_014077948906_40 e = .supports ↔ e.scope check_014077948906_40.lead = .yes ∧
      e.subject check_014077948906_40.lead = .yes ∧ frameMatches check_014077948906_40 e = .yes ∧ e.excepted = .no ∧
      found check_014077948906_40 e true = true ∧ found check_014077948906_40 e false = false :=
  support_iff check_014077948906_40 e
example : tests check_014077948906_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十一条（节选）　应急预案应当抄送同级民防办。
明确要求的主语或事项与履行记录
-/
def check_aca421d320bd_11 : Rule :=
  ⟨"应急预案", .subject, "应当抄送同级民防办"⟩
theorem rule_aca421d320bd_11 (e : Evidence) :
    review check_aca421d320bd_11 e = .supports ↔ e.scope check_aca421d320bd_11.lead = .yes ∧
      e.subject check_aca421d320bd_11.lead = .yes ∧ frameMatches check_aca421d320bd_11 e = .yes ∧ e.excepted = .no ∧
      found check_aca421d320bd_11 e true = true ∧ found check_aca421d320bd_11 e false = false :=
  support_iff check_aca421d320bd_11 e
example : tests check_aca421d320bd_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十三条（节选）　计划、财政、商业、物资、医药等有关部门，应当结合平时物资周转供应，有计划地做好民防物资储备。
明确要求的主语或事项与履行记录
-/
def check_aca421d320bd_13 : Rule :=
  ⟨"计划、财政、商业、物资、医药等有关部门，", .subject, "应当结合平时物资周转供应，有计划地做好民防物资储备"⟩
theorem rule_aca421d320bd_13 (e : Evidence) :
    review check_aca421d320bd_13 e = .supports ↔ e.scope check_aca421d320bd_13.lead = .yes ∧
      e.subject check_aca421d320bd_13.lead = .yes ∧ frameMatches check_aca421d320bd_13 e = .yes ∧ e.excepted = .no ∧
      found check_aca421d320bd_13 e true = true ∧ found check_aca421d320bd_13 e false = false :=
  support_iff check_aca421d320bd_13 e
example : tests check_aca421d320bd_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十五条（节选）　市和区民防办应当会同公安部门、水行政主管部门、负责管理地震工作的部门或者机构、电力、电信以及其他有关部门编制本行政区域的民防通信整体建设规划，报本级人民政府批准。
明确要求的主语或事项与履行记录
-/
def check_aca421d320bd_15 : Rule :=
  ⟨"市和区民防办", .subject, "应当会同公安部门、水行政主管部门、负责管理地震工作的部门或者机构、电力、电信以及其他有关部门编制本行政区域的民防通信整体建设规划，报本级人民政府批准"⟩
theorem rule_aca421d320bd_15 (e : Evidence) :
    review check_aca421d320bd_15 e = .supports ↔ e.scope check_aca421d320bd_15.lead = .yes ∧
      e.subject check_aca421d320bd_15.lead = .yes ∧ frameMatches check_aca421d320bd_15 e = .yes ∧ e.excepted = .no ∧
      found check_aca421d320bd_15 e true = true ∧ found check_aca421d320bd_15 e false = false :=
  support_iff check_aca421d320bd_15 e
example : tests check_aca421d320bd_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十二条（节选）　在灾害、灾害性事故的应急救援中，任何单位和个人都必须遵纪守法，服从指挥。
明确要求的主语或事项与履行记录
-/
def check_aca421d320bd_32 : Rule :=
  ⟨"在灾害、灾害性事故的应急救援中，任何单位和个人都", .subject, "必须遵纪守法，服从指挥"⟩
theorem rule_aca421d320bd_32 (e : Evidence) :
    review check_aca421d320bd_32 e = .supports ↔ e.scope check_aca421d320bd_32.lead = .yes ∧
      e.subject check_aca421d320bd_32.lead = .yes ∧ frameMatches check_aca421d320bd_32 e = .yes ∧ e.excepted = .no ∧
      found check_aca421d320bd_32 e true = true ∧ found check_aca421d320bd_32 e false = false :=
  support_iff check_aca421d320bd_32 e
example : tests check_aca421d320bd_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十二条（节选）　吸毒成瘾人员应当进行戒毒治疗。
明确要求的主语或事项与履行记录
-/
def check_65323869b786_32 : Rule :=
  ⟨"吸毒成瘾人员", .subject, "应当进行戒毒治疗"⟩
theorem rule_65323869b786_32 (e : Evidence) :
    review check_65323869b786_32 e = .supports ↔ e.scope check_65323869b786_32.lead = .yes ∧
      e.subject check_65323869b786_32.lead = .yes ∧ frameMatches check_65323869b786_32 e = .yes ∧ e.excepted = .no ∧
      found check_65323869b786_32 e true = true ∧ found check_65323869b786_32 e false = false :=
  support_iff check_65323869b786_32 e
example : tests check_65323869b786_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四十二条（节选）　有关部门、组织和人员应当在入学、就业、享受社会保障等方面对戒毒人员给予必要的指导和帮助。
明确要求的主语或事项与履行记录
-/
def check_65323869b786_42 : Rule :=
  ⟨"有关部门、组织和人员", .subject, "应当在入学、就业、享受社会保障等方面对戒毒人员给予必要的指导和帮助"⟩
theorem rule_65323869b786_42 (e : Evidence) :
    review check_65323869b786_42 e = .supports ↔ e.scope check_65323869b786_42.lead = .yes ∧
      e.subject check_65323869b786_42.lead = .yes ∧ frameMatches check_65323869b786_42 e = .yes ∧ e.excepted = .no ∧
      found check_65323869b786_42 e true = true ∧ found check_65323869b786_42 e false = false :=
  support_iff check_65323869b786_42 e
example : tests check_65323869b786_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十二条（节选）　精神障碍的诊断应当由具有主治医师以上职称的精神科执业医师作出。
明确要求的主语或事项与履行记录
-/
def check_fa1fa3a5574d_32 : Rule :=
  ⟨"精神障碍的诊断", .subject, "应当由具有主治医师以上职称的精神科执业医师作出"⟩
theorem rule_fa1fa3a5574d_32 (e : Evidence) :
    review check_fa1fa3a5574d_32 e = .supports ↔ e.scope check_fa1fa3a5574d_32.lead = .yes ∧
      e.subject check_fa1fa3a5574d_32.lead = .yes ∧ frameMatches check_fa1fa3a5574d_32 e = .yes ∧ e.excepted = .no ∧
      found check_fa1fa3a5574d_32 e true = true ∧ found check_fa1fa3a5574d_32 e false = false :=
  support_iff check_fa1fa3a5574d_32 e
example : tests check_fa1fa3a5574d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十八条（节选）　市和区人民政府统计机构中从事统计执法的人员，应当具备相关法律知识和统计业务知识，经执法培训并考试合格，取得行政执法证。
明确要求的主语或事项与履行记录
-/
def check_09241ef1afe9_38 : Rule :=
  ⟨"市和区人民政府统计机构中从事统计执法的人员，", .subject, "应当具备相关法律知识和统计业务知识，经执法培训并考试合格，取得行政执法证"⟩
theorem rule_09241ef1afe9_38 (e : Evidence) :
    review check_09241ef1afe9_38 e = .supports ↔ e.scope check_09241ef1afe9_38.lead = .yes ∧
      e.subject check_09241ef1afe9_38.lead = .yes ∧ frameMatches check_09241ef1afe9_38 e = .yes ∧ e.excepted = .no ∧
      found check_09241ef1afe9_38 e true = true ∧ found check_09241ef1afe9_38 e false = false :=
  support_iff check_09241ef1afe9_38 e
example : tests check_09241ef1afe9_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十四条（节选）　易发生急性职业性中毒事故的作业场所，应当配备紧急防范设备和医疗急救用品，并确定专职或者兼职急救人员。
明确要求的主语或事项与履行记录
-/
def check_7e65e32e17f3_14 : Rule :=
  ⟨"易发生急性职业性中毒事故的作业场所，", .subject, "应当配备紧急防范设备和医疗急救用品，并确定专职或者兼职急救人员"⟩
theorem rule_7e65e32e17f3_14 (e : Evidence) :
    review check_7e65e32e17f3_14 e = .supports ↔ e.scope check_7e65e32e17f3_14.lead = .yes ∧
      e.subject check_7e65e32e17f3_14.lead = .yes ∧ frameMatches check_7e65e32e17f3_14 e = .yes ∧ e.excepted = .no ∧
      found check_7e65e32e17f3_14 e true = true ∧ found check_7e65e32e17f3_14 e false = false :=
  support_iff check_7e65e32e17f3_14 e
example : tests check_7e65e32e17f3_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十一条（节选）　从事职业病诊断的医疗卫生机构应当将职业病诊断证明书送交职业病患者及其所在单位。
明确要求的主语或事项与履行记录
-/
def check_7e65e32e17f3_31 : Rule :=
  ⟨"从事职业病诊断的医疗卫生机构", .subject, "应当将职业病诊断证明书送交职业病患者及其所在单位"⟩
theorem rule_7e65e32e17f3_31 (e : Evidence) :
    review check_7e65e32e17f3_31 e = .supports ↔ e.scope check_7e65e32e17f3_31.lead = .yes ∧
      e.subject check_7e65e32e17f3_31.lead = .yes ∧ frameMatches check_7e65e32e17f3_31 e = .yes ∧ e.excepted = .no ∧
      found check_7e65e32e17f3_31 e true = true ∧ found check_7e65e32e17f3_31 e false = false :=
  support_iff check_7e65e32e17f3_31 e
example : tests check_7e65e32e17f3_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十一条（节选）　民政、教育、人力资源社会保障、公安、司法行政等部门，以及人民检察院、人民法院、禁毒委员会办事机构、妇女联合会等应当收集和分析预防未成年人犯罪的相关信息，并及时上传至预防未成年人犯罪信息服务管理系统。
明确要求的主语或事项与履行记录
-/
def check_861079669184_11 : Rule :=
  ⟨"民政、教育、人力资源社会保障、公安、司法行政等部门，以及人民检察院、人民法院、禁毒委员会办事机构、妇女联合会等", .subject, "应当收集和分析预防未成年人犯罪的相关信息，并及时上传至预防未成年人犯罪信息服务管理系统"⟩
theorem rule_861079669184_11 (e : Evidence) :
    review check_861079669184_11 e = .supports ↔ e.scope check_861079669184_11.lead = .yes ∧
      e.subject check_861079669184_11.lead = .yes ∧ frameMatches check_861079669184_11 e = .yes ∧ e.excepted = .no ∧
      found check_861079669184_11 e true = true ∧ found check_861079669184_11 e false = false :=
  support_iff check_861079669184_11 e
example : tests check_861079669184_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四条（节选）　自贸试验区应当围绕上海建设“五个中心”、加快建成具有世界影响力的社会主义现代化国际大都市的要求，全面提升制度型开放水平、系统性改革成效、开放型经济质量，建设国家制度型开放示范区，打造开放层次更高、营商环境更优、辐射作用更强的新时代改革开放的新高地。
明确要求的主语或事项与履行记录
-/
def check_61edc11408c6_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当围绕上海建设“五个中心”、加快建成具有世界影响力的社会主义现代化国际大都市的要求，全面提升制度型开放水平、系统性改革成效、开放型经济质量，建设国家制度型开放示范区，打造开放层次更高、营商环境更优、辐射作用更强的新时代改革开放的新高地"⟩
theorem rule_61edc11408c6_4 (e : Evidence) :
    review check_61edc11408c6_4 e = .supports ↔ e.scope check_61edc11408c6_4.lead = .yes ∧
      e.subject check_61edc11408c6_4.lead = .yes ∧ frameMatches check_61edc11408c6_4 e = .yes ∧ e.excepted = .no ∧
      found check_61edc11408c6_4 e true = true ∧ found check_61edc11408c6_4 e false = false :=
  support_iff check_61edc11408c6_4 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十条（节选）　相关区和镇人民政府应当在规划、资金、用地、能源保障、公共服务配套等方面给予支持，协同推进自贸试验区落实开发建设、改革发展、制度创新等任务。
明确要求的主语或事项与履行记录
-/
def check_61edc11408c6_10 : Rule :=
  ⟨"相关区和镇人民政府", .subject, "应当在规划、资金、用地、能源保障、公共服务配套等方面给予支持，协同推进自贸试验区落实开发建设、改革发展、制度创新等任务"⟩
theorem rule_61edc11408c6_10 (e : Evidence) :
    review check_61edc11408c6_10 e = .supports ↔ e.scope check_61edc11408c6_10.lead = .yes ∧
      e.subject check_61edc11408c6_10.lead = .yes ∧ frameMatches check_61edc11408c6_10 e = .yes ∧ e.excepted = .no ∧
      found check_61edc11408c6_10 e true = true ∧ found check_61edc11408c6_10 e false = false :=
  support_iff check_61edc11408c6_10 e
example : tests check_61edc11408c6_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
