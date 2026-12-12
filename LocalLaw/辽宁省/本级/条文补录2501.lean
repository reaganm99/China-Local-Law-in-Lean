import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十七条（节选）　自贸试验区应当统一受理涉及企业管理的行政事务，
办理程度核对
-/
def check_717d784f77f3_17 : Rule := ⟨"自贸试验区", .quality, "统一", "受理涉及企业管理的行政事务"⟩
theorem rule_717d784f77f3_17 (e : Evidence) :
    review check_717d784f77f3_17 e = .met ↔ fulfilled check_717d784f77f3_17 e :=
  met_iff check_717d784f77f3_17 e
example : tests check_717d784f77f3_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十条（节选）　自贸试验区应当充分利用产业（创业）投资引导基金，
办理程度核对
-/
def check_717d784f77f3_40 : Rule := ⟨"自贸试验区", .quality, "充分", "利用产业（创业）投资引导基金"⟩
theorem rule_717d784f77f3_40 (e : Evidence) :
    review check_717d784f77f3_40 e = .met ↔ fulfilled check_717d784f77f3_40 e :=
  met_iff check_717d784f77f3_40 e
example : tests check_717d784f77f3_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第五条（节选）　县以上人民政府教育督导机构应当依法对推行素质教育和均衡发展等义务教育工作情况进行督导，
行动合法性核对
-/
def check_97cce4475a5f_5 : Rule := ⟨"县以上人民政府教育督导机构", .lawful, "依法", "对推行素质教育和均衡发展等义务教育工作情况进行督导"⟩
theorem rule_97cce4475a5f_5 (e : Evidence) :
    review check_97cce4475a5f_5 e = .met ↔ fulfilled check_97cce4475a5f_5 e :=
  met_iff check_97cce4475a5f_5 e
example : tests check_97cce4475a5f_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十四条（节选）　省、市、县人民政府应当优先保障用于乡村振兴的财政投入，
行动优先性核对
-/
def check_eb0bbe4c8b6d_44 : Rule := ⟨"省、市、县人民政府", .priority, "优先", "保障用于乡村振兴的财政投入"⟩
theorem rule_eb0bbe4c8b6d_44 (e : Evidence) :
    review check_eb0bbe4c8b6d_44 e = .met ↔ fulfilled check_eb0bbe4c8b6d_44 e :=
  met_iff check_eb0bbe4c8b6d_44 e
example : tests check_eb0bbe4c8b6d_44 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第六条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_fce6857bffaa_6 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_fce6857bffaa_6 (e : Evidence) :
    review check_fce6857bffaa_6 e = .met ↔ fulfilled check_fce6857bffaa_6 e :=
  met_iff check_fce6857bffaa_6 e
example : tests check_fce6857bffaa_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十五条（节选）　省人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_43e1d2b81e64_25 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_43e1d2b81e64_25 (e : Evidence) :
    review check_43e1d2b81e64_25 e = .met ↔ fulfilled check_43e1d2b81e64_25 e :=
  met_iff check_43e1d2b81e64_25 e
example : tests check_43e1d2b81e64_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第七条（节选）　新闻媒体应当按照客观、准确、及时的原则加强舆论监督，
行动与明示依据核对
-/
def check_40647c718fb4_7 : Rule := ⟨"新闻媒体", .reference, "按照客观、准确、及时的原则", "加强舆论监督"⟩
theorem rule_40647c718fb4_7 (e : Evidence) :
    review check_40647c718fb4_7 e = .met ↔ fulfilled check_40647c718fb4_7 e :=
  met_iff check_40647c718fb4_7 e
example : tests check_40647c718fb4_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十二条（节选）　省、市、县人民政府及其有关部门应当积极构建亲清政商关系。
办理程度核对
-/
def check_40647c718fb4_52 : Rule := ⟨"省、市、县人民政府及其有关部门", .quality, "积极", "构建亲清政商关系"⟩
theorem rule_40647c718fb4_52 (e : Evidence) :
    review check_40647c718fb4_52 e = .met ↔ fulfilled check_40647c718fb4_52 e :=
  met_iff check_40647c718fb4_52 e
example : tests check_40647c718fb4_52 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第六条（节选）　中小企业应当严格遵守法律、法规、规章，
办理程度核对
-/
def check_4a38d5e67beb_6 : Rule := ⟨"中小企业", .quality, "严格", "遵守法律、法规、规章"⟩
theorem rule_4a38d5e67beb_6 (e : Evidence) :
    review check_4a38d5e67beb_6 e = .met ↔ fulfilled check_4a38d5e67beb_6 e :=
  met_iff check_4a38d5e67beb_6 e
