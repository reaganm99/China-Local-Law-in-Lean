import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十八条（节选）　鼓励公民、法人和其他组织建立不可移动文物保护志愿组织，开展不可移动文物保护志愿服务，市、区县文物行政部门或者开发区管理委员会应当对志愿服务进行指导和支持。
应为事项正反记录核对
-/
def check_01dfc3440344_48 : Rule :=
  ⟨"鼓励公民、法人和其他组织建立不可移动文物保护志愿组织，开展不可移动文物保护志愿服务，市、区县文物行政部门或者开发区管理委员会", .duty, "对志愿服务进行指导和支持"⟩
theorem rule_01dfc3440344_48 (e : Evidence) :
    (review check_01dfc3440344_48 e = present check_01dfc3440344_48.mode ↔ eligible check_01dfc3440344_48 e ∧
      e.confirms check_01dfc3440344_48.conduct = .yes ∧ e.refutes check_01dfc3440344_48.conduct = .no) ∧
    (review check_01dfc3440344_48 e = absent check_01dfc3440344_48.mode ↔ eligible check_01dfc3440344_48 e ∧
      e.confirms check_01dfc3440344_48.conduct = .no ∧ e.refutes check_01dfc3440344_48.conduct = .yes) ∧
    (review check_01dfc3440344_48 e = .conflict ↔ eligible check_01dfc3440344_48 e ∧
      e.confirms check_01dfc3440344_48.conduct = .yes ∧ e.refutes check_01dfc3440344_48.conduct = .yes) :=
  outcomes check_01dfc3440344_48 e
example : tests check_01dfc3440344_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第六条（节选）　各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人应当各司其职、各负其责。
应为事项正反记录核对
-/
def check_143a44566586_6 : Rule :=
  ⟨"各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人", .duty, "各司其职、各负其责"⟩
theorem rule_143a44566586_6 (e : Evidence) :
    (review check_143a44566586_6 e = present check_143a44566586_6.mode ↔ eligible check_143a44566586_6 e ∧
      e.confirms check_143a44566586_6.conduct = .yes ∧ e.refutes check_143a44566586_6.conduct = .no) ∧
    (review check_143a44566586_6 e = absent check_143a44566586_6.mode ↔ eligible check_143a44566586_6 e ∧
      e.confirms check_143a44566586_6.conduct = .no ∧ e.refutes check_143a44566586_6.conduct = .yes) ∧
    (review check_143a44566586_6 e = .conflict ↔ eligible check_143a44566586_6 e ∧
      e.confirms check_143a44566586_6.conduct = .yes ∧ e.refutes check_143a44566586_6.conduct = .yes) :=
  outcomes check_143a44566586_6 e
example : tests check_143a44566586_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十二条（节选）　所收费用应当主要用于教学活动，改善办学条件。
应为事项正反记录核对
-/
def check_ab9b3469abc2_22 : Rule :=
  ⟨"所收费用", .duty, "主要用于教学活动，改善办学条件"⟩
theorem rule_ab9b3469abc2_22 (e : Evidence) :
    (review check_ab9b3469abc2_22 e = present check_ab9b3469abc2_22.mode ↔ eligible check_ab9b3469abc2_22 e ∧
      e.confirms check_ab9b3469abc2_22.conduct = .yes ∧ e.refutes check_ab9b3469abc2_22.conduct = .no) ∧
    (review check_ab9b3469abc2_22 e = absent check_ab9b3469abc2_22.mode ↔ eligible check_ab9b3469abc2_22 e ∧
      e.confirms check_ab9b3469abc2_22.conduct = .no ∧ e.refutes check_ab9b3469abc2_22.conduct = .yes) ∧
    (review check_ab9b3469abc2_22 e = .conflict ↔ eligible check_ab9b3469abc2_22 e ∧
      e.confirms check_ab9b3469abc2_22.conduct = .yes ∧ e.refutes check_ab9b3469abc2_22.conduct = .yes) :=
  outcomes check_ab9b3469abc2_22 e
example : tests check_ab9b3469abc2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第十七条（节选）　职工代表对所在选举单位的职工负责，其所在选举单位的职工有权监督和罢免本选举单位的职工代表。
权利行使正反记录核对
-/
def check_fbb1087d55a0_17 : Rule :=
  ⟨"职工代表对所在选举单位的职工负责，其所在选举单位的职工", .right, "监督和罢免本选举单位的职工代表"⟩
theorem rule_fbb1087d55a0_17 (e : Evidence) :
    (review check_fbb1087d55a0_17 e = present check_fbb1087d55a0_17.mode ↔ eligible check_fbb1087d55a0_17 e ∧
      e.confirms check_fbb1087d55a0_17.conduct = .yes ∧ e.refutes check_fbb1087d55a0_17.conduct = .no) ∧
    (review check_fbb1087d55a0_17 e = absent check_fbb1087d55a0_17.mode ↔ eligible check_fbb1087d55a0_17 e ∧
      e.confirms check_fbb1087d55a0_17.conduct = .no ∧ e.refutes check_fbb1087d55a0_17.conduct = .yes) ∧
    (review check_fbb1087d55a0_17 e = .conflict ↔ eligible check_fbb1087d55a0_17 e ∧
      e.confirms check_fbb1087d55a0_17.conduct = .yes ∧ e.refutes check_fbb1087d55a0_17.conduct = .yes) :=
  outcomes check_fbb1087d55a0_17 e
