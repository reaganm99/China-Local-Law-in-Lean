import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十五条（节选）　本市行政区域内的国家机关、民主党派、社会团体、企业事业单位、公民和其他组织可以向常务委员会提出制定、修改或者废止地方性法规的立法建议。
可选事项正反记录核对
-/
def check_f9df89fcc933_15 : Rule :=
  ⟨"本市行政区域内的国家机关、民主党派、社会团体、企业事业单位、公民和其他组织", .choice, "向常务委员会提出制定、修改或者废止地方性法规的立法建议"⟩
theorem rule_f9df89fcc933_15 (e : Evidence) :
    (review check_f9df89fcc933_15 e = present check_f9df89fcc933_15.mode ↔ eligible check_f9df89fcc933_15 e ∧
      e.confirms check_f9df89fcc933_15.conduct = .yes ∧ e.refutes check_f9df89fcc933_15.conduct = .no) ∧
    (review check_f9df89fcc933_15 e = absent check_f9df89fcc933_15.mode ↔ eligible check_f9df89fcc933_15 e ∧
      e.confirms check_f9df89fcc933_15.conduct = .no ∧ e.refutes check_f9df89fcc933_15.conduct = .yes) ∧
    (review check_f9df89fcc933_15 e = .conflict ↔ eligible check_f9df89fcc933_15 e ∧
      e.confirms check_f9df89fcc933_15.conduct = .yes ∧ e.refutes check_f9df89fcc933_15.conduct = .yes) :=
  outcomes check_f9df89fcc933_15 e
example : tests check_f9df89fcc933_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十九条（节选）　常务委员会组成人员应当认真准备审议意见。
应为事项正反记录核对
-/
def check_f9df89fcc933_39 : Rule :=
  ⟨"常务委员会组成人员", .duty, "认真准备审议意见"⟩
theorem rule_f9df89fcc933_39 (e : Evidence) :
    (review check_f9df89fcc933_39 e = present check_f9df89fcc933_39.mode ↔ eligible check_f9df89fcc933_39 e ∧
      e.confirms check_f9df89fcc933_39.conduct = .yes ∧ e.refutes check_f9df89fcc933_39.conduct = .no) ∧
    (review check_f9df89fcc933_39 e = absent check_f9df89fcc933_39.mode ↔ eligible check_f9df89fcc933_39 e ∧
      e.confirms check_f9df89fcc933_39.conduct = .no ∧ e.refutes check_f9df89fcc933_39.conduct = .yes) ∧
    (review check_f9df89fcc933_39 e = .conflict ↔ eligible check_f9df89fcc933_39 e ∧
      e.confirms check_f9df89fcc933_39.conduct = .yes ∧ e.refutes check_f9df89fcc933_39.conduct = .yes) :=
  outcomes check_f9df89fcc933_39 e
example : tests check_f9df89fcc933_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十七条（节选）　有关机关应当按照市人民代表大会常务委员会审议意见的要求，在六个月内向市人民代表大会常务委员会报告办理情况。
应为事项正反记录核对
-/
def check_b0c5f2f61d67_17 : Rule :=
  ⟨"有关机关", .duty, "按照市人民代表大会常务委员会审议意见的要求，在六个月内向市人民代表大会常务委员会报告办理情况"⟩
theorem rule_b0c5f2f61d67_17 (e : Evidence) :
    (review check_b0c5f2f61d67_17 e = present check_b0c5f2f61d67_17.mode ↔ eligible check_b0c5f2f61d67_17 e ∧
      e.confirms check_b0c5f2f61d67_17.conduct = .yes ∧ e.refutes check_b0c5f2f61d67_17.conduct = .no) ∧
    (review check_b0c5f2f61d67_17 e = absent check_b0c5f2f61d67_17.mode ↔ eligible check_b0c5f2f61d67_17 e ∧
      e.confirms check_b0c5f2f61d67_17.conduct = .no ∧ e.refutes check_b0c5f2f61d67_17.conduct = .yes) ∧
    (review check_b0c5f2f61d67_17 e = .conflict ↔ eligible check_b0c5f2f61d67_17 e ∧
      e.confirms check_b0c5f2f61d67_17.conduct = .yes ∧ e.refutes check_b0c5f2f61d67_17.conduct = .yes) :=
  outcomes check_b0c5f2f61d67_17 e
