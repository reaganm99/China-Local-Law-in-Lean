import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十条（节选）　违反本条例第十五条规定，未经体育主管部门批准，擅自经营高危险性体育项目的，由体育主管部门依照《全民健身条例》的有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_f8e710213dd4_40 : Rule :=
  ⟨"违反本条例第十五条规定，未经体育主管部门批准，擅自经营高危险性体育项目的", "由体育主管部门依照《全民健身条例》的有关规定予以处理", .refer⟩
theorem rule_f8e710213dd4_40 (e : Evidence) :
    inspectCase check_f8e710213dd4_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8e710213dd4_40.situation = .yes ∧ e.responseScope check_f8e710213dd4_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8e710213dd4_40.branch e = .yes ∧
    e.record check_f8e710213dd4_40.branch check_f8e710213dd4_40.response = .yes :=
  documented_iff check_f8e710213dd4_40 e
example : tests check_f8e710213dd4_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十五条（节选）　违反本条例第十二条规定，未申请养犬登记的，由公安机关扣押犬只，责令三日内申请办理登记，可以对单位处每只犬五千元罚款，对个人处每只犬二千元罚款；
明示条件分句·责令事项及前提核对
-/
def check_c559b71113f0_45 : Rule :=
  ⟨"违反本条例第十二条规定，未申请养犬登记的", "由公安机关扣押犬只，责令三日内申请办理登记，可以对单位处每只犬五千元罚款，对个人处每只犬二千元罚款", .rectify⟩
theorem rule_c559b71113f0_45 (e : Evidence) :
    inspectCase check_c559b71113f0_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c559b71113f0_45.situation = .yes ∧ e.responseScope check_c559b71113f0_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c559b71113f0_45.branch e = .yes ∧
    e.record check_c559b71113f0_45.branch check_c559b71113f0_45.response = .yes :=
  documented_iff check_c559b71113f0_45 e
example : tests check_c559b71113f0_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十六条（节选）　违反本条例第十七条规定，未申请办理养犬登记续期手续继续养犬的，由公安机关责令限期改正，可以对单位处每只犬五千元罚款，对个人处每只犬二千元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c559b71113f0_46 : Rule :=
  ⟨"违反本条例第十七条规定，未申请办理养犬登记续期手续继续养犬的", "由公安机关责令限期改正，可以对单位处每只犬五千元罚款，对个人处每只犬二千元罚款", .impose⟩
theorem rule_c559b71113f0_46 (e : Evidence) :
    inspectCase check_c559b71113f0_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c559b71113f0_46.situation = .yes ∧ e.responseScope check_c559b71113f0_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c559b71113f0_46.branch e = .yes ∧
    e.record check_c559b71113f0_46.branch check_c559b71113f0_46.response = .yes :=
  documented_iff check_c559b71113f0_46 e
example : tests check_c559b71113f0_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十七条（节选）　违反本条例第十八条规定，未缴纳养犬管理费的，由公安机关责令限期补交；
明示条件分句·责令事项及前提核对
-/
def check_c559b71113f0_47 : Rule :=
  ⟨"违反本条例第十八条规定，未缴纳养犬管理费的", "由公安机关责令限期补交", .rectify⟩
theorem rule_c559b71113f0_47 (e : Evidence) :
    inspectCase check_c559b71113f0_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c559b71113f0_47.situation = .yes ∧ e.responseScope check_c559b71113f0_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c559b71113f0_47.branch e = .yes ∧
    e.record check_c559b71113f0_47.branch check_c559b71113f0_47.response = .yes :=
  documented_iff check_c559b71113f0_47 e
example : tests check_c559b71113f0_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第五十二条（节选）　违反本条例第二十七条规定，携带犬只外出的，由公安机关责令改正，可以对单位处二千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c559b71113f0_52 : Rule :=
  ⟨"违反本条例第二十七条规定，携带犬只外出的", "由公安机关责令改正，可以对单位处二千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款", .impose⟩
