import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二条（节选）　本条例所称科技成果转化，是指为提高生产力水平而对科学研究与技术开发所产生的具有实用价值的科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动。
本法规术语与完整定义的双向比对
-/
def check_496b06ea21d0_2 : Rule :=
  ⟨"科技成果转化", "为提高生产力水平而对科学研究与技术开发所产生的具有实用价值的科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动"⟩
theorem rule_496b06ea21d0_2 (e : Review) :
    assess check_496b06ea21d0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_496b06ea21d0_2.term = .yes ∧
      ((e.description check_496b06ea21d0_2.meaning = .yes ∧ e.usage check_496b06ea21d0_2.term = .no) ∨
       (e.description check_496b06ea21d0_2.meaning = .no ∧ e.usage check_496b06ea21d0_2.term = .yes)) :=
  conflict_iff check_496b06ea21d0_2 e
example : tests check_496b06ea21d0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二条（节选）　本条例所称保护性矿种，是指由国务院确定并由国务院有关主管部门按照国家计划批准开采的钨、锡、锑、离子型稀土、黄金。
本法规术语与完整定义的双向比对
-/
def check_8c0f1066c9fe_2 : Rule :=
  ⟨"保护性矿种", "由国务院确定并由国务院有关主管部门按照国家计划批准开采的钨、锡、锑、离子型稀土、黄金"⟩
theorem rule_8c0f1066c9fe_2 (e : Review) :
    assess check_8c0f1066c9fe_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8c0f1066c9fe_2.term = .yes ∧
      ((e.description check_8c0f1066c9fe_2.meaning = .yes ∧ e.usage check_8c0f1066c9fe_2.term = .no) ∨
       (e.description check_8c0f1066c9fe_2.meaning = .no ∧ e.usage check_8c0f1066c9fe_2.term = .yes)) :=
  conflict_iff check_8c0f1066c9fe_2 e
example : tests check_8c0f1066c9fe_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第二条（节选）　本条例所称义务植树，是指按照绿化委员会统一安排进行的无报酬的植树、种花、种草及其管理抚育，或者其他与绿化有关的劳动。
本法规术语与完整定义的双向比对
-/
def check_2928b3afe208_2 : Rule :=
  ⟨"义务植树", "按照绿化委员会统一安排进行的无报酬的植树、种花、种草及其管理抚育，或者其他与绿化有关的劳动"⟩
theorem rule_2928b3afe208_2 (e : Review) :
    assess check_2928b3afe208_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2928b3afe208_2.term = .yes ∧
      ((e.description check_2928b3afe208_2.meaning = .yes ∧ e.usage check_2928b3afe208_2.term = .no) ∨
       (e.description check_2928b3afe208_2.meaning = .no ∧ e.usage check_2928b3afe208_2.term = .yes)) :=
  conflict_iff check_2928b3afe208_2 e
example : tests check_2928b3afe208_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_da1a1e9ed21e_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_da1a1e9ed21e_2 (e : Review) :
    assess check_da1a1e9ed21e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_da1a1e9ed21e_2.term = .yes ∧
      ((e.description check_da1a1e9ed21e_2.meaning = .yes ∧ e.usage check_da1a1e9ed21e_2.term = .no) ∨
       (e.description check_da1a1e9ed21e_2.meaning = .no ∧ e.usage check_da1a1e9ed21e_2.term = .yes)) :=
  conflict_iff check_da1a1e9ed21e_2 e
example : tests check_da1a1e9ed21e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二条（节选）　本条例所称出版物，是指报纸、期刊、图书、音像制品、电子出版物等。
本法规术语与完整定义的双向比对
-/
def check_246ea1019564_2 : Rule :=
  ⟨"出版物", "报纸、期刊、图书、音像制品、电子出版物等"⟩
theorem rule_246ea1019564_2 (e : Review) :
    assess check_246ea1019564_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_246ea1019564_2.term = .yes ∧
      ((e.description check_246ea1019564_2.meaning = .yes ∧ e.usage check_246ea1019564_2.term = .no) ∨
       (e.description check_246ea1019564_2.meaning = .no ∧ e.usage check_246ea1019564_2.term = .yes)) :=
  conflict_iff check_246ea1019564_2 e
example : tests check_246ea1019564_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第三条（节选）　本条例所称市场开办者，是指投资开办市场或者从事市场物业经营服务的法人或者其他组织。
本法规术语与完整定义的双向比对
-/
def check_7380a93e5b7d_3 : Rule :=
  ⟨"市场开办者", "投资开办市场或者从事市场物业经营服务的法人或者其他组织"⟩