example : tests check_fbb1087d55a0_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十八条（节选）　临时决定举办的会展活动，举办单位应当于活动举办三十日前向市会展业行政主管部门提交计划。
应为事项正反记录核对
-/
def check_e3e6db7db8c6_28 : Rule :=
  ⟨"临时决定举办的会展活动，举办单位", .duty, "于活动举办三十日前向市会展业行政主管部门提交计划"⟩
theorem rule_e3e6db7db8c6_28 (e : Evidence) :
    (review check_e3e6db7db8c6_28 e = present check_e3e6db7db8c6_28.mode ↔ eligible check_e3e6db7db8c6_28 e ∧
      e.confirms check_e3e6db7db8c6_28.conduct = .yes ∧ e.refutes check_e3e6db7db8c6_28.conduct = .no) ∧
    (review check_e3e6db7db8c6_28 e = absent check_e3e6db7db8c6_28.mode ↔ eligible check_e3e6db7db8c6_28 e ∧
      e.confirms check_e3e6db7db8c6_28.conduct = .no ∧ e.refutes check_e3e6db7db8c6_28.conduct = .yes) ∧
    (review check_e3e6db7db8c6_28 e = .conflict ↔ eligible check_e3e6db7db8c6_28 e ∧
      e.confirms check_e3e6db7db8c6_28.conduct = .yes ∧ e.refutes check_e3e6db7db8c6_28.conduct = .yes) :=
  outcomes check_e3e6db7db8c6_28 e
example : tests check_e3e6db7db8c6_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十九条（节选）　取得公共汽车线路运营权的运营企业，应当自取得线路运营权之日起六个月内开展运营，并按照线路特许经营协议的要求从事线路运营。
应为事项正反记录核对
-/
def check_deb1de553f84_29 : Rule :=
  ⟨"取得公共汽车线路运营权的运营企业，", .duty, "自取得线路运营权之日起六个月内开展运营，并按照线路特许经营协议的要求从事线路运营"⟩
theorem rule_deb1de553f84_29 (e : Evidence) :
    (review check_deb1de553f84_29 e = present check_deb1de553f84_29.mode ↔ eligible check_deb1de553f84_29 e ∧
      e.confirms check_deb1de553f84_29.conduct = .yes ∧ e.refutes check_deb1de553f84_29.conduct = .no) ∧
    (review check_deb1de553f84_29 e = absent check_deb1de553f84_29.mode ↔ eligible check_deb1de553f84_29 e ∧
      e.confirms check_deb1de553f84_29.conduct = .no ∧ e.refutes check_deb1de553f84_29.conduct = .yes) ∧
    (review check_deb1de553f84_29 e = .conflict ↔ eligible check_deb1de553f84_29 e ∧
      e.confirms check_deb1de553f84_29.conduct = .yes ∧ e.refutes check_deb1de553f84_29.conduct = .yes) :=
  outcomes check_deb1de553f84_29 e
example : tests check_deb1de553f84_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十一条（节选）　市、区县人民政府应当根据老年人口自然增长和经济社会发展水平，逐步增加居家社区养老服务内容，扩大服务对象范围，优先为特困供养老年人、计划生育特殊家庭老年人和经济困难的孤寡、失能、残疾、高龄老年人提供养老服务。
应为事项正反记录核对
-/
def check_9d9c457ca49c_21 : Rule :=
  ⟨"市、区县人民政府", .duty, "根据老年人口自然增长和经济社会发展水平，逐步增加居家社区养老服务内容，扩大服务对象范围，优先为特困供养老年人、计划生育特殊家庭老年人和经济困难的孤寡、失能、残疾、高龄老年人提供养老服务"⟩
theorem rule_9d9c457ca49c_21 (e : Evidence) :
    (review check_9d9c457ca49c_21 e = present check_9d9c457ca49c_21.mode ↔ eligible check_9d9c457ca49c_21 e ∧
      e.confirms check_9d9c457ca49c_21.conduct = .yes ∧ e.refutes check_9d9c457ca49c_21.conduct = .no) ∧
    (review check_9d9c457ca49c_21 e = absent check_9d9c457ca49c_21.mode ↔ eligible check_9d9c457ca49c_21 e ∧
      e.confirms check_9d9c457ca49c_21.conduct = .no ∧ e.refutes check_9d9c457ca49c_21.conduct = .yes) ∧
    (review check_9d9c457ca49c_21 e = .conflict ↔ eligible check_9d9c457ca49c_21 e ∧
      e.confirms check_9d9c457ca49c_21.conduct = .yes ∧ e.refutes check_9d9c457ca49c_21.conduct = .yes) :=
  outcomes check_9d9c457ca49c_21 e