theorem rule_c559b71113f0_52 (e : Evidence) :
    inspectCase check_c559b71113f0_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c559b71113f0_52.situation = .yes ∧ e.responseScope check_c559b71113f0_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c559b71113f0_52.branch e = .yes ∧
    e.record check_c559b71113f0_52.branch check_c559b71113f0_52.response = .yes :=
  documented_iff check_c559b71113f0_52 e
example : tests check_c559b71113f0_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第五十七条（节选）　违反本条例第三十二条第二款规定，开设相关经营场所或者从事相关活动未备案的，由公安机关予以警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_c559b71113f0_57 : Rule :=
  ⟨"违反本条例第三十二条第二款规定，开设相关经营场所或者从事相关活动未备案的", "由公安机关予以警告，责令限期改正", .impose⟩
theorem rule_c559b71113f0_57 (e : Evidence) :
    inspectCase check_c559b71113f0_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c559b71113f0_57.situation = .yes ∧ e.responseScope check_c559b71113f0_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c559b71113f0_57.branch e = .yes ∧
    e.record check_c559b71113f0_57.branch check_c559b71113f0_57.response = .yes :=
  documented_iff check_c559b71113f0_57 e
example : tests check_c559b71113f0_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十二条（节选）　博物馆参观人员违反本规定第三十四条规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a7d4bffbd845_52 : Rule :=
  ⟨"博物馆参观人员违反本规定第三十四条规定，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_a7d4bffbd845_52 (e : Evidence) :
    inspectCase check_a7d4bffbd845_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7d4bffbd845_52.situation = .yes ∧ e.responseScope check_a7d4bffbd845_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7d4bffbd845_52.branch e = .yes ∧
    e.record check_a7d4bffbd845_52.branch check_a7d4bffbd845_52.response = .yes :=
  documented_iff check_a7d4bffbd845_52 e
example : tests check_a7d4bffbd845_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十四条（节选）　违反本条例第十九条规定，将治安基金挪作他用的，依照《广东省基金会管理条例》第二十条、第二十一条的有关规定分别作出处理。
明示条件分句·处理依据转引核对
-/
def check_c3c0c3cf606d_24 : Rule :=
  ⟨"违反本条例第十九条规定，将治安基金挪作他用的", "依照《广东省基金会管理条例》第二十条、第二十一条的有关规定分别作出处理", .refer⟩
theorem rule_c3c0c3cf606d_24 (e : Evidence) :
    inspectCase check_c3c0c3cf606d_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3c0c3cf606d_24.situation = .yes ∧ e.responseScope check_c3c0c3cf606d_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3c0c3cf606d_24.branch e = .yes ∧
    e.record check_c3c0c3cf606d_24.branch check_c3c0c3cf606d_24.response = .yes :=
  documented_iff check_c3c0c3cf606d_24 e
example : tests check_c3c0c3cf606d_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第五十六条（节选）　生产经营单位未按照本条例第十五条、第十六条规定提取和使用安全生产费用的，由应急管理部门会同财政部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_bf01e52da037_56 : Rule :=
  ⟨"生产经营单位未按照本条例第十五条、第十六条规定提取和使用安全生产费用的", "由应急管理部门会同财政部门予以警告，责令限期改正", .impose⟩
theorem rule_bf01e52da037_56 (e : Evidence) :
    inspectCase check_bf01e52da037_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf01e52da037_56.situation = .yes ∧ e.responseScope check_bf01e52da037_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf01e52da037_56.branch e = .yes ∧
    e.record check_bf01e52da037_56.branch check_bf01e52da037_56.response = .yes :=
  documented_iff check_bf01e52da037_56 e
example : tests check_bf01e52da037_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第五十七条（节选）　生产经营单位违反本条例第十九条、第二十条规定，未按规定配备专职安全生产管理人员的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_bf01e52da037_57 : Rule :=
  ⟨"生产经营单位违反本条例第十九条、第二十条规定，未按规定配备专职安全生产管理人员的", "责令限期改正", .rectify⟩
