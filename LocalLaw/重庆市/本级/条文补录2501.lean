import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十三条（节选）　自贸试验区应当依法推动企业和职工开展劳动报酬、劳动保护等事项的集体协商，
行动合法性核对
-/
def check_13bb0ee18277_53 : Rule := ⟨"自贸试验区", .lawful, "依法", "推动企业和职工开展劳动报酬、劳动保护等事项的集体协商"⟩
theorem rule_13bb0ee18277_53 (e : Evidence) :
    review check_13bb0ee18277_53 e = .met ↔ fulfilled check_13bb0ee18277_53 e :=
  met_iff check_13bb0ee18277_53 e
example : tests check_13bb0ee18277_53 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当充分利用本地中医药资源优势，
办理程度核对
-/
def check_d630eb2dfddc_37 : Rule := ⟨"市、区县（自治县）人民政府", .quality, "充分", "利用本地中医药资源优势"⟩
theorem rule_d630eb2dfddc_37 (e : Evidence) :
    review check_d630eb2dfddc_37 e = .met ↔ fulfilled check_d630eb2dfddc_37 e :=
  met_iff check_d630eb2dfddc_37 e
example : tests check_d630eb2dfddc_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十三条（节选）　乡、民族乡、镇人民代表大会主席团应当依法监督本级人民政府的工作,支持村民委员会和居民委员会开展工作。
行动合法性核对
-/
def check_2469a33f4d6e_33 : Rule := ⟨"乡、民族乡、镇人民代表大会主席团", .lawful, "依法", "监督本级人民政府的工作,支持村民委员会和居民委员会开展工作"⟩
theorem rule_2469a33f4d6e_33 (e : Evidence) :
    review check_2469a33f4d6e_33 e = .met ↔ fulfilled check_2469a33f4d6e_33 e :=
  met_iff check_2469a33f4d6e_33 e
example : tests check_2469a33f4d6e_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十三条（节选）　市、区县（自治县）人民政府有关部门应当按照规定落实人口与计划生育综合管理职责。
行动与明示依据核对
-/
def check_300e74380f35_13 : Rule := ⟨"市、区县（自治县）人民政府有关部门", .reference, "按照规定", "落实人口与计划生育综合管理职责"⟩
theorem rule_300e74380f35_13 (e : Evidence) :
    review check_300e74380f35_13 e = .met ↔ fulfilled check_300e74380f35_13 e :=
  met_iff check_300e74380f35_13 e
example : tests check_300e74380f35_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十五条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_d51fe30272d4_25 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_d51fe30272d4_25 (e : Evidence) :
    review check_d51fe30272d4_25 e = .met ↔ fulfilled check_d51fe30272d4_25 e :=
  met_iff check_d51fe30272d4_25 e
example : tests check_d51fe30272d4_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十五条（节选）　电力建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_9b38fdc929af_15 : Rule := ⟨"电力建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_9b38fdc929af_15 (e : Evidence) :
    review check_9b38fdc929af_15 e = .met ↔ fulfilled check_9b38fdc929af_15 e :=
  met_iff check_9b38fdc929af_15 e
example : tests check_9b38fdc929af_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三条（节选）　市、区县（自治县）人民政府应当依法保障公民参加全民健身活动的权利。
行动合法性核对
-/
def check_324ff434fc20_3 : Rule := ⟨"市、区县（自治县）人民政府", .lawful, "依法", "保障公民参加全民健身活动的权利"⟩
theorem rule_324ff434fc20_3 (e : Evidence) :
    review check_324ff434fc20_3 e = .met ↔ fulfilled check_324ff434fc20_3 e :=
  met_iff check_324ff434fc20_3 e
example : tests check_324ff434fc20_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十二条（节选）　建设全民健身设施应当充分利用老旧厂房、仓库、荒地和老旧商业设施等闲置资源。
办理程度核对
-/
def check_324ff434fc20_22 : Rule := ⟨"建设全民健身设施", .quality, "充分", "利用老旧厂房、仓库、荒地和老旧商业设施等闲置资源"⟩
theorem rule_324ff434fc20_22 (e : Evidence) :
    review check_324ff434fc20_22 e = .met ↔ fulfilled check_324ff434fc20_22 e :=
  met_iff check_324ff434fc20_22 e
example : tests check_324ff434fc20_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十九条（节选）　公共汽车客运站点应当按照有关标准进行统一命名，
行动与明示依据核对
-/
def check_e8bbcef12b25_19 : Rule := ⟨"公共汽车客运站点", .reference, "按照有关标准", "进行统一命名"⟩
theorem rule_e8bbcef12b25_19 (e : Evidence) :
    review check_e8bbcef12b25_19 e = .met ↔ fulfilled check_e8bbcef12b25_19 e :=
  met_iff check_e8bbcef12b25_19 e
example : tests check_e8bbcef12b25_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第七条（节选）　市、区县（自治县）交通运输主管部门应当依法做好公路管理工作，
行动合法性核对
-/
def check_bd6e978d743a_7 : Rule := ⟨"市、区县（自治县）交通运输主管部门", .lawful, "依法", "做好公路管理工作"⟩
theorem rule_bd6e978d743a_7 (e : Evidence) :
    review check_bd6e978d743a_7 e = .met ↔ fulfilled check_bd6e978d743a_7 e :=
  met_iff check_bd6e978d743a_7 e
example : tests check_bd6e978d743a_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十九条（节选）　公路管理机构、高速公路经营企业应当按照公路工程技术标准组织实施公路用地范围内的绿化工作。
行动与明示依据核对
-/
def check_bd6e978d743a_19 : Rule := ⟨"公路管理机构、高速公路经营企业", .reference, "按照公路工程技术标准", "组织实施公路用地范围内的绿化工作"⟩
theorem rule_bd6e978d743a_19 (e : Evidence) :
    review check_bd6e978d743a_19 e = .met ↔ fulfilled check_bd6e978d743a_19 e :=
  met_iff check_bd6e978d743a_19 e
