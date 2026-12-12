import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十四条（节选）　任何单位和个人不得擅自向三江并流遗产地范围内引进外来物种；
擅自行为限制
-/
def check_66a9e790836c_14 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "向三江并流遗产地范围内引进外来物种"⟩
theorem rule_66a9e790836c_14 (e : Evidence) :
    review check_66a9e790836c_14 e = .conflict ↔ conflictFacts check_66a9e790836c_14 e :=
  conflict_iff check_66a9e790836c_14 e
example : tests check_66a9e790836c_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二十二条（节选）　取得经营权的单位和个人不得擅自变更经营项目、经营位置和扩大经营规模。
擅自行为限制
-/
def check_66a9e790836c_22 : Rule := ⟨.unilateral, "取得经营权的单位和个人", "擅自", "变更经营项目、经营位置和扩大经营规模"⟩
theorem rule_66a9e790836c_22 (e : Evidence) :
    review check_66a9e790836c_22 e = .conflict ↔ conflictFacts check_66a9e790836c_22 e :=
  conflict_iff check_66a9e790836c_22 e
example : tests check_66a9e790836c_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第四十五条（节选）　机关、事业单位和大型企业不得违约拖欠中小企业的货物、工程、服务款项；
直接禁止行为
-/
def check_4c7f832d92d2_45 : Rule := ⟨.direct, "机关、事业单位和大型企业", "", "违约拖欠中小企业的货物、工程、服务款项"⟩
theorem rule_4c7f832d92d2_45 (e : Evidence) :
    review check_4c7f832d92d2_45 e = .conflict ↔ conflictFacts check_4c7f832d92d2_45 e :=
  conflict_iff check_4c7f832d92d2_45 e
example : tests check_4c7f832d92d2_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十四条（节选）　丽江古城的电力、电信、有线电视和供排水等设施，用户不得随意接入。
直接禁止行为
-/
def check_94c6a4fb732b_14 : Rule := ⟨.direct, "丽江古城的电力、电信、有线电视和供排水等设施，用户", "", "随意接入"⟩
theorem rule_94c6a4fb732b_14 (e : Evidence) :
    review check_94c6a4fb732b_14 e = .conflict ↔ conflictFacts check_94c6a4fb732b_14 e :=
  conflict_iff check_94c6a4fb732b_14 e
example : tests check_94c6a4fb732b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十五条（节选）　禁止覆盖、改道、堵截现有水系和缩小过水断面。
直接禁止行为
-/
def check_94c6a4fb732b_15 : Rule := ⟨.direct, "", "", "覆盖、改道、堵截现有水系和缩小过水断面"⟩
theorem rule_94c6a4fb732b_15 (e : Evidence) :
    review check_94c6a4fb732b_15 e = .conflict ↔ conflictFacts check_94c6a4fb732b_15 e :=
  conflict_iff check_94c6a4fb732b_15 e
example : tests check_94c6a4fb732b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十七条（节选）　禁止将废弃物倾倒入排水管道。
直接禁止行为
-/
def check_94c6a4fb732b_17 : Rule := ⟨.direct, "", "", "将废弃物倾倒入排水管道"⟩
theorem rule_94c6a4fb732b_17 (e : Evidence) :
    review check_94c6a4fb732b_17 e = .conflict ↔ conflictFacts check_94c6a4fb732b_17 e :=
  conflict_iff check_94c6a4fb732b_17 e
example : tests check_94c6a4fb732b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十八条（节选）　不得依附公共环境卫生设施搭建构筑物。
直接禁止行为
-/
def check_94c6a4fb732b_18 : Rule := ⟨.direct, "", "", "依附公共环境卫生设施搭建构筑物"⟩
theorem rule_94c6a4fb732b_18 (e : Evidence) :
    review check_94c6a4fb732b_18 e = .conflict ↔ conflictFacts check_94c6a4fb732b_18 e :=
  conflict_iff check_94c6a4fb732b_18 e
example : tests check_94c6a4fb732b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十三条（节选）　禁止在丽江古城内使用高音喇叭或者高声招揽生意。
直接禁止行为
-/
def check_94c6a4fb732b_23 : Rule := ⟨.direct, "", "", "在丽江古城内使用高音喇叭或者高声招揽生意"⟩
theorem rule_94c6a4fb732b_23 (e : Evidence) :
    review check_94c6a4fb732b_23 e = .conflict ↔ conflictFacts check_94c6a4fb732b_23 e :=
  conflict_iff check_94c6a4fb732b_23 e
example : tests check_94c6a4fb732b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第三十六条（节选）　禁止违法将污染环境、破坏生态的产业、企业向农村转移。
直接禁止行为
-/
def check_c42008274b45_36 : Rule := ⟨.direct, "", "", "违法将污染环境、破坏生态的产业、企业向农村转移"⟩
theorem rule_c42008274b45_36 (e : Evidence) :
    review check_c42008274b45_36 e = .conflict ↔ conflictFacts check_c42008274b45_36 e :=
  conflict_iff check_c42008274b45_36 e
example : tests check_c42008274b45_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十三条（节选）　企业主要负责人、合伙人及其近亲属，人力资源部门负责人不得担任本企业工会主席、副主席。
直接禁止行为
-/
def check_7f8c9d6542a0_13 : Rule := ⟨.direct, "企业主要负责人、合伙人及其近亲属，人力资源部门负责人", "", "担任本企业工会主席、副主席"⟩
theorem rule_7f8c9d6542a0_13 (e : Evidence) :
    review check_7f8c9d6542a0_13 e = .conflict ↔ conflictFacts check_7f8c9d6542a0_13 e :=
  conflict_iff check_7f8c9d6542a0_13 e
example : tests check_7f8c9d6542a0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十九条（节选）　禁止利用全民健身进行违法活动。
直接禁止行为
-/
def check_f94b97ff836f_19 : Rule := ⟨.direct, "", "", "利用全民健身进行违法活动"⟩
theorem rule_f94b97ff836f_19 (e : Evidence) :
    review check_f94b97ff836f_19 e = .conflict ↔ conflictFacts check_f94b97ff836f_19 e :=
  conflict_iff check_f94b97ff836f_19 e
example : tests check_f94b97ff836f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十六条（节选）　在军用机场的两端、两侧净空区域内禁止修建影响飞机飞行、通信和导航设施的高层建筑物、构筑物；
直接禁止行为
-/
def check_e58606bd90ad_16 : Rule := ⟨.direct, "在军用机场的两端、两侧净空区域内", "", "修建影响飞机飞行、通信和导航设施的高层建筑物、构筑物"⟩
theorem rule_e58606bd90ad_16 (e : Evidence) :
    review check_e58606bd90ad_16 e = .conflict ↔ conflictFacts check_e58606bd90ad_16 e :=
  conflict_iff check_e58606bd90ad_16 e
example : tests check_e58606bd90ad_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十一条（节选）　禁止在农田和农用水源附近弃置、堆放固体废弃物。
直接禁止行为
-/
def check_5daa6db1bd0f_11 : Rule := ⟨.direct, "", "", "在农田和农用水源附近弃置、堆放固体废弃物"⟩
theorem rule_5daa6db1bd0f_11 (e : Evidence) :
    review check_5daa6db1bd0f_11 e = .conflict ↔ conflictFacts check_5daa6db1bd0f_11 e :=
  conflict_iff check_5daa6db1bd0f_11 e
example : tests check_5daa6db1bd0f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十一条（节选）　超过农村公路、桥梁、隧道限载、限高、限宽、限长标准的车辆，不得在农村公路、桥梁上或者隧道内行驶。
直接禁止行为
-/
def check_d68e3d3cfcfe_41 : Rule := ⟨.direct, "超过农村公路、桥梁、隧道限载、限高、限宽、限长标准的车辆，", "", "在农村公路、桥梁上或者隧道内行驶"⟩
theorem rule_d68e3d3cfcfe_41 (e : Evidence) :
    review check_d68e3d3cfcfe_41 e = .conflict ↔ conflictFacts check_d68e3d3cfcfe_41 e :=
  conflict_iff check_d68e3d3cfcfe_41 e
example : tests check_d68e3d3cfcfe_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第七条（节选）　禁止生产、经营、使用不符合国家规定的剧毒、高毒、高残留农药。
直接禁止行为
-/
def check_7d44156e580f_7 : Rule := ⟨.direct, "", "", "生产、经营、使用不符合国家规定的剧毒、高毒、高残留农药"⟩
theorem rule_7d44156e580f_7 (e : Evidence) :
    review check_7d44156e580f_7 e = .conflict ↔ conflictFacts check_7d44156e580f_7 e :=
  conflict_iff check_7d44156e580f_7 e
example : tests check_7d44156e580f_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十五条（节选）　对农产品农药残留量的抽样检测，不得收取费用。
直接禁止行为
-/
def check_7d44156e580f_15 : Rule := ⟨.direct, "对农产品农药残留量的抽样检测，", "", "收取费用"⟩
theorem rule_7d44156e580f_15 (e : Evidence) :
    review check_7d44156e580f_15 e = .conflict ↔ conflictFacts check_7d44156e580f_15 e :=
  conflict_iff check_7d44156e580f_15 e
example : tests check_7d44156e580f_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第十三条（节选）　出版单位未经批准不得设立分支机构。
须事先取得批准
-/
def check_2599469c35d0_13 : Rule := ⟨.prior .approval, "出版单位未经批准", "未经批准", "设立分支机构"⟩
theorem rule_2599469c35d0_13 (e : Evidence) :
    review check_2599469c35d0_13 e = .conflict ↔ conflictFacts check_2599469c35d0_13 e :=
  conflict_iff check_2599469c35d0_13 e