theorem rule_bf01e52da037_57 (e : Evidence) :
    inspectCase check_bf01e52da037_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf01e52da037_57.situation = .yes ∧ e.responseScope check_bf01e52da037_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf01e52da037_57.branch e = .yes ∧
    e.record check_bf01e52da037_57.branch check_bf01e52da037_57.response = .yes :=
  documented_iff check_bf01e52da037_57 e
example : tests check_bf01e52da037_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六十四条（节选）　生产经营单位、生产经营单位主要负责人未履行安全生产保障义务，导致发生生产安全事故的，依照《中华人民共和国安全生产法》、《生产安全事故报告和调查处理条例》的有关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_bf01e52da037_64 : Rule :=
  ⟨"生产经营单位、生产经营单位主要负责人未履行安全生产保障义务，导致发生生产安全事故的", "依照《中华人民共和国安全生产法》、《生产安全事故报告和调查处理条例》的有关规定处罚", .refer⟩
theorem rule_bf01e52da037_64 (e : Evidence) :
    inspectCase check_bf01e52da037_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf01e52da037_64.situation = .yes ∧ e.responseScope check_bf01e52da037_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf01e52da037_64.branch e = .yes ∧
    e.record check_bf01e52da037_64.branch check_bf01e52da037_64.response = .yes :=
  documented_iff check_bf01e52da037_64 e
example : tests check_bf01e52da037_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第四十八条（节选）　快递专用电动三轮车驾驶员违反本条例第二十九条第二款规定，在行驶时未佩戴安全头盔、搭载他人或者驾驶未经统一编号和标识的快递专用电动三轮车上道路行驶的，由公安机关交通管理部门责令改正，处警告或者二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_66dcc5a3f5d9_48 : Rule :=
  ⟨"快递专用电动三轮车驾驶员违反本条例第二十九条第二款规定，在行驶时未佩戴安全头盔、搭载他人或者驾驶未经统一编号和标识的快递专用电动三轮车上道路行驶的", "由公安机关交通管理部门责令改正，处警告或者二百元罚款", .impose⟩
theorem rule_66dcc5a3f5d9_48 (e : Evidence) :
    inspectCase check_66dcc5a3f5d9_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66dcc5a3f5d9_48.situation = .yes ∧ e.responseScope check_66dcc5a3f5d9_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66dcc5a3f5d9_48.branch e = .yes ∧
    e.record check_66dcc5a3f5d9_48.branch check_66dcc5a3f5d9_48.response = .yes :=
  documented_iff check_66dcc5a3f5d9_48 e
example : tests check_66dcc5a3f5d9_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十六条（节选）　违反本条例第十条规定，未取得房地产中介服务职业资格证书从事房地产中介服务活动的，由市房地产行政主管部门予以警告，责令停止违法从业，没收违法所得，并处以一万元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8ecd6139c28_26 : Rule :=
  ⟨"违反本条例第十条规定，未取得房地产中介服务职业资格证书从事房地产中介服务活动的", "由市房地产行政主管部门予以警告，责令停止违法从业，没收违法所得，并处以一万元的罚款", .impose⟩
theorem rule_b8ecd6139c28_26 (e : Evidence) :
    inspectCase check_b8ecd6139c28_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8ecd6139c28_26.situation = .yes ∧ e.responseScope check_b8ecd6139c28_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8ecd6139c28_26.branch e = .yes ∧
    e.record check_b8ecd6139c28_26.branch check_b8ecd6139c28_26.response = .yes :=
  documented_iff check_b8ecd6139c28_26 e
example : tests check_b8ecd6139c28_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十五条（节选）　违反本规定第二十七条规定的，由公安、生态环境等行政管理部门依照各自职责分工，依法给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e055e87aa3da_45 : Rule :=
  ⟨"违反本规定第二十七条规定的", "由公安、生态环境等行政管理部门依照各自职责分工，依法给予行政处罚", .impose⟩
