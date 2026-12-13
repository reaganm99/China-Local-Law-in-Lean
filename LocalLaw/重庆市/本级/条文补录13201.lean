import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十九条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_50f12768379e_69 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_50f12768379e_69 (e : Evidence) :
    applyRule check_50f12768379e_69 e = result check_50f12768379e_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50f12768379e_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50f12768379e_69.response = .yes :=
  triggered_iff check_50f12768379e_69 e
example : tests check_50f12768379e_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第三十一条（节选）　有委托代理人的，还应当写明委托代理人的基本情况以及委托代理权限。
完整前件与应办分支
-/
def check_d7c2c61d3d90_31 : Rule :=
  ⟨"有委托代理人的", "还应当写明委托代理人的基本情况以及委托代理权限", .duty⟩
theorem rule_d7c2c61d3d90_31 (e : Evidence) :
    applyRule check_d7c2c61d3d90_31 e = result check_d7c2c61d3d90_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7c2c61d3d90_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7c2c61d3d90_31.response = .yes :=
  triggered_iff check_d7c2c61d3d90_31 e
example : tests check_d7c2c61d3d90_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十八条（节选）　铁路、公路、水利、通信、航运、城市道路、桥梁、涵洞、管线及其他公共工程设施建设确需迁移、改造电力设施的，建设单位应当就搬迁、改造及费用等按照国家有关电力建设标准与电力设施产权人或管理人达成协议后，方可施工。
完整前件与应办分支
-/
def check_9b38fdc929af_18 : Rule :=
  ⟨"铁路、公路、水利、通信、航运、城市道路、桥梁、涵洞、管线及其他公共工程设施建设确需迁移、改造电力设施的", "建设单位应当就搬迁、改造及费用等按照国家有关电力建设标准与电力设施产权人或管理人达成协议后，方可施工", .duty⟩
theorem rule_9b38fdc929af_18 (e : Evidence) :
    applyRule check_9b38fdc929af_18 e = result check_9b38fdc929af_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b38fdc929af_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b38fdc929af_18.response = .yes :=
  triggered_iff check_9b38fdc929af_18 e
example : tests check_9b38fdc929af_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十九条（节选）　确定为历史建筑的农村居民住宅，因保护需要统一管理使用的，其所有权人可以另行申请宅基地，建设自用住宅。
完整前件与可选分支
-/
def check_ddf2fb5a196c_39 : Rule :=
  ⟨"确定为历史建筑的农村居民住宅，因保护需要统一管理使用的", "其所有权人可以另行申请宅基地，建设自用住宅", .option⟩
theorem rule_ddf2fb5a196c_39 (e : Evidence) :
    applyRule check_ddf2fb5a196c_39 e = result check_ddf2fb5a196c_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddf2fb5a196c_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddf2fb5a196c_39.response = .yes :=
  triggered_iff check_ddf2fb5a196c_39 e
example : tests check_ddf2fb5a196c_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十六条（节选）　违反本条例规定，未取得规划许可或者未按照规划许可的内容进行建设活动的，依照《重庆市城乡规划条例》的有关规定查处。
完整前件与适用依据分支
-/
def check_ddf2fb5a196c_56 : Rule :=
  ⟨"违反本条例规定，未取得规划许可或者未按照规划许可的内容进行建设活动的", "依照《重庆市城乡规划条例》的有关规定查处", .referral⟩
theorem rule_ddf2fb5a196c_56 (e : Evidence) :
    applyRule check_ddf2fb5a196c_56 e = result check_ddf2fb5a196c_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddf2fb5a196c_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddf2fb5a196c_56.response = .yes :=
  triggered_iff check_ddf2fb5a196c_56 e
example : tests check_ddf2fb5a196c_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六十四条（节选）　本市其他地方性法规有关规范性文件备案审查的规定与本条例不一致的，适用本条例。
完整前件与适用依据分支
-/
def check_db50c4654fe3_64 : Rule :=
  ⟨"本市其他地方性法规有关规范性文件备案审查的规定与本条例不一致的", "适用本条例", .referral⟩