example : tests check_2599469c35d0_13 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第十六条（节选）　出版单位的名称、书号、刊号、版号不得买卖或者以其他形式转让。
直接禁止行为
-/
def check_2599469c35d0_16 : Rule := ⟨.direct, "出版单位的名称、书号、刊号、版号", "", "买卖或者以其他形式转让"⟩
theorem rule_2599469c35d0_16 (e : Evidence) :
    review check_2599469c35d0_16 e = .conflict ↔ conflictFacts check_2599469c35d0_16 e :=
  conflict_iff check_2599469c35d0_16 e
example : tests check_2599469c35d0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十三条（节选）　出版单位不得委托非出版物印刷企业印刷出版物；
直接禁止行为
-/
def check_2599469c35d0_23 : Rule := ⟨.direct, "出版单位", "", "委托非出版物印刷企业印刷出版物"⟩
theorem rule_2599469c35d0_23 (e : Evidence) :
    review check_2599469c35d0_23 e = .conflict ↔ conflictFacts check_2599469c35d0_23 e :=
  conflict_iff check_2599469c35d0_23 e
example : tests check_2599469c35d0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十七条（节选）　印刷、复制单位不得擅自转让或者出租其单位名称、生产经营业务。
擅自行为限制
-/
def check_2599469c35d0_27 : Rule := ⟨.unilateral, "印刷、复制单位", "擅自", "转让或者出租其单位名称、生产经营业务"⟩
theorem rule_2599469c35d0_27 (e : Evidence) :
    review check_2599469c35d0_27 e = .conflict ↔ conflictFacts check_2599469c35d0_27 e :=
  conflict_iff check_2599469c35d0_27 e
example : tests check_2599469c35d0_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第三十条（节选）　发行单位不得搭配、摊派中、小学教辅读物。
直接禁止行为
-/
def check_2599469c35d0_30 : Rule := ⟨.direct, "发行单位", "", "搭配、摊派中、小学教辅读物"⟩
theorem rule_2599469c35d0_30 (e : Evidence) :
    review check_2599469c35d0_30 e = .conflict ↔ conflictFacts check_2599469c35d0_30 e :=
  conflict_iff check_2599469c35d0_30 e
example : tests check_2599469c35d0_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第三十一条（节选）　出版单位未经省新闻出版行政部门批准，不得发行其他出版单位出版的出版物。
须事先取得批准
-/
def check_2599469c35d0_31 : Rule := ⟨.prior .approval, "出版单位未经省新闻出版行政部门批准，", "未经省新闻出版行政部门批准", "发行其他出版单位出版的出版物"⟩
theorem rule_2599469c35d0_31 (e : Evidence) :
    review check_2599469c35d0_31 e = .conflict ↔ conflictFacts check_2599469c35d0_31 e :=
  conflict_iff check_2599469c35d0_31 e
example : tests check_2599469c35d0_31 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第二十一条（节选）　用人单位招用人员不得向应招人员收取或者变相收取费用。
直接禁止行为
-/
def check_1a799242c1e6_21 : Rule := ⟨.direct, "用人单位招用人员", "", "向应招人员收取或者变相收取费用"⟩
theorem rule_1a799242c1e6_21 (e : Evidence) :
    review check_1a799242c1e6_21 e = .conflict ↔ conflictFacts check_1a799242c1e6_21 e :=
  conflict_iff check_1a799242c1e6_21 e
example : tests check_1a799242c1e6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十三条（节选）　医疗机构不得将《医疗机构执业许可证》和医疗机构名称出卖、出租、出借或者以其他形式转让；
直接禁止行为
-/
def check_eb51bd8a8dac_23 : Rule := ⟨.direct, "医疗机构", "", "将《医疗机构执业许可证》和医疗机构名称出卖、出租、出借或者以其他形式转让"⟩
theorem rule_eb51bd8a8dac_23 (e : Evidence) :
    review check_eb51bd8a8dac_23 e = .conflict ↔ conflictFacts check_eb51bd8a8dac_23 e :=
  conflict_iff check_eb51bd8a8dac_23 e
example : tests check_eb51bd8a8dac_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十五条（节选）　医疗机构及其卫生技术人员在执业活动中不得雇佣人员或者使用其他形式诱导患者就医；
直接禁止行为
-/
def check_eb51bd8a8dac_25 : Rule := ⟨.direct, "医疗机构及其卫生技术人员在执业活动中", "", "雇佣人员或者使用其他形式诱导患者就医"⟩
theorem rule_eb51bd8a8dac_25 (e : Evidence) :
    review check_eb51bd8a8dac_25 e = .conflict ↔ conflictFacts check_eb51bd8a8dac_25 e :=
  conflict_iff check_eb51bd8a8dac_25 e
example : tests check_eb51bd8a8dac_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十一条（节选）　不得推诿参保人员就医或者限制参保人员外购药品。
直接禁止行为
-/
def check_eb51bd8a8dac_31 : Rule := ⟨.direct, "", "", "推诿参保人员就医或者限制参保人员外购药品"⟩
theorem rule_eb51bd8a8dac_31 (e : Evidence) :
    review check_eb51bd8a8dac_31 e = .conflict ↔ conflictFacts check_eb51bd8a8dac_31 e :=
  conflict_iff check_eb51bd8a8dac_31 e
example : tests check_eb51bd8a8dac_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十九条（节选）　公民参加县、乡人大代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_dbd3652ddcc7_39 : Rule := ⟨.direct, "公民参加县、乡人大代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_dbd3652ddcc7_39 (e : Evidence) :
    review check_dbd3652ddcc7_39 e = .conflict ↔ conflictFacts check_dbd3652ddcc7_39 e :=
  conflict_iff check_dbd3652ddcc7_39 e
example : tests check_dbd3652ddcc7_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十九条（节选）　代表候选人落选，不得推荐到另一选区再行选举。
直接禁止行为
-/
def check_dbd3652ddcc7_49 : Rule := ⟨.direct, "代表候选人落选，", "", "推荐到另一选区再行选举"⟩
theorem rule_dbd3652ddcc7_49 (e : Evidence) :
    review check_dbd3652ddcc7_49 e = .conflict ↔ conflictFacts check_dbd3652ddcc7_49 e :=
  conflict_iff check_dbd3652ddcc7_49 e
example : tests check_dbd3652ddcc7_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第六条（节选）　人大街道工委组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。
直接禁止行为
-/
def check_e59ace26e153_6 : Rule := ⟨.direct, "人大街道工委组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_e59ace26e153_6 (e : Evidence) :
    review check_e59ace26e153_6 e = .conflict ↔ conflictFacts check_e59ace26e153_6 e :=
  conflict_iff check_e59ace26e153_6 e
example : tests check_e59ace26e153_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十四条（节选）　禁止新建、改建、扩建粘土砖生产企业。
直接禁止行为
-/
def check_224995b3831f_14 : Rule := ⟨.direct, "", "", "新建、改建、扩建粘土砖生产企业"⟩
theorem rule_224995b3831f_14 (e : Evidence) :
    review check_224995b3831f_14 e = .conflict ↔ conflictFacts check_224995b3831f_14 e :=
  conflict_iff check_224995b3831f_14 e
example : tests check_224995b3831f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十七条（节选）　禁止生产、销售、使用有毒有害物质超过国家标准的墙体材料产品。
直接禁止行为
-/
def check_224995b3831f_17 : Rule := ⟨.direct, "", "", "生产、销售、使用有毒有害物质超过国家标准的墙体材料产品"⟩
theorem rule_224995b3831f_17 (e : Evidence) :
    review check_224995b3831f_17 e = .conflict ↔ conflictFacts check_224995b3831f_17 e :=
  conflict_iff check_224995b3831f_17 e
example : tests check_224995b3831f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第十七条（节选）　禁止外国人在本省行政区域内采集或者收购古茶树的籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料。
直接禁止行为
-/
def check_7728ff36266a_17 : Rule := ⟨.direct, "", "", "外国人在本省行政区域内采集或者收购古茶树的籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料"⟩
theorem rule_7728ff36266a_17 (e : Evidence) :
    review check_7728ff36266a_17 e = .conflict ↔ conflictFacts check_7728ff36266a_17 e :=
  conflict_iff check_7728ff36266a_17 e
example : tests check_7728ff36266a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十四条（节选）　被许可的单位、个人不得向合同规定以外的单位或者个人提供注册登记品种的繁殖材料。
直接禁止行为
-/
def check_d5fb545428a6_14 : Rule := ⟨.direct, "被许可的单位、个人", "", "向合同规定以外的单位或者个人提供注册登记品种的繁殖材料"⟩
theorem rule_d5fb545428a6_14 (e : Evidence) :
    review check_d5fb545428a6_14 e = .conflict ↔ conflictFacts check_d5fb545428a6_14 e :=
  conflict_iff check_d5fb545428a6_14 e
example : tests check_d5fb545428a6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第十四条（节选）　禁止任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物。
直接禁止行为
-/
def check_88f520676101_14 : Rule := ⟨.direct, "", "", "任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物"⟩
theorem rule_88f520676101_14 (e : Evidence) :
    review check_88f520676101_14 e = .conflict ↔ conflictFacts check_88f520676101_14 e :=
  conflict_iff check_88f520676101_14 e
example : tests check_88f520676101_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第十六条（节选）　禁止中华人民共和国境外的固体废物进入本省倾倒、堆放、处置。
直接禁止行为
-/
def check_88f520676101_16 : Rule := ⟨.direct, "", "", "中华人民共和国境外的固体废物进入本省倾倒、堆放、处置"⟩
theorem rule_88f520676101_16 (e : Evidence) :
    review check_88f520676101_16 e = .conflict ↔ conflictFacts check_88f520676101_16 e :=
  conflict_iff check_88f520676101_16 e