theorem rule_e055e87aa3da_45 (e : Evidence) :
    inspectCase check_e055e87aa3da_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e055e87aa3da_45.situation = .yes ∧ e.responseScope check_e055e87aa3da_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e055e87aa3da_45.branch e = .yes ∧
    e.record check_e055e87aa3da_45.branch check_e055e87aa3da_45.response = .yes :=
  documented_iff check_e055e87aa3da_45 e
example : tests check_e055e87aa3da_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十八条（节选）　违反本条例第三十五条、第三十六条规定的，由旅游行政主管部门按照《中华人民共和国旅游法》的有关规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7b9a5611aae_58 : Rule :=
  ⟨"违反本条例第三十五条、第三十六条规定的", "由旅游行政主管部门按照《中华人民共和国旅游法》的有关规定进行处罚", .impose⟩
theorem rule_f7b9a5611aae_58 (e : Evidence) :
    inspectCase check_f7b9a5611aae_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7b9a5611aae_58.situation = .yes ∧ e.responseScope check_f7b9a5611aae_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7b9a5611aae_58.branch e = .yes ∧
    e.record check_f7b9a5611aae_58.branch check_f7b9a5611aae_58.response = .yes :=
  documented_iff check_f7b9a5611aae_58 e
example : tests check_f7b9a5611aae_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十一条（节选）　违反本条例第四十二条规定，旅行社设立分社或者门市部不办理备案登记手续的，由所在地的区旅游行政主管部门予以警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_f7b9a5611aae_61 : Rule :=
  ⟨"违反本条例第四十二条规定，旅行社设立分社或者门市部不办理备案登记手续的", "由所在地的区旅游行政主管部门予以警告，责令限期改正", .impose⟩
theorem rule_f7b9a5611aae_61 (e : Evidence) :
    inspectCase check_f7b9a5611aae_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7b9a5611aae_61.situation = .yes ∧ e.responseScope check_f7b9a5611aae_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7b9a5611aae_61.branch e = .yes ∧
    e.record check_f7b9a5611aae_61.branch check_f7b9a5611aae_61.response = .yes :=
  documented_iff check_f7b9a5611aae_61 e
example : tests check_f7b9a5611aae_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十三条（节选）　相关管理部门及其工作人员未依照本规定第九条、第三十九条的规定履行保护未成年人合法权益的职责，经未成年人保护委员会督促其依法限期履行职责，在规定期限内仍不履行的，未成年人保护委员会可以建议任免机关或者监察机关对直接负责的主管人员和直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_d166b0c88325_53 : Rule :=
  ⟨"相关管理部门及其工作人员未依照本规定第九条、第三十九条的规定履行保护未成年人合法权益的职责，经未成年人保护委员会督促其依法限期履行职责，在规定期限内仍不履行的", "未成年人保护委员会可以建议任免机关或者监察机关对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_d166b0c88325_53 (e : Evidence) :
    inspectCase check_d166b0c88325_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d166b0c88325_53.situation = .yes ∧ e.responseScope check_d166b0c88325_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d166b0c88325_53.branch e = .yes ∧
    e.record check_d166b0c88325_53.branch check_d166b0c88325_53.response = .yes :=
  documented_iff check_d166b0c88325_53 e
example : tests check_d166b0c88325_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十六条（节选）　互联网上网服务营业场所经营者违反本规定第四十二条规定，不依法设置未成年人禁入标志或者接纳未成年人进入营业场所的，由文化广电行政管理部门给予警告，可以并处五千元以上一万五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d166b0c88325_56 : Rule :=
  ⟨"互联网上网服务营业场所经营者违反本规定第四十二条规定，不依法设置未成年人禁入标志或者接纳未成年人进入营业场所的", "由文化广电行政管理部门给予警告，可以并处五千元以上一万五千元以下罚款", .impose⟩
