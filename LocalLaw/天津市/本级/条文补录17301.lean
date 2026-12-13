import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二条（节选）　本条例所称中国（天津）自由贸易试验区是指经国务院批准在天津设立的自由贸易试验区（以下简称自贸试验区）。
地方用语在完整释义下的个案归类
-/
def check_fa197034e485_2 : Rule :=
  ⟨"中国（天津）自由贸易试验区", "经国务院批准在天津设立的自由贸易试验区（以下简称自贸试验区）"⟩
theorem rule_fa197034e485_2 (e : Review) :
    assess check_fa197034e485_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fa197034e485_2.term = .yes ∧
      ((e.description check_fa197034e485_2.meaning = .yes ∧ e.usage check_fa197034e485_2.term = .no) ∨
       (e.description check_fa197034e485_2.meaning = .no ∧ e.usage check_fa197034e485_2.term = .yes)) :=
  conflict_iff check_fa197034e485_2 e
example : tests check_fa197034e485_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第二条（节选）　本条例所称专业技术人员和管理人员继续教育（以下简称继续教育），是指对专业技术人员和管理人员进行的以更新、补充、拓展知识，增强创新能力，提高专业技术和管理水平，促进企业、事业单位发展为目的的教育。
地方用语在完整释义下的个案归类
-/
def check_3045d1dfb912_2 : Rule :=
  ⟨"专业技术人员和管理人员继续教育（以下简称继续教育）", "对专业技术人员和管理人员进行的以更新、补充、拓展知识，增强创新能力，提高专业技术和管理水平，促进企业、事业单位发展为目的的教育"⟩
theorem rule_3045d1dfb912_2 (e : Review) :
    assess check_3045d1dfb912_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3045d1dfb912_2.term = .yes ∧
      ((e.description check_3045d1dfb912_2.meaning = .yes ∧ e.usage check_3045d1dfb912_2.term = .no) ∨
       (e.description check_3045d1dfb912_2.meaning = .no ∧ e.usage check_3045d1dfb912_2.term = .yes)) :=
  conflict_iff check_3045d1dfb912_2 e
example : tests check_3045d1dfb912_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二条（节选）　本办法所称执法检查，是指市人民代表大会常务委员会（以下简称市人大常委会）依法行使监督职权，对法律、法规或者相关法律制度在本市的实施情况进行检查的工作。
地方用语在完整释义下的个案归类
-/
def check_9b878f7b56ad_2 : Rule :=
  ⟨"执法检查", "市人民代表大会常务委员会（以下简称市人大常委会）依法行使监督职权，对法律、法规或者相关法律制度在本市的实施情况进行检查的工作"⟩
theorem rule_9b878f7b56ad_2 (e : Review) :
    assess check_9b878f7b56ad_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9b878f7b56ad_2.term = .yes ∧
      ((e.description check_9b878f7b56ad_2.meaning = .yes ∧ e.usage check_9b878f7b56ad_2.term = .no) ∨
       (e.description check_9b878f7b56ad_2.meaning = .no ∧ e.usage check_9b878f7b56ad_2.term = .yes)) :=
  conflict_iff check_9b878f7b56ad_2 e
example : tests check_9b878f7b56ad_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三条（节选）　本条例所称住房公积金，是指在职职工（以下简称职工）个人及其所在单位按照职工工资收入一定比例逐月缴存的、具有保障性和互助性的职工个人长期住房储金。
地方用语在完整释义下的个案归类
-/
def check_545467a8a381_3 : Rule :=
  ⟨"住房公积金", "在职职工（以下简称职工）个人及其所在单位按照职工工资收入一定比例逐月缴存的、具有保障性和互助性的职工个人长期住房储金"⟩
theorem rule_545467a8a381_3 (e : Review) :
    assess check_545467a8a381_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_545467a8a381_3.term = .yes ∧
      ((e.description check_545467a8a381_3.meaning = .yes ∧ e.usage check_545467a8a381_3.term = .no) ∨
       (e.description check_545467a8a381_3.meaning = .no ∧ e.usage check_545467a8a381_3.term = .yes)) :=
  conflict_iff check_545467a8a381_3 e
example : tests check_545467a8a381_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第三条（节选）　本条例所称的劳动和社会保障（以下简称劳动保障）监察，是指劳动保障行政部门依法对用人单位和劳动者、就业服务机构、医疗服务机构遵守劳动保障法律、法规的情况进行监督检查，对违反劳动保障法律、法规的行为依法进行处理的行政执法活动。
地方用语在完整释义下的个案归类
-/
def check_fdd56c4e47df_3 : Rule :=
  ⟨"劳动和社会保障（以下简称劳动保障）监察", "劳动保障行政部门依法对用人单位和劳动者、就业服务机构、医疗服务机构遵守劳动保障法律、法规的情况进行监督检查，对违反劳动保障法律、法规的行为依法进行处理的行政执法活动"⟩