example : tests check_bd6e978d743a_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十三条（节选）　交通运输主管部门、公路管理机构应当依法履行职责，
行动合法性核对
-/
def check_bd6e978d743a_53 : Rule := ⟨"交通运输主管部门、公路管理机构", .lawful, "依法", "履行职责"⟩
theorem rule_bd6e978d743a_53 (e : Evidence) :
    review check_bd6e978d743a_53 e = .met ↔ fulfilled check_bd6e978d743a_53 e :=
  met_iff check_bd6e978d743a_53 e
example : tests check_bd6e978d743a_53 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当按照国家有关规定推进实施长期护理保险制度，
行动与明示依据核对
-/
def check_d1e863f783fb_22 : Rule := ⟨"市、区县（自治县）人民政府", .reference, "按照国家有关规定", "推进实施长期护理保险制度"⟩
theorem rule_d1e863f783fb_22 (e : Evidence) :
    review check_d1e863f783fb_22 e = .met ↔ fulfilled check_d1e863f783fb_22 e :=
  met_iff check_d1e863f783fb_22 e
example : tests check_d1e863f783fb_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第七条（节选）　农村公路应当规范设置路长公示牌，
办理程度核对
-/
def check_ad3359e67892_7 : Rule := ⟨"农村公路", .quality, "规范", "设置路长公示牌"⟩
theorem rule_ad3359e67892_7 (e : Evidence) :
    review check_ad3359e67892_7 e = .met ↔ fulfilled check_ad3359e67892_7 e :=
  met_iff check_ad3359e67892_7 e
example : tests check_ad3359e67892_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第五条（节选）　农村社会成员都应当按规定参与农村初级卫生保健工作。
行动与明示依据核对
-/
def check_d6e6436cdffa_5 : Rule := ⟨"农村社会成员都", .reference, "按规定", "参与农村初级卫生保健工作"⟩
theorem rule_d6e6436cdffa_5 (e : Evidence) :
    review check_d6e6436cdffa_5 e = .met ↔ fulfilled check_d6e6436cdffa_5 e :=
  met_iff check_d6e6436cdffa_5 e
example : tests check_d6e6436cdffa_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十五条（节选）　农村集体经济组织及其设立的公司、农民专业合作社等市场主体应当按照有关规定接受审计监督。
行动与明示依据核对
-/
def check_10fd189dace9_25 : Rule := ⟨"农村集体经济组织及其设立的公司、农民专业合作社等市场主体", .reference, "按照有关规定", "接受审计监督"⟩
theorem rule_10fd189dace9_25 (e : Evidence) :
    review check_10fd189dace9_25 e = .met ↔ fulfilled check_10fd189dace9_25 e :=
  met_iff check_10fd189dace9_25 e
example : tests check_10fd189dace9_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十四条（节选）　历史建筑应当按照保护规划和本市历史建筑修缮技术标准进行修缮。
行动与明示依据核对
-/
def check_ddf2fb5a196c_34 : Rule := ⟨"历史建筑", .reference, "按照保护规划和本市历史建筑修缮技术标准", "进行修缮"⟩
theorem rule_ddf2fb5a196c_34 (e : Evidence) :
    review check_ddf2fb5a196c_34 e = .met ↔ fulfilled check_ddf2fb5a196c_34 e :=
  met_iff check_ddf2fb5a196c_34 e
example : tests check_ddf2fb5a196c_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第三十条（节选）　行业协会、商会应当主动维护市场公平竞争秩序，
办理程度核对
-/
def check_1e0c451093a7_30 : Rule := ⟨"行业协会、商会", .quality, "主动", "维护市场公平竞争秩序"⟩
theorem rule_1e0c451093a7_30 (e : Evidence) :
    review check_1e0c451093a7_30 e = .met ↔ fulfilled check_1e0c451093a7_30 e :=
  met_iff check_1e0c451093a7_30 e
example : tests check_1e0c451093a7_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第三条（节选）　反间谍工作应当严格遵守法定权限和程序，
办理程度核对
-/
def check_60242b3cbdaf_3 : Rule := ⟨"反间谍工作", .quality, "严格", "遵守法定权限和程序"⟩
theorem rule_60242b3cbdaf_3 (e : Evidence) :
    review check_60242b3cbdaf_3 e = .met ↔ fulfilled check_60242b3cbdaf_3 e :=
  met_iff check_60242b3cbdaf_3 e
example : tests check_60242b3cbdaf_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十三条（节选）　人大常委会决定任命、任命、批准任命的国家机关工作人员，应当严格遵守宪法、法律、法规，
办理程度核对
-/
def check_d247b3f1c772_33 : Rule := ⟨"人大常委会决定任命、任命、批准任命的国家机关工作人员，", .quality, "严格", "遵守宪法、法律、法规"⟩
theorem rule_d247b3f1c772_33 (e : Evidence) :
    review check_d247b3f1c772_33 e = .met ↔ fulfilled check_d247b3f1c772_33 e :=
  met_iff check_d247b3f1c772_33 e
example : tests check_d247b3f1c772_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十五条（节选）　因行政机关作出的具体行政行为导致土地房屋权属登记错误，给权利人造成损失的，作出具体行政行为的行政机关应当依法承担赔偿责任。
行动合法性核对
-/
def check_093e81c0475a_95 : Rule := ⟨"因行政机关作出的具体行政行为导致土地房屋权属登记错误，给权利人造成损失的，作出具体行政行为的行政机关", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_093e81c0475a_95 (e : Evidence) :
    review check_093e81c0475a_95 e = .met ↔ fulfilled check_093e81c0475a_95 e :=
  met_iff check_093e81c0475a_95 e