theorem rule_db50c4654fe3_64 (e : Evidence) :
    applyRule check_db50c4654fe3_64 e = result check_db50c4654fe3_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db50c4654fe3_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db50c4654fe3_64.response = .yes :=
  triggered_iff check_db50c4654fe3_64 e
example : tests check_db50c4654fe3_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十九条（节选）　因人民法院、仲裁委员会、行政机关的生效法律文书，合法建造房屋，继承或者受遗赠取得土地房屋权利的，应当将土地房屋登记到权利人名下并记载于不动产登记簿后，再办理与该土地房屋有关的其他登记。
完整前件与应办分支
-/
def check_093e81c0475a_29 : Rule :=
  ⟨"因人民法院、仲裁委员会、行政机关的生效法律文书，合法建造房屋，继承或者受遗赠取得土地房屋权利的", "应当将土地房屋登记到权利人名下并记载于不动产登记簿后，再办理与该土地房屋有关的其他登记", .duty⟩
theorem rule_093e81c0475a_29 (e : Evidence) :
    applyRule check_093e81c0475a_29 e = result check_093e81c0475a_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_093e81c0475a_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_093e81c0475a_29.response = .yes :=
  triggered_iff check_093e81c0475a_29 e
example : tests check_093e81c0475a_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十三条（节选）　办理更正登记期间，权利人因处分其土地房屋权利申请登记的，登记机构不予办理。
完整前件与排除分支
-/
def check_093e81c0475a_83 : Rule :=
  ⟨"办理更正登记期间，权利人因处分其土地房屋权利申请登记的", "登记机构不予办理", .exclusion⟩
theorem rule_093e81c0475a_83 (e : Evidence) :
    applyRule check_093e81c0475a_83 e = result check_093e81c0475a_83.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_093e81c0475a_83.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_093e81c0475a_83.response = .yes :=
  triggered_iff check_093e81c0475a_83 e
example : tests check_093e81c0475a_83 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十六条（节选）　由于行政区划变更、城乡建设、自然变化等原因而导致原地名的存在已无必要的，由原地名批准机关按照规定的权限和程序予以废名。
完整前件与指定办理分支
-/
def check_57ba35863e8a_16 : Rule :=
  ⟨"由于行政区划变更、城乡建设、自然变化等原因而导致原地名的存在已无必要的", "由原地名批准机关按照规定的权限和程序予以废名", .assignment⟩
theorem rule_57ba35863e8a_16 (e : Evidence) :
    applyRule check_57ba35863e8a_16 e = result check_57ba35863e8a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57ba35863e8a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57ba35863e8a_16.response = .yes :=
  triggered_iff check_57ba35863e8a_16 e
example : tests check_57ba35863e8a_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_c676c9272f7e_2 : Rule :=
  ⟨"法律、行政法规和国家另有规定的", "适用其规定", .referral⟩
theorem rule_c676c9272f7e_2 (e : Evidence) :
    applyRule check_c676c9272f7e_2 e = result check_c676c9272f7e_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c676c9272f7e_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c676c9272f7e_2.response = .yes :=
  triggered_iff check_c676c9272f7e_2 e
example : tests check_c676c9272f7e_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十七条（节选）　市人民政府对负有环境保护监督管理职责的部门分工另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_01c5111672d9_87 : Rule :=
  ⟨"市人民政府对负有环境保护监督管理职责的部门分工另有规定的", "从其规定", .referral⟩
theorem rule_01c5111672d9_87 (e : Evidence) :
    applyRule check_01c5111672d9_87 e = result check_01c5111672d9_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01c5111672d9_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01c5111672d9_87.response = .yes :=
  triggered_iff check_01c5111672d9_87 e
example : tests check_01c5111672d9_87 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二条（节选）　法律、法规对天然气计量器具，天然气压力容器、压力管道等特种设备另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_bb459f0b56b4_2 : Rule :=
  ⟨"法律、法规对天然气计量器具，天然气压力容器、压力管道等特种设备另有规定的", "从其规定", .referral⟩