theorem rule_fdd56c4e47df_3 (e : Review) :
    assess check_fdd56c4e47df_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fdd56c4e47df_3.term = .yes ∧
      ((e.description check_fdd56c4e47df_3.meaning = .yes ∧ e.usage check_fdd56c4e47df_3.term = .no) ∨
       (e.description check_fdd56c4e47df_3.meaning = .no ∧ e.usage check_fdd56c4e47df_3.term = .yes)) :=
  conflict_iff check_fdd56c4e47df_3 e
example : tests check_fdd56c4e47df_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二条（节选）　本条例所称医疗纠纷，是指医患双方对医疗机构及其医务人员的检查、诊疗、护理行为和结果及其原因、责任所产生的争议。
地方用语在完整释义下的个案归类
-/
def check_d66391822e46_2 : Rule :=
  ⟨"医疗纠纷", "医患双方对医疗机构及其医务人员的检查、诊疗、护理行为和结果及其原因、责任所产生的争议"⟩
theorem rule_d66391822e46_2 (e : Review) :
    assess check_d66391822e46_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d66391822e46_2.term = .yes ∧
      ((e.description check_d66391822e46_2.meaning = .yes ∧ e.usage check_d66391822e46_2.term = .no) ∨
       (e.description check_d66391822e46_2.meaning = .no ∧ e.usage check_d66391822e46_2.term = .yes)) :=
  conflict_iff check_d66391822e46_2 e
example : tests check_d66391822e46_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三十七条（节选）　本条例所称危险房屋，是指结构已经严重损坏或者承重构件已属危险构件，随时可能丧失结构稳定和承载能力，不能保证使用安全的房屋。
地方用语在完整释义下的个案归类
-/
def check_e762b438bbcc_37 : Rule :=
  ⟨"危险房屋", "结构已经严重损坏或者承重构件已属危险构件，随时可能丧失结构稳定和承载能力，不能保证使用安全的房屋"⟩
theorem rule_e762b438bbcc_37 (e : Review) :
    assess check_e762b438bbcc_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e762b438bbcc_37.term = .yes ∧
      ((e.description check_e762b438bbcc_37.meaning = .yes ∧ e.usage check_e762b438bbcc_37.term = .no) ∨
       (e.description check_e762b438bbcc_37.meaning = .no ∧ e.usage check_e762b438bbcc_37.term = .yes)) :=
  conflict_iff check_e762b438bbcc_37 e
example : tests check_e762b438bbcc_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二条（节选）　本规定所称京津冀社会保障卡一卡通（以下简称京津冀一卡通），是指在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展。
地方用语在完整释义下的个案归类
-/
def check_40bc20663135_2 : Rule :=
  ⟨"京津冀社会保障卡一卡通（以下简称京津冀一卡通）", "在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展"⟩
theorem rule_40bc20663135_2 (e : Review) :
    assess check_40bc20663135_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_40bc20663135_2.term = .yes ∧
      ((e.description check_40bc20663135_2.meaning = .yes ∧ e.usage check_40bc20663135_2.term = .no) ∨
       (e.description check_40bc20663135_2.meaning = .no ∧ e.usage check_40bc20663135_2.term = .yes)) :=
  conflict_iff check_40bc20663135_2 e
example : tests check_40bc20663135_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第五十二条（节选）　本条例所称水产品，是指海水或者淡水的鱼类、甲壳类、藻类、软体动物等水生动植物的鲜活、冷冻冷藏、分拣等产品。
地方用语在完整释义下的个案归类
-/
def check_d30e0f7c973c_52 : Rule :=
  ⟨"水产品", "海水或者淡水的鱼类、甲壳类、藻类、软体动物等水生动植物的鲜活、冷冻冷藏、分拣等产品"⟩
theorem rule_d30e0f7c973c_52 (e : Review) :
    assess check_d30e0f7c973c_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d30e0f7c973c_52.term = .yes ∧
      ((e.description check_d30e0f7c973c_52.meaning = .yes ∧ e.usage check_d30e0f7c973c_52.term = .no) ∨
       (e.description check_d30e0f7c973c_52.meaning = .no ∧ e.usage check_d30e0f7c973c_52.term = .yes)) :=
  conflict_iff check_d30e0f7c973c_52 e
example : tests check_d30e0f7c973c_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四十四条（节选）　本条例所称爱国卫生工作，是指强化全社会卫生意识，普及卫生知识，养成文明卫生习惯，增强全民卫生素质，改善卫生环境，预防和控制疾病，消除危害人类健康因素，提高全民健康水平的社会性、群众性卫生活动。
地方用语在完整释义下的个案归类
-/
def check_cdf1fbc5e57d_44 : Rule :=
  ⟨"爱国卫生工作", "强化全社会卫生意识，普及卫生知识，养成文明卫生习惯，增强全民卫生素质，改善卫生环境，预防和控制疾病，消除危害人类健康因素，提高全民健康水平的社会性、群众性卫生活动"⟩