example : tests check_88f520676101_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五十六条（节选）　禁止将危险废物与旅客在同一运输工具上载运。
直接禁止行为
-/
def check_88f520676101_56 : Rule := ⟨.direct, "", "", "将危险废物与旅客在同一运输工具上载运"⟩
theorem rule_88f520676101_56 (e : Evidence) :
    review check_88f520676101_56 e = .conflict ↔ conflictFacts check_88f520676101_56 e :=
  conflict_iff check_88f520676101_56 e
example : tests check_88f520676101_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第七条（节选）　国土空间规划体系之外不得另设其他空间规划。
直接禁止行为
-/
def check_05f6355fd45e_7 : Rule := ⟨.direct, "国土空间规划体系之外", "", "另设其他空间规划"⟩
theorem rule_05f6355fd45e_7 (e : Evidence) :
    review check_05f6355fd45e_7 e = .conflict ↔ conflictFacts check_05f6355fd45e_7 e :=
  conflict_iff check_05f6355fd45e_7 e
example : tests check_05f6355fd45e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十七条（节选）　工程施工单位、工程监理单位不得承担无勘查许可证、采矿许可证的地热水资源勘查、开采工程项目的施工、监理。
直接禁止行为
-/
def check_edc736bcaab6_17 : Rule := ⟨.direct, "工程施工单位、工程监理单位", "", "承担无勘查许可证、采矿许可证的地热水资源勘查、开采工程项目的施工、监理"⟩
theorem rule_edc736bcaab6_17 (e : Evidence) :
    review check_edc736bcaab6_17 e = .conflict ↔ conflictFacts check_edc736bcaab6_17 e :=
  conflict_iff check_edc736bcaab6_17 e
example : tests check_edc736bcaab6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十一条（节选）　在地质灾害危险区，禁止进行采矿、伐木、开荒、取土、弃土、抽取地下水等可能诱发地质灾害的活动。
直接禁止行为
-/
def check_e38c14fe24de_11 : Rule := ⟨.direct, "在地质灾害危险区，", "", "进行采矿、伐木、开荒、取土、弃土、抽取地下水等可能诱发地质灾害的活动"⟩
theorem rule_e38c14fe24de_11 (e : Evidence) :
    review check_e38c14fe24de_11 e = .conflict ↔ conflictFacts check_e38c14fe24de_11 e :=
  conflict_iff check_e38c14fe24de_11 e
example : tests check_e38c14fe24de_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_7174976d2d29_20 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_7174976d2d29_20 (e : Evidence) :
    review check_7174976d2d29_20 e = .conflict ↔ conflictFacts check_7174976d2d29_20 e :=
  conflict_iff check_7174976d2d29_20 e
example : tests check_7174976d2d29_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十五条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_7174976d2d29_25 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_7174976d2d29_25 (e : Evidence) :
    review check_7174976d2d29_25 e = .conflict ↔ conflictFacts check_7174976d2d29_25 e :=
  conflict_iff check_7174976d2d29_25 e
example : tests check_7174976d2d29_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十八条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_7174976d2d29_38 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_7174976d2d29_38 (e : Evidence) :
    review check_7174976d2d29_38 e = .conflict ↔ conflictFacts check_7174976d2d29_38 e :=
  conflict_iff check_7174976d2d29_38 e
example : tests check_7174976d2d29_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十三条（节选）　失业保险基金不得用于平衡财政收支。
直接禁止行为
-/
def check_5613db692789_13 : Rule := ⟨.direct, "失业保险基金", "", "用于平衡财政收支"⟩
theorem rule_5613db692789_13 (e : Evidence) :
    review check_5613db692789_13 e = .conflict ↔ conflictFacts check_5613db692789_13 e :=
  conflict_iff check_5613db692789_13 e
example : tests check_5613db692789_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第四十六条（节选）　其他为安全生产提供技术、培训和管理等服务的机构、行业协会、社会组织和有关人员，不得出具虚假技术报告或者服务成果、伪造证明材料。
直接禁止行为
-/
def check_2f23ad7f1a9c_46 : Rule := ⟨.direct, "其他为安全生产提供技术、培训和管理等服务的机构、行业协会、社会组织和有关人员，", "", "出具虚假技术报告或者服务成果、伪造证明材料"⟩
theorem rule_2f23ad7f1a9c_46 (e : Evidence) :
    review check_2f23ad7f1a9c_46 e = .conflict ↔ conflictFacts check_2f23ad7f1a9c_46 e :=
  conflict_iff check_2f23ad7f1a9c_46 e
example : tests check_2f23ad7f1a9c_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第十九条（节选）　宗教团体、寺观教堂以外的组织以及个人不得修建大型露天宗教造像。
直接禁止行为
-/
def check_e4e4c62831a2_19 : Rule := ⟨.direct, "宗教团体、寺观教堂以外的组织以及个人", "", "修建大型露天宗教造像"⟩
theorem rule_e4e4c62831a2_19 (e : Evidence) :
    review check_e4e4c62831a2_19 e = .conflict ↔ conflictFacts check_e4e4c62831a2_19 e :=
  conflict_iff check_e4e4c62831a2_19 e
example : tests check_e4e4c62831a2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十三条（节选）　其他组织或者个人不得组织朝觐。
直接禁止行为
-/
def check_e4e4c62831a2_33 : Rule := ⟨.direct, "其他组织或者个人", "", "组织朝觐"⟩
theorem rule_e4e4c62831a2_33 (e : Evidence) :
    review check_e4e4c62831a2_33 e = .conflict ↔ conflictFacts check_e4e4c62831a2_33 e :=
  conflict_iff check_e4e4c62831a2_33 e
example : tests check_e4e4c62831a2_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十四条（节选）　不得危害当地生态环境安全；
直接禁止行为
-/
def check_e4e4c62831a2_34 : Rule := ⟨.direct, "", "", "危害当地生态环境安全"⟩
theorem rule_e4e4c62831a2_34 (e : Evidence) :
    review check_e4e4c62831a2_34 e = .conflict ↔ conflictFacts check_e4e4c62831a2_34 e :=
  conflict_iff check_e4e4c62831a2_34 e
example : tests check_e4e4c62831a2_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十八条（节选）　禁止利用宗教从事违法的生产经营活动或者干涉正常的生产经营行为。
直接禁止行为
-/
def check_e4e4c62831a2_38 : Rule := ⟨.direct, "", "", "利用宗教从事违法的生产经营活动或者干涉正常的生产经营行为"⟩
theorem rule_e4e4c62831a2_38 (e : Evidence) :
    review check_e4e4c62831a2_38 e = .conflict ↔ conflictFacts check_e4e4c62831a2_38 e :=
  conflict_iff check_e4e4c62831a2_38 e
example : tests check_e4e4c62831a2_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十八条（节选）　学校的校舍、场地不得擅自转让、出租或者变更为非教育教学用途。
擅自行为限制
-/
def check_e8176409a317_18 : Rule := ⟨.unilateral, "学校的校舍、场地", "擅自", "转让、出租或者变更为非教育教学用途"⟩
theorem rule_e8176409a317_18 (e : Evidence) :
    review check_e8176409a317_18 e = .conflict ↔ conflictFacts check_e8176409a317_18 e :=
  conflict_iff check_e8176409a317_18 e
example : tests check_e8176409a317_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二十八条（节选）　教师职工编制不得长期空缺。
直接禁止行为
-/
def check_e8176409a317_28 : Rule := ⟨.direct, "教师职工编制", "", "长期空缺"⟩
theorem rule_e8176409a317_28 (e : Evidence) :
    review check_e8176409a317_28 e = .conflict ↔ conflictFacts check_e8176409a317_28 e :=
  conflict_iff check_e8176409a317_28 e
example : tests check_e8176409a317_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十六条（节选）　不得接受企业事业单位、组织、社会团体或者个人出资赞助。
直接禁止行为
-/
def check_45c62a798ac7_46 : Rule := ⟨.direct, "", "", "接受企业事业单位、组织、社会团体或者个人出资赞助"⟩
theorem rule_45c62a798ac7_46 (e : Evidence) :
    review check_45c62a798ac7_46 e = .conflict ↔ conflictFacts check_45c62a798ac7_46 e :=
  conflict_iff check_45c62a798ac7_46 e
example : tests check_45c62a798ac7_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十条（节选）　国家机关、社会团体和企业事业单位、行业组织在科研项目申报、派出留学、继续教育和职业技能培训等方面，不得对妇女有歧视性限制。
直接禁止行为
-/
def check_8db231baf677_20 : Rule := ⟨.direct, "国家机关、社会团体和企业事业单位、行业组织在科研项目申报、派出留学、继续教育和职业技能培训等方面，", "", "对妇女有歧视性限制"⟩
theorem rule_8db231baf677_20 (e : Evidence) :
    review check_8db231baf677_20 e = .conflict ↔ conflictFacts check_8db231baf677_20 e :=
  conflict_iff check_8db231baf677_20 e
example : tests check_8db231baf677_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十条（节选）　妇女对家庭共有财产依法享有与男子同等的占有、使用、收益和处分的权利，不得以妇女劳动收入少、无劳动收入或者其他理由而加以限制或剥夺。
直接禁止行为
-/
def check_8db231baf677_30 : Rule := ⟨.direct, "妇女对家庭共有财产依法享有与男子同等的占有、使用、收益和处分的权利，", "", "以妇女劳动收入少、无劳动收入或者其他理由而加以限制或剥夺"⟩
theorem rule_8db231baf677_30 (e : Evidence) :
    review check_8db231baf677_30 e = .conflict ↔ conflictFacts check_8db231baf677_30 e :=
  conflict_iff check_8db231baf677_30 e