example : tests check_9d9c457ca49c_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
可选事项正反记录核对
-/
def check_3c64ec771c33_34 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的，", .choice, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_3c64ec771c33_34 (e : Evidence) :
    (review check_3c64ec771c33_34 e = present check_3c64ec771c33_34.mode ↔ eligible check_3c64ec771c33_34 e ∧
      e.confirms check_3c64ec771c33_34.conduct = .yes ∧ e.refutes check_3c64ec771c33_34.conduct = .no) ∧
    (review check_3c64ec771c33_34 e = absent check_3c64ec771c33_34.mode ↔ eligible check_3c64ec771c33_34 e ∧
      e.confirms check_3c64ec771c33_34.conduct = .no ∧ e.refutes check_3c64ec771c33_34.conduct = .yes) ∧
    (review check_3c64ec771c33_34 e = .conflict ↔ eligible check_3c64ec771c33_34 e ∧
      e.confirms check_3c64ec771c33_34.conduct = .yes ∧ e.refutes check_3c64ec771c33_34.conduct = .yes) :=
  outcomes check_3c64ec771c33_34 e
example : tests check_3c64ec771c33_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_3c64ec771c33_52 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_3c64ec771c33_52 (e : Evidence) :
    (review check_3c64ec771c33_52 e = present check_3c64ec771c33_52.mode ↔ eligible check_3c64ec771c33_52 e ∧
      e.confirms check_3c64ec771c33_52.conduct = .yes ∧ e.refutes check_3c64ec771c33_52.conduct = .no) ∧
    (review check_3c64ec771c33_52 e = absent check_3c64ec771c33_52.mode ↔ eligible check_3c64ec771c33_52 e ∧
      e.confirms check_3c64ec771c33_52.conduct = .no ∧ e.refutes check_3c64ec771c33_52.conduct = .yes) ∧
    (review check_3c64ec771c33_52 e = .conflict ↔ eligible check_3c64ec771c33_52 e ∧
      e.confirms check_3c64ec771c33_52.conduct = .yes ∧ e.refutes check_3c64ec771c33_52.conduct = .yes) :=
  outcomes check_3c64ec771c33_52 e
example : tests check_3c64ec771c33_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第九条（节选）　水行政主管部门应当根据优先利用地表水，充分利用再生水，严格控制开采地下水的原则，制定年度城市供水计划，合理调度配置城市供水水源。
应为事项正反记录核对
-/
def check_ae05c865e4a8_9 : Rule :=
  ⟨"水行政主管部门", .duty, "根据优先利用地表水，充分利用再生水，严格控制开采地下水的原则，制定年度城市供水计划，合理调度配置城市供水水源"⟩
theorem rule_ae05c865e4a8_9 (e : Evidence) :
    (review check_ae05c865e4a8_9 e = present check_ae05c865e4a8_9.mode ↔ eligible check_ae05c865e4a8_9 e ∧
      e.confirms check_ae05c865e4a8_9.conduct = .yes ∧ e.refutes check_ae05c865e4a8_9.conduct = .no) ∧
    (review check_ae05c865e4a8_9 e = absent check_ae05c865e4a8_9.mode ↔ eligible check_ae05c865e4a8_9 e ∧
      e.confirms check_ae05c865e4a8_9.conduct = .no ∧ e.refutes check_ae05c865e4a8_9.conduct = .yes) ∧
    (review check_ae05c865e4a8_9 e = .conflict ↔ eligible check_ae05c865e4a8_9 e ∧
      e.confirms check_ae05c865e4a8_9.conduct = .yes ∧ e.refutes check_ae05c865e4a8_9.conduct = .yes) :=
  outcomes check_ae05c865e4a8_9 e
example : tests check_ae05c865e4a8_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第九条（节选）　本市市容环境卫生设施建设应当以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资和运行机制，并依法保护投资者的合法权益。
应为事项正反记录核对
-/
def check_1ea097c8c981_9 : Rule :=
  ⟨"本市市容环境卫生设施建设", .duty, "以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资和运行机制，并依法保护投资者的合法权益"⟩
theorem rule_1ea097c8c981_9 (e : Evidence) :
    (review check_1ea097c8c981_9 e = present check_1ea097c8c981_9.mode ↔ eligible check_1ea097c8c981_9 e ∧
      e.confirms check_1ea097c8c981_9.conduct = .yes ∧ e.refutes check_1ea097c8c981_9.conduct = .no) ∧
    (review check_1ea097c8c981_9 e = absent check_1ea097c8c981_9.mode ↔ eligible check_1ea097c8c981_9 e ∧
      e.confirms check_1ea097c8c981_9.conduct = .no ∧ e.refutes check_1ea097c8c981_9.conduct = .yes) ∧
    (review check_1ea097c8c981_9 e = .conflict ↔ eligible check_1ea097c8c981_9 e ∧
      e.confirms check_1ea097c8c981_9.conduct = .yes ∧ e.refutes check_1ea097c8c981_9.conduct = .yes) :=
  outcomes check_1ea097c8c981_9 e