example : tests check_4a38d5e67beb_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第十八条（节选）　建设全民健身设施，应当充分考虑未成年人、老年人、残疾人的特殊要求，
办理程度核对
-/
def check_8524f5f043c9_18 : Rule := ⟨"建设全民健身设施，", .quality, "充分", "考虑未成年人、老年人、残疾人的特殊要求"⟩
theorem rule_8524f5f043c9_18 (e : Evidence) :
    review check_8524f5f043c9_18 e = .met ↔ fulfilled check_8524f5f043c9_18 e :=
  met_iff check_8524f5f043c9_18 e
example : tests check_8524f5f043c9_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四十八条（节选）　因交通运输主管部门和公路管理机构及其工作人员的责任，致使在公路上通行的人员、车辆及其他财产遭受损失的，负有相关责任的部门、机构应当依法予以赔偿。
行动合法性核对
-/
def check_fd7c93069473_48 : Rule := ⟨"因交通运输主管部门和公路管理机构及其工作人员的责任，致使在公路上通行的人员、车辆及其他财产遭受损失的，负有相关责任的部门、机构", .lawful, "依法", "予以赔偿"⟩
theorem rule_fd7c93069473_48 (e : Evidence) :
    review check_fd7c93069473_48 e = .met ↔ fulfilled check_fd7c93069473_48 e :=
  met_iff check_fd7c93069473_48 e
example : tests check_fd7c93069473_48 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十二条（节选）　发展经济必须有效保护、合理利用农业资源，
办理程度核对
-/
def check_fab2807a45f4_22 : Rule := ⟨"发展经济", .quality, "有效", "保护、合理利用农业资源"⟩
theorem rule_fab2807a45f4_22 (e : Evidence) :
    review check_fab2807a45f4_22 e = .met ↔ fulfilled check_fab2807a45f4_22 e :=
  met_iff check_fab2807a45f4_22 e
example : tests check_fab2807a45f4_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十六条（节选）　省、市、县人民代表大会常务委员会应当充分利用备案审查信息平台和辽宁省法规规章规范性文件数据库，
办理程度核对
-/
def check_21c4442da8a2_26 : Rule := ⟨"省、市、县人民代表大会常务委员会", .quality, "充分", "利用备案审查信息平台和辽宁省法规规章规范性文件数据库"⟩
theorem rule_21c4442da8a2_26 (e : Evidence) :
    review check_21c4442da8a2_26 e = .met ↔ fulfilled check_21c4442da8a2_26 e :=
  met_iff check_21c4442da8a2_26 e
example : tests check_21c4442da8a2_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十九条（节选）　使用政府性资金建设的工程项目，在满足使用功能的前提下，应当优先使用符合国家规定标准的建筑垃圾综合利用产品。
行动优先性核对
-/
def check_4ccffeecb6d9_39 : Rule := ⟨"使用政府性资金建设的工程项目，在满足使用功能的前提下，", .priority, "优先", "使用符合国家规定标准的建筑垃圾综合利用产品"⟩
theorem rule_4ccffeecb6d9_39 (e : Evidence) :
    review check_4ccffeecb6d9_39 e = .met ↔ fulfilled check_4ccffeecb6d9_39 e :=
  met_iff check_4ccffeecb6d9_39 e
example : tests check_4ccffeecb6d9_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五十二条（节选）　住房城乡建设、水利、生态环境等部门应当按照各自职责加强对市政污泥、清淤底泥处理活动的监督管理，
行动与明示依据核对
-/
def check_4ccffeecb6d9_52 : Rule := ⟨"住房城乡建设、水利、生态环境等部门", .reference, "按照各自职责", "加强对市政污泥、清淤底泥处理活动的监督管理"⟩
theorem rule_4ccffeecb6d9_52 (e : Evidence) :
    review check_4ccffeecb6d9_52 e = .met ↔ fulfilled check_4ccffeecb6d9_52 e :=
  met_iff check_4ccffeecb6d9_52 e
example : tests check_4ccffeecb6d9_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十四条（节选）　因自然因素造成地质灾害的防治经费应当按照国家规定列入有关人民政府财政预算。
行动与明示依据核对
-/
def check_cf5fb2bd5728_14 : Rule := ⟨"因自然因素造成地质灾害的防治经费", .reference, "按照国家规定", "列入有关人民政府财政预算"⟩
theorem rule_cf5fb2bd5728_14 (e : Evidence) :
    review check_cf5fb2bd5728_14 e = .met ↔ fulfilled check_cf5fb2bd5728_14 e :=
  met_iff check_cf5fb2bd5728_14 e