theorem rule_bb459f0b56b4_2 (e : Evidence) :
    applyRule check_bb459f0b56b4_2 e = result check_bb459f0b56b4_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb459f0b56b4_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb459f0b56b4_2.response = .yes :=
  triggered_iff check_bb459f0b56b4_2 e
example : tests check_bb459f0b56b4_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第三十二条（节选）　违反本办法规定的，依照《中华人民共和国职业教育法》和有关法律、法规规定承担相应法律责任。
完整前件与适用依据分支
-/
def check_7886f47ea6fe_32 : Rule :=
  ⟨"违反本办法规定的", "依照《中华人民共和国职业教育法》和有关法律、法规规定承担相应法律责任", .referral⟩
theorem rule_7886f47ea6fe_32 (e : Evidence) :
    applyRule check_7886f47ea6fe_32 e = result check_7886f47ea6fe_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7886f47ea6fe_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7886f47ea6fe_32.response = .yes :=
  triggered_iff check_7886f47ea6fe_32 e
example : tests check_7886f47ea6fe_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四十二条（节选）　家庭教育服务机构未依法登记，或者在教育活动中违反法律、法规和规章规定的，由有关主管部门依法进行处理。
完整前件与指定办理分支
-/
def check_c88e19429304_42 : Rule :=
  ⟨"家庭教育服务机构未依法登记，或者在教育活动中违反法律、法规和规章规定的", "由有关主管部门依法进行处理", .assignment⟩
theorem rule_c88e19429304_42 (e : Evidence) :
    applyRule check_c88e19429304_42 e = result check_c88e19429304_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c88e19429304_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c88e19429304_42.response = .yes :=
  triggered_iff check_c88e19429304_42 e
example : tests check_c88e19429304_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二条（节选）　法律、行政法规另有规定或者本市地方性法规有特别规定的，适用其规定。
完整前件与适用依据分支
-/
def check_ebebb7db639a_2 : Rule :=
  ⟨"法律、行政法规另有规定或者本市地方性法规有特别规定的", "适用其规定", .referral⟩
theorem rule_ebebb7db639a_2 (e : Evidence) :
    applyRule check_ebebb7db639a_2 e = result check_ebebb7db639a_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebebb7db639a_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebebb7db639a_2.response = .yes :=
  triggered_iff check_ebebb7db639a_2 e
example : tests check_ebebb7db639a_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十九条（节选）　违反本条例第十一条和第十三条规定的，按国家有关法律、法规规定处理。
完整前件与适用依据分支
-/
def check_a3e27370ee86_29 : Rule :=
  ⟨"违反本条例第十一条和第十三条规定的", "按国家有关法律、法规规定处理", .referral⟩
theorem rule_a3e27370ee86_29 (e : Evidence) :
    applyRule check_a3e27370ee86_29 e = result check_a3e27370ee86_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3e27370ee86_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3e27370ee86_29.response = .yes :=
  triggered_iff check_a3e27370ee86_29 e
example : tests check_a3e27370ee86_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四十四条（节选）　本市其他地方性法规有关数据安全管理的规定与本条例不一致的，适用本条例。
完整前件与适用依据分支
-/
def check_6bd4072b5580_44 : Rule :=
  ⟨"本市其他地方性法规有关数据安全管理的规定与本条例不一致的", "适用本条例", .referral⟩
theorem rule_6bd4072b5580_44 (e : Evidence) :
    applyRule check_6bd4072b5580_44 e = result check_6bd4072b5580_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6bd4072b5580_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6bd4072b5580_44.response = .yes :=
  triggered_iff check_6bd4072b5580_44 e