theorem rule_d166b0c88325_56 (e : Evidence) :
    inspectCase check_d166b0c88325_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d166b0c88325_56.situation = .yes ∧ e.responseScope check_d166b0c88325_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d166b0c88325_56.branch e = .yes ∧
    e.record check_d166b0c88325_56.branch check_d166b0c88325_56.response = .yes :=
  documented_iff check_d166b0c88325_56 e
example : tests check_d166b0c88325_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十七条（节选）　医疗单位不按规定擅自允许当事人把遗体运走的，由其主管部门追究有关责任人行政责任。
明示条件分句·追责前提及认定核对
-/
def check_32b2fa54186e_27 : Rule :=
  ⟨"医疗单位不按规定擅自允许当事人把遗体运走的", "由其主管部门追究有关责任人行政责任", .liability⟩
theorem rule_32b2fa54186e_27 (e : Evidence) :
    inspectCase check_32b2fa54186e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32b2fa54186e_27.situation = .yes ∧ e.responseScope check_32b2fa54186e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32b2fa54186e_27.branch e = .yes ∧
    e.record check_32b2fa54186e_27.branch check_32b2fa54186e_27.response = .yes :=
  documented_iff check_32b2fa54186e_27 e
example : tests check_32b2fa54186e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第五十七条（节选）　违反本规定第二十九条、第三十条的，由林业、生态环境、水务、海洋等行政主管部门依照《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国渔业法》《中华人民共和国水法》《中华人民共和国自然保护区条例》《中华人民共和国野生植物保护条例》《中华人民共和国水生野生动物保护实施条例》《广东省湿地保护条例》等法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_67d15eb20b3b_57 : Rule :=
  ⟨"违反本规定第二十九条、第三十条的", "由林业、生态环境、水务、海洋等行政主管部门依照《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国渔业法》《中华人民共和国水法》《中华人民共和国自然保护区条例》《中华人民共和国野生植物保护条例》《中华人民共和国水生野生动物保护实施条例》《广东省湿地保护条例》等法律、法规的规定处理", .refer⟩
theorem rule_67d15eb20b3b_57 (e : Evidence) :
    inspectCase check_67d15eb20b3b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67d15eb20b3b_57.situation = .yes ∧ e.responseScope check_67d15eb20b3b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67d15eb20b3b_57.branch e = .yes ∧
    e.record check_67d15eb20b3b_57.branch check_67d15eb20b3b_57.response = .yes :=
  documented_iff check_67d15eb20b3b_57 e
example : tests check_67d15eb20b3b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十条（节选）　违反本条例第二十、二十三、二十八条规定，从事餐饮服务的经营者以及食堂未建立进货查验制度和台账的，由卫生行政管理部门处以五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_03f283a6cda7_40 : Rule :=
  ⟨"违反本条例第二十、二十三、二十八条规定，从事餐饮服务的经营者以及食堂未建立进货查验制度和台账的", "由卫生行政管理部门处以五千元以下罚款", .impose⟩
theorem rule_03f283a6cda7_40 (e : Evidence) :
    inspectCase check_03f283a6cda7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03f283a6cda7_40.situation = .yes ∧ e.responseScope check_03f283a6cda7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03f283a6cda7_40.branch e = .yes ∧
    e.record check_03f283a6cda7_40.branch check_03f283a6cda7_40.response = .yes :=
  documented_iff check_03f283a6cda7_40 e
example : tests check_03f283a6cda7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十三条（节选）　经警告后仍不改正的，处以二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_03f283a6cda7_43 : Rule :=
  ⟨"经警告后仍不改正的", "处以二万元以下罚款", .impose⟩
theorem rule_03f283a6cda7_43 (e : Evidence) :
    inspectCase check_03f283a6cda7_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03f283a6cda7_43.situation = .yes ∧ e.responseScope check_03f283a6cda7_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03f283a6cda7_43.branch e = .yes ∧
    e.record check_03f283a6cda7_43.branch check_03f283a6cda7_43.response = .yes :=
  documented_iff check_03f283a6cda7_43 e