example : tests check_cf5fb2bd5728_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四条（节选）　发展改革、财政、自然资源、生态环境、市场监督管理等有关部门，应当按照各自职责做好供热管理工作。
行动与明示依据核对
-/
def check_0020b69fd860_4 : Rule := ⟨"发展改革、财政、自然资源、生态环境、市场监督管理等有关部门，", .reference, "按照各自职责", "做好供热管理工作"⟩
theorem rule_0020b69fd860_4 (e : Evidence) :
    review check_0020b69fd860_4 e = .met ↔ fulfilled check_0020b69fd860_4 e :=
  met_iff check_0020b69fd860_4 e
example : tests check_0020b69fd860_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二十二条（节选）　各级人民政府及其城镇绿化行政主管部门应当严格保护现有绿化成果，
办理程度核对
-/
def check_6dc80aa549da_22 : Rule := ⟨"各级人民政府及其城镇绿化行政主管部门", .quality, "严格", "保护现有绿化成果"⟩
theorem rule_6dc80aa549da_22 (e : Evidence) :
    review check_6dc80aa549da_22 e = .met ↔ fulfilled check_6dc80aa549da_22 e :=
  met_iff check_6dc80aa549da_22 e
example : tests check_6dc80aa549da_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十一条（节选）　地方人民政府开发的公益性岗位，应当优先安排符合条件的见义勇为人员。
行动优先性核对
-/
def check_d780a4c143d3_21 : Rule := ⟨"地方人民政府开发的公益性岗位，", .priority, "优先", "安排符合条件的见义勇为人员"⟩
theorem rule_d780a4c143d3_21 (e : Evidence) :
    review check_d780a4c143d3_21 e = .met ↔ fulfilled check_d780a4c143d3_21 e :=
  met_iff check_d780a4c143d3_21 e
example : tests check_d780a4c143d3_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十四条（节选）　致孤儿童的医疗保障，纳入城乡居民基本医疗保险、城乡医疗救助等制度覆盖范围，符合条件的应当优先给予救助，
行动优先性核对
-/
def check_d780a4c143d3_24 : Rule := ⟨"致孤儿童的医疗保障，纳入城乡居民基本医疗保险、城乡医疗救助等制度覆盖范围，符合条件的", .priority, "优先", "给予救助"⟩
theorem rule_d780a4c143d3_24 (e : Evidence) :
    review check_d780a4c143d3_24 e = .met ↔ fulfilled check_d780a4c143d3_24 e :=
  met_iff check_d780a4c143d3_24 e
example : tests check_d780a4c143d3_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三十一条（节选）　对兴办符合土地利用总体规划的农产品加工企业和生产需要的仓储、冷藏等农业生产配套设施用地，应当优先安排用地计划，
行动优先性核对
-/
def check_7ce4974ab7a9_31 : Rule := ⟨"对兴办符合土地利用总体规划的农产品加工企业和生产需要的仓储、冷藏等农业生产配套设施用地，", .priority, "优先", "安排用地计划"⟩
theorem rule_7ce4974ab7a9_31 (e : Evidence) :
    review check_7ce4974ab7a9_31 e = .met ↔ fulfilled check_7ce4974ab7a9_31 e :=
  met_iff check_7ce4974ab7a9_31 e
example : tests check_7ce4974ab7a9_31 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第十三条（节选）　历史文化名城、名镇和名村应当依法编制专门的保护规划，
行动合法性核对
-/
def check_13dc0411ae5a_13 : Rule := ⟨"历史文化名城、名镇和名村", .lawful, "依法", "编制专门的保护规划"⟩
theorem rule_13dc0411ae5a_13 (e : Evidence) :
    review check_13dc0411ae5a_13 e = .met ↔ fulfilled check_13dc0411ae5a_13 e :=
  met_iff check_13dc0411ae5a_13 e
example : tests check_13dc0411ae5a_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第三条（节选）　妇女联合会应当认真履行法律赋予的职责，
办理程度核对
-/
def check_41c4ef9adeeb_3 : Rule := ⟨"妇女联合会", .quality, "认真", "履行法律赋予的职责"⟩
theorem rule_41c4ef9adeeb_3 (e : Evidence) :
    review check_41c4ef9adeeb_3 e = .met ↔ fulfilled check_41c4ef9adeeb_3 e :=
  met_iff check_41c4ef9adeeb_3 e
example : tests check_41c4ef9adeeb_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三条（节选）　工会应当认真履行法律赋予的职责。
办理程度核对
-/
def check_d70e081f13f4_3 : Rule := ⟨"工会", .quality, "认真", "履行法律赋予的职责"⟩
theorem rule_d70e081f13f4_3 (e : Evidence) :
    review check_d70e081f13f4_3 e = .met ↔ fulfilled check_d70e081f13f4_3 e :=
  met_iff check_d70e081f13f4_3 e