example : tests check_b0c5f2f61d67_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十七条（节选）　行政机关依法对市场主体实施失信惩戒的，应当以法律、法规或者党中央、国务院政策文件为依据，按照全国失信惩戒措施基础清单，根据失信行为的性质和严重程度，采取轻重适度的惩戒措施。
应为事项正反记录核对
-/
def check_0935029951d5_57 : Rule :=
  ⟨"行政机关依法对市场主体实施失信惩戒的，", .duty, "以法律、法规或者党中央、国务院政策文件为依据，按照全国失信惩戒措施基础清单，根据失信行为的性质和严重程度，采取轻重适度的惩戒措施"⟩
theorem rule_0935029951d5_57 (e : Evidence) :
    (review check_0935029951d5_57 e = present check_0935029951d5_57.mode ↔ eligible check_0935029951d5_57 e ∧
      e.confirms check_0935029951d5_57.conduct = .yes ∧ e.refutes check_0935029951d5_57.conduct = .no) ∧
    (review check_0935029951d5_57 e = absent check_0935029951d5_57.mode ↔ eligible check_0935029951d5_57 e ∧
      e.confirms check_0935029951d5_57.conduct = .no ∧ e.refutes check_0935029951d5_57.conduct = .yes) ∧
    (review check_0935029951d5_57 e = .conflict ↔ eligible check_0935029951d5_57 e ∧
      e.confirms check_0935029951d5_57.conduct = .yes ∧ e.refutes check_0935029951d5_57.conduct = .yes) :=
  outcomes check_0935029951d5_57 e
example : tests check_0935029951d5_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十八条（节选）　市场主体在行政许可告知承诺书约定的期限内，未提交材料或者提交的材料不符合要求的，应当依法撤销行政许可决定，被撤销许可的信息作为不良信息记入被许可人的信用档案，对该被许可人一定期限内不再适用行政许可告知承诺制度。
应为事项正反记录核对
-/
def check_0935029951d5_68 : Rule :=
  ⟨"市场主体在行政许可告知承诺书约定的期限内，未提交材料或者提交的材料不符合要求的，", .duty, "依法撤销行政许可决定，被撤销许可的信息作为不良信息记入被许可人的信用档案，对该被许可人一定期限内不再适用行政许可告知承诺制度"⟩
theorem rule_0935029951d5_68 (e : Evidence) :
    (review check_0935029951d5_68 e = present check_0935029951d5_68.mode ↔ eligible check_0935029951d5_68 e ∧
      e.confirms check_0935029951d5_68.conduct = .yes ∧ e.refutes check_0935029951d5_68.conduct = .no) ∧
    (review check_0935029951d5_68 e = absent check_0935029951d5_68.mode ↔ eligible check_0935029951d5_68 e ∧
      e.confirms check_0935029951d5_68.conduct = .no ∧ e.refutes check_0935029951d5_68.conduct = .yes) ∧
    (review check_0935029951d5_68 e = .conflict ↔ eligible check_0935029951d5_68 e ∧
      e.confirms check_0935029951d5_68.conduct = .yes ∧ e.refutes check_0935029951d5_68.conduct = .yes) :=
  outcomes check_0935029951d5_68 e
example : tests check_0935029951d5_68 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第十九条（节选）　职工所在单位应当以职工最低工资标准为基数，按照规定的比例为职工缴存住房公积金。
应为事项正反记录核对
-/
def check_ed219cc9e0fa_19 : Rule :=
  ⟨"职工所在单位", .duty, "以职工最低工资标准为基数，按照规定的比例为职工缴存住房公积金"⟩