theorem rule_7380a93e5b7d_3 (e : Review) :
    assess check_7380a93e5b7d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7380a93e5b7d_3.term = .yes ∧
      ((e.description check_7380a93e5b7d_3.meaning = .yes ∧ e.usage check_7380a93e5b7d_3.term = .no) ∨
       (e.description check_7380a93e5b7d_3.meaning = .no ∧ e.usage check_7380a93e5b7d_3.term = .yes)) :=
  conflict_iff check_7380a93e5b7d_3 e
example : tests check_7380a93e5b7d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十七条（节选）　本条例所称的商品房，是指房地产开发企业开发建设的供出售用的住宅、别墅、度假村、写字楼、办公楼、商业用房、服务业用房、公用事业用房、标准工业厂房、仓库等。
本法规术语与完整定义的双向比对
-/
def check_8f8537c30b88_37 : Rule :=
  ⟨"商品房", "房地产开发企业开发建设的供出售用的住宅、别墅、度假村、写字楼、办公楼、商业用房、服务业用房、公用事业用房、标准工业厂房、仓库等"⟩
theorem rule_8f8537c30b88_37 (e : Review) :
    assess check_8f8537c30b88_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8f8537c30b88_37.term = .yes ∧
      ((e.description check_8f8537c30b88_37.meaning = .yes ∧ e.usage check_8f8537c30b88_37.term = .no) ∨
       (e.description check_8f8537c30b88_37.meaning = .no ∧ e.usage check_8f8537c30b88_37.term = .yes)) :=
  conflict_iff check_8f8537c30b88_37 e
example : tests check_8f8537c30b88_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十五条（节选）　本办法所称双退圩堤，是指圩内相应湖口水位22.00米（吴淞高程，下同）以下或者同河段二十年一遇洪水位以下的土地退还为水域或者滩涂，圩内居住在相应高程以下的居民迁至圩外移民建镇。
本法规术语与完整定义的双向比对
-/
def check_b5d1a5ca8b9e_55 : Rule :=
  ⟨"双退圩堤", "圩内相应湖口水位22.00米（吴淞高程，下同）以下或者同河段二十年一遇洪水位以下的土地退还为水域或者滩涂，圩内居住在相应高程以下的居民迁至圩外移民建镇"⟩
theorem rule_b5d1a5ca8b9e_55 (e : Review) :
    assess check_b5d1a5ca8b9e_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b5d1a5ca8b9e_55.term = .yes ∧
      ((e.description check_b5d1a5ca8b9e_55.meaning = .yes ∧ e.usage check_b5d1a5ca8b9e_55.term = .no) ∨
       (e.description check_b5d1a5ca8b9e_55.meaning = .no ∧ e.usage check_b5d1a5ca8b9e_55.term = .yes)) :=
  conflict_iff check_b5d1a5ca8b9e_55 e
example : tests check_b5d1a5ca8b9e_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三条（节选）　本条例所称家庭教育，是指父母或者其他监护人对未成年人健康成长进行的教育、引导和影响。
本法规术语与完整定义的双向比对
-/
def check_54b4d3be4eb1_3 : Rule :=
  ⟨"家庭教育", "父母或者其他监护人对未成年人健康成长进行的教育、引导和影响"⟩
theorem rule_54b4d3be4eb1_3 (e : Review) :
    assess check_54b4d3be4eb1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54b4d3be4eb1_3.term = .yes ∧
      ((e.description check_54b4d3be4eb1_3.meaning = .yes ∧ e.usage check_54b4d3be4eb1_3.term = .no) ∨
       (e.description check_54b4d3be4eb1_3.meaning = .no ∧ e.usage check_54b4d3be4eb1_3.term = .yes)) :=
  conflict_iff check_54b4d3be4eb1_3 e
example : tests check_54b4d3be4eb1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二条（节选）　本条例所称市场调节价格，是指由生产经营者依法自主制定的商品和经营性服务价格。
本法规术语与完整定义的双向比对
-/
def check_c771d5297f5d_2 : Rule :=
  ⟨"市场调节价格", "由生产经营者依法自主制定的商品和经营性服务价格"⟩
theorem rule_c771d5297f5d_2 (e : Review) :
    assess check_c771d5297f5d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c771d5297f5d_2.term = .yes ∧
      ((e.description check_c771d5297f5d_2.meaning = .yes ∧ e.usage check_c771d5297f5d_2.term = .no) ∨
       (e.description check_c771d5297f5d_2.meaning = .no ∧ e.usage check_c771d5297f5d_2.term = .yes)) :=
  conflict_iff check_c771d5297f5d_2 e