example : tests check_093e81c0475a_95 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十七条（节选）　申请人以隐瞒真实情况、提交虚假材料等非法手段获取土地房屋登记，给权利人造成损失的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_093e81c0475a_97 : Rule := ⟨"申请人以隐瞒真实情况、提交虚假材料等非法手段获取土地房屋登记，给权利人造成损失的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_093e81c0475a_97 (e : Evidence) :
    review check_093e81c0475a_97 e = .met ↔ fulfilled check_093e81c0475a_97 e :=
  met_iff check_093e81c0475a_97 e
example : tests check_093e81c0475a_97 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十条（节选）　集体经营性建设用地使用权人应当按照国土空间规划确定的用途使用土地。
行动与明示依据核对
-/
def check_22e4e7aa1373_50 : Rule := ⟨"集体经营性建设用地使用权人", .reference, "按照国土空间规划确定的用途", "使用土地"⟩
theorem rule_22e4e7aa1373_50 (e : Evidence) :
    review check_22e4e7aa1373_50 e = .met ↔ fulfilled check_22e4e7aa1373_50 e :=
  met_iff check_22e4e7aa1373_50 e
example : tests check_22e4e7aa1373_50 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十条（节选）　起草与市场主体生产经营活动密切相关的法规草案，应当充分听取市场主体、行业协会、商会的意见。
办理程度核对
-/
def check_6e1533977beb_20 : Rule := ⟨"起草与市场主体生产经营活动密切相关的法规草案，", .quality, "充分", "听取市场主体、行业协会、商会的意见"⟩
theorem rule_6e1533977beb_20 (e : Evidence) :
    review check_6e1533977beb_20 e = .met ↔ fulfilled check_6e1533977beb_20 e :=
  met_iff check_6e1533977beb_20 e
example : tests check_6e1533977beb_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十九条（节选）　参与金融活动的各类组织应当依法承担金融风险处置主体责任，
行动合法性核对
-/
def check_c676c9272f7e_29 : Rule := ⟨"参与金融活动的各类组织", .lawful, "依法", "承担金融风险处置主体责任"⟩
theorem rule_c676c9272f7e_29 (e : Evidence) :
    review check_c676c9272f7e_29 e = .met ↔ fulfilled check_c676c9272f7e_29 e :=
  met_iff check_c676c9272f7e_29 e
example : tests check_c676c9272f7e_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十五条（节选）　城市新区的建设应当合理安排各类规划建设用地，
办理程度核对
-/
def check_be7bfb6ca5d0_35 : Rule := ⟨"城市新区的建设", .quality, "合理", "安排各类规划建设用地"⟩
theorem rule_be7bfb6ca5d0_35 (e : Evidence) :
    review check_be7bfb6ca5d0_35 e = .met ↔ fulfilled check_be7bfb6ca5d0_35 e :=
  met_iff check_be7bfb6ca5d0_35 e
example : tests check_be7bfb6ca5d0_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十二条（节选）　市、区县（自治县）人民政府及其规划编制部门在编制国土空间规划等规划时，应当充分考虑本市自然地貌形态、气象条件，
办理程度核对
-/
def check_01c5111672d9_12 : Rule := ⟨"市、区县（自治县）人民政府及其规划编制部门在编制国土空间规划等规划时，", .quality, "充分", "考虑本市自然地貌形态、气象条件"⟩
theorem rule_01c5111672d9_12 (e : Evidence) :
    review check_01c5111672d9_12 e = .met ↔ fulfilled check_01c5111672d9_12 e :=
  met_iff check_01c5111672d9_12 e
example : tests check_01c5111672d9_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十九条（节选）　电力调度应当优先安排清洁能源发电上网，
行动优先性核对
-/
def check_01c5111672d9_29 : Rule := ⟨"电力调度", .priority, "优先", "安排清洁能源发电上网"⟩
theorem rule_01c5111672d9_29 (e : Evidence) :
    review check_01c5111672d9_29 e = .met ↔ fulfilled check_01c5111672d9_29 e :=
  met_iff check_01c5111672d9_29 e
example : tests check_01c5111672d9_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十七条（节选）　建筑垃圾、砂石、渣土、河沙等易产生扬尘的露天堆场、仓库，应当按规定设置密闭围挡并覆盖、配备吸尘喷淋设施，
行动与明示依据核对
-/
def check_01c5111672d9_57 : Rule := ⟨"建筑垃圾、砂石、渣土、河沙等易产生扬尘的露天堆场、仓库，", .reference, "按规定", "设置密闭围挡并覆盖、配备吸尘喷淋设施"⟩
theorem rule_01c5111672d9_57 (e : Evidence) :
    review check_01c5111672d9_57 e = .met ↔ fulfilled check_01c5111672d9_57 e :=
  met_iff check_01c5111672d9_57 e
example : tests check_01c5111672d9_57 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第三条（节选）　机构编制、公务员管理、财政、人力社保、数据等单位和部门，应当按照各自职责做好行政执法有关保障工作。
行动与明示依据核对
-/
def check_e4b13ef22c8d_3 : Rule := ⟨"机构编制、公务员管理、财政、人力社保、数据等单位和部门，", .reference, "按照各自职责", "做好行政执法有关保障工作"⟩
theorem rule_e4b13ef22c8d_3 (e : Evidence) :
    review check_e4b13ef22c8d_3 e = .met ↔ fulfilled check_e4b13ef22c8d_3 e :=
  met_iff check_e4b13ef22c8d_3 e