example : tests check_d70e081f13f4_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十二条（节选）　归侨、侨眷职工及其所在单位应当依法参加社会保险，
行动合法性核对
-/
def check_81124c499603_12 : Rule := ⟨"归侨、侨眷职工及其所在单位", .lawful, "依法", "参加社会保险"⟩
theorem rule_81124c499603_12 (e : Evidence) :
    review check_81124c499603_12 e = .met ↔ fulfilled check_81124c499603_12 e :=
  met_iff check_81124c499603_12 e
example : tests check_81124c499603_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十八条（节选）　省、市、县人民政府应当逐步建立未成年人基本医疗保险制度。
办理程度核对
-/
def check_af323d6bc0c2_18 : Rule := ⟨"省、市、县人民政府", .quality, "逐步", "建立未成年人基本医疗保险制度"⟩
theorem rule_af323d6bc0c2_18 (e : Evidence) :
    review check_af323d6bc0c2_18 e = .met ↔ fulfilled check_af323d6bc0c2_18 e :=
  met_iff check_af323d6bc0c2_18 e
example : tests check_af323d6bc0c2_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十三条（节选）　省、市、县人民政府和有关部门应当逐步将残疾人无障碍信息交流纳入信息化建设规划，
办理程度核对
-/
def check_2bc7a145b9b5_33 : Rule := ⟨"省、市、县人民政府和有关部门", .quality, "逐步", "将残疾人无障碍信息交流纳入信息化建设规划"⟩
theorem rule_2bc7a145b9b5_33 (e : Evidence) :
    review check_2bc7a145b9b5_33 e = .met ↔ fulfilled check_2bc7a145b9b5_33 e :=
  met_iff check_2bc7a145b9b5_33 e
example : tests check_2bc7a145b9b5_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十二条（节选）　省、市的财政、环保部门应当优先安排专项资金，
行动优先性核对
-/
def check_4d8ffbd0de34_22 : Rule := ⟨"省、市的财政、环保部门", .priority, "优先", "安排专项资金"⟩
theorem rule_4d8ffbd0de34_22 (e : Evidence) :
    review check_4d8ffbd0de34_22 e = .met ↔ fulfilled check_4d8ffbd0de34_22 e :=
  met_iff check_4d8ffbd0de34_22 e
example : tests check_4d8ffbd0de34_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十二条（节选）　乡镇企业、区街企业和科技力量不足的中小企业，应当积极采取措施与研究开发机构、高等院校、大中型企业实行联合与协作，
办理程度核对
-/
def check_6624395082bc_12 : Rule := ⟨"乡镇企业、区街企业和科技力量不足的中小企业，", .quality, "积极", "采取措施与研究开发机构、高等院校、大中型企业实行联合与协作"⟩
theorem rule_6624395082bc_12 (e : Evidence) :
    review check_6624395082bc_12 e = .met ↔ fulfilled check_6624395082bc_12 e :=
  met_iff check_6624395082bc_12 e
example : tests check_6624395082bc_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十三条（节选）　企业内部应当逐步建立市场、科学研究、生产一体化的技术进步机制，
办理程度核对
-/
def check_6624395082bc_13 : Rule := ⟨"企业内部", .quality, "逐步", "建立市场、科学研究、生产一体化的技术进步机制"⟩
theorem rule_6624395082bc_13 (e : Evidence) :
    review check_6624395082bc_13 e = .met ↔ fulfilled check_6624395082bc_13 e :=
  met_iff check_6624395082bc_13 e
example : tests check_6624395082bc_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十九条（节选）　防洪工程建设必须严格履行基本建设程序，
办理程度核对
-/
def check_74cae7631d21_39 : Rule := ⟨"防洪工程建设", .quality, "严格", "履行基本建设程序"⟩
theorem rule_74cae7631d21_39 (e : Evidence) :
    review check_74cae7631d21_39 e = .met ↔ fulfilled check_74cae7631d21_39 e :=
  met_iff check_74cae7631d21_39 e
example : tests check_74cae7631d21_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第五条（节选）　市、县人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_88b55be550a7_5 : Rule := ⟨"市、县人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_88b55be550a7_5 (e : Evidence) :
    review check_88b55be550a7_5 e = .met ↔ fulfilled check_88b55be550a7_5 e :=
  met_iff check_88b55be550a7_5 e
example : tests check_88b55be550a7_5 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第十六条（节选）　原许可机关应当根据服务质量信誉考核结果按照有关规定决定是否许可其继续经营。
行动与明示依据核对
-/
def check_88b55be550a7_16 : Rule := ⟨"原许可机关", .reference, "根据服务质量信誉考核结果按照有关规定", "决定是否许可其继续经营"⟩
theorem rule_88b55be550a7_16 (e : Evidence) :
    review check_88b55be550a7_16 e = .met ↔ fulfilled check_88b55be550a7_16 e :=
  met_iff check_88b55be550a7_16 e