example : tests check_6bd4072b5580_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十九条（节选）　行为人为无民事行为能力人、限制民事行为能力人的，不适用第五十六条至第五十八条的规定。
完整前件与排除分支
-/
def check_5d1e7e210deb_59 : Rule :=
  ⟨"行为人为无民事行为能力人、限制民事行为能力人的", "不适用第五十六条至第五十八条的规定", .exclusion⟩
theorem rule_5d1e7e210deb_59 (e : Evidence) :
    applyRule check_5d1e7e210deb_59 e = result check_5d1e7e210deb_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d1e7e210deb_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d1e7e210deb_59.response = .yes :=
  triggered_iff check_5d1e7e210deb_59 e
example : tests check_5d1e7e210deb_59 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二条（节选）　法律、行政法规或者国家另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_9b47cd5a9146_2 : Rule :=
  ⟨"法律、行政法规或者国家另有规定的", "适用其规定", .referral⟩
theorem rule_9b47cd5a9146_2 (e : Evidence) :
    applyRule check_9b47cd5a9146_2 e = result check_9b47cd5a9146_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b47cd5a9146_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b47cd5a9146_2.response = .yes :=
  triggered_iff check_9b47cd5a9146_2 e
example : tests check_9b47cd5a9146_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二条（节选）　《重庆市城乡规划条例》等地方性法规另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_1130839cb8ba_2 : Rule :=
  ⟨"《重庆市城乡规划条例》等地方性法规另有规定的", "依照其规定", .referral⟩
theorem rule_1130839cb8ba_2 (e : Evidence) :
    applyRule check_1130839cb8ba_2 e = result check_1130839cb8ba_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1130839cb8ba_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1130839cb8ba_2.response = .yes :=
  triggered_iff check_1130839cb8ba_2 e
example : tests check_1130839cb8ba_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十四条（节选）　民营经济组织研发生产、采用或者使用首台（套）装备、首版次软件、首批次新材料等创新产品的，按照有关规定享受支持政策。
完整前件与适用依据分支
-/
def check_b9136bcbbbc2_34 : Rule :=
  ⟨"民营经济组织研发生产、采用或者使用首台（套）装备、首版次软件、首批次新材料等创新产品的", "按照有关规定享受支持政策", .referral⟩
theorem rule_b9136bcbbbc2_34 (e : Evidence) :
    applyRule check_b9136bcbbbc2_34 e = result check_b9136bcbbbc2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b9136bcbbbc2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b9136bcbbbc2_34.response = .yes :=
  triggered_iff check_b9136bcbbbc2_34 e
example : tests check_b9136bcbbbc2_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十五条（节选）　锅炉设计文件未标明设计热效率、初始排放浓度等信息，或者初始排放浓度不符合强制性指标要求的，不予通过设计文件鉴定。
完整前件与排除分支
-/
def check_27101f8a98b3_25 : Rule :=
  ⟨"锅炉设计文件未标明设计热效率、初始排放浓度等信息，或者初始排放浓度不符合强制性指标要求的", "不予通过设计文件鉴定", .exclusion⟩
theorem rule_27101f8a98b3_25 (e : Evidence) :
    applyRule check_27101f8a98b3_25 e = result check_27101f8a98b3_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27101f8a98b3_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27101f8a98b3_25.response = .yes :=
  triggered_iff check_27101f8a98b3_25 e
example : tests check_27101f8a98b3_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第九十九条（节选）　防治大气污染和水污染，本条例未作规定的，按照有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_35b3ceb95a12_99 : Rule :=
  ⟨"防治大气污染和水污染，本条例未作规定的", "按照有关法律法规的规定执行", .referral⟩
theorem rule_35b3ceb95a12_99 (e : Evidence) :
    applyRule check_35b3ceb95a12_99 e = result check_35b3ceb95a12_99.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35b3ceb95a12_99.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35b3ceb95a12_99.response = .yes :=
  triggered_iff check_35b3ceb95a12_99 e
example : tests check_35b3ceb95a12_99 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第一百零一条（节选）　市人民政府对负有环境保护监督管理职责的部门分工另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_35b3ceb95a12_101 : Rule :=
  ⟨"市人民政府对负有环境保护监督管理职责的部门分工另有规定的", "从其规定", .referral⟩