example : tests check_e4b13ef22c8d_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十五条（节选）　大足石刻保护管理机构应当合理确定各个景点的环境容量和游览路线，
办理程度核对
-/
def check_b84bd87824c1_25 : Rule := ⟨"大足石刻保护管理机构", .quality, "合理", "确定各个景点的环境容量和游览路线"⟩
theorem rule_b84bd87824c1_25 (e : Evidence) :
    review check_b84bd87824c1_25 e = .met ↔ fulfilled check_b84bd87824c1_25 e :=
  met_iff check_b84bd87824c1_25 e
example : tests check_b84bd87824c1_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十二条（节选）　天然气管道建设工程和其他建设工程相邻相交时，建设工程双方应当按照安全规定保证建设工程安全，
行动与明示依据核对
-/
def check_bb459f0b56b4_12 : Rule := ⟨"天然气管道建设工程和其他建设工程相邻相交时，建设工程双方", .reference, "按照安全规定", "保证建设工程安全"⟩
theorem rule_bb459f0b56b4_12 (e : Evidence) :
    review check_bb459f0b56b4_12 e = .met ↔ fulfilled check_bb459f0b56b4_12 e :=
  met_iff check_bb459f0b56b4_12 e
example : tests check_bb459f0b56b4_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当依法加强安全生产管理，
行动合法性核对
-/
def check_a76a38920ba6_4 : Rule := ⟨"生产经营单位是安全生产的责任主体，", .lawful, "依法", "加强安全生产管理"⟩
theorem rule_a76a38920ba6_4 (e : Evidence) :
    review check_a76a38920ba6_4 e = .met ↔ fulfilled check_a76a38920ba6_4 e :=
  met_iff check_a76a38920ba6_4 e
example : tests check_a76a38920ba6_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十三条（节选）　任何单位和个人租用归侨、侨眷的私有房屋，必须依法签订和履行租赁合同。
行动合法性核对
-/
def check_9c2f813d52fd_13 : Rule := ⟨"任何单位和个人租用归侨、侨眷的私有房屋，", .lawful, "依法", "签订和履行租赁合同"⟩
theorem rule_9c2f813d52fd_13 (e : Evidence) :
    review check_9c2f813d52fd_13 e = .met ↔ fulfilled check_9c2f813d52fd_13 e :=
  met_iff check_9c2f813d52fd_13 e
example : tests check_9c2f813d52fd_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十七条（节选）　用人单位及归侨、侨眷职工应当依法参加当地的社会保险，
行动合法性核对
-/
def check_9c2f813d52fd_17 : Rule := ⟨"用人单位及归侨、侨眷职工", .lawful, "依法", "参加当地的社会保险"⟩
theorem rule_9c2f813d52fd_17 (e : Evidence) :
    review check_9c2f813d52fd_17 e = .met ↔ fulfilled check_9c2f813d52fd_17 e :=
  met_iff check_9c2f813d52fd_17 e
example : tests check_9c2f813d52fd_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十七条（节选）　区县（自治县）人民政府每年应当统一公布本行政区域内的村务公开目录。
办理程度核对
-/
def check_ec5f7c1f0bbc_27 : Rule := ⟨"区县（自治县）人民政府每年", .quality, "统一", "公布本行政区域内的村务公开目录"⟩
theorem rule_ec5f7c1f0bbc_27 (e : Evidence) :
    review check_ec5f7c1f0bbc_27 e = .met ↔ fulfilled check_ec5f7c1f0bbc_27 e :=
  met_iff check_ec5f7c1f0bbc_27 e
example : tests check_ec5f7c1f0bbc_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第十条（节选）　开展婚前医学检查业务的医疗保健机构应当依法提供保健服务，
行动合法性核对
-/
def check_e957d3c4857e_10 : Rule := ⟨"开展婚前医学检查业务的医疗保健机构", .lawful, "依法", "提供保健服务"⟩
theorem rule_e957d3c4857e_10 (e : Evidence) :
    review check_e957d3c4857e_10 e = .met ↔ fulfilled check_e957d3c4857e_10 e :=
  met_iff check_e957d3c4857e_10 e
example : tests check_e957d3c4857e_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十条（节选）　审计、财政部门应当依法对就业专项资金的使用和管理情况进行监督检查。
行动合法性核对
-/
def check_e3ea40d64a96_10 : Rule := ⟨"审计、财政部门", .lawful, "依法", "对就业专项资金的使用和管理情况进行监督检查"⟩
theorem rule_e3ea40d64a96_10 (e : Evidence) :
    review check_e3ea40d64a96_10 e = .met ↔ fulfilled check_e3ea40d64a96_10 e :=
  met_iff check_e3ea40d64a96_10 e
example : tests check_e3ea40d64a96_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当积极推进创业培训工作，
办理程度核对
-/
def check_e3ea40d64a96_19 : Rule := ⟨"市、区县（自治县）人民政府", .quality, "积极", "推进创业培训工作"⟩
theorem rule_e3ea40d64a96_19 (e : Evidence) :
    review check_e3ea40d64a96_19 e = .met ↔ fulfilled check_e3ea40d64a96_19 e :=
  met_iff check_e3ea40d64a96_19 e
example : tests check_e3ea40d64a96_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第八条（节选）　人民法院、人民检察院应当依法行使审判权、检察权，
行动合法性核对
-/
def check_0efdf1de99bd_8 : Rule := ⟨"人民法院、人民检察院", .lawful, "依法", "行使审判权、检察权"⟩
theorem rule_0efdf1de99bd_8 (e : Evidence) :
    review check_0efdf1de99bd_8 e = .met ↔ fulfilled check_0efdf1de99bd_8 e :=
  met_iff check_0efdf1de99bd_8 e