example : tests check_1ea097c8c981_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第九条（节选）　建设单位、勘察单位、设计单位、施工单位、工程监理单位应当按照法律、法规规定及合同约定承担房屋质量安全责任，履行保修和质量缺陷治理义务。
应为事项正反记录核对
-/
def check_6308d9e71cf0_9 : Rule :=
  ⟨"建设单位、勘察单位、设计单位、施工单位、工程监理单位", .duty, "按照法律、法规规定及合同约定承担房屋质量安全责任，履行保修和质量缺陷治理义务"⟩
theorem rule_6308d9e71cf0_9 (e : Evidence) :
    (review check_6308d9e71cf0_9 e = present check_6308d9e71cf0_9.mode ↔ eligible check_6308d9e71cf0_9 e ∧
      e.confirms check_6308d9e71cf0_9.conduct = .yes ∧ e.refutes check_6308d9e71cf0_9.conduct = .no) ∧
    (review check_6308d9e71cf0_9 e = absent check_6308d9e71cf0_9.mode ↔ eligible check_6308d9e71cf0_9 e ∧
      e.confirms check_6308d9e71cf0_9.conduct = .no ∧ e.refutes check_6308d9e71cf0_9.conduct = .yes) ∧
    (review check_6308d9e71cf0_9 e = .conflict ↔ eligible check_6308d9e71cf0_9 e ∧
      e.confirms check_6308d9e71cf0_9.conduct = .yes ∧ e.refutes check_6308d9e71cf0_9.conduct = .yes) :=
  outcomes check_6308d9e71cf0_9 e
example : tests check_6308d9e71cf0_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十一条（节选）　城市管理部门应当结合本市地理气候特征，制定立体绿化和开放式绿化的技术规范，对立体绿化和开放式绿化进行指导和服务。
应为事项正反记录核对
-/
def check_b6800c02fabb_21 : Rule :=
  ⟨"城市管理部门", .duty, "结合本市地理气候特征，制定立体绿化和开放式绿化的技术规范，对立体绿化和开放式绿化进行指导和服务"⟩
theorem rule_b6800c02fabb_21 (e : Evidence) :
    (review check_b6800c02fabb_21 e = present check_b6800c02fabb_21.mode ↔ eligible check_b6800c02fabb_21 e ∧
      e.confirms check_b6800c02fabb_21.conduct = .yes ∧ e.refutes check_b6800c02fabb_21.conduct = .no) ∧
    (review check_b6800c02fabb_21 e = absent check_b6800c02fabb_21.mode ↔ eligible check_b6800c02fabb_21 e ∧
      e.confirms check_b6800c02fabb_21.conduct = .no ∧ e.refutes check_b6800c02fabb_21.conduct = .yes) ∧
    (review check_b6800c02fabb_21 e = .conflict ↔ eligible check_b6800c02fabb_21 e ∧
      e.confirms check_b6800c02fabb_21.conduct = .yes ∧ e.refutes check_b6800c02fabb_21.conduct = .yes) :=
  outcomes check_b6800c02fabb_21 e
example : tests check_b6800c02fabb_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十二条（节选）　工会委员会成员可以连选连任。
可选事项正反记录核对
-/
def check_8c883f548e4a_12 : Rule :=
  ⟨"工会委员会成员", .choice, "连选连任"⟩
theorem rule_8c883f548e4a_12 (e : Evidence) :
    (review check_8c883f548e4a_12 e = present check_8c883f548e4a_12.mode ↔ eligible check_8c883f548e4a_12 e ∧
      e.confirms check_8c883f548e4a_12.conduct = .yes ∧ e.refutes check_8c883f548e4a_12.conduct = .no) ∧
    (review check_8c883f548e4a_12 e = absent check_8c883f548e4a_12.mode ↔ eligible check_8c883f548e4a_12 e ∧
      e.confirms check_8c883f548e4a_12.conduct = .no ∧ e.refutes check_8c883f548e4a_12.conduct = .yes) ∧
    (review check_8c883f548e4a_12 e = .conflict ↔ eligible check_8c883f548e4a_12 e ∧
      e.confirms check_8c883f548e4a_12.conduct = .yes ∧ e.refutes check_8c883f548e4a_12.conduct = .yes) :=
  outcomes check_8c883f548e4a_12 e
example : tests check_8c883f548e4a_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十二条（节选）　企业工会应当教育职工遵守法律、法规，履行集体合同和劳动合同，保守商业秘密，遵守劳动纪律和企业的各项制度。
应为事项正反记录核对
-/
def check_8c883f548e4a_22 : Rule :=
  ⟨"企业工会", .duty, "教育职工遵守法律、法规，履行集体合同和劳动合同，保守商业秘密，遵守劳动纪律和企业的各项制度"⟩