theorem rule_ed219cc9e0fa_19 (e : Evidence) :
    (review check_ed219cc9e0fa_19 e = present check_ed219cc9e0fa_19.mode ↔ eligible check_ed219cc9e0fa_19 e ∧
      e.confirms check_ed219cc9e0fa_19.conduct = .yes ∧ e.refutes check_ed219cc9e0fa_19.conduct = .no) ∧
    (review check_ed219cc9e0fa_19 e = absent check_ed219cc9e0fa_19.mode ↔ eligible check_ed219cc9e0fa_19 e ∧
      e.confirms check_ed219cc9e0fa_19.conduct = .no ∧ e.refutes check_ed219cc9e0fa_19.conduct = .yes) ∧
    (review check_ed219cc9e0fa_19 e = .conflict ↔ eligible check_ed219cc9e0fa_19 e ∧
      e.confirms check_ed219cc9e0fa_19.conduct = .yes ∧ e.refutes check_ed219cc9e0fa_19.conduct = .yes) :=
  outcomes check_ed219cc9e0fa_19 e
example : tests check_ed219cc9e0fa_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十九条（节选）　新建、改建一级公路或者城市道路中的快速路，需要与地方铁路交叉的，应当设置立体交叉设施，并优先选择下穿铁路的方案。
应为事项正反记录核对
-/
def check_cb0a7a86f671_19 : Rule :=
  ⟨"新建、改建一级公路或者城市道路中的快速路，需要与地方铁路交叉的，", .duty, "设置立体交叉设施，并优先选择下穿铁路的方案"⟩
theorem rule_cb0a7a86f671_19 (e : Evidence) :
    (review check_cb0a7a86f671_19 e = present check_cb0a7a86f671_19.mode ↔ eligible check_cb0a7a86f671_19 e ∧
      e.confirms check_cb0a7a86f671_19.conduct = .yes ∧ e.refutes check_cb0a7a86f671_19.conduct = .no) ∧
    (review check_cb0a7a86f671_19 e = absent check_cb0a7a86f671_19.mode ↔ eligible check_cb0a7a86f671_19 e ∧
      e.confirms check_cb0a7a86f671_19.conduct = .no ∧ e.refutes check_cb0a7a86f671_19.conduct = .yes) ∧
    (review check_cb0a7a86f671_19 e = .conflict ↔ eligible check_cb0a7a86f671_19 e ∧
      e.confirms check_cb0a7a86f671_19.conduct = .yes ∧ e.refutes check_cb0a7a86f671_19.conduct = .yes) :=
  outcomes check_cb0a7a86f671_19 e
example : tests check_cb0a7a86f671_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十一条（节选）　用户认为室内温度低于本条例规定最低温度或者合同约定温度的，可以要求供热单位测温。
可选事项正反记录核对
-/
def check_320040013689_21 : Rule :=
  ⟨"用户认为室内温度低于本条例规定最低温度或者合同约定温度的，", .choice, "要求供热单位测温"⟩
theorem rule_320040013689_21 (e : Evidence) :
    (review check_320040013689_21 e = present check_320040013689_21.mode ↔ eligible check_320040013689_21 e ∧
      e.confirms check_320040013689_21.conduct = .yes ∧ e.refutes check_320040013689_21.conduct = .no) ∧
    (review check_320040013689_21 e = absent check_320040013689_21.mode ↔ eligible check_320040013689_21 e ∧
      e.confirms check_320040013689_21.conduct = .no ∧ e.refutes check_320040013689_21.conduct = .yes) ∧
    (review check_320040013689_21 e = .conflict ↔ eligible check_320040013689_21 e ∧
      e.confirms check_320040013689_21.conduct = .yes ∧ e.refutes check_320040013689_21.conduct = .yes) :=
  outcomes check_320040013689_21 e
example : tests check_320040013689_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第七条（节选）　实施城市重大项目，管线单位应当同步完善相关配套的管线建设、更新。
应为事项正反记录核对
-/
def check_b94fc1686d07_7 : Rule :=
  ⟨"实施城市重大项目，管线单位", .duty, "同步完善相关配套的管线建设、更新"⟩