example : tests check_8db231baf677_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十七条（节选）　禁止以含有淫秽色情内容或者性要求的语言、文字、图片（像）、电子信息、肢体行为等方式对妇女实施性骚扰。
直接禁止行为
-/
def check_8db231baf677_37 : Rule := ⟨.direct, "", "", "以含有淫秽色情内容或者性要求的语言、文字、图片（像）、电子信息、肢体行为等方式对妇女实施性骚扰"⟩
theorem rule_8db231baf677_37 (e : Evidence) :
    review check_8db231baf677_37 e = .conflict ↔ conflictFacts check_8db231baf677_37 e :=
  conflict_iff check_8db231baf677_37 e
example : tests check_8db231baf677_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十九条（节选）　禁止组织、强迫、引诱、雇用、容留、介绍妇女从事卖淫或者淫秽表演、色情陪侍等活动。
直接禁止行为
-/
def check_8db231baf677_39 : Rule := ⟨.direct, "", "", "组织、强迫、引诱、雇用、容留、介绍妇女从事卖淫或者淫秽表演、色情陪侍等活动"⟩
theorem rule_8db231baf677_39 (e : Evidence) :
    review check_8db231baf677_39 e = .conflict ↔ conflictFacts check_8db231baf677_39 e :=
  conflict_iff check_8db231baf677_39 e
example : tests check_8db231baf677_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十条（节选）　禁止早婚、包办婚姻、买卖婚姻和借婚姻索取财物。
直接禁止行为
-/
def check_8db231baf677_40 : Rule := ⟨.direct, "", "", "早婚、包办婚姻、买卖婚姻和借婚姻索取财物"⟩
theorem rule_8db231baf677_40 (e : Evidence) :
    review check_8db231baf677_40 e = .conflict ↔ conflictFacts check_8db231baf677_40 e :=
  conflict_iff check_8db231baf677_40 e
example : tests check_8db231baf677_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十一条（节选）　禁止对妇女实施家庭暴力。
直接禁止行为
-/
def check_8db231baf677_41 : Rule := ⟨.direct, "", "", "对妇女实施家庭暴力"⟩
theorem rule_8db231baf677_41 (e : Evidence) :
    review check_8db231baf677_41 e = .conflict ↔ conflictFacts check_8db231baf677_41 e :=
  conflict_iff check_8db231baf677_41 e
example : tests check_8db231baf677_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十一条（节选）　侨汇受国家法律保护，任何组织或者个人不得侵占、冒领、克扣、摊派、滞付、非法冻结和没收。
直接禁止行为
-/
def check_e50a3e8d0d6a_21 : Rule := ⟨.direct, "侨汇受国家法律保护，任何组织或者个人", "", "侵占、冒领、克扣、摊派、滞付、非法冻结和没收"⟩
theorem rule_e50a3e8d0d6a_21 (e : Evidence) :
    review check_e50a3e8d0d6a_21 e = .conflict ↔ conflictFacts check_e50a3e8d0d6a_21 e :=
  conflict_iff check_e50a3e8d0d6a_21 e
example : tests check_e50a3e8d0d6a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十一条（节选）　任何部门、单位或者个人不得以任何理由克扣、挪用和拖欠教师的工资及按有关规定享受的津贴、补贴。
直接禁止行为
-/
def check_de55a09ceed6_11 : Rule := ⟨.direct, "任何部门、单位或者个人", "", "以任何理由克扣、挪用和拖欠教师的工资及按有关规定享受的津贴、补贴"⟩
theorem rule_de55a09ceed6_11 (e : Evidence) :
    review check_de55a09ceed6_11 e = .conflict ↔ conflictFacts check_de55a09ceed6_11 e :=
  conflict_iff check_de55a09ceed6_11 e
example : tests check_de55a09ceed6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第九条（节选）　禁止在二十五度以上陡坡地新开垦耕地种植农作物。
直接禁止行为
-/
def check_0ce113956418_9 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地新开垦耕地种植农作物"⟩
theorem rule_0ce113956418_9 (e : Evidence) :
    review check_0ce113956418_9 e = .conflict ↔ conflictFacts check_0ce113956418_9 e :=
  conflict_iff check_0ce113956418_9 e
example : tests check_0ce113956418_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十条（节选）　禁止任何单位和个人在崩塌滑坡危险区和泥石流易发区及其他容易造成水土流失危害的地区开荒、挖砂、采石、取土。
直接禁止行为
-/
def check_0ce113956418_10 : Rule := ⟨.direct, "", "", "任何单位和个人在崩塌滑坡危险区和泥石流易发区及其他容易造成水土流失危害的地区开荒、挖砂、采石、取土"⟩
theorem rule_0ce113956418_10 (e : Evidence) :
    review check_0ce113956418_10 e = .conflict ↔ conflictFacts check_0ce113956418_10 e :=
  conflict_iff check_0ce113956418_10 e
example : tests check_0ce113956418_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十三条（节选）　在水工程保护范围内，禁止从事影响水工程运行和危害水工程安全的挖砂、采石、修坟、建筑、砍伐林木等活动。
直接禁止行为
-/
def check_69744c08ff10_23 : Rule := ⟨.direct, "在水工程保护范围内，", "", "从事影响水工程运行和危害水工程安全的挖砂、采石、修坟、建筑、砍伐林木等活动"⟩
theorem rule_69744c08ff10_23 (e : Evidence) :
    review check_69744c08ff10_23 e = .conflict ↔ conflictFacts check_69744c08ff10_23 e :=
  conflict_iff check_69744c08ff10_23 e
example : tests check_69744c08ff10_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十条（节选）　家庭教育指导机构开展家庭教育指导服务活动，不得组织或者变相组织营利性教育培训。
直接禁止行为
-/
def check_d0a85bb772f3_20 : Rule := ⟨.direct, "家庭教育指导机构开展家庭教育指导服务活动，", "", "组织或者变相组织营利性教育培训"⟩
theorem rule_d0a85bb772f3_20 (e : Evidence) :
    review check_d0a85bb772f3_20 e = .conflict ↔ conflictFacts check_d0a85bb772f3_20 e :=
  conflict_iff check_d0a85bb772f3_20 e
example : tests check_d0a85bb772f3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十条（节选）　广播电台、电视台使用的频率、频道不得转让和出租。
直接禁止行为
-/
def check_729dd2e81900_10 : Rule := ⟨.direct, "广播电台、电视台使用的频率、频道", "", "转让和出租"⟩
theorem rule_729dd2e81900_10 (e : Evidence) :
    review check_729dd2e81900_10 e = .conflict ↔ conflictFacts check_729dd2e81900_10 e :=
  conflict_iff check_729dd2e81900_10 e
example : tests check_729dd2e81900_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十一条（节选）　专业广播频率、电视频道不得擅自向综合性广播频率、电视频道转变。
擅自行为限制
-/
def check_729dd2e81900_11 : Rule := ⟨.unilateral, "专业广播频率、电视频道", "擅自", "向综合性广播频率、电视频道转变"⟩
theorem rule_729dd2e81900_11 (e : Evidence) :
    review check_729dd2e81900_11 e = .conflict ↔ conflictFacts check_729dd2e81900_11 e :=
  conflict_iff check_729dd2e81900_11 e
example : tests check_729dd2e81900_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十八条（节选）　电视台及使用闭路电视系统的单位购买、播放影视节目，不得违反国家法律、法规的有关规定。
直接禁止行为
-/
def check_729dd2e81900_18 : Rule := ⟨.direct, "电视台及使用闭路电视系统的单位购买、播放影视节目，", "", "违反国家法律、法规的有关规定"⟩
theorem rule_729dd2e81900_18 (e : Evidence) :
    review check_729dd2e81900_18 e = .conflict ↔ conflictFacts check_729dd2e81900_18 e :=
  conflict_iff check_729dd2e81900_18 e
example : tests check_729dd2e81900_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第四条（节选）　禁止分割、封锁和垄断建筑市场等不正当竞争行为。
直接禁止行为
-/
def check_5ef6de54a6c4_4 : Rule := ⟨.direct, "", "", "分割、封锁和垄断建筑市场等不正当竞争行为"⟩
theorem rule_5ef6de54a6c4_4 (e : Evidence) :
    review check_5ef6de54a6c4_4 e = .conflict ↔ conflictFacts check_5ef6de54a6c4_4 e :=
  conflict_iff check_5ef6de54a6c4_4 e
example : tests check_5ef6de54a6c4_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第八条（节选）　禁止无证从事建筑经营活动。
直接禁止行为
-/
def check_5ef6de54a6c4_8 : Rule := ⟨.direct, "", "", "无证从事建筑经营活动"⟩
theorem rule_5ef6de54a6c4_8 (e : Evidence) :
    review check_5ef6de54a6c4_8 e = .conflict ↔ conflictFacts check_5ef6de54a6c4_8 e :=
  conflict_iff check_5ef6de54a6c4_8 e
example : tests check_5ef6de54a6c4_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十条（节选）　任何地区、部门和单位都不得以任何理由垄断承包本地区、本行业建设工程。
直接禁止行为
-/
def check_5ef6de54a6c4_20 : Rule := ⟨.direct, "任何地区、部门和单位都", "", "以任何理由垄断承包本地区、本行业建设工程"⟩
theorem rule_5ef6de54a6c4_20 (e : Evidence) :
    review check_5ef6de54a6c4_20 e = .conflict ↔ conflictFacts check_5ef6de54a6c4_20 e :=
  conflict_iff check_5ef6de54a6c4_20 e
example : tests check_5ef6de54a6c4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十二条（节选）　禁止在工程建设中篡改设计、弄虚作假、偷工减料。
直接禁止行为
-/
def check_5ef6de54a6c4_32 : Rule := ⟨.direct, "", "", "在工程建设中篡改设计、弄虚作假、偷工减料"⟩
theorem rule_5ef6de54a6c4_32 (e : Evidence) :
    review check_5ef6de54a6c4_32 e = .conflict ↔ conflictFacts check_5ef6de54a6c4_32 e :=
  conflict_iff check_5ef6de54a6c4_32 e