example : tests check_88b55be550a7_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十四条（节选）　省、市、县人民政府应当积极推进中介组织信用制度建设。
办理程度核对
-/
def check_08781e342b86_24 : Rule := ⟨"省、市、县人民政府", .quality, "积极", "推进中介组织信用制度建设"⟩
theorem rule_08781e342b86_24 (e : Evidence) :
    review check_08781e342b86_24 e = .met ↔ fulfilled check_08781e342b86_24 e :=
  met_iff check_08781e342b86_24 e
example : tests check_08781e342b86_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十四条（节选）　广播、电视、报刊、网络等媒体应当积极开展志愿服务公益宣传。
办理程度核对
-/
def check_64cbf5323ab4_34 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展志愿服务公益宣传"⟩
theorem rule_64cbf5323ab4_34 (e : Evidence) :
    review check_64cbf5323ab4_34 e = .met ↔ fulfilled check_64cbf5323ab4_34 e :=
  met_iff check_64cbf5323ab4_34 e
example : tests check_64cbf5323ab4_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十五条（节选）　公民实施不文明行为，属于法律、法规规定的失信行为的，有关部门应当依法将违法行为记入信用档案，
行动合法性核对
-/
def check_20b8f0a91543_35 : Rule := ⟨"公民实施不文明行为，属于法律、法规规定的失信行为的，有关部门", .lawful, "依法", "将违法行为记入信用档案"⟩
theorem rule_20b8f0a91543_35 (e : Evidence) :
    review check_20b8f0a91543_35 e = .met ↔ fulfilled check_20b8f0a91543_35 e :=
  met_iff check_20b8f0a91543_35 e
example : tests check_20b8f0a91543_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第六条（节选）　机关、团体、企业、事业单位应当严格执行国家有关女职工劳动保护规定，
办理程度核对
-/
def check_e4c371b8f299_6 : Rule := ⟨"机关、团体、企业、事业单位", .quality, "严格", "执行国家有关女职工劳动保护规定"⟩
theorem rule_e4c371b8f299_6 (e : Evidence) :
    review check_e4c371b8f299_6 e = .met ↔ fulfilled check_e4c371b8f299_6 e :=
  met_iff check_e4c371b8f299_6 e
example : tests check_e4c371b8f299_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第九条（节选）　水利工程建设项目应当依法实行项目法人责任制、招标投标制、建设监理制。
行动合法性核对
-/
def check_9e757a629462_9 : Rule := ⟨"水利工程建设项目", .lawful, "依法", "实行项目法人责任制、招标投标制、建设监理制"⟩
theorem rule_9e757a629462_9 (e : Evidence) :
    review check_9e757a629462_9 e = .met ↔ fulfilled check_9e757a629462_9 e :=
  met_iff check_9e757a629462_9 e
example : tests check_9e757a629462_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十一条（节选）　水利工程管理单位和水利工程所有者、经营者应当按照划定的范围设立界桩、标识牌等保护标志，
行动与明示依据核对
-/
def check_9e757a629462_21 : Rule := ⟨"水利工程管理单位和水利工程所有者、经营者", .reference, "按照划定的范围", "设立界桩、标识牌等保护标志"⟩
theorem rule_9e757a629462_21 (e : Evidence) :
    review check_9e757a629462_21 e = .met ↔ fulfilled check_9e757a629462_21 e :=
  met_iff check_9e757a629462_21 e
example : tests check_9e757a629462_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十九条（节选）　生产建设单位应当按照批准的水土保持方案实施预防和治理措施。
行动与明示依据核对
-/
def check_f7223c0aa50d_19 : Rule := ⟨"生产建设单位", .reference, "按照批准的水土保持方案", "实施预防和治理措施"⟩
theorem rule_f7223c0aa50d_19 (e : Evidence) :
    review check_f7223c0aa50d_19 e = .met ↔ fulfilled check_f7223c0aa50d_19 e :=
  met_iff check_f7223c0aa50d_19 e
example : tests check_f7223c0aa50d_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十条（节选）　省、市、县消费者协会是保护消费者合法权益对商品和服务进行监督的社会组织，应当依法履行职责，
行动合法性核对
-/
def check_7a9adcfda7c8_40 : Rule := ⟨"省、市、县消费者协会是保护消费者合法权益对商品和服务进行监督的社会组织，", .lawful, "依法", "履行职责"⟩
theorem rule_7a9adcfda7c8_40 (e : Evidence) :
    review check_7a9adcfda7c8_40 e = .met ↔ fulfilled check_7a9adcfda7c8_40 e :=
  met_iff check_7a9adcfda7c8_40 e