theorem rule_8c883f548e4a_22 (e : Evidence) :
    (review check_8c883f548e4a_22 e = present check_8c883f548e4a_22.mode ↔ eligible check_8c883f548e4a_22 e ∧
      e.confirms check_8c883f548e4a_22.conduct = .yes ∧ e.refutes check_8c883f548e4a_22.conduct = .no) ∧
    (review check_8c883f548e4a_22 e = absent check_8c883f548e4a_22.mode ↔ eligible check_8c883f548e4a_22 e ∧
      e.confirms check_8c883f548e4a_22.conduct = .no ∧ e.refutes check_8c883f548e4a_22.conduct = .yes) ∧
    (review check_8c883f548e4a_22 e = .conflict ↔ eligible check_8c883f548e4a_22 e ∧
      e.confirms check_8c883f548e4a_22.conduct = .yes ∧ e.refutes check_8c883f548e4a_22.conduct = .yes) :=
  outcomes check_8c883f548e4a_22 e
example : tests check_8c883f548e4a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第四十三条（节选）　市节能监察机构、人员和第三方机构应当保守在工业节能监察工作中知悉的技术秘密和商业秘密。
应为事项正反记录核对
-/
def check_a705fd01a9b7_43 : Rule :=
  ⟨"市节能监察机构、人员和第三方机构", .duty, "保守在工业节能监察工作中知悉的技术秘密和商业秘密"⟩
theorem rule_a705fd01a9b7_43 (e : Evidence) :
    (review check_a705fd01a9b7_43 e = present check_a705fd01a9b7_43.mode ↔ eligible check_a705fd01a9b7_43 e ∧
      e.confirms check_a705fd01a9b7_43.conduct = .yes ∧ e.refutes check_a705fd01a9b7_43.conduct = .no) ∧
    (review check_a705fd01a9b7_43 e = absent check_a705fd01a9b7_43.mode ↔ eligible check_a705fd01a9b7_43 e ∧
      e.confirms check_a705fd01a9b7_43.conduct = .no ∧ e.refutes check_a705fd01a9b7_43.conduct = .yes) ∧
    (review check_a705fd01a9b7_43 e = .conflict ↔ eligible check_a705fd01a9b7_43 e ∧
      e.confirms check_a705fd01a9b7_43.conduct = .yes ∧ e.refutes check_a705fd01a9b7_43.conduct = .yes) :=
  outcomes check_a705fd01a9b7_43 e
example : tests check_a705fd01a9b7_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第九条（节选）　市政工程设施建设应当严格按照市政工程设施专项规划实施，确保道路纵横断面、标高、平整度，排水管网高程、管径，照明设施照度、能耗标准等符合规划和国家有关标准规范。
应为事项正反记录核对
-/
def check_138cc67b1861_9 : Rule :=
  ⟨"市政工程设施建设", .duty, "严格按照市政工程设施专项规划实施，确保道路纵横断面、标高、平整度，排水管网高程、管径，照明设施照度、能耗标准等符合规划和国家有关标准规范"⟩
theorem rule_138cc67b1861_9 (e : Evidence) :
    (review check_138cc67b1861_9 e = present check_138cc67b1861_9.mode ↔ eligible check_138cc67b1861_9 e ∧
      e.confirms check_138cc67b1861_9.conduct = .yes ∧ e.refutes check_138cc67b1861_9.conduct = .no) ∧
    (review check_138cc67b1861_9 e = absent check_138cc67b1861_9.mode ↔ eligible check_138cc67b1861_9 e ∧
      e.confirms check_138cc67b1861_9.conduct = .no ∧ e.refutes check_138cc67b1861_9.conduct = .yes) ∧
    (review check_138cc67b1861_9 e = .conflict ↔ eligible check_138cc67b1861_9 e ∧
      e.confirms check_138cc67b1861_9.conduct = .yes ∧ e.refutes check_138cc67b1861_9.conduct = .yes) :=
  outcomes check_138cc67b1861_9 e
example : tests check_138cc67b1861_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十八条（节选）　施工单位应当出具质量保修书。
应为事项正反记录核对
-/
def check_f4013dba9c85_18 : Rule :=
  ⟨"施工单位", .duty, "出具质量保修书"⟩
theorem rule_f4013dba9c85_18 (e : Evidence) :
    (review check_f4013dba9c85_18 e = present check_f4013dba9c85_18.mode ↔ eligible check_f4013dba9c85_18 e ∧
      e.confirms check_f4013dba9c85_18.conduct = .yes ∧ e.refutes check_f4013dba9c85_18.conduct = .no) ∧
    (review check_f4013dba9c85_18 e = absent check_f4013dba9c85_18.mode ↔ eligible check_f4013dba9c85_18 e ∧
      e.confirms check_f4013dba9c85_18.conduct = .no ∧ e.refutes check_f4013dba9c85_18.conduct = .yes) ∧
    (review check_f4013dba9c85_18 e = .conflict ↔ eligible check_f4013dba9c85_18 e ∧
      e.confirms check_f4013dba9c85_18.conduct = .yes ∧ e.refutes check_f4013dba9c85_18.conduct = .yes) :=
  outcomes check_f4013dba9c85_18 e