example : tests check_5ef6de54a6c4_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十条（节选）　经济补偿费用不得从中标单位的设计费中支出。
直接禁止行为
-/
def check_15849bb47fa9_20 : Rule := ⟨.direct, "经济补偿费用", "", "从中标单位的设计费中支出"⟩
theorem rule_15849bb47fa9_20 (e : Evidence) :
    review check_15849bb47fa9_20 e = .conflict ↔ conflictFacts check_15849bb47fa9_20 e :=
  conflict_iff check_15849bb47fa9_20 e
example : tests check_15849bb47fa9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第四条（节选）　也不得以任何理由垄断或者强行承接工程。
直接禁止行为
-/
def check_573adf6dec53_4 : Rule := ⟨.direct, "也", "", "以任何理由垄断或者强行承接工程"⟩
theorem rule_573adf6dec53_4 (e : Evidence) :
    review check_573adf6dec53_4 e = .conflict ↔ conflictFacts check_573adf6dec53_4 e :=
  conflict_iff check_573adf6dec53_4 e
example : tests check_573adf6dec53_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十五条（节选）　投标单位在投标截止以后，不得更改投标书的内容。
直接禁止行为
-/
def check_573adf6dec53_15 : Rule := ⟨.direct, "投标单位在投标截止以后，", "", "更改投标书的内容"⟩
theorem rule_573adf6dec53_15 (e : Evidence) :
    review check_573adf6dec53_15 e = .conflict ↔ conflictFacts check_573adf6dec53_15 e :=
  conflict_iff check_573adf6dec53_15 e
example : tests check_573adf6dec53_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十九条（节选）　勘察、设计单位不得指定建筑材料、建筑构配件和设备生产厂家和供应商。
直接禁止行为
-/
def check_4b13c7f8c6f2_19 : Rule := ⟨.direct, "勘察、设计单位", "", "指定建筑材料、建筑构配件和设备生产厂家和供应商"⟩
theorem rule_4b13c7f8c6f2_19 (e : Evidence) :
    review check_4b13c7f8c6f2_19 e = .conflict ↔ conflictFacts check_4b13c7f8c6f2_19 e :=
  conflict_iff check_4b13c7f8c6f2_19 e
example : tests check_4b13c7f8c6f2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十二条（节选）　监理人员不得与受监理工程的施工、设备制造和材料供应单位有经营关系或者其他利害关系。
直接禁止行为
-/
def check_4b13c7f8c6f2_32 : Rule := ⟨.direct, "监理人员", "", "与受监理工程的施工、设备制造和材料供应单位有经营关系或者其他利害关系"⟩
theorem rule_4b13c7f8c6f2_32 (e : Evidence) :
    review check_4b13c7f8c6f2_32 e = .conflict ↔ conflictFacts check_4b13c7f8c6f2_32 e :=
  conflict_iff check_4b13c7f8c6f2_32 e
example : tests check_4b13c7f8c6f2_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十九条（节选）　建设工程监理单位不得编制虚假的监理报告。
直接禁止行为
-/
def check_1822cd00a144_19 : Rule := ⟨.direct, "建设工程监理单位", "", "编制虚假的监理报告"⟩
theorem rule_1822cd00a144_19 (e : Evidence) :
    review check_1822cd00a144_19 e = .conflict ↔ conflictFacts check_1822cd00a144_19 e :=
  conflict_iff check_1822cd00a144_19 e
example : tests check_1822cd00a144_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第十二条（节选）　慈善组织的发起人、主要捐赠人以及管理人员，不得利用其关联关系损害慈善组织、受益人的利益和社会公共利益。
直接禁止行为
-/
def check_df51939f6279_12 : Rule := ⟨.direct, "慈善组织的发起人、主要捐赠人以及管理人员，", "", "利用其关联关系损害慈善组织、受益人的利益和社会公共利益"⟩
theorem rule_df51939f6279_12 (e : Evidence) :
    review check_df51939f6279_12 e = .conflict ↔ conflictFacts check_df51939f6279_12 e :=
  conflict_iff check_df51939f6279_12 e
example : tests check_df51939f6279_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第十七条（节选）　慈善组织不得指定或者变相指定慈善组织管理人员的利害关系人作为受益人。
直接禁止行为
-/
def check_df51939f6279_17 : Rule := ⟨.direct, "慈善组织", "", "指定或者变相指定慈善组织管理人员的利害关系人作为受益人"⟩
theorem rule_df51939f6279_17 (e : Evidence) :
    review check_df51939f6279_17 e = .conflict ↔ conflictFacts check_df51939f6279_17 e :=
  conflict_iff check_df51939f6279_17 e
example : tests check_df51939f6279_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十条（节选）　禁止抢水、偷水和侵占、破坏、污染抗旱水源。
直接禁止行为
-/
def check_a6530fa5b52f_30 : Rule := ⟨.direct, "", "", "抢水、偷水和侵占、破坏、污染抗旱水源"⟩
theorem rule_a6530fa5b52f_30 (e : Evidence) :
    review check_a6530fa5b52f_30 e = .conflict ↔ conflictFacts check_a6530fa5b52f_30 e :=
  conflict_iff check_a6530fa5b52f_30 e
example : tests check_a6530fa5b52f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十八条（节选）　禁止在抚仙湖沿湖面山开山采石、挖砂取土、兴建陵园墓地、连片房地产开发。
直接禁止行为
-/
def check_825220ef7a38_28 : Rule := ⟨.direct, "", "", "在抚仙湖沿湖面山开山采石、挖砂取土、兴建陵园墓地、连片房地产开发"⟩
theorem rule_825220ef7a38_28 (e : Evidence) :
    review check_825220ef7a38_28 e = .conflict ↔ conflictFacts check_825220ef7a38_28 e :=
  conflict_iff check_825220ef7a38_28 e
example : tests check_825220ef7a38_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十四条（节选）　捕捞许可证和渔船牌照不得涂改、买卖、出租、转让或者转借。
直接禁止行为
-/
def check_825220ef7a38_44 : Rule := ⟨.direct, "捕捞许可证和渔船牌照", "", "涂改、买卖、出租、转让或者转借"⟩
theorem rule_825220ef7a38_44 (e : Evidence) :
    review check_825220ef7a38_44 e = .conflict ↔ conflictFacts check_825220ef7a38_44 e :=
  conflict_iff check_825220ef7a38_44 e
example : tests check_825220ef7a38_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十二条（节选）　禁止采取抽签、摇号等方式进行资格审查。
直接禁止行为
-/
def check_9f542fa7761f_12 : Rule := ⟨.direct, "", "", "采取抽签、摇号等方式进行资格审查"⟩
theorem rule_9f542fa7761f_12 (e : Evidence) :
    review check_9f542fa7761f_12 e = .conflict ↔ conflictFacts check_9f542fa7761f_12 e :=
  conflict_iff check_9f542fa7761f_12 e
example : tests check_9f542fa7761f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十四条（节选）　招标代理机构由招标人确定，任何单位和个人不得以任何方式为招标人指定招标代理机构。
直接禁止行为
-/
def check_9f542fa7761f_14 : Rule := ⟨.direct, "招标代理机构由招标人确定，任何单位和个人", "", "以任何方式为招标人指定招标代理机构"⟩
theorem rule_9f542fa7761f_14 (e : Evidence) :
    review check_9f542fa7761f_14 e = .conflict ↔ conflictFacts check_9f542fa7761f_14 e :=
  conflict_iff check_9f542fa7761f_14 e
example : tests check_9f542fa7761f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十六条（节选）　招标人不得对潜在投标人提出与招标工程实际要求不符的或者过高的资质等级要求。
直接禁止行为
-/
def check_9f542fa7761f_16 : Rule := ⟨.direct, "招标人", "", "对潜在投标人提出与招标工程实际要求不符的或者过高的资质等级要求"⟩
theorem rule_9f542fa7761f_16 (e : Evidence) :
    review check_9f542fa7761f_16 e = .conflict ↔ conflictFacts check_9f542fa7761f_16 e :=
  conflict_iff check_9f542fa7761f_16 e
example : tests check_9f542fa7761f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十九条（节选）　A级旅游景区管理机构和经营者不得拒绝随团导游的讲解服务。
直接禁止行为
-/
def check_2b4b74dd4243_29 : Rule := ⟨.direct, "A级旅游景区管理机构和经营者", "", "拒绝随团导游的讲解服务"⟩
theorem rule_2b4b74dd4243_29 (e : Evidence) :
    review check_2b4b74dd4243_29 e = .conflict ↔ conflictFacts check_2b4b74dd4243_29 e :=
  conflict_iff check_2b4b74dd4243_29 e
example : tests check_2b4b74dd4243_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十七条（节选）　旅游经营者及其从业人员不得纠缠、胁迫旅游者购买旅游商品和服务；
直接禁止行为
-/
def check_2b4b74dd4243_37 : Rule := ⟨.direct, "旅游经营者及其从业人员", "", "纠缠、胁迫旅游者购买旅游商品和服务"⟩
theorem rule_2b4b74dd4243_37 (e : Evidence) :
    review check_2b4b74dd4243_37 e = .conflict ↔ conflictFacts check_2b4b74dd4243_37 e :=
  conflict_iff check_2b4b74dd4243_37 e
example : tests check_2b4b74dd4243_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十五条（节选）　禁止对微功率（短距离）设备加装射频功率放大器和外接天线或者改用其他发射天线。
直接禁止行为
-/
def check_7de1530649c5_25 : Rule := ⟨.direct, "", "", "对微功率（短距离）设备加装射频功率放大器和外接天线或者改用其他发射天线"⟩
theorem rule_7de1530649c5_25 (e : Evidence) :
    review check_7de1530649c5_25 e = .conflict ↔ conflictFacts check_7de1530649c5_25 e :=
  conflict_iff check_7de1530649c5_25 e