example : tests check_7a9adcfda7c8_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十一条（节选）　船舶进出渔港必须按规定办理签证，
行动与明示依据核对
-/
def check_6749f98a0a72_11 : Rule := ⟨"船舶进出渔港", .reference, "按规定", "办理签证"⟩
theorem rule_6749f98a0a72_11 (e : Evidence) :
    review check_6749f98a0a72_11 e = .met ↔ fulfilled check_6749f98a0a72_11 e :=
  met_iff check_6749f98a0a72_11 e
example : tests check_6749f98a0a72_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第九条（节选）　省、市、县人民政府应当依法建立湿地保护目标责任制，
行动合法性核对
-/
def check_bf7631348d3d_9 : Rule := ⟨"省、市、县人民政府", .lawful, "依法", "建立湿地保护目标责任制"⟩
theorem rule_bf7631348d3d_9 (e : Evidence) :
    review check_bf7631348d3d_9 e = .met ↔ fulfilled check_bf7631348d3d_9 e :=
  met_iff check_bf7631348d3d_9 e
example : tests check_bf7631348d3d_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十九条（节选）　省、市、县人民政府组织开展湿地保护与修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_bf7631348d3d_29 : Rule := ⟨"省、市、县人民政府组织开展湿地保护与修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_bf7631348d3d_29 (e : Evidence) :
    review check_bf7631348d3d_29 e = .met ↔ fulfilled check_bf7631348d3d_29 e :=
  met_iff check_bf7631348d3d_29 e
example : tests check_bf7631348d3d_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第八条（节选）　在已建设地下综合管廊的区域新建、改建、扩建电力管线，应当按照有关规定纳入综合管廊建设和管理。
行动与明示依据核对
-/
def check_28c7987d7db7_8 : Rule := ⟨"在已建设地下综合管廊的区域新建、改建、扩建电力管线，", .reference, "按照有关规定", "纳入综合管廊建设和管理"⟩
theorem rule_28c7987d7db7_8 (e : Evidence) :
    review check_28c7987d7db7_8 e = .met ↔ fulfilled check_28c7987d7db7_8 e :=
  met_iff check_28c7987d7db7_8 e
example : tests check_28c7987d7db7_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第八条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_6eb7027b236e_8 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他社会组织", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_6eb7027b236e_8 (e : Evidence) :
    review check_6eb7027b236e_8 e = .met ↔ fulfilled check_6eb7027b236e_8 e :=
  met_iff check_6eb7027b236e_8 e
example : tests check_6eb7027b236e_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十九条（节选）　教育、民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、市场监督管理、交通运输、财政、文化旅游、发展和改革等行政主管部门，应当依法开展行政调解、行政裁决和行政复议工作，
行动合法性核对
-/
def check_6eb7027b236e_39 : Rule := ⟨"教育、民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、市场监督管理、交通运输、财政、文化旅游、发展和改革等行政主管部门，", .lawful, "依法", "开展行政调解、行政裁决和行政复议工作"⟩
theorem rule_6eb7027b236e_39 (e : Evidence) :
    review check_6eb7027b236e_39 e = .met ↔ fulfilled check_6eb7027b236e_39 e :=
  met_iff check_6eb7027b236e_39 e
example : tests check_6eb7027b236e_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十四条（节选）　人民检察院应当依法履行法律监督职能，
行动合法性核对
-/
def check_250f920bf3a6_24 : Rule := ⟨"人民检察院", .lawful, "依法", "履行法律监督职能"⟩
theorem rule_250f920bf3a6_24 (e : Evidence) :
    review check_250f920bf3a6_24 e = .met ↔ fulfilled check_250f920bf3a6_24 e :=
  met_iff check_250f920bf3a6_24 e
example : tests check_250f920bf3a6_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十二条（节选）　矿山建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_df5549b40c7b_22 : Rule := ⟨"矿山建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_df5549b40c7b_22 (e : Evidence) :
    review check_df5549b40c7b_22 e = .met ↔ fulfilled check_df5549b40c7b_22 e :=
  met_iff check_df5549b40c7b_22 e
example : tests check_df5549b40c7b_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十八条（节选）　市、县人民政府及其有关部门应当全面落实国家和省有关规定，
办理程度核对
-/
def check_7cb127f765c1_28 : Rule := ⟨"市、县人民政府及其有关部门", .quality, "全面", "落实国家和省有关规定"⟩
theorem rule_7cb127f765c1_28 (e : Evidence) :
    review check_7cb127f765c1_28 e = .met ↔ fulfilled check_7cb127f765c1_28 e :=
  met_iff check_7cb127f765c1_28 e
