import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十条（节选）　本条例所称的人才流动，是指通过人才交流场所、人才中介组织，按照单位自主择人、个人自主择业的双向选择机制，转移人才工作单位、地区的活动。
定义的属类与限定语核对
-/
def check_0f5246af47fb_10 : Rule :=
  ⟨"人才流动", "通过人才交流场所、人才中介组织，按照单位自主择人、个人自主择业的双向选择机制，转移人才工作单位、地区", "活动", []⟩
theorem rule_0f5246af47fb_10 (e : Evidence) :
    review check_0f5246af47fb_10 e = .matched ↔ fits check_0f5246af47fb_10 e :=
  matched_iff check_0f5246af47fb_10 e
example : tests check_0f5246af47fb_10 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二条（节选）　本条例所称人才，是指具有一定的知识或者技能，能以其创造性劳动为经济社会发展作出贡献的人。
定义的属类与限定语核对
-/
def check_f96a3e24ac96_2 : Rule :=
  ⟨"人才", "具有一定的知识或者技能，能以其创造性劳动为经济社会发展作出贡献", "人", []⟩
theorem rule_f96a3e24ac96_2 (e : Evidence) :
    review check_f96a3e24ac96_2 e = .matched ↔ fits check_f96a3e24ac96_2 e :=
  matched_iff check_f96a3e24ac96_2 e
example : tests check_f96a3e24ac96_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第三条（节选）　本条例所称的公共体育设施是指专向社会开放的体育设施。
定义的属类与限定语核对
-/
def check_700b1c6fe47b_3 : Rule :=
  ⟨"公共体育设施", "专向社会开放", "体育设施", []⟩
theorem rule_700b1c6fe47b_3 (e : Evidence) :
    review check_700b1c6fe47b_3 e = .matched ↔ fits check_700b1c6fe47b_3 e :=
  matched_iff check_700b1c6fe47b_3 e
example : tests check_700b1c6fe47b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第三条（节选）　本条例所称国家公园是指经批准设立的，以保护具有国家或者国际重要意义的自然资源和人文资源为目的，兼有科学研究、科普教育、游憩展示和社区发展等功能的保护区域。
定义的属类与限定语核对
-/
def check_2a1f5f75a109_3 : Rule :=
  ⟨"国家公园", "经批准设立的，以保护具有国家或者国际重要意义的自然资源和人文资源为目的，兼有科学研究、科普教育、游憩展示和社区发展等功能", "保护区域", []⟩
theorem rule_2a1f5f75a109_3 (e : Evidence) :
    review check_2a1f5f75a109_3 e = .matched ↔ fits check_2a1f5f75a109_3 e :=
  matched_iff check_2a1f5f75a109_3 e
example : tests check_2a1f5f75a109_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第五十一条（节选）　本条例所称普惠性民办学前教育机构，是指面向大众提供服务，受政府委托和资助并执行同类公办学前教育机构收费标准的民办学前教育机构。
定义的属类与限定语核对
-/
def check_f8a63c1ff232_51 : Rule :=
  ⟨"普惠性民办学前教育机构", "面向大众提供服务，受政府委托和资助并执行同类公办学前教育机构收费标准", "民办学前教育机构", []⟩
theorem rule_f8a63c1ff232_51 (e : Evidence) :
    review check_f8a63c1ff232_51 e = .matched ↔ fits check_f8a63c1ff232_51 e :=
  matched_iff check_f8a63c1ff232_51 e
example : tests check_f8a63c1ff232_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十六条（节选）　本条例所称民族学校，是指经县级以上人民政府认定的少数民族学校。
定义的属类与限定语核对
-/
def check_e0f5dbee46f3_26 : Rule :=
  ⟨"民族学校", "经县级以上人民政府认定", "少数民族学校", []⟩
theorem rule_e0f5dbee46f3_26 (e : Evidence) :
    review check_e0f5dbee46f3_26 e = .matched ↔ fits check_e0f5dbee46f3_26 e :=
  matched_iff check_e0f5dbee46f3_26 e
example : tests check_e0f5dbee46f3_26 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第三十三条（节选）　本条例所称广播电视站是指以转播广播电视节目为主，负责农村或者企业、事业单位广播电视设施管理和维护的机构。
定义的属类与限定语核对
-/
def check_729dd2e81900_33 : Rule :=
  ⟨"广播电视站", "以转播广播电视节目为主，负责农村或者企业、事业单位广播电视设施管理和维护", "机构", []⟩
theorem rule_729dd2e81900_33 (e : Evidence) :
    review check_729dd2e81900_33 e = .matched ↔ fits check_729dd2e81900_33 e :=
  matched_iff check_729dd2e81900_33 e
example : tests check_729dd2e81900_33 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第九条（节选）　本条例所称的技术经营机构，是指以促进技术成果商品化为目的的从事技术贸易活动的机构。
定义的属类与限定语核对
-/
def check_082ac1a05497_9 : Rule :=
  ⟨"技术经营机构", "以促进技术成果商品化为目的的从事技术贸易活动", "机构", []⟩
theorem rule_082ac1a05497_9 (e : Evidence) :
    review check_082ac1a05497_9 e = .matched ↔ fits check_082ac1a05497_9 e :=
  matched_iff check_082ac1a05497_9 e