example : tests check_0efdf1de99bd_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十六条（节选）　从事各项建筑活动的当事人，应当依法签订合同并认真履行。
行动合法性核对
-/
def check_9502480e74c6_26 : Rule := ⟨"从事各项建筑活动的当事人，", .lawful, "依法", "签订合同并认真履行"⟩
theorem rule_9502480e74c6_26 (e : Evidence) :
    review check_9502480e74c6_26 e = .met ↔ fulfilled check_9502480e74c6_26 e :=
  met_iff check_9502480e74c6_26 e
example : tests check_9502480e74c6_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十一条（节选）　在建筑活动中执行建设工程计价依据，编制工程造价成果文件等，应当依法接受市住房城乡建设主管部门的监督。
行动合法性核对
-/
def check_9502480e74c6_31 : Rule := ⟨"在建筑活动中执行建设工程计价依据，编制工程造价成果文件等，", .lawful, "依法", "接受市住房城乡建设主管部门的监督"⟩
theorem rule_9502480e74c6_31 (e : Evidence) :
    review check_9502480e74c6_31 e = .met ↔ fulfilled check_9502480e74c6_31 e :=
  met_iff check_9502480e74c6_31 e
example : tests check_9502480e74c6_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十九条（节选）　开发区的规划建设应当严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等环境保护规定，
办理程度核对
-/
def check_319d75fe0530_29 : Rule := ⟨"开发区的规划建设", .quality, "严格", "遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等环境保护规定"⟩
theorem rule_319d75fe0530_29 (e : Evidence) :
    review check_319d75fe0530_29 e = .met ↔ fulfilled check_319d75fe0530_29 e :=
  met_iff check_319d75fe0530_29 e
example : tests check_319d75fe0530_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第二十条（节选）　罚款和没收财物，应当按规定出具重庆市财政部门统一制发的罚没收据。
行动与明示依据核对
-/
def check_bf225a005086_20 : Rule := ⟨"罚款和没收财物，", .reference, "按规定", "出具重庆市财政部门统一制发的罚没收据"⟩
theorem rule_bf225a005086_20 (e : Evidence) :
    review check_bf225a005086_20 e = .met ↔ fulfilled check_bf225a005086_20 e :=
  met_iff check_bf225a005086_20 e
example : tests check_bf225a005086_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十条（节选）　发展改革、有关行业主管部门应当依法对招标人、投标人、招标代理机构及其从业人员、评标专家、招标投标交易场所运行服务机构等违法违规行为进行记录并公示。
行动合法性核对
-/
def check_52e643524797_60 : Rule := ⟨"发展改革、有关行业主管部门", .lawful, "依法", "对招标人、投标人、招标代理机构及其从业人员、评标专家、招标投标交易场所运行服务机构等违法违规行为进行记录并公示"⟩
theorem rule_52e643524797_60 (e : Evidence) :
    review check_52e643524797_60 e = .met ↔ fulfilled check_52e643524797_60 e :=
  met_iff check_52e643524797_60 e
example : tests check_52e643524797_60 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十一条（节选）　提供人工智能研发、应用、服务的个人、组织应当严格遵守国家有关法律、法规规定，
办理程度核对
-/
def check_6bd4072b5580_31 : Rule := ⟨"提供人工智能研发、应用、服务的个人、组织", .quality, "严格", "遵守国家有关法律、法规规定"⟩
theorem rule_6bd4072b5580_31 (e : Evidence) :
    review check_6bd4072b5580_31 e = .met ↔ fulfilled check_6bd4072b5580_31 e :=
  met_iff check_6bd4072b5580_31 e
example : tests check_6bd4072b5580_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十四条（节选）　旅行社应当按照国家有关规定交纳旅游服务质量保证金，
行动与明示依据核对
-/
def check_f9de6045d20c_44 : Rule := ⟨"旅行社", .reference, "按照国家有关规定", "交纳旅游服务质量保证金"⟩
theorem rule_f9de6045d20c_44 (e : Evidence) :
    review check_f9de6045d20c_44 e = .met ↔ fulfilled check_f9de6045d20c_44 e :=
  met_iff check_f9de6045d20c_44 e
example : tests check_f9de6045d20c_44 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十五条（节选）　智能网联汽车相关企业应当依法建立健全个人信息保护制度，
行动合法性核对
-/
def check_9b47cd5a9146_35 : Rule := ⟨"智能网联汽车相关企业", .lawful, "依法", "建立健全个人信息保护制度"⟩
theorem rule_9b47cd5a9146_35 (e : Evidence) :
    review check_9b47cd5a9146_35 e = .met ↔ fulfilled check_9b47cd5a9146_35 e :=
  met_iff check_9b47cd5a9146_35 e
example : tests check_9b47cd5a9146_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十五条（节选）　委托监护应当充分考虑受委托监护人的家庭环境、经济状况、道德品质等基本情况，
办理程度核对
-/
def check_3319b6f498f7_15 : Rule := ⟨"委托监护", .quality, "充分", "考虑受委托监护人的家庭环境、经济状况、道德品质等基本情况"⟩
theorem rule_3319b6f498f7_15 (e : Evidence) :
    review check_3319b6f498f7_15 e = .met ↔ fulfilled check_3319b6f498f7_15 e :=
  met_iff check_3319b6f498f7_15 e
example : tests check_3319b6f498f7_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十八条（节选）　人民法院审理继承案件，应当依法保护未成年人的继承权和受遗赠权。
行动合法性核对
-/
def check_3319b6f498f7_48 : Rule := ⟨"人民法院审理继承案件，", .lawful, "依法", "保护未成年人的继承权和受遗赠权"⟩
theorem rule_3319b6f498f7_48 (e : Evidence) :
    review check_3319b6f498f7_48 e = .met ↔ fulfilled check_3319b6f498f7_48 e :=
  met_iff check_3319b6f498f7_48 e