example : tests check_7cb127f765c1_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十条（节选）　老年人的赡养人、扶养人应当依法履行赡养和扶养义务。
行动合法性核对
-/
def check_02b3454c6206_10 : Rule := ⟨"老年人的赡养人、扶养人", .lawful, "依法", "履行赡养和扶养义务"⟩
theorem rule_02b3454c6206_10 (e : Evidence) :
    review check_02b3454c6206_10 e = .met ↔ fulfilled check_02b3454c6206_10 e :=
  met_iff check_02b3454c6206_10 e
example : tests check_02b3454c6206_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十八条（节选）　医疗保障主管部门制定城乡医疗保障办法时，应当充分考虑老年人的实际情况，
办理程度核对
-/
def check_02b3454c6206_18 : Rule := ⟨"医疗保障主管部门制定城乡医疗保障办法时，", .quality, "充分", "考虑老年人的实际情况"⟩
theorem rule_02b3454c6206_18 (e : Evidence) :
    review check_02b3454c6206_18 e = .met ↔ fulfilled check_02b3454c6206_18 e :=
  met_iff check_02b3454c6206_18 e
example : tests check_02b3454c6206_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十一条（节选）　对经济困难的老年人，省、市、县人民政府应当逐步给予养老服务补贴，
办理程度核对
-/
def check_02b3454c6206_21 : Rule := ⟨"对经济困难的老年人，省、市、县人民政府", .quality, "逐步", "给予养老服务补贴"⟩
theorem rule_02b3454c6206_21 (e : Evidence) :
    review check_02b3454c6206_21 e = .met ↔ fulfilled check_02b3454c6206_21 e :=
  met_iff check_02b3454c6206_21 e
example : tests check_02b3454c6206_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十九条（节选）　矿山采选等生产用水应当优先使用采矿排水。
行动优先性核对
-/
def check_cb89febb3c18_19 : Rule := ⟨"矿山采选等生产用水", .priority, "优先", "使用采矿排水"⟩
theorem rule_cb89febb3c18_19 (e : Evidence) :
    review check_cb89febb3c18_19 e = .met ↔ fulfilled check_cb89febb3c18_19 e :=
  met_iff check_cb89febb3c18_19 e
example : tests check_cb89febb3c18_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十一条（节选）　生产、销售、进口用能产品的单位和个人，应当严格执行国家制定的能源效率标识制度。
办理程度核对
-/
def check_4aae65160395_11 : Rule := ⟨"生产、销售、进口用能产品的单位和个人，", .quality, "严格", "执行国家制定的能源效率标识制度"⟩
theorem rule_4aae65160395_11 (e : Evidence) :
    review check_4aae65160395_11 e = .met ↔ fulfilled check_4aae65160395_11 e :=
  met_iff check_4aae65160395_11 e
example : tests check_4aae65160395_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第十九条（节选）　省、市、县人民政府应当全面推动在建设工程领域实行联合勘验、联合测绘、联合验收。
办理程度核对
-/
def check_01a393f85d34_19 : Rule := ⟨"省、市、县人民政府", .quality, "全面", "推动在建设工程领域实行联合勘验、联合测绘、联合验收"⟩
theorem rule_01a393f85d34_19 (e : Evidence) :
    review check_01a393f85d34_19 e = .met ↔ fulfilled check_01a393f85d34_19 e :=
  met_iff check_01a393f85d34_19 e
example : tests check_01a393f85d34_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二十四条（节选）　中介服务机构提供中介服务应当依据行业收费标准收取费用，
行动与明示依据核对
-/
def check_01a393f85d34_24 : Rule := ⟨"中介服务机构提供中介服务", .reference, "依据行业收费标准", "收取费用"⟩
theorem rule_01a393f85d34_24 (e : Evidence) :
    review check_01a393f85d34_24 e = .met ↔ fulfilled check_01a393f85d34_24 e :=
  met_iff check_01a393f85d34_24 e
example : tests check_01a393f85d34_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第三十一条（节选）　行政审批部门应当依法签订中介服务委托合同，
行动合法性核对
-/
def check_01a393f85d34_31 : Rule := ⟨"行政审批部门", .lawful, "依法", "签订中介服务委托合同"⟩
theorem rule_01a393f85d34_31 (e : Evidence) :
    review check_01a393f85d34_31 e = .met ↔ fulfilled check_01a393f85d34_31 e :=
  met_iff check_01a393f85d34_31 e