theorem rule_b94fc1686d07_7 (e : Evidence) :
    (review check_b94fc1686d07_7 e = present check_b94fc1686d07_7.mode ↔ eligible check_b94fc1686d07_7 e ∧
      e.confirms check_b94fc1686d07_7.conduct = .yes ∧ e.refutes check_b94fc1686d07_7.conduct = .no) ∧
    (review check_b94fc1686d07_7 e = absent check_b94fc1686d07_7.mode ↔ eligible check_b94fc1686d07_7 e ∧
      e.confirms check_b94fc1686d07_7.conduct = .no ∧ e.refutes check_b94fc1686d07_7.conduct = .yes) ∧
    (review check_b94fc1686d07_7 e = .conflict ↔ eligible check_b94fc1686d07_7 e ∧
      e.confirms check_b94fc1686d07_7.conduct = .yes ∧ e.refutes check_b94fc1686d07_7.conduct = .yes) :=
  outcomes check_b94fc1686d07_7 e
example : tests check_b94fc1686d07_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二十六条（节选）　管道燃气经营者应当对其供气范围内的市政燃气设施承担运行、维护、抢修和更新改造的责任，相关费用计入燃气配气定价成本。
应为事项正反记录核对
-/
def check_8474f0cee302_26 : Rule :=
  ⟨"管道燃气经营者", .duty, "对其供气范围内的市政燃气设施承担运行、维护、抢修和更新改造的责任，相关费用计入燃气配气定价成本"⟩
theorem rule_8474f0cee302_26 (e : Evidence) :
    (review check_8474f0cee302_26 e = present check_8474f0cee302_26.mode ↔ eligible check_8474f0cee302_26 e ∧
      e.confirms check_8474f0cee302_26.conduct = .yes ∧ e.refutes check_8474f0cee302_26.conduct = .no) ∧
    (review check_8474f0cee302_26 e = absent check_8474f0cee302_26.mode ↔ eligible check_8474f0cee302_26 e ∧
      e.confirms check_8474f0cee302_26.conduct = .no ∧ e.refutes check_8474f0cee302_26.conduct = .yes) ∧
    (review check_8474f0cee302_26 e = .conflict ↔ eligible check_8474f0cee302_26 e ∧
      e.confirms check_8474f0cee302_26.conduct = .yes ∧ e.refutes check_8474f0cee302_26.conduct = .yes) :=
  outcomes check_8474f0cee302_26 e
example : tests check_8474f0cee302_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十三条（节选）　燃气经营者或者用户在使用中对燃气计量装置准确度有异议的，应当及时协商解决或向所在地市场监督部门申请检定。
应为事项正反记录核对
-/
def check_8474f0cee302_43 : Rule :=
  ⟨"燃气经营者或者用户在使用中对燃气计量装置准确度有异议的，", .duty, "及时协商解决或向所在地市场监督部门申请检定"⟩
theorem rule_8474f0cee302_43 (e : Evidence) :
    (review check_8474f0cee302_43 e = present check_8474f0cee302_43.mode ↔ eligible check_8474f0cee302_43 e ∧
      e.confirms check_8474f0cee302_43.conduct = .yes ∧ e.refutes check_8474f0cee302_43.conduct = .no) ∧
    (review check_8474f0cee302_43 e = absent check_8474f0cee302_43.mode ↔ eligible check_8474f0cee302_43 e ∧
      e.confirms check_8474f0cee302_43.conduct = .no ∧ e.refutes check_8474f0cee302_43.conduct = .yes) ∧
    (review check_8474f0cee302_43 e = .conflict ↔ eligible check_8474f0cee302_43 e ∧
      e.confirms check_8474f0cee302_43.conduct = .yes ∧ e.refutes check_8474f0cee302_43.conduct = .yes) :=
  outcomes check_8474f0cee302_43 e