example : tests check_03f283a6cda7_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十六条（节选）　违反本条例第三十条规定，扰乱市场秩序的，依照法律、法规的有关规定处罚；
明示条件分句·处理依据转引核对
-/
def check_03f283a6cda7_46 : Rule :=
  ⟨"违反本条例第三十条规定，扰乱市场秩序的", "依照法律、法规的有关规定处罚", .refer⟩
theorem rule_03f283a6cda7_46 (e : Evidence) :
    inspectCase check_03f283a6cda7_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03f283a6cda7_46.situation = .yes ∧ e.responseScope check_03f283a6cda7_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03f283a6cda7_46.branch e = .yes ∧
    e.record check_03f283a6cda7_46.branch check_03f283a6cda7_46.response = .yes :=
  documented_iff check_03f283a6cda7_46 e
example : tests check_03f283a6cda7_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十六条（节选）　违反本规定第三十五条第三款规定，在临时停放区外的人行道停放电动自行车且驾驶人不在现场的，由区人民政府指定的行政管理部门将车辆移至不妨碍交通的地点，可以处警告或者五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4d4de3aad202_36 : Rule :=
  ⟨"违反本规定第三十五条第三款规定，在临时停放区外的人行道停放电动自行车且驾驶人不在现场的", "由区人民政府指定的行政管理部门将车辆移至不妨碍交通的地点，可以处警告或者五十元罚款", .impose⟩
theorem rule_4d4de3aad202_36 (e : Evidence) :
    inspectCase check_4d4de3aad202_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d4de3aad202_36.situation = .yes ∧ e.responseScope check_4d4de3aad202_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d4de3aad202_36.branch e = .yes ∧
    e.record check_4d4de3aad202_36.branch check_4d4de3aad202_36.response = .yes :=
  documented_iff check_4d4de3aad202_36 e
example : tests check_4d4de3aad202_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第二十五条（节选）　违反本条例第六条规定，以药膳的名义食用禁止食用的野生动物及其制品的，由市场监督管理部门依照本条例第二十条的规定给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_3a5b581ffc8d_25 : Rule :=
  ⟨"违反本条例第六条规定，以药膳的名义食用禁止食用的野生动物及其制品的", "由市场监督管理部门依照本条例第二十条的规定给予处罚", .impose⟩
theorem rule_3a5b581ffc8d_25 (e : Evidence) :
    inspectCase check_3a5b581ffc8d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a5b581ffc8d_25.situation = .yes ∧ e.responseScope check_3a5b581ffc8d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a5b581ffc8d_25.branch e = .yes ∧
    e.record check_3a5b581ffc8d_25.branch check_3a5b581ffc8d_25.response = .yes :=
  documented_iff check_3a5b581ffc8d_25 e
example : tests check_3a5b581ffc8d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第二十六条（节选）　违反本条例第七条规定，发布含有宣传、诱导食用禁止食用的野生动物及其制品内容的广告的，由市场监督管理部门依照《中华人民共和国广告法》及相关法律、法规的规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3a5b581ffc8d_26 : Rule :=
  ⟨"违反本条例第七条规定，发布含有宣传、诱导食用禁止食用的野生动物及其制品内容的广告的", "由市场监督管理部门依照《中华人民共和国广告法》及相关法律、法规的规定给予处罚", .impose⟩
theorem rule_3a5b581ffc8d_26 (e : Evidence) :
    inspectCase check_3a5b581ffc8d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a5b581ffc8d_26.situation = .yes ∧ e.responseScope check_3a5b581ffc8d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a5b581ffc8d_26.branch e = .yes ∧
    e.record check_3a5b581ffc8d_26.branch check_3a5b581ffc8d_26.response = .yes :=
  documented_iff check_3a5b581ffc8d_26 e