example : tests check_3319b6f498f7_48 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十四条（节选）　市、区县（自治县）标准化行政主管部门和有关行政主管部门应当依法开展标准宣传、培训和研究，
行动合法性核对
-/
def check_3439c55e06f6_34 : Rule := ⟨"市、区县（自治县）标准化行政主管部门和有关行政主管部门", .lawful, "依法", "开展标准宣传、培训和研究"⟩
theorem rule_3439c55e06f6_34 (e : Evidence) :
    review check_3439c55e06f6_34 e = .met ↔ fulfilled check_3439c55e06f6_34 e :=
  met_iff check_3439c55e06f6_34 e
example : tests check_3439c55e06f6_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第八条（节选）　报刊、广播、电视、互联网等媒体应当依法开展档案公益宣传，
行动合法性核对
-/
def check_c2fc4ef72123_8 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .lawful, "依法", "开展档案公益宣传"⟩
theorem rule_c2fc4ef72123_8 (e : Evidence) :
    review check_c2fc4ef72123_8 e = .met ↔ fulfilled check_c2fc4ef72123_8 e :=
  met_iff check_c2fc4ef72123_8 e
example : tests check_c2fc4ef72123_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十四条（节选）　档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_c2fc4ef72123_24 : Rule := ⟨"档案馆提供社会利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_c2fc4ef72123_24 (e : Evidence) :
    review check_c2fc4ef72123_24 e = .met ↔ fulfilled check_c2fc4ef72123_24 e :=
  met_iff check_c2fc4ef72123_24 e
example : tests check_c2fc4ef72123_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第五条（节选）　机关、社会团体、企业事业单位、居（村）民委员会和其他组织，应当积极宣传殡葬改革，
办理程度核对
-/
def check_30103694f75a_5 : Rule := ⟨"机关、社会团体、企业事业单位、居（村）民委员会和其他组织，", .quality, "积极", "宣传殡葬改革"⟩
theorem rule_30103694f75a_5 (e : Evidence) :
    review check_30103694f75a_5 e = .met ↔ fulfilled check_30103694f75a_5 e :=
  met_iff check_30103694f75a_5 e
example : tests check_30103694f75a_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第三条（节选）　民兵、预备役人员应当依法参加民兵、预备役活动，
行动合法性核对
-/
def check_dd5608711513_3 : Rule := ⟨"民兵、预备役人员", .lawful, "依法", "参加民兵、预备役活动"⟩
theorem rule_dd5608711513_3 (e : Evidence) :
    review check_dd5608711513_3 e = .met ↔ fulfilled check_dd5608711513_3 e :=
  met_iff check_dd5608711513_3 e
example : tests check_dd5608711513_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十三条（节选）　运输机场发生突发事件，有关地方人民政府及行政部门、机场管理机构等单位应当按照应急预案的要求开展应急处置和救援。
行动与明示依据核对
-/
def check_aeaff8dfa986_23 : Rule := ⟨"运输机场发生突发事件，有关地方人民政府及行政部门、机场管理机构等单位", .reference, "按照应急预案的要求", "开展应急处置和救援"⟩
theorem rule_aeaff8dfa986_23 (e : Evidence) :
    review check_aeaff8dfa986_23 e = .met ↔ fulfilled check_aeaff8dfa986_23 e :=
  met_iff check_aeaff8dfa986_23 e
example : tests check_aeaff8dfa986_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十二条（节选）　载客船舶应当按照标准配备救生设施。
行动与明示依据核对
-/
def check_9ab1719119f5_12 : Rule := ⟨"载客船舶", .reference, "按照标准", "配备救生设施"⟩
theorem rule_9ab1719119f5_12 (e : Evidence) :
    review check_9ab1719119f5_12 e = .met ↔ fulfilled check_9ab1719119f5_12 e :=
  met_iff check_9ab1719119f5_12 e
example : tests check_9ab1719119f5_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十七条（节选）　经营水路运输业务，应当依法办理水路运输业务经营许可。
行动合法性核对
-/
def check_fe14586dbbc0_17 : Rule := ⟨"经营水路运输业务，", .lawful, "依法", "办理水路运输业务经营许可"⟩
theorem rule_fe14586dbbc0_17 (e : Evidence) :
    review check_fe14586dbbc0_17 e = .met ↔ fulfilled check_fe14586dbbc0_17 e :=
  met_iff check_fe14586dbbc0_17 e
example : tests check_fe14586dbbc0_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十三条（节选）　市、区县（自治县）城市管理部门应当按照规定做好城镇河道垃圾的清理，
行动与明示依据核对
-/
def check_d67616795869_13 : Rule := ⟨"市、区县（自治县）城市管理部门", .reference, "按照规定", "做好城镇河道垃圾的清理"⟩
theorem rule_d67616795869_13 (e : Evidence) :
    review check_d67616795869_13 e = .met ↔ fulfilled check_d67616795869_13 e :=
  met_iff check_d67616795869_13 e
example : tests check_d67616795869_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第六条（节选）　律师事务所、基层法律服务所和公证机构、司法鉴定机构等法律服务机构应当积极履行法律援助义务，
办理程度核对
-/
def check_f6e3715d753a_6 : Rule := ⟨"律师事务所、基层法律服务所和公证机构、司法鉴定机构等法律服务机构", .quality, "积极", "履行法律援助义务"⟩
theorem rule_f6e3715d753a_6 (e : Evidence) :
    review check_f6e3715d753a_6 e = .met ↔ fulfilled check_f6e3715d753a_6 e :=
  met_iff check_f6e3715d753a_6 e