example : tests check_f4013dba9c85_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第四条（节选）　推荐单位应当填写由市人民政府统一印制的《西安市荣誉市民推荐书》。
应为事项正反记录核对
-/
def check_890ec2f34624_4 : Rule :=
  ⟨"推荐单位", .duty, "填写由市人民政府统一印制的《西安市荣誉市民推荐书》"⟩
theorem rule_890ec2f34624_4 (e : Evidence) :
    (review check_890ec2f34624_4 e = present check_890ec2f34624_4.mode ↔ eligible check_890ec2f34624_4 e ∧
      e.confirms check_890ec2f34624_4.conduct = .yes ∧ e.refutes check_890ec2f34624_4.conduct = .no) ∧
    (review check_890ec2f34624_4 e = absent check_890ec2f34624_4.mode ↔ eligible check_890ec2f34624_4 e ∧
      e.confirms check_890ec2f34624_4.conduct = .no ∧ e.refutes check_890ec2f34624_4.conduct = .yes) ∧
    (review check_890ec2f34624_4 e = .conflict ↔ eligible check_890ec2f34624_4 e ∧
      e.confirms check_890ec2f34624_4.conduct = .yes ∧ e.refutes check_890ec2f34624_4.conduct = .yes) :=
  outcomes check_890ec2f34624_4 e
example : tests check_890ec2f34624_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十八条（节选）　开发区管理委员会、公立非营利机构和人民团体，对提出具有重要价值的改革创新意见或者建议的组织和个人，应当给予表彰奖励。
应为事项正反记录核对
-/
def check_9d14d03d1de7_18 : Rule :=
  ⟨"开发区管理委员会、公立非营利机构和人民团体，对提出具有重要价值的改革创新意见或者建议的组织和个人，", .duty, "给予表彰奖励"⟩
theorem rule_9d14d03d1de7_18 (e : Evidence) :
    (review check_9d14d03d1de7_18 e = present check_9d14d03d1de7_18.mode ↔ eligible check_9d14d03d1de7_18 e ∧
      e.confirms check_9d14d03d1de7_18.conduct = .yes ∧ e.refutes check_9d14d03d1de7_18.conduct = .no) ∧
    (review check_9d14d03d1de7_18 e = absent check_9d14d03d1de7_18.mode ↔ eligible check_9d14d03d1de7_18 e ∧
      e.confirms check_9d14d03d1de7_18.conduct = .no ∧ e.refutes check_9d14d03d1de7_18.conduct = .yes) ∧
    (review check_9d14d03d1de7_18 e = .conflict ↔ eligible check_9d14d03d1de7_18 e ∧
      e.confirms check_9d14d03d1de7_18.conduct = .yes ∧ e.refutes check_9d14d03d1de7_18.conduct = .yes) :=
  outcomes check_9d14d03d1de7_18 e
example : tests check_9d14d03d1de7_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十五条（节选）　市、区县人民政府负责老龄工作的机构，应当督促、协调有关部门建立健全投诉举报处理机制，公布受理方式。
应为事项正反记录核对
-/
def check_6506d34250ff_15 : Rule :=
  ⟨"市、区县人民政府负责老龄工作的机构，", .duty, "督促、协调有关部门建立健全投诉举报处理机制，公布受理方式"⟩
theorem rule_6506d34250ff_15 (e : Evidence) :
    (review check_6506d34250ff_15 e = present check_6506d34250ff_15.mode ↔ eligible check_6506d34250ff_15 e ∧
      e.confirms check_6506d34250ff_15.conduct = .yes ∧ e.refutes check_6506d34250ff_15.conduct = .no) ∧
    (review check_6506d34250ff_15 e = absent check_6506d34250ff_15.mode ↔ eligible check_6506d34250ff_15 e ∧
      e.confirms check_6506d34250ff_15.conduct = .no ∧ e.refutes check_6506d34250ff_15.conduct = .yes) ∧
    (review check_6506d34250ff_15 e = .conflict ↔ eligible check_6506d34250ff_15 e ∧
      e.confirms check_6506d34250ff_15.conduct = .yes ∧ e.refutes check_6506d34250ff_15.conduct = .yes) :=
  outcomes check_6506d34250ff_15 e
example : tests check_6506d34250ff_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第十八条（节选）　流动人口现居住地镇人民政府、街道办事处在查验婚育证明时，对未持有婚育证明的人员，应当要求其在六十日内补办。
应为事项正反记录核对
-/
def check_4c967de3368c_18 : Rule :=
  ⟨"流动人口现居住地镇人民政府、街道办事处在查验婚育证明时，对未持有婚育证明的人员，", .duty, "要求其在六十日内补办"⟩