example : tests check_3a5b581ffc8d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三十条（节选）　违反本条例第二十三条规定，造成邮件损失或汇款被冒领的，由该单位或者直接责任人赔偿损失；
明示条件分句·赔偿和致损归属核对
-/
def check_34af9452b85c_30 : Rule :=
  ⟨"违反本条例第二十三条规定，造成邮件损失或汇款被冒领的", "由该单位或者直接责任人赔偿损失", .compensate⟩
theorem rule_34af9452b85c_30 (e : Evidence) :
    inspectCase check_34af9452b85c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34af9452b85c_30.situation = .yes ∧ e.responseScope check_34af9452b85c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34af9452b85c_30.branch e = .yes ∧
    e.record check_34af9452b85c_30.branch check_34af9452b85c_30.response = .yes :=
  documented_iff check_34af9452b85c_30 e
example : tests check_34af9452b85c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三十三条（节选）　邮政企业及其工作人员违反本条例第十六条、第十七条规定的，由邮政管理部门、公安机关、邮政企业等依照《中华人民共和国邮政法》的有关规定追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_34af9452b85c_33 : Rule :=
  ⟨"邮政企业及其工作人员违反本条例第十六条、第十七条规定的", "由邮政管理部门、公安机关、邮政企业等依照《中华人民共和国邮政法》的有关规定追究法律责任", .liability⟩
theorem rule_34af9452b85c_33 (e : Evidence) :
    inspectCase check_34af9452b85c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34af9452b85c_33.situation = .yes ∧ e.responseScope check_34af9452b85c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34af9452b85c_33.branch e = .yes ∧
    e.record check_34af9452b85c_33.branch check_34af9452b85c_33.response = .yes :=
  documented_iff check_34af9452b85c_33 e
example : tests check_34af9452b85c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第四十条（节选）　违反本规定第十二条规定，摩托车在禁行区域内上道路行驶的，由公安机关交通管理部门对驾驶人处二百元罚款，并依照有关规定予以交通违法行为记分。
明示条件分句·处罚条件及认定核对
-/
def check_670724c0a563_40 : Rule :=
  ⟨"违反本规定第十二条规定，摩托车在禁行区域内上道路行驶的", "由公安机关交通管理部门对驾驶人处二百元罚款，并依照有关规定予以交通违法行为记分", .impose⟩
theorem rule_670724c0a563_40 (e : Evidence) :
    inspectCase check_670724c0a563_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_670724c0a563_40.situation = .yes ∧ e.responseScope check_670724c0a563_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_670724c0a563_40.branch e = .yes ∧
    e.record check_670724c0a563_40.branch check_670724c0a563_40.response = .yes :=
  documented_iff check_670724c0a563_40 e
example : tests check_670724c0a563_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十三条（节选）　国家机关和有关单位违反本条例第三十四条规定，收到检察建议、司法建议、监察建议、审计建议后，不依法将相关建议研究处理情况告知提出建议单位或者未采纳相关建议不说明理由的，提出建议单位可以建议其上级主管部门责令限期改正并予以通报批评；
明示条件分句·责令事项及前提核对
-/
def check_d5f65e098446_43 : Rule :=
  ⟨"国家机关和有关单位违反本条例第三十四条规定，收到检察建议、司法建议、监察建议、审计建议后，不依法将相关建议研究处理情况告知提出建议单位或者未采纳相关建议不说明理由的", "提出建议单位可以建议其上级主管部门责令限期改正并予以通报批评", .rectify⟩
theorem rule_d5f65e098446_43 (e : Evidence) :
    inspectCase check_d5f65e098446_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5f65e098446_43.situation = .yes ∧ e.responseScope check_d5f65e098446_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5f65e098446_43.branch e = .yes ∧
    e.record check_d5f65e098446_43.branch check_d5f65e098446_43.response = .yes :=
  documented_iff check_d5f65e098446_43 e
example : tests check_d5f65e098446_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