theorem rule_35b3ceb95a12_101 (e : Evidence) :
    applyRule check_35b3ceb95a12_101 e = result check_35b3ceb95a12_101.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35b3ceb95a12_101.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35b3ceb95a12_101.response = .yes :=
  triggered_iff check_35b3ceb95a12_101 e
example : tests check_35b3ceb95a12_101 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十七条（节选）　对于轻微偶发失信行为及时改正或者采取补救措施，没有造成社会危害后果的，应当免于失信惩戒。
完整前件与应办分支
-/
def check_380fb232551f_37 : Rule :=
  ⟨"对于轻微偶发失信行为及时改正或者采取补救措施，没有造成社会危害后果的", "应当免于失信惩戒", .duty⟩
theorem rule_380fb232551f_37 (e : Evidence) :
    applyRule check_380fb232551f_37 e = result check_380fb232551f_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_380fb232551f_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_380fb232551f_37.response = .yes :=
  triggered_iff check_380fb232551f_37 e
example : tests check_380fb232551f_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十九条（节选）　利用财政性资金购置大型科学仪器、设备后，不按照规定履行大型科学仪器、设备等科学技术资源共享使用义务的，依照《中华人民共和国科学技术进步法》等法律、行政法规有关违反科技资源共享义务的规定进行处理。
完整前件与适用依据分支
-/
def check_5d8cb914bc4c_69 : Rule :=
  ⟨"利用财政性资金购置大型科学仪器、设备后，不按照规定履行大型科学仪器、设备等科学技术资源共享使用义务的", "依照《中华人民共和国科学技术进步法》等法律、行政法规有关违反科技资源共享义务的规定进行处理", .referral⟩
theorem rule_5d8cb914bc4c_69 (e : Evidence) :
    applyRule check_5d8cb914bc4c_69 e = result check_5d8cb914bc4c_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d8cb914bc4c_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d8cb914bc4c_69.response = .yes :=
  triggered_iff check_5d8cb914bc4c_69 e
example : tests check_5d8cb914bc4c_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三条（节选）　法律、行政法规或者国务院另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_423c1931157d_3 : Rule :=
  ⟨"法律、行政法规或者国务院另有规定的", "适用其规定", .referral⟩
theorem rule_423c1931157d_3 (e : Evidence) :
    applyRule check_423c1931157d_3 e = result check_423c1931157d_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_423c1931157d_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_423c1931157d_3.response = .yes :=
  triggered_iff check_423c1931157d_3 e
example : tests check_423c1931157d_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第四十条（节选）　相关法律法规对工业、建筑、交通运输、公共机构等领域和重点用能单位节能有专门规定的，从其规定。
完整前件与适用依据分支
-/
def check_e23e4cd68bef_40 : Rule :=
  ⟨"相关法律法规对工业、建筑、交通运输、公共机构等领域和重点用能单位节能有专门规定的", "从其规定", .referral⟩
theorem rule_e23e4cd68bef_40 (e : Evidence) :
    applyRule check_e23e4cd68bef_40 e = result check_e23e4cd68bef_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e23e4cd68bef_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e23e4cd68bef_40.response = .yes :=
  triggered_iff check_e23e4cd68bef_40 e
example : tests check_e23e4cd68bef_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十四条（节选）　质量技术监督行政管理部门实施计量监督检查，除国家另有规定的，不得收取费用。
完整前件与禁止分支
-/
def check_450c84cac489_34 : Rule :=
  ⟨"质量技术监督行政管理部门实施计量监督检查，除国家另有规定的", "不得收取费用", .ban⟩
theorem rule_450c84cac489_34 (e : Evidence) :
    applyRule check_450c84cac489_34 e = result check_450c84cac489_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_450c84cac489_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_450c84cac489_34.response = .yes :=
  triggered_iff check_450c84cac489_34 e
example : tests check_450c84cac489_34 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