example : tests check_f6e3715d753a_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十一条（节选）　具备自然保护区建立条件的湿地，应当依法建立湿地自然保护区。
行动合法性核对
-/
def check_9640681e89ec_21 : Rule := ⟨"具备自然保护区建立条件的湿地，", .lawful, "依法", "建立湿地自然保护区"⟩
theorem rule_9640681e89ec_21 (e : Evidence) :
    review check_9640681e89ec_21 e = .met ↔ fulfilled check_9640681e89ec_21 e :=
  met_iff check_9640681e89ec_21 e
example : tests check_9640681e89ec_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十条（节选）　血站应当按照献血工作年度计划实施献血宣传工作，
行动与明示依据核对
-/
def check_fb96d22bf72a_10 : Rule := ⟨"血站", .reference, "按照献血工作年度计划", "实施献血宣传工作"⟩
theorem rule_fb96d22bf72a_10 (e : Evidence) :
    review check_fb96d22bf72a_10 e = .met ↔ fulfilled check_fb96d22bf72a_10 e :=
  met_iff check_fb96d22bf72a_10 e
example : tests check_fb96d22bf72a_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第三十三条（节选）　生态文明宣传教育工作情况应当依法纳入市级生态环境保护督察内容。
行动合法性核对
-/
def check_37dd5b3ab33a_33 : Rule := ⟨"生态文明宣传教育工作情况", .lawful, "依法", "纳入市级生态环境保护督察内容"⟩
theorem rule_37dd5b3ab33a_33 (e : Evidence) :
    review check_37dd5b3ab33a_33 e = .met ↔ fulfilled check_37dd5b3ab33a_33 e :=
  met_iff check_37dd5b3ab33a_33 e
example : tests check_37dd5b3ab33a_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_087a2ec4ec71_10 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_087a2ec4ec71_10 (e : Evidence) :
    review check_087a2ec4ec71_10 e = .met ↔ fulfilled check_087a2ec4ec71_10 e :=
  met_iff check_087a2ec4ec71_10 e
example : tests check_087a2ec4ec71_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第八条（节选）　其他有关部门应当按照各自职责开展矛盾纠纷化解工作，
行动与明示依据核对
-/
def check_1200e13e8daf_8 : Rule := ⟨"其他有关部门", .reference, "按照各自职责", "开展矛盾纠纷化解工作"⟩
theorem rule_1200e13e8daf_8 (e : Evidence) :
    review check_1200e13e8daf_8 e = .met ↔ fulfilled check_1200e13e8daf_8 e :=
  met_iff check_1200e13e8daf_8 e
example : tests check_1200e13e8daf_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第七条（节选）　取得矿业权应当依法缴纳矿业权出让收益。
行动合法性核对
-/
def check_6a8481b08d26_7 : Rule := ⟨"取得矿业权", .lawful, "依法", "缴纳矿业权出让收益"⟩
theorem rule_6a8481b08d26_7 (e : Evidence) :
    review check_6a8481b08d26_7 e = .met ↔ fulfilled check_6a8481b08d26_7 e :=
  met_iff check_6a8481b08d26_7 e
example : tests check_6a8481b08d26_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十四条（节选）　其他有关部门应当按照职责分工开展各行业、各领域的诚信主题教育活动。
行动与明示依据核对
-/
def check_380fb232551f_14 : Rule := ⟨"其他有关部门", .reference, "按照职责分工", "开展各行业、各领域的诚信主题教育活动"⟩
theorem rule_380fb232551f_14 (e : Evidence) :
    review check_380fb232551f_14 e = .met ↔ fulfilled check_380fb232551f_14 e :=
  met_iff check_380fb232551f_14 e
example : tests check_380fb232551f_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十二条（节选）　过渡性安置应当合理考虑住房、食品、医疗卫生、教育等公共服务和产品供给，
办理程度核对
-/
def check_423c1931157d_62 : Rule := ⟨"过渡性安置", .quality, "合理", "考虑住房、食品、医疗卫生、教育等公共服务和产品供给"⟩
theorem rule_423c1931157d_62 (e : Evidence) :
    review check_423c1931157d_62 e = .met ↔ fulfilled check_423c1931157d_62 e :=
  met_iff check_423c1931157d_62 e
example : tests check_423c1931157d_62 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十条（节选）　收藏单位应当妥善开展收藏、保管、研究和展示等工作。
办理程度核对
-/
def check_460a103c8bc2_10 : Rule := ⟨"收藏单位", .quality, "妥善", "开展收藏、保管、研究和展示等工作"⟩
theorem rule_460a103c8bc2_10 (e : Evidence) :
    review check_460a103c8bc2_10 e = .met ↔ fulfilled check_460a103c8bc2_10 e :=
  met_iff check_460a103c8bc2_10 e
example : tests check_460a103c8bc2_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第二十三条（节选）　用人单位应当严格执行国家有关法律、法规的规定，
办理程度核对
-/
def check_a8a6f7291199_23 : Rule := ⟨"用人单位", .quality, "严格", "执行国家有关法律、法规的规定"⟩
theorem rule_a8a6f7291199_23 (e : Evidence) :
    review check_a8a6f7291199_23 e = .met ↔ fulfilled check_a8a6f7291199_23 e :=
  met_iff check_a8a6f7291199_23 e
example : tests check_a8a6f7291199_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第七条（节选）　轨道交通规划、建设、运营以及综合开发等活动，应当依法落实环境影响评价、污染防治等相关要求，
行动合法性核对
-/
def check_ffbbccced29c_7 : Rule := ⟨"轨道交通规划、建设、运营以及综合开发等活动，", .lawful, "依法", "落实环境影响评价、污染防治等相关要求"⟩
theorem rule_ffbbccced29c_7 (e : Evidence) :
    review check_ffbbccced29c_7 e = .met ↔ fulfilled check_ffbbccced29c_7 e :=
  met_iff check_ffbbccced29c_7 e