example : tests check_082ac1a05497_9 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十二条（节选）　本条例所称的技术经纪人，是指为促成技术贸易，提供中介服务和进行其他技术贸易经纪活动的个人。
定义的属类与限定语核对
-/
def check_082ac1a05497_12 : Rule :=
  ⟨"技术经纪人", "为促成技术贸易，提供中介服务和进行其他技术贸易经纪活动", "个人", []⟩
theorem rule_082ac1a05497_12 (e : Evidence) :
    review check_082ac1a05497_12 e = .matched ↔ fits check_082ac1a05497_12 e :=
  matched_iff check_082ac1a05497_12 e
example : tests check_082ac1a05497_12 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第三十条（节选）　本条例所称建设工程，是指需依法申领施工许可证或者批准开工报告后方可开工建设的工程。
定义的属类与限定语核对
-/
def check_8d5c6e2b6953_30 : Rule :=
  ⟨"建设工程", "需依法申领施工许可证或者批准开工报告后方可开工建设", "工程", []⟩
theorem rule_8d5c6e2b6953_30 (e : Evidence) :
    review check_8d5c6e2b6953_30 e = .matched ↔ fits check_8d5c6e2b6953_30 e :=
  matched_iff check_8d5c6e2b6953_30 e
example : tests check_8d5c6e2b6953_30 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二条（节选）　本条例所称的城市规划区，是指城市建成区和因城市建设发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_1b5e79f708cb_2 : Rule :=
  ⟨"城市规划区", "城市建成区和因城市建设发展需要实行规划控制", "区域", []⟩
theorem rule_1b5e79f708cb_2 (e : Evidence) :
    review check_1b5e79f708cb_2 e = .matched ↔ fits check_1b5e79f708cb_2 e :=
  matched_iff check_1b5e79f708cb_2 e
example : tests check_1b5e79f708cb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二条（节选）　本条例所称流动人口，是指离开户籍所在地进入本省或者在本省内跨县级以上行政区域居住的公民。
定义的属类与限定语核对
-/
def check_9b5ad3b45515_2 : Rule :=
  ⟨"流动人口", "离开户籍所在地进入本省或者在本省内跨县级以上行政区域居住", "公民", []⟩
theorem rule_9b5ad3b45515_2 (e : Evidence) :
    review check_9b5ad3b45515_2 e = .matched ↔ fits check_9b5ad3b45515_2 e :=
  matched_iff check_9b5ad3b45515_2 e
example : tests check_9b5ad3b45515_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二条（节选）　本条例所称消费者，是指为生活消费需要购买、使用商品或者接受服务的个人和单位。
定义的列明主体择一核对
-/
def check_213c6e873c81_2 : Rule :=
  ⟨"消费者", "为生活消费需要购买、使用商品或者接受服务", "个人", ["单位"]⟩
theorem rule_213c6e873c81_2 (e : Evidence) :
    review check_213c6e873c81_2 e = .matched ↔ fits check_213c6e873c81_2 e :=
  matched_iff check_213c6e873c81_2 e
example : tests check_213c6e873c81_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第三条（节选）　本条例所称绿化造林，是指人工植树造林、飞播造林、封山育林及其抚育管护等绿化国土的活动。
定义的属类与限定语核对
-/
def check_7b28f62dd237_3 : Rule :=
  ⟨"绿化造林", "人工植树造林、飞播造林、封山育林及其抚育管护等绿化国土", "活动", []⟩
theorem rule_7b28f62dd237_3 (e : Evidence) :
    review check_7b28f62dd237_3 e = .matched ↔ fits check_7b28f62dd237_3 e :=
  matched_iff check_7b28f62dd237_3 e
example : tests check_7b28f62dd237_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第二条（节选）　本条例所称自然保护区，是指本省行政区域内国家或地方县级以上人民政府以自然保护为目的，依法划出一定面积的陆地、水域予以特殊保护和管理的区域。
定义的属类与限定语核对
-/
def check_8c9a3280ebba_2 : Rule :=
  ⟨"自然保护区", "本省行政区域内国家或地方县级以上人民政府以自然保护为目的，依法划出一定面积的陆地、水域予以特殊保护和管理", "区域", []⟩
theorem rule_8c9a3280ebba_2 (e : Evidence) :
    review check_8c9a3280ebba_2 e = .matched ↔ fits check_8c9a3280ebba_2 e :=
  matched_iff check_8c9a3280ebba_2 e
example : tests check_8c9a3280ebba_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三条（节选）　本条例所称的行业协会，是指在相同、相关行业从事生产经营活动的经济组织及与本行业有关的个人自愿组成，并经民政部门依法登记成立的非营利性社会团体。
定义的属类与限定语核对
-/
def check_a92ef30ec1ab_3 : Rule :=
  ⟨"行业协会", "在相同、相关行业从事生产经营活动的经济组织及与本行业有关的个人自愿组成，并经民政部门依法登记成立", "非营利性社会团体", []⟩
theorem rule_a92ef30ec1ab_3 (e : Evidence) :
    review check_a92ef30ec1ab_3 e = .matched ↔ fits check_a92ef30ec1ab_3 e :=
  matched_iff check_a92ef30ec1ab_3 e
example : tests check_a92ef30ec1ab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