example : tests check_7de1530649c5_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十二条（节选）　禁止对航空通信和水上通信等涉及公共安全的无线电频率造成有害干扰。
直接禁止行为
-/
def check_7de1530649c5_32 : Rule := ⟨.direct, "", "", "对航空通信和水上通信等涉及公共安全的无线电频率造成有害干扰"⟩
theorem rule_7de1530649c5_32 (e : Evidence) :
    review check_7de1530649c5_32 e = .conflict ↔ conflictFacts check_7de1530649c5_32 e :=
  conflict_iff check_7de1530649c5_32 e
example : tests check_7de1530649c5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第十九条（节选）　禁止在生态保护核心区开展与星云湖保护无关的建设活动。
直接禁止行为
-/
def check_ca9129c41251_19 : Rule := ⟨.direct, "", "", "在生态保护核心区开展与星云湖保护无关的建设活动"⟩
theorem rule_ca9129c41251_19 (e : Evidence) :
    review check_ca9129c41251_19 e = .conflict ↔ conflictFacts check_ca9129c41251_19 e :=
  conflict_iff check_ca9129c41251_19 e
example : tests check_ca9129c41251_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十三条（节选）　星云湖面山区域禁止连片房地产开发；
直接禁止行为
-/
def check_ca9129c41251_23 : Rule := ⟨.direct, "星云湖面山区域", "", "连片房地产开发"⟩
theorem rule_ca9129c41251_23 (e : Evidence) :
    review check_ca9129c41251_23 e = .conflict ↔ conflictFacts check_ca9129c41251_23 e :=
  conflict_iff check_ca9129c41251_23 e
example : tests check_ca9129c41251_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十五条（节选）　禁止在禁渔区、禁渔期进行捕捞或者销售非法捕捞的渔获物。
直接禁止行为
-/
def check_ca9129c41251_45 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞或者销售非法捕捞的渔获物"⟩
theorem rule_ca9129c41251_45 (e : Evidence) :
    review check_ca9129c41251_45 e = .conflict ↔ conflictFacts check_ca9129c41251_45 e :=
  conflict_iff check_ca9129c41251_45 e
example : tests check_ca9129c41251_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十八条（节选）　保护区内严禁开设与保护区保护目标不一致的参观、旅游项目。
直接禁止行为
-/
def check_073a43434952_18 : Rule := ⟨.direct, "保护区内", "", "开设与保护区保护目标不一致的参观、旅游项目"⟩
theorem rule_073a43434952_18 (e : Evidence) :
    review check_073a43434952_18 e = .conflict ↔ conflictFacts check_073a43434952_18 e :=
  conflict_iff check_073a43434952_18 e
example : tests check_073a43434952_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十六条（节选）　禁止在树木、建筑物、构筑物及其他设施上刻画涂写、张贴宣传品或者标语；
直接禁止行为
-/
def check_1b5e79f708cb_26 : Rule := ⟨.direct, "", "", "在树木、建筑物、构筑物及其他设施上刻画涂写、张贴宣传品或者标语"⟩
theorem rule_1b5e79f708cb_26 (e : Evidence) :
    review check_1b5e79f708cb_26 e = .conflict ↔ conflictFacts check_1b5e79f708cb_26 e :=
  conflict_iff check_1b5e79f708cb_26 e
example : tests check_1b5e79f708cb_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十三条（节选）　禁止任何单位和个人占用、损毁城市环境卫生设施。
直接禁止行为
-/
def check_1b5e79f708cb_33 : Rule := ⟨.direct, "", "", "任何单位和个人占用、损毁城市环境卫生设施"⟩
theorem rule_1b5e79f708cb_33 (e : Evidence) :
    review check_1b5e79f708cb_33 e = .conflict ↔ conflictFacts check_1b5e79f708cb_33 e :=
  conflict_iff check_1b5e79f708cb_33 e
example : tests check_1b5e79f708cb_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十四条（节选）　禁止在城市道路、居住区的公共区域搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品、游丧等行为。
直接禁止行为
-/
def check_1b5e79f708cb_34 : Rule := ⟨.direct, "", "", "在城市道路、居住区的公共区域搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品、游丧等行为"⟩
theorem rule_1b5e79f708cb_34 (e : Evidence) :
    review check_1b5e79f708cb_34 e = .conflict ↔ conflictFacts check_1b5e79f708cb_34 e :=
  conflict_iff check_1b5e79f708cb_34 e
example : tests check_1b5e79f708cb_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十八条（节选）　禁止擅自砍伐、损坏城市绿化树木。
擅自行为限制
-/
def check_1b5e79f708cb_38 : Rule := ⟨.unilateral, "", "擅自", "砍伐、损坏城市绿化树木"⟩
theorem rule_1b5e79f708cb_38 (e : Evidence) :
    review check_1b5e79f708cb_38 e = .conflict ↔ conflictFacts check_1b5e79f708cb_38 e :=
  conflict_iff check_1b5e79f708cb_38 e
example : tests check_1b5e79f708cb_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第三条（节选）　禁止任何单位和个人以任何方式窃电。
直接禁止行为
-/
def check_14a00067ac08_3 : Rule := ⟨.direct, "", "", "任何单位和个人以任何方式窃电"⟩
theorem rule_14a00067ac08_3 (e : Evidence) :
    review check_14a00067ac08_3 e = .conflict ↔ conflictFacts check_14a00067ac08_3 e :=
  conflict_iff check_14a00067ac08_3 e
example : tests check_14a00067ac08_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十三条（节选）　禁止任何单位和个人聚众哄抢林木。
直接禁止行为
-/
def check_92400f06f3dc_23 : Rule := ⟨.direct, "", "", "任何单位和个人聚众哄抢林木"⟩
theorem rule_92400f06f3dc_23 (e : Evidence) :
    review check_92400f06f3dc_23 e = .conflict ↔ conflictFacts check_92400f06f3dc_23 e :=
  conflict_iff check_92400f06f3dc_23 e
example : tests check_92400f06f3dc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十条（节选）　禁止任何单位和个人收购、储运、中转没有林木采伐许可证或者没有其他合法来源证明的木材。
直接禁止行为
-/
def check_92400f06f3dc_30 : Rule := ⟨.direct, "", "", "任何单位和个人收购、储运、中转没有林木采伐许可证或者没有其他合法来源证明的木材"⟩
theorem rule_92400f06f3dc_30 (e : Evidence) :
    review check_92400f06f3dc_30 e = .conflict ↔ conflictFacts check_92400f06f3dc_30 e :=
  conflict_iff check_92400f06f3dc_30 e
example : tests check_92400f06f3dc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十七条（节选）　墓地的使用权不得自行转让。
直接禁止行为
-/
def check_4491ad461c80_17 : Rule := ⟨.direct, "墓地的使用权", "", "自行转让"⟩
theorem rule_4491ad461c80_17 (e : Evidence) :
    review check_4491ad461c80_17 e = .conflict ↔ conflictFacts check_4491ad461c80_17 e :=
  conflict_iff check_4491ad461c80_17 e
example : tests check_4491ad461c80_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十八条（节选）　禁止在公墓外修建活人墓。
直接禁止行为
-/
def check_4491ad461c80_18 : Rule := ⟨.direct, "", "", "在公墓外修建活人墓"⟩
theorem rule_4491ad461c80_18 (e : Evidence) :
    review check_4491ad461c80_18 e = .conflict ↔ conflictFacts check_4491ad461c80_18 e :=
  conflict_iff check_4491ad461c80_18 e
example : tests check_4491ad461c80_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十三条（节选）　禁止在火化区制造、销售棺材。
直接禁止行为
-/
def check_4491ad461c80_23 : Rule := ⟨.direct, "", "", "在火化区制造、销售棺材"⟩
theorem rule_4491ad461c80_23 (e : Evidence) :
    review check_4491ad461c80_23 e = .conflict ↔ conflictFacts check_4491ad461c80_23 e :=
  conflict_iff check_4491ad461c80_23 e
example : tests check_4491ad461c80_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十五条（节选）　不得错化遗体或者丢失遗体、骨灰。
直接禁止行为
-/
def check_4491ad461c80_25 : Rule := ⟨.direct, "", "", "错化遗体或者丢失遗体、骨灰"⟩
theorem rule_4491ad461c80_25 (e : Evidence) :
    review check_4491ad461c80_25 e = .conflict ↔ conflictFacts check_4491ad461c80_25 e :=
  conflict_iff check_4491ad461c80_25 e
example : tests check_4491ad461c80_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第十四条（节选）　禁止溺、弃、残害女婴；
直接禁止行为
-/
def check_edad8907ec2f_14 : Rule := ⟨.direct, "", "", "溺、弃、残害女婴"⟩
theorem rule_edad8907ec2f_14 (e : Evidence) :
    review check_edad8907ec2f_14 e = .conflict ↔ conflictFacts check_edad8907ec2f_14 e :=
  conflict_iff check_edad8907ec2f_14 e
example : tests check_edad8907ec2f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第九条（节选）　民办学校的名称不得侵犯他人的合法权益。
直接禁止行为
-/
def check_3235798723b2_9 : Rule := ⟨.direct, "民办学校的名称", "", "侵犯他人的合法权益"⟩
theorem rule_3235798723b2_9 (e : Evidence) :
    review check_3235798723b2_9 e = .conflict ↔ conflictFacts check_3235798723b2_9 e :=
  conflict_iff check_3235798723b2_9 e
example : tests check_3235798723b2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十六条（节选）　机场围界外3公里范围内禁止放养、放飞鸟（鸽）类动物。
直接禁止行为
-/
def check_bbc689f75d0d_16 : Rule := ⟨.direct, "机场围界外3公里范围内", "", "放养、放飞鸟（鸽）类动物"⟩
theorem rule_bbc689f75d0d_16 (e : Evidence) :
    review check_bbc689f75d0d_16 e = .conflict ↔ conflictFacts check_bbc689f75d0d_16 e :=
  conflict_iff check_bbc689f75d0d_16 e