example : tests check_c771d5297f5d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第三条（节选）　本条例所称户外广告设施，是指在户外专为发布广告而设置的灯箱、霓虹灯、电子显示屏(牌)、电子翻版装置、橱窗、广告架等物质载体。
本法规术语与完整定义的双向比对
-/
def check_c1007b3c4dc5_3 : Rule :=
  ⟨"户外广告设施", "在户外专为发布广告而设置的灯箱、霓虹灯、电子显示屏(牌)、电子翻版装置、橱窗、广告架等物质载体"⟩
theorem rule_c1007b3c4dc5_3 (e : Review) :
    assess check_c1007b3c4dc5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c1007b3c4dc5_3.term = .yes ∧
      ((e.description check_c1007b3c4dc5_3.meaning = .yes ∧ e.usage check_c1007b3c4dc5_3.term = .no) ∨
       (e.description check_c1007b3c4dc5_3.meaning = .no ∧ e.usage check_c1007b3c4dc5_3.term = .yes)) :=
  conflict_iff check_c1007b3c4dc5_3 e
example : tests check_c1007b3c4dc5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第三条（节选）　本条例所称数据，是指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据。
本法规术语与完整定义的双向比对
-/
def check_bd71bb2d39e5_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据"⟩
theorem rule_bd71bb2d39e5_3 (e : Review) :
    assess check_bd71bb2d39e5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bd71bb2d39e5_3.term = .yes ∧
      ((e.description check_bd71bb2d39e5_3.meaning = .yes ∧ e.usage check_bd71bb2d39e5_3.term = .no) ∨
       (e.description check_bd71bb2d39e5_3.meaning = .no ∧ e.usage check_bd71bb2d39e5_3.term = .yes)) :=
  conflict_iff check_bd71bb2d39e5_3 e
example : tests check_bd71bb2d39e5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第五十条（节选）　本条例所称林区，是指本省行政区域内的山区、丘陵区和平原地区的林场及成片林地。
本法规术语与完整定义的双向比对
-/
def check_06fceebdb4c2_50 : Rule :=
  ⟨"林区", "本省行政区域内的山区、丘陵区和平原地区的林场及成片林地"⟩
theorem rule_06fceebdb4c2_50 (e : Review) :
    assess check_06fceebdb4c2_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_06fceebdb4c2_50.term = .yes ∧
      ((e.description check_06fceebdb4c2_50.meaning = .yes ∧ e.usage check_06fceebdb4c2_50.term = .no) ∨
       (e.description check_06fceebdb4c2_50.meaning = .no ∧ e.usage check_06fceebdb4c2_50.term = .yes)) :=
  conflict_iff check_06fceebdb4c2_50 e
example : tests check_06fceebdb4c2_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第二条（节选）　本条例所称水产种苗，是指用于水产养（增）殖生产的原种、良种和苗种。
本法规术语与完整定义的双向比对
-/
def check_e4d6dc9cb056_2 : Rule :=
  ⟨"水产种苗", "用于水产养（增）殖生产的原种、良种和苗种"⟩
theorem rule_e4d6dc9cb056_2 (e : Review) :
    assess check_e4d6dc9cb056_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4d6dc9cb056_2.term = .yes ∧
      ((e.description check_e4d6dc9cb056_2.meaning = .yes ∧ e.usage check_e4d6dc9cb056_2.term = .no) ∨
       (e.description check_e4d6dc9cb056_2.meaning = .no ∧ e.usage check_e4d6dc9cb056_2.term = .yes)) :=
  conflict_iff check_e4d6dc9cb056_2 e
example : tests check_e4d6dc9cb056_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第二条（节选）　本条例所称社会保障卡，是指由省人民政府人力资源社会保障主管部门按照国家统一标准制作发行，作为持卡人享受社会保障以及其他公共服务的民生服务卡。
本法规术语与完整定义的双向比对
-/
def check_d885dd701812_2 : Rule :=
  ⟨"社会保障卡", "由省人民政府人力资源社会保障主管部门按照国家统一标准制作发行，作为持卡人享受社会保障以及其他公共服务的民生服务卡"⟩
theorem rule_d885dd701812_2 (e : Review) :
    assess check_d885dd701812_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d885dd701812_2.term = .yes ∧
      ((e.description check_d885dd701812_2.meaning = .yes ∧ e.usage check_d885dd701812_2.term = .no) ∨
       (e.description check_d885dd701812_2.meaning = .no ∧ e.usage check_d885dd701812_2.term = .yes)) :=
  conflict_iff check_d885dd701812_2 e
example : tests check_d885dd701812_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