theorem rule_4c967de3368c_18 (e : Evidence) :
    (review check_4c967de3368c_18 e = present check_4c967de3368c_18.mode ↔ eligible check_4c967de3368c_18 e ∧
      e.confirms check_4c967de3368c_18.conduct = .yes ∧ e.refutes check_4c967de3368c_18.conduct = .no) ∧
    (review check_4c967de3368c_18 e = absent check_4c967de3368c_18.mode ↔ eligible check_4c967de3368c_18 e ∧
      e.confirms check_4c967de3368c_18.conduct = .no ∧ e.refutes check_4c967de3368c_18.conduct = .yes) ∧
    (review check_4c967de3368c_18 e = .conflict ↔ eligible check_4c967de3368c_18 e ∧
      e.confirms check_4c967de3368c_18.conduct = .yes ∧ e.refutes check_4c967de3368c_18.conduct = .yes) :=
  outcomes check_4c967de3368c_18 e
example : tests check_4c967de3368c_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第九条（节选）　城市建设应当按照城乡规划和燃气发展规划配套建设相应的燃气设施或者预留燃气设施建设用地。
应为事项正反记录核对
-/
def check_4e370f67cd8c_9 : Rule :=
  ⟨"城市建设", .duty, "按照城乡规划和燃气发展规划配套建设相应的燃气设施或者预留燃气设施建设用地"⟩
theorem rule_4e370f67cd8c_9 (e : Evidence) :
    (review check_4e370f67cd8c_9 e = present check_4e370f67cd8c_9.mode ↔ eligible check_4e370f67cd8c_9 e ∧
      e.confirms check_4e370f67cd8c_9.conduct = .yes ∧ e.refutes check_4e370f67cd8c_9.conduct = .no) ∧
    (review check_4e370f67cd8c_9 e = absent check_4e370f67cd8c_9.mode ↔ eligible check_4e370f67cd8c_9 e ∧
      e.confirms check_4e370f67cd8c_9.conduct = .no ∧ e.refutes check_4e370f67cd8c_9.conduct = .yes) ∧
    (review check_4e370f67cd8c_9 e = .conflict ↔ eligible check_4e370f67cd8c_9 e ∧
      e.confirms check_4e370f67cd8c_9.conduct = .yes ∧ e.refutes check_4e370f67cd8c_9.conduct = .yes) :=
  outcomes check_4e370f67cd8c_9 e
example : tests check_4e370f67cd8c_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十一条（节选）　占用业主共有道路、场地用于停放汽车的车位、车库属于全体业主共有，建设单位不得出售、附赠或者出租。
禁止事项正反记录核对
-/
def check_299bd6a0a564_81 : Rule :=
  ⟨"占用业主共有道路、场地用于停放汽车的车位、车库属于全体业主共有，建设单位", .ban, "出售、附赠或者出租"⟩
theorem rule_299bd6a0a564_81 (e : Evidence) :
    (review check_299bd6a0a564_81 e = present check_299bd6a0a564_81.mode ↔ eligible check_299bd6a0a564_81 e ∧
      e.confirms check_299bd6a0a564_81.conduct = .yes ∧ e.refutes check_299bd6a0a564_81.conduct = .no) ∧
    (review check_299bd6a0a564_81 e = absent check_299bd6a0a564_81.mode ↔ eligible check_299bd6a0a564_81 e ∧
      e.confirms check_299bd6a0a564_81.conduct = .no ∧ e.refutes check_299bd6a0a564_81.conduct = .yes) ∧
    (review check_299bd6a0a564_81 e = .conflict ↔ eligible check_299bd6a0a564_81 e ∧
      e.confirms check_299bd6a0a564_81.conduct = .yes ∧ e.refutes check_299bd6a0a564_81.conduct = .yes) :=
  outcomes check_299bd6a0a564_81 e
example : tests check_299bd6a0a564_81 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十八条（节选）　使用住宅专项维修资金，涉及尚未售出的住宅物业、非住宅物业或者建设单位、公有住房售房单位保留自用、经营的，建设单位、公有住房售房单位应当按照该物业的建筑面积，分摊维修和更新、改造费用。
应为事项正反记录核对
-/
def check_299bd6a0a564_88 : Rule :=
  ⟨"使用住宅专项维修资金，涉及尚未售出的住宅物业、非住宅物业或者建设单位、公有住房售房单位保留自用、经营的，建设单位、公有住房售房单位", .duty, "按照该物业的建筑面积，分摊维修和更新、改造费用"⟩
theorem rule_299bd6a0a564_88 (e : Evidence) :
    (review check_299bd6a0a564_88 e = present check_299bd6a0a564_88.mode ↔ eligible check_299bd6a0a564_88 e ∧
      e.confirms check_299bd6a0a564_88.conduct = .yes ∧ e.refutes check_299bd6a0a564_88.conduct = .no) ∧
    (review check_299bd6a0a564_88 e = absent check_299bd6a0a564_88.mode ↔ eligible check_299bd6a0a564_88 e ∧
      e.confirms check_299bd6a0a564_88.conduct = .no ∧ e.refutes check_299bd6a0a564_88.conduct = .yes) ∧
    (review check_299bd6a0a564_88 e = .conflict ↔ eligible check_299bd6a0a564_88 e ∧
      e.confirms check_299bd6a0a564_88.conduct = .yes ∧ e.refutes check_299bd6a0a564_88.conduct = .yes) :=
  outcomes check_299bd6a0a564_88 e