example : tests check_bbc689f75d0d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十五条（节选）　禁止对航空通信的无线电频率造成干扰。
直接禁止行为
-/
def check_bbc689f75d0d_25 : Rule := ⟨.direct, "", "", "对航空通信的无线电频率造成干扰"⟩
theorem rule_bbc689f75d0d_25 (e : Evidence) :
    review check_bbc689f75d0d_25 e = .conflict ↔ conflictFacts check_bbc689f75d0d_25 e :=
  conflict_iff check_bbc689f75d0d_25 e
example : tests check_bbc689f75d0d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十二条（节选）　禁止在气象探测环境保护范围内进行对气象探测有不利影响的工程建设或者其他活动。
直接禁止行为
-/
def check_c062fce615cc_12 : Rule := ⟨.direct, "", "", "在气象探测环境保护范围内进行对气象探测有不利影响的工程建设或者其他活动"⟩
theorem rule_c062fce615cc_12 (e : Evidence) :
    review check_c062fce615cc_12 e = .conflict ↔ conflictFacts check_c062fce615cc_12 e :=
  conflict_iff check_c062fce615cc_12 e
example : tests check_c062fce615cc_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十三条（节选）　其他组织或者个人不得向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_c062fce615cc_13 : Rule := ⟨.direct, "其他组织或者个人", "", "向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_c062fce615cc_13 (e : Evidence) :
    review check_c062fce615cc_13 e = .conflict ↔ conflictFacts check_c062fce615cc_13 e :=
  conflict_iff check_c062fce615cc_13 e
example : tests check_c062fce615cc_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十九条（节选）　禁止无资质或者超越资质等级从事雷电防护装置检测活动。
直接禁止行为
-/
def check_c062fce615cc_29 : Rule := ⟨.direct, "", "", "无资质或者超越资质等级从事雷电防护装置检测活动"⟩
theorem rule_c062fce615cc_29 (e : Evidence) :
    review check_c062fce615cc_29 e = .conflict ↔ conflictFacts check_c062fce615cc_29 e :=
  conflict_iff check_c062fce615cc_29 e
example : tests check_c062fce615cc_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第三十条（节选）　从事防雷装置检测和防雷工程的设计审核、竣工验收的单位，不得从事防雷工程的专业设计或者施工。
直接禁止行为
-/
def check_c062fce615cc_30 : Rule := ⟨.direct, "从事防雷装置检测和防雷工程的设计审核、竣工验收的单位，", "", "从事防雷工程的专业设计或者施工"⟩
theorem rule_c062fce615cc_30 (e : Evidence) :
    review check_c062fce615cc_30 e = .conflict ↔ conflictFacts check_c062fce615cc_30 e :=
  conflict_iff check_c062fce615cc_30 e
example : tests check_c062fce615cc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第二十条（节选）　取得雷电防护装置检测资质证的单位不得超越资质等级从事雷电防护装置检测活动。
直接禁止行为
-/
def check_f9edccf1ee61_20 : Rule := ⟨.direct, "取得雷电防护装置检测资质证的单位", "", "超越资质等级从事雷电防护装置检测活动"⟩
theorem rule_f9edccf1ee61_20 (e : Evidence) :
    review check_f9edccf1ee61_20 e = .conflict ↔ conflictFacts check_f9edccf1ee61_20 e :=
  conflict_iff check_f9edccf1ee61_20 e
example : tests check_f9edccf1ee61_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十一条（节选）　生产建设单位及其委托的技术服务单位对其提供的水土保持方案、监理、监测、设施评估等成果负责，不得伪造数据或者提供虚假报告。
直接禁止行为
-/
def check_abd02babb14d_21 : Rule := ⟨.direct, "生产建设单位及其委托的技术服务单位对其提供的水土保持方案、监理、监测、设施评估等成果负责，", "", "伪造数据或者提供虚假报告"⟩
theorem rule_abd02babb14d_21 (e : Evidence) :
    review check_abd02babb14d_21 e = .conflict ↔ conflictFacts check_abd02babb14d_21 e :=
  conflict_iff check_abd02babb14d_21 e
example : tests check_abd02babb14d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十九条（节选）　禁止在水文监测环境保护范围内从事网箱养殖、圈养家禽的活动。
直接禁止行为
-/
def check_233b9ca539c8_19 : Rule := ⟨.direct, "", "", "在水文监测环境保护范围内从事网箱养殖、圈养家禽的活动"⟩
theorem rule_233b9ca539c8_19 (e : Evidence) :
    review check_233b9ca539c8_19 e = .conflict ↔ conflictFacts check_233b9ca539c8_19 e :=
  conflict_iff check_233b9ca539c8_19 e
example : tests check_233b9ca539c8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十一条（节选）　生态保护缓冲区内禁止扩大建设规模。
直接禁止行为
-/
def check_73344a18beca_21 : Rule := ⟨.direct, "生态保护缓冲区内", "", "扩大建设规模"⟩
theorem rule_73344a18beca_21 (e : Evidence) :
    review check_73344a18beca_21 e = .conflict ↔ conflictFacts check_73344a18beca_21 e :=
  conflict_iff check_73344a18beca_21 e
example : tests check_73344a18beca_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十二条（节选）　生态保护缓冲区内禁止审批高污染、高耗水、高耗能项目。
直接禁止行为
-/
def check_73344a18beca_22 : Rule := ⟨.direct, "生态保护缓冲区内", "", "审批高污染、高耗水、高耗能项目"⟩
theorem rule_73344a18beca_22 (e : Evidence) :
    review check_73344a18beca_22 e = .conflict ↔ conflictFacts check_73344a18beca_22 e :=
  conflict_iff check_73344a18beca_22 e
example : tests check_73344a18beca_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十三条（节选）　生态保护缓冲区内禁止破坏生态空间。
直接禁止行为
-/
def check_73344a18beca_23 : Rule := ⟨.direct, "生态保护缓冲区内", "", "破坏生态空间"⟩
theorem rule_73344a18beca_23 (e : Evidence) :
    review check_73344a18beca_23 e = .conflict ↔ conflictFacts check_73344a18beca_23 e :=
  conflict_iff check_73344a18beca_23 e
example : tests check_73344a18beca_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十五条（节选）　泸沽湖流域内禁止污水直排。
直接禁止行为
-/
def check_73344a18beca_35 : Rule := ⟨.direct, "泸沽湖流域内", "", "污水直排"⟩
theorem rule_73344a18beca_35 (e : Evidence) :
    review check_73344a18beca_35 e = .conflict ↔ conflictFacts check_73344a18beca_35 e :=
  conflict_iff check_73344a18beca_35 e
example : tests check_73344a18beca_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十四条（节选）　从事车辆性能检测、维修的单位和个人，不得强制或者限定消费者购买、使用和接受其提供或者指定的商品、配件和服务；
直接禁止行为
-/
def check_213c6e873c81_24 : Rule := ⟨.direct, "从事车辆性能检测、维修的单位和个人，", "", "强制或者限定消费者购买、使用和接受其提供或者指定的商品、配件和服务"⟩
theorem rule_213c6e873c81_24 (e : Evidence) :
    review check_213c6e873c81_24 e = .conflict ↔ conflictFacts check_213c6e873c81_24 e :=
  conflict_iff check_213c6e873c81_24 e
example : tests check_213c6e873c81_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十六条（节选）　不得采取欺诈、胁迫、贿赂等手段从事中介经纪活动。
直接禁止行为
-/
def check_213c6e873c81_26 : Rule := ⟨.direct, "", "", "采取欺诈、胁迫、贿赂等手段从事中介经纪活动"⟩
theorem rule_213c6e873c81_26 (e : Evidence) :
    review check_213c6e873c81_26 e = .conflict ↔ conflictFacts check_213c6e873c81_26 e :=
  conflict_iff check_213c6e873c81_26 e
example : tests check_213c6e873c81_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十四条（节选）　禁止以住房城乡建设、应急管理、消防救援等部门或者机构的名义生产、维修、销售消防产品；
直接禁止行为
-/
def check_0495550ab552_24 : Rule := ⟨.direct, "", "", "以住房城乡建设、应急管理、消防救援等部门或者机构的名义生产、维修、销售消防产品"⟩
theorem rule_0495550ab552_24 (e : Evidence) :
    review check_0495550ab552_24 e = .conflict ↔ conflictFacts check_0495550ab552_24 e :=
  conflict_iff check_0495550ab552_24 e
example : tests check_0495550ab552_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十二条（节选）　不得使用破坏渔业资源的渔具和电鱼、炸鱼、毒鱼等捕捞方法从事捕捞作业；
直接禁止行为
-/
def check_2d2efe5c1d31_22 : Rule := ⟨.direct, "", "", "使用破坏渔业资源的渔具和电鱼、炸鱼、毒鱼等捕捞方法从事捕捞作业"⟩
theorem rule_2d2efe5c1d31_22 (e : Evidence) :
    review check_2d2efe5c1d31_22 e = .conflict ↔ conflictFacts check_2d2efe5c1d31_22 e :=
  conflict_iff check_2d2efe5c1d31_22 e
example : tests check_2d2efe5c1d31_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十二条（节选）　禁止涂改、伪造、变造、买卖、出租、出借或者以其他任何形式转让捕捞许可证和渔船牌照。
直接禁止行为
-/
def check_d6c95ee6fdca_52 : Rule := ⟨.direct, "", "", "涂改、伪造、变造、买卖、出租、出借或者以其他任何形式转让捕捞许可证和渔船牌照"⟩
theorem rule_d6c95ee6fdca_52 (e : Evidence) :
    review check_d6c95ee6fdca_52 e = .conflict ↔ conflictFacts check_d6c95ee6fdca_52 e :=
  conflict_iff check_d6c95ee6fdca_52 e