example : tests check_ffbbccced29c_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十条（节选）　城市道路应当按照道路建设标准设置人行道和人行横道线。
行动与明示依据核对
-/
def check_01e10a361e8c_30 : Rule := ⟨"城市道路", .reference, "按照道路建设标准", "设置人行道和人行横道线"⟩
theorem rule_01e10a361e8c_30 (e : Evidence) :
    review check_01e10a361e8c_30 e = .met ↔ fulfilled check_01e10a361e8c_30 e :=
  met_iff check_01e10a361e8c_30 e
example : tests check_01e10a361e8c_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十三条（节选）　机动车在道路上发生故障、交通事故，难以移动的,应当按照规定采取安全警示措施。
行动与明示依据核对
-/
def check_01e10a361e8c_43 : Rule := ⟨"机动车在道路上发生故障、交通事故，难以移动的,", .reference, "按照规定", "采取安全警示措施"⟩
theorem rule_01e10a361e8c_43 (e : Evidence) :
    review check_01e10a361e8c_43 e = .met ↔ fulfilled check_01e10a361e8c_43 e :=
  met_iff check_01e10a361e8c_43 e
example : tests check_01e10a361e8c_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十三条（节选）　市、区县（自治县）负有安全生产监督管理职责的部门应当按照权限加强对地方铁路建设单位、铁路运输企业安全生产状况的监督管理。
行动与明示依据核对
-/
def check_a86ce9b2de09_13 : Rule := ⟨"市、区县（自治县）负有安全生产监督管理职责的部门", .reference, "按照权限", "加强对地方铁路建设单位、铁路运输企业安全生产状况的监督管理"⟩
theorem rule_a86ce9b2de09_13 (e : Evidence) :
    review check_a86ce9b2de09_13 e = .met ↔ fulfilled check_a86ce9b2de09_13 e :=
  met_iff check_a86ce9b2de09_13 e
example : tests check_a86ce9b2de09_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十八条（节选）　铁路线路安全保护区范围应当依法纳入地方国土空间规划。
行动合法性核对
-/
def check_a86ce9b2de09_18 : Rule := ⟨"铁路线路安全保护区范围", .lawful, "依法", "纳入地方国土空间规划"⟩
theorem rule_a86ce9b2de09_18 (e : Evidence) :
    review check_a86ce9b2de09_18 e = .met ↔ fulfilled check_a86ce9b2de09_18 e :=
  met_iff check_a86ce9b2de09_18 e
example : tests check_a86ce9b2de09_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十四条（节选）　编制防汛抗旱规划应当充分考虑本行政区域的国民经济和社会发展水平、水资源综合开发利用情况、洪旱规律和特点、防汛抗旱能力等，
办理程度核对
-/
def check_fc6ab9ce9327_14 : Rule := ⟨"编制防汛抗旱规划", .quality, "充分", "考虑本行政区域的国民经济和社会发展水平、水资源综合开发利用情况、洪旱规律和特点、防汛抗旱能力等"⟩
theorem rule_fc6ab9ce9327_14 (e : Evidence) :
    review check_fc6ab9ce9327_14 e = .met ↔ fulfilled check_fc6ab9ce9327_14 e :=
  met_iff check_fc6ab9ce9327_14 e
example : tests check_fc6ab9ce9327_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十七条（节选）　市、区县（自治县）政府在本级预算执行中，需要进行预算调整的，应当依法编制预算调整方案，
行动合法性核对
-/
def check_cba3fcc5f6a4_27 : Rule := ⟨"市、区县（自治县）政府在本级预算执行中，需要进行预算调整的，", .lawful, "依法", "编制预算调整方案"⟩
theorem rule_cba3fcc5f6a4_27 (e : Evidence) :
    review check_cba3fcc5f6a4_27 e = .met ↔ fulfilled check_cba3fcc5f6a4_27 e :=
  met_iff check_cba3fcc5f6a4_27 e
example : tests check_cba3fcc5f6a4_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十四条（节选）　风景名胜区内的林木，应当按照规定进行抚育管理。
行动与明示依据核对
-/
def check_582f013a7e63_24 : Rule := ⟨"风景名胜区内的林木，", .reference, "按照规定", "进行抚育管理"⟩
theorem rule_582f013a7e63_24 (e : Evidence) :
    review check_582f013a7e63_24 e = .met ↔ fulfilled check_582f013a7e63_24 e :=
  met_iff check_582f013a7e63_24 e
example : tests check_582f013a7e63_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十八条（节选）　风景名胜区内的河流、湖泊应当按风景名胜区规划要求进行保护或整修；
行动与明示依据核对
-/
def check_582f013a7e63_28 : Rule := ⟨"风景名胜区内的河流、湖泊", .reference, "按风景名胜区规划要求", "进行保护或整修"⟩
theorem rule_582f013a7e63_28 (e : Evidence) :
    review check_582f013a7e63_28 e = .met ↔ fulfilled check_582f013a7e63_28 e :=
  met_iff check_582f013a7e63_28 e
example : tests check_582f013a7e63_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十八条（节选）　在风景名胜区内从事经营活动，应当依法缴纳风景名胜资源有偿使用费。
行动合法性核对
-/
def check_582f013a7e63_38 : Rule := ⟨"在风景名胜区内从事经营活动，", .lawful, "依法", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_582f013a7e63_38 (e : Evidence) :
    review check_582f013a7e63_38 e = .met ↔ fulfilled check_582f013a7e63_38 e :=
  met_iff check_582f013a7e63_38 e
example : tests check_582f013a7e63_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