example : tests check_8474f0cee302_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三十一条（节选）　为了保证管线的安全使用需要修剪树木时，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
应为事项正反记录核对
-/
def check_b6151985deb4_31 : Rule :=
  ⟨"为了保证管线的安全使用需要修剪树木时，", .duty, "按照兼顾管线安全使用和树木正常生长的原则进行修剪"⟩
theorem rule_b6151985deb4_31 (e : Evidence) :
    (review check_b6151985deb4_31 e = present check_b6151985deb4_31.mode ↔ eligible check_b6151985deb4_31 e ∧
      e.confirms check_b6151985deb4_31.conduct = .yes ∧ e.refutes check_b6151985deb4_31.conduct = .no) ∧
    (review check_b6151985deb4_31 e = absent check_b6151985deb4_31.mode ↔ eligible check_b6151985deb4_31 e ∧
      e.confirms check_b6151985deb4_31.conduct = .no ∧ e.refutes check_b6151985deb4_31.conduct = .yes) ∧
    (review check_b6151985deb4_31 e = .conflict ↔ eligible check_b6151985deb4_31 e ∧
      e.confirms check_b6151985deb4_31.conduct = .yes ∧ e.refutes check_b6151985deb4_31.conduct = .yes) :=
  outcomes check_b6151985deb4_31 e
example : tests check_b6151985deb4_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十六条（节选）　机动车维修单位应当按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准。
应为事项正反记录核对
-/
def check_61235a447140_26 : Rule :=
  ⟨"机动车维修单位", .duty, "按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准"⟩
theorem rule_61235a447140_26 (e : Evidence) :
    (review check_61235a447140_26 e = present check_61235a447140_26.mode ↔ eligible check_61235a447140_26 e ∧
      e.confirms check_61235a447140_26.conduct = .yes ∧ e.refutes check_61235a447140_26.conduct = .no) ∧
    (review check_61235a447140_26 e = absent check_61235a447140_26.mode ↔ eligible check_61235a447140_26 e ∧
      e.confirms check_61235a447140_26.conduct = .no ∧ e.refutes check_61235a447140_26.conduct = .yes) ∧
    (review check_61235a447140_26 e = .conflict ↔ eligible check_61235a447140_26 e ∧
      e.confirms check_61235a447140_26.conduct = .yes ∧ e.refutes check_61235a447140_26.conduct = .yes) :=
  outcomes check_61235a447140_26 e
example : tests check_61235a447140_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第九条（节选）　科学技术进步工作应当围绕本市重点产业和战略性新兴产业等领域，组织开展科学研究、技术开发、关键技术攻关与科学技术应用活动，加快自主创新技术和产品的推广应用，带动产业结构调整和发展方式转变。
应为事项正反记录核对
-/
def check_fa3276c16b72_9 : Rule :=
  ⟨"科学技术进步工作", .duty, "围绕本市重点产业和战略性新兴产业等领域，组织开展科学研究、技术开发、关键技术攻关与科学技术应用活动，加快自主创新技术和产品的推广应用，带动产业结构调整和发展方式转变"⟩
theorem rule_fa3276c16b72_9 (e : Evidence) :
    (review check_fa3276c16b72_9 e = present check_fa3276c16b72_9.mode ↔ eligible check_fa3276c16b72_9 e ∧
      e.confirms check_fa3276c16b72_9.conduct = .yes ∧ e.refutes check_fa3276c16b72_9.conduct = .no) ∧
    (review check_fa3276c16b72_9 e = absent check_fa3276c16b72_9.mode ↔ eligible check_fa3276c16b72_9 e ∧
      e.confirms check_fa3276c16b72_9.conduct = .no ∧ e.refutes check_fa3276c16b72_9.conduct = .yes) ∧
    (review check_fa3276c16b72_9 e = .conflict ↔ eligible check_fa3276c16b72_9 e ∧
      e.confirms check_fa3276c16b72_9.conduct = .yes ∧ e.refutes check_fa3276c16b72_9.conduct = .yes) :=
  outcomes check_fa3276c16b72_9 e
example : tests check_fa3276c16b72_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