example : tests check_d6c95ee6fdca_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十四条（节选）　新建、扩建、改建建设工程，不得影响燃气设施安全。
直接禁止行为
-/
def check_945afbc0a546_44 : Rule := ⟨.direct, "新建、扩建、改建建设工程，", "", "影响燃气设施安全"⟩
theorem rule_945afbc0a546_44 (e : Evidence) :
    review check_945afbc0a546_44 e = .conflict ↔ conflictFacts check_945afbc0a546_44 e :=
  conflict_iff check_945afbc0a546_44 e
example : tests check_945afbc0a546_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第三十六条（节选）　污染控制区内禁止新建、改建、扩建对水体污染严重的建设项目。
直接禁止行为
-/
def check_2acda9c27ecf_36 : Rule := ⟨.direct, "污染控制区内", "", "新建、改建、扩建对水体污染严重的建设项目"⟩
theorem rule_2acda9c27ecf_36 (e : Evidence) :
    review check_2acda9c27ecf_36 e = .conflict ↔ conflictFacts check_2acda9c27ecf_36 e :=
  conflict_iff check_2acda9c27ecf_36 e
example : tests check_2acda9c27ecf_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十三条（节选）　拖拉机、低速载货汽车、机动三轮摩托车、电动三轮车、人力三轮车、板车、畜力车、卡丁车不得在划定的禁行区道路和禁行时间内行驶。
直接禁止行为
-/
def check_b9e686adc1df_33 : Rule := ⟨.direct, "拖拉机、低速载货汽车、机动三轮摩托车、电动三轮车、人力三轮车、板车、畜力车、卡丁车", "", "在划定的禁行区道路和禁行时间内行驶"⟩
theorem rule_b9e686adc1df_33 (e : Evidence) :
    review check_b9e686adc1df_33 e = .conflict ↔ conflictFacts check_b9e686adc1df_33 e :=
  conflict_iff check_b9e686adc1df_33 e
example : tests check_b9e686adc1df_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十四条（节选）　禁止在城市道路上驾驶机动车追逐竞驶。
直接禁止行为
-/
def check_b9e686adc1df_34 : Rule := ⟨.direct, "", "", "在城市道路上驾驶机动车追逐竞驶"⟩
theorem rule_b9e686adc1df_34 (e : Evidence) :
    review check_b9e686adc1df_34 e = .conflict ↔ conflictFacts check_b9e686adc1df_34 e :=
  conflict_iff check_b9e686adc1df_34 e
example : tests check_b9e686adc1df_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十七条（节选）　禁止擅自占用、撤除停车泊位；
擅自行为限制
-/
def check_b9e686adc1df_37 : Rule := ⟨.unilateral, "", "擅自", "占用、撤除停车泊位"⟩
theorem rule_b9e686adc1df_37 (e : Evidence) :
    review check_b9e686adc1df_37 e = .conflict ↔ conflictFacts check_b9e686adc1df_37 e :=
  conflict_iff check_b9e686adc1df_37 e
example : tests check_b9e686adc1df_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十七条（节选）　未依法进行生态环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_7c44ac69deaa_17 : Rule := ⟨.direct, "未依法进行生态环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_7c44ac69deaa_17 (e : Evidence) :
    review check_7c44ac69deaa_17 e = .conflict ↔ conflictFacts check_7c44ac69deaa_17 e :=
  conflict_iff check_7c44ac69deaa_17 e
example : tests check_7c44ac69deaa_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十八条（节选）　提起诉讼的社会组织不得通过诉讼牟取经济利益。
直接禁止行为
-/
def check_7c44ac69deaa_68 : Rule := ⟨.direct, "提起诉讼的社会组织", "", "通过诉讼牟取经济利益"⟩
theorem rule_7c44ac69deaa_68 (e : Evidence) :
    review check_7c44ac69deaa_68 e = .conflict ↔ conflictFacts check_7c44ac69deaa_68 e :=
  conflict_iff check_7c44ac69deaa_68 e
example : tests check_7c44ac69deaa_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十八条（节选）　从事废旧物资收购经营的单位和个人，不得收购无合法来源证明的电信设备、器材。
直接禁止行为
-/
def check_8c89f888c171_28 : Rule := ⟨.direct, "从事废旧物资收购经营的单位和个人，", "", "收购无合法来源证明的电信设备、器材"⟩
theorem rule_8c89f888c171_28 (e : Evidence) :
    review check_8c89f888c171_28 e = .conflict ↔ conflictFacts check_8c89f888c171_28 e :=
  conflict_iff check_8c89f888c171_28 e
example : tests check_8c89f888c171_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第三条（节选）　禁止以科普为名从事反科学、伪科学和邪教活动。
直接禁止行为
-/
def check_38bcbcf0f3e8_3 : Rule := ⟨.direct, "", "", "以科普为名从事反科学、伪科学和邪教活动"⟩
theorem rule_38bcbcf0f3e8_3 (e : Evidence) :
    review check_38bcbcf0f3e8_3 e = .conflict ↔ conflictFacts check_38bcbcf0f3e8_3 e :=
  conflict_iff check_38bcbcf0f3e8_3 e
example : tests check_38bcbcf0f3e8_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第九条（节选）　国家投资建设的科普场所和设施，不得改作他用。
直接禁止行为
-/
def check_38bcbcf0f3e8_9 : Rule := ⟨.direct, "国家投资建设的科普场所和设施，", "", "改作他用"⟩
theorem rule_38bcbcf0f3e8_9 (e : Evidence) :
    review check_38bcbcf0f3e8_9 e = .conflict ↔ conflictFacts check_38bcbcf0f3e8_9 e :=
  conflict_iff check_38bcbcf0f3e8_9 e
example : tests check_38bcbcf0f3e8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十五条（节选）　禁止使用燃油机动船舶从事捕鱼、航运、旅游等与程海保护治理无关的活动。
直接禁止行为
-/
def check_aa0082819e1f_25 : Rule := ⟨.direct, "", "", "使用燃油机动船舶从事捕鱼、航运、旅游等与程海保护治理无关的活动"⟩
theorem rule_aa0082819e1f_25 (e : Evidence) :
    review check_aa0082819e1f_25 e = .conflict ↔ conflictFacts check_aa0082819e1f_25 e :=
  conflict_iff check_aa0082819e1f_25 e
example : tests check_aa0082819e1f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第八条（节选）　不得自行修改统计机构、统计人员依法提供的统计数据；
直接禁止行为
-/
def check_db7f0d5d78cf_8 : Rule := ⟨.direct, "", "", "自行修改统计机构、统计人员依法提供的统计数据"⟩
theorem rule_db7f0d5d78cf_8 (e : Evidence) :
    review check_db7f0d5d78cf_8 e = .conflict ↔ conflictFacts check_db7f0d5d78cf_8 e :=
  conflict_iff check_db7f0d5d78cf_8 e
example : tests check_db7f0d5d78cf_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十一条（节选）　赡养人、扶养人不得因对老年人处分财产的行为有异议而拒绝履行赡养、扶养义务。
直接禁止行为
-/
def check_7f478852bd49_11 : Rule := ⟨.direct, "赡养人、扶养人", "", "因对老年人处分财产的行为有异议而拒绝履行赡养、扶养义务"⟩
theorem rule_7f478852bd49_11 (e : Evidence) :
    review check_7f478852bd49_11 e = .conflict ↔ conflictFacts check_7f478852bd49_11 e :=
  conflict_iff check_7f478852bd49_11 e
example : tests check_7f478852bd49_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十三条（节选）　不得安排学生从事过重、有毒、有害的劳动或者危险作业。
直接禁止行为
-/
def check_89cfef37425b_13 : Rule := ⟨.direct, "", "", "安排学生从事过重、有毒、有害的劳动或者危险作业"⟩
theorem rule_89cfef37425b_13 (e : Evidence) :
    review check_89cfef37425b_13 e = .conflict ↔ conflictFacts check_89cfef37425b_13 e :=
  conflict_iff check_89cfef37425b_13 e
example : tests check_89cfef37425b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十四条（节选）　职工代表依法行使职权，任何组织和个人不得压制、阻挠和打击报复。
直接禁止行为
-/
def check_70e25de10976_14 : Rule := ⟨.direct, "职工代表依法行使职权，任何组织和个人", "", "压制、阻挠和打击报复"⟩
theorem rule_70e25de10976_14 (e : Evidence) :
    review check_70e25de10976_14 e = .conflict ↔ conflictFacts check_70e25de10976_14 e :=
  conflict_iff check_70e25de10976_14 e
example : tests check_70e25de10976_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第十条（节选）　续订劳动人事合同，职工工作岗位未发生变动的不得再约定试用期。
直接禁止行为
-/
def check_64f566872831_10 : Rule := ⟨.direct, "续订劳动人事合同，职工工作岗位未发生变动的", "", "再约定试用期"⟩
theorem rule_64f566872831_10 (e : Evidence) :
    review check_64f566872831_10 e = .conflict ↔ conflictFacts check_64f566872831_10 e :=
  conflict_iff check_64f566872831_10 e
example : tests check_64f566872831_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二十八条（节选）　用人单位不得安排女职工从事国家规定的禁忌作业。
直接禁止行为
-/
def check_64f566872831_28 : Rule := ⟨.direct, "用人单位", "", "安排女职工从事国家规定的禁忌作业"⟩
theorem rule_64f566872831_28 (e : Evidence) :
    review check_64f566872831_28 e = .conflict ↔ conflictFacts check_64f566872831_28 e :=
  conflict_iff check_64f566872831_28 e
example : tests check_64f566872831_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