theorem rule_cdf1fbc5e57d_44 (e : Review) :
    assess check_cdf1fbc5e57d_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cdf1fbc5e57d_44.term = .yes ∧
      ((e.description check_cdf1fbc5e57d_44.meaning = .yes ∧ e.usage check_cdf1fbc5e57d_44.term = .no) ∨
       (e.description check_cdf1fbc5e57d_44.meaning = .no ∧ e.usage check_cdf1fbc5e57d_44.term = .yes)) :=
  conflict_iff check_cdf1fbc5e57d_44 e
example : tests check_cdf1fbc5e57d_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二条（节选）　本条例所称社会信用信息，是指可用以识别、分析、判断信用主体守法、履约状况的客观数据和资料。
地方用语在完整释义下的个案归类
-/
def check_3f085cebdfae_2 : Rule :=
  ⟨"社会信用信息", "可用以识别、分析、判断信用主体守法、履约状况的客观数据和资料"⟩
theorem rule_3f085cebdfae_2 (e : Review) :
    assess check_3f085cebdfae_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f085cebdfae_2.term = .yes ∧
      ((e.description check_3f085cebdfae_2.meaning = .yes ∧ e.usage check_3f085cebdfae_2.term = .no) ∨
       (e.description check_3f085cebdfae_2.meaning = .no ∧ e.usage check_3f085cebdfae_2.term = .yes)) :=
  conflict_iff check_3f085cebdfae_2 e
example : tests check_3f085cebdfae_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第四十三条（节选）　本条例所称区域产教联合体，是指以产业园区为基础，政府、企业、学校、科研机构等多方参与，聚集资金、技术、人才、政策等要素，兼具人才培养、创新创业、促进产业经济发展功能，实行实体化运行的联合体。
地方用语在完整释义下的个案归类
-/
def check_d81165adba48_43 : Rule :=
  ⟨"区域产教联合体", "以产业园区为基础，政府、企业、学校、科研机构等多方参与，聚集资金、技术、人才、政策等要素，兼具人才培养、创新创业、促进产业经济发展功能，实行实体化运行的联合体"⟩
theorem rule_d81165adba48_43 (e : Review) :
    assess check_d81165adba48_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d81165adba48_43.term = .yes ∧
      ((e.description check_d81165adba48_43.meaning = .yes ∧ e.usage check_d81165adba48_43.term = .no) ∨
       (e.description check_d81165adba48_43.meaning = .no ∧ e.usage check_d81165adba48_43.term = .yes)) :=
  conflict_iff check_d81165adba48_43 e
example : tests check_d81165adba48_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十八条（节选）　本条例所称安全设施，是指为保障蓄滞洪区人民生命安全而修建的围村埝、安全台、安全楼、安全房、撤离路和购置的救生船，以及通讯、预警设备等避洪救生设施。
地方用语在完整释义下的个案归类
-/
def check_0445e0254d69_28 : Rule :=
  ⟨"安全设施", "为保障蓄滞洪区人民生命安全而修建的围村埝、安全台、安全楼、安全房、撤离路和购置的救生船，以及通讯、预警设备等避洪救生设施"⟩
theorem rule_0445e0254d69_28 (e : Review) :
    assess check_0445e0254d69_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0445e0254d69_28.term = .yes ∧
      ((e.description check_0445e0254d69_28.meaning = .yes ∧ e.usage check_0445e0254d69_28.term = .no) ∨
       (e.description check_0445e0254d69_28.meaning = .no ∧ e.usage check_0445e0254d69_28.term = .yes)) :=
  conflict_iff check_0445e0254d69_28 e
example : tests check_0445e0254d69_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二条（节选）　本条例所称见义勇为是指不具有法定职责、法定义务或者约定义务的人员，为保护国家利益、社会公共利益或者他人的人身、财产安全，挺身而出，同正在发生的违法犯罪行为作斗争，或者在抢险、救灾、救人中事迹突出的行为。
地方用语在完整释义下的个案归类
-/
def check_43572fc1f7f1_2 : Rule :=
  ⟨"见义勇为", "不具有法定职责、法定义务或者约定义务的人员，为保护国家利益、社会公共利益或者他人的人身、财产安全，挺身而出，同正在发生的违法犯罪行为作斗争，或者在抢险、救灾、救人中事迹突出的行为"⟩
theorem rule_43572fc1f7f1_2 (e : Review) :
    assess check_43572fc1f7f1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_43572fc1f7f1_2.term = .yes ∧
      ((e.description check_43572fc1f7f1_2.meaning = .yes ∧ e.usage check_43572fc1f7f1_2.term = .no) ∨
       (e.description check_43572fc1f7f1_2.meaning = .no ∧ e.usage check_43572fc1f7f1_2.term = .yes)) :=
  conflict_iff check_43572fc1f7f1_2 e
example : tests check_43572fc1f7f1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