example : tests check_299bd6a0a564_88 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三条（节选）　市、区县人民政府应当制定和实施有利于声环境保护的经济、技术政策和措施，鼓励和支持环境噪声污染防治的科学研究及先进技术的推广应用，对本行政区域内的声环境质量负责。
应为事项正反记录核对
-/
def check_0ca721803c3d_3 : Rule :=
  ⟨"市、区县人民政府", .duty, "制定和实施有利于声环境保护的经济、技术政策和措施，鼓励和支持环境噪声污染防治的科学研究及先进技术的推广应用，对本行政区域内的声环境质量负责"⟩
theorem rule_0ca721803c3d_3 (e : Evidence) :
    (review check_0ca721803c3d_3 e = present check_0ca721803c3d_3.mode ↔ eligible check_0ca721803c3d_3 e ∧
      e.confirms check_0ca721803c3d_3.conduct = .yes ∧ e.refutes check_0ca721803c3d_3.conduct = .no) ∧
    (review check_0ca721803c3d_3 e = absent check_0ca721803c3d_3.mode ↔ eligible check_0ca721803c3d_3 e ∧
      e.confirms check_0ca721803c3d_3.conduct = .no ∧ e.refutes check_0ca721803c3d_3.conduct = .yes) ∧
    (review check_0ca721803c3d_3 e = .conflict ↔ eligible check_0ca721803c3d_3 e ∧
      e.confirms check_0ca721803c3d_3.conduct = .yes ∧ e.refutes check_0ca721803c3d_3.conduct = .yes) :=
  outcomes check_0ca721803c3d_3 e
example : tests check_0ca721803c3d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六十条（节选）　市、区县人民政府应当创新适合新技术、新产品、新业态、新模式发展的监管机制，对处于研发阶段、缺乏成熟标准或者暂不完全适应既有监管体系的新兴技术和产业，实行包容审慎监管。
应为事项正反记录核对
-/
def check_545fe7bb1520_60 : Rule :=
  ⟨"市、区县人民政府", .duty, "创新适合新技术、新产品、新业态、新模式发展的监管机制，对处于研发阶段、缺乏成熟标准或者暂不完全适应既有监管体系的新兴技术和产业，实行包容审慎监管"⟩
theorem rule_545fe7bb1520_60 (e : Evidence) :
    (review check_545fe7bb1520_60 e = present check_545fe7bb1520_60.mode ↔ eligible check_545fe7bb1520_60 e ∧
      e.confirms check_545fe7bb1520_60.conduct = .yes ∧ e.refutes check_545fe7bb1520_60.conduct = .no) ∧
    (review check_545fe7bb1520_60 e = absent check_545fe7bb1520_60.mode ↔ eligible check_545fe7bb1520_60 e ∧
      e.confirms check_545fe7bb1520_60.conduct = .no ∧ e.refutes check_545fe7bb1520_60.conduct = .yes) ∧
    (review check_545fe7bb1520_60 e = .conflict ↔ eligible check_545fe7bb1520_60 e ∧
      e.confirms check_545fe7bb1520_60.conduct = .yes ∧ e.refutes check_545fe7bb1520_60.conduct = .yes) :=
  outcomes check_545fe7bb1520_60 e
example : tests check_545fe7bb1520_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十九条（节选）　承包人不得在承包的蔬菜基地内建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等。
禁止事项正反记录核对
-/
def check_3b62a3db8c7f_19 : Rule :=
  ⟨"承包人", .ban, "在承包的蔬菜基地内建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等"⟩
theorem rule_3b62a3db8c7f_19 (e : Evidence) :
    (review check_3b62a3db8c7f_19 e = present check_3b62a3db8c7f_19.mode ↔ eligible check_3b62a3db8c7f_19 e ∧
      e.confirms check_3b62a3db8c7f_19.conduct = .yes ∧ e.refutes check_3b62a3db8c7f_19.conduct = .no) ∧
    (review check_3b62a3db8c7f_19 e = absent check_3b62a3db8c7f_19.mode ↔ eligible check_3b62a3db8c7f_19 e ∧
      e.confirms check_3b62a3db8c7f_19.conduct = .no ∧ e.refutes check_3b62a3db8c7f_19.conduct = .yes) ∧
    (review check_3b62a3db8c7f_19 e = .conflict ↔ eligible check_3b62a3db8c7f_19 e ∧
      e.confirms check_3b62a3db8c7f_19.conduct = .yes ∧ e.refutes check_3b62a3db8c7f_19.conduct = .yes) :=
  outcomes check_3b62a3db8c7f_19 e
example : tests check_3b62a3db8c7f_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