example : tests check_01a393f85d34_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十三条（节选）　行政执法机关取得行政事业性收费和罚没收入，应当严格执行国家和省收费和罚没收入收支两条线管理制度、罚款决定与罚款收缴分离制度。
办理程度核对
-/
def check_3c0159d4cd24_23 : Rule := ⟨"行政执法机关取得行政事业性收费和罚没收入，", .quality, "严格", "执行国家和省收费和罚没收入收支两条线管理制度、罚款决定与罚款收缴分离制度"⟩
theorem rule_3c0159d4cd24_23 (e : Evidence) :
    review check_3c0159d4cd24_23 e = .met ↔ fulfilled check_3c0159d4cd24_23 e :=
  met_iff check_3c0159d4cd24_23 e
example : tests check_3c0159d4cd24_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十条（节选）　高速公路入口应当按照规定设置超限超载检测设备，
行动与明示依据核对
-/
def check_1d06e046d1dc_20 : Rule := ⟨"高速公路入口", .reference, "按照规定", "设置超限超载检测设备"⟩
theorem rule_1d06e046d1dc_20 (e : Evidence) :
    review check_1d06e046d1dc_20 e = .met ↔ fulfilled check_1d06e046d1dc_20 e :=
  met_iff check_1d06e046d1dc_20 e
example : tests check_1d06e046d1dc_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十一条（节选）　符合绿色通道通行规定的货运车辆经检测认定超限超载的，应当按照规定缴纳通行费用，
行动与明示依据核对
-/
def check_1d06e046d1dc_21 : Rule := ⟨"符合绿色通道通行规定的货运车辆经检测认定超限超载的，", .reference, "按照规定", "缴纳通行费用"⟩
theorem rule_1d06e046d1dc_21 (e : Evidence) :
    review check_1d06e046d1dc_21 e = .met ↔ fulfilled check_1d06e046d1dc_21 e :=
  met_iff check_1d06e046d1dc_21 e
example : tests check_1d06e046d1dc_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第四条（节选）　铁路沿线乡镇人民政府、街道办事处及有关单位应当依法做好辖区内铁路安全管理的相关工作。
行动合法性核对
-/
def check_6c13638bc8ac_4 : Rule := ⟨"铁路沿线乡镇人民政府、街道办事处及有关单位", .lawful, "依法", "做好辖区内铁路安全管理的相关工作"⟩
theorem rule_6c13638bc8ac_4 (e : Evidence) :
    review check_6c13638bc8ac_4 e = .met ↔ fulfilled check_6c13638bc8ac_4 e :=
  met_iff check_6c13638bc8ac_4 e
example : tests check_6c13638bc8ac_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十条（节选）　属地人民政府及其有关部门应当依法配合开展事件调查、风险处置和维护社会稳定工作。
行动合法性核对
-/
def check_319c27a2b260_20 : Rule := ⟨"属地人民政府及其有关部门", .lawful, "依法", "配合开展事件调查、风险处置和维护社会稳定工作"⟩
theorem rule_319c27a2b260_20 (e : Evidence) :
    review check_319c27a2b260_20 e = .met ↔ fulfilled check_319c27a2b260_20 e :=
  met_iff check_319c27a2b260_20 e
example : tests check_319c27a2b260_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十九条（节选）　省、市、县人民政府设立的各类开发区（园区），应当按照规定编制预算，
行动与明示依据核对
-/
def check_1310e570443d_49 : Rule := ⟨"省、市、县人民政府设立的各类开发区（园区），", .reference, "按照规定", "编制预算"⟩
theorem rule_1310e570443d_49 (e : Evidence) :
    review check_1310e570443d_49 e = .met ↔ fulfilled check_1310e570443d_49 e :=
  met_iff check_1310e570443d_49 e
example : tests check_1310e570443d_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十六条（节选）　通行高速公路的所有车辆必须按国家和省有关规定交纳车辆通行费。
行动与明示依据核对
-/
def check_8f1a263e830b_26 : Rule := ⟨"通行高速公路的所有车辆", .reference, "按国家和省有关规定", "交纳车辆通行费"⟩
theorem rule_8f1a263e830b_26 (e : Evidence) :
    review check_8f1a263e830b_26 e = .met ↔ fulfilled check_8f1a263e830b_26 e :=
  met_iff check_8f1a263e830b_26 e
example : tests check_8f1a263e830b_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十三条（节选）　从事畜禽养殖的单位和个人，应当科学开展畜禽粪污无害化处理和资源化利用，
办理程度核对
-/
def check_84b33b841b09_23 : Rule := ⟨"从事畜禽养殖的单位和个人，", .quality, "科学", "开展畜禽粪污无害化处理和资源化利用"⟩
theorem rule_84b33b841b09_23 (e : Evidence) :
    review check_84b33b841b09_23 e = .met ↔ fulfilled check_84b33b841b09_23 e :=
  met_iff check_84b33b841b09_23 e
example : tests check_84b33b841b09_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
