import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十五条（节选）　中医医疗机构和药品经营者对医疗效果和药品性能、功能等方面不得作虚假或者引人误解的商业宣传。
直接禁止行为
-/
def check_ff926fcc50f5_15 : Rule := ⟨.direct, "中医医疗机构和药品经营者对医疗效果和药品性能、功能等方面", "", "作虚假或者引人误解的商业宣传"⟩
theorem rule_ff926fcc50f5_15 (e : Evidence) :
    review check_ff926fcc50f5_15 e = .conflict ↔ conflictFacts check_ff926fcc50f5_15 e :=
  conflict_iff check_ff926fcc50f5_15 e
example : tests check_ff926fcc50f5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十一条（节选）　乡镇人民代表大会主席团成员不得担任国家行政机关的职务。
直接禁止行为
-/
def check_a5e50f10c443_21 : Rule := ⟨.direct, "乡镇人民代表大会主席团成员", "", "担任国家行政机关的职务"⟩
theorem rule_a5e50f10c443_21 (e : Evidence) :
    review check_a5e50f10c443_21 e = .conflict ↔ conflictFacts check_a5e50f10c443_21 e :=
  conflict_iff check_a5e50f10c443_21 e
example : tests check_a5e50f10c443_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十二条（节选）　禁止任何人进入地质公园的核心区。
直接禁止行为
-/
def check_c8471662bcb3_12 : Rule := ⟨.direct, "", "", "任何人进入地质公园的核心区"⟩
theorem rule_c8471662bcb3_12 (e : Evidence) :
    review check_c8471662bcb3_12 e = .conflict ↔ conflictFacts check_c8471662bcb3_12 e :=
  conflict_iff check_c8471662bcb3_12 e
example : tests check_c8471662bcb3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十五条（节选）　禁止在过渡区开展旅游和生产经营活动。
直接禁止行为
-/
def check_c8471662bcb3_15 : Rule := ⟨.direct, "", "", "在过渡区开展旅游和生产经营活动"⟩
theorem rule_c8471662bcb3_15 (e : Evidence) :
    review check_c8471662bcb3_15 e = .conflict ↔ conflictFacts check_c8471662bcb3_15 e :=
  conflict_iff check_c8471662bcb3_15 e
example : tests check_c8471662bcb3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十条（节选）　严禁开设与地质公园保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_c8471662bcb3_20 : Rule := ⟨.direct, "", "", "开设与地质公园保护方向不一致的参观、旅游项目"⟩
theorem rule_c8471662bcb3_20 (e : Evidence) :
    review check_c8471662bcb3_20 e = .conflict ↔ conflictFacts check_c8471662bcb3_20 e :=
  conflict_iff check_c8471662bcb3_20 e
example : tests check_c8471662bcb3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十三条（节选）　禁止任何单位或者个人向五大连池池区排放污水。
直接禁止行为
-/
def check_c8471662bcb3_23 : Rule := ⟨.direct, "", "", "任何单位或者个人向五大连池池区排放污水"⟩
theorem rule_c8471662bcb3_23 (e : Evidence) :
    review check_c8471662bcb3_23 e = .conflict ↔ conflictFacts check_c8471662bcb3_23 e :=
  conflict_iff check_c8471662bcb3_23 e
example : tests check_c8471662bcb3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十六条（节选）　产品质量监督部门或者其他国家机关以及产品质量检验机构不得向社会推荐生产者的产品；
直接禁止行为
-/
def check_d5e72f3df432_16 : Rule := ⟨.direct, "产品质量监督部门或者其他国家机关以及产品质量检验机构", "", "向社会推荐生产者的产品"⟩
theorem rule_d5e72f3df432_16 (e : Evidence) :
    review check_d5e72f3df432_16 e = .conflict ↔ conflictFacts check_d5e72f3df432_16 e :=
  conflict_iff check_d5e72f3df432_16 e
example : tests check_d5e72f3df432_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第六条（节选）　地区人大工委组成人员不得担任国家行政机关、监察机关、审判机关、检察机关的职务。
直接禁止行为
-/
def check_4327833460a0_6 : Rule := ⟨.direct, "地区人大工委组成人员", "", "担任国家行政机关、监察机关、审判机关、检察机关的职务"⟩
theorem rule_4327833460a0_6 (e : Evidence) :
    review check_4327833460a0_6 e = .conflict ↔ conflictFacts check_4327833460a0_6 e :=
  conflict_iff check_4327833460a0_6 e
example : tests check_4327833460a0_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十四条（节选）　会议主持人宣布议案交付表决后，常务委员会组成人员不得再对该议案发表意见。
直接禁止行为
-/
def check_7e6495edd671_54 : Rule := ⟨.direct, "会议主持人宣布议案交付表决后，常务委员会组成人员", "", "再对该议案发表意见"⟩
theorem rule_7e6495edd671_54 (e : Evidence) :
    review check_7e6495edd671_54 e = .conflict ↔ conflictFacts check_7e6495edd671_54 e :=
  conflict_iff check_7e6495edd671_54 e
example : tests check_7e6495edd671_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十二条（节选）　职工代表依法行使权利，任何组织和个人不得对其进行压制、阻挠和打击报复。
直接禁止行为
-/
def check_6093593b1cdf_22 : Rule := ⟨.direct, "职工代表依法行使权利，任何组织和个人", "", "对其进行压制、阻挠和打击报复"⟩
theorem rule_6093593b1cdf_22 (e : Evidence) :
    review check_6093593b1cdf_22 e = .conflict ↔ conflictFacts check_6093593b1cdf_22 e :=
  conflict_iff check_6093593b1cdf_22 e
example : tests check_6093593b1cdf_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第三十条（节选）　职工代表大会审议通过、决定的事项不得违反国家政策和法律、法规的规定。
直接禁止行为
-/
def check_6093593b1cdf_30 : Rule := ⟨.direct, "职工代表大会审议通过、决定的事项", "", "违反国家政策和法律、法规的规定"⟩
theorem rule_6093593b1cdf_30 (e : Evidence) :
    review check_6093593b1cdf_30 e = .conflict ↔ conflictFacts check_6093593b1cdf_30 e :=
  conflict_iff check_6093593b1cdf_30 e
example : tests check_6093593b1cdf_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十七条（节选）　县级以上人民政府和有关部门不得继续实施、变相恢复已经取消的行政权力事项。
直接禁止行为
-/
def check_d525f3e32ae3_27 : Rule := ⟨.direct, "县级以上人民政府和有关部门", "", "继续实施、变相恢复已经取消的行政权力事项"⟩
theorem rule_d525f3e32ae3_27 (e : Evidence) :
    review check_d525f3e32ae3_27 e = .conflict ↔ conflictFacts check_d525f3e32ae3_27 e :=
  conflict_iff check_d525f3e32ae3_27 e
example : tests check_d525f3e32ae3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十八条（节选）　清单之外不得违法实施或者以备案、证明、目录、计划、规划、指定、认证、年检等任何形式变相实施行政许可；
直接禁止行为
-/
def check_d525f3e32ae3_28 : Rule := ⟨.direct, "清单之外", "", "违法实施或者以备案、证明、目录、计划、规划、指定、认证、年检等任何形式变相实施行政许可"⟩
theorem rule_d525f3e32ae3_28 (e : Evidence) :
    review check_d525f3e32ae3_28 e = .conflict ↔ conflictFacts check_d525f3e32ae3_28 e :=
  conflict_iff check_d525f3e32ae3_28 e
example : tests check_d525f3e32ae3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十条（节选）　证明事项清单之外，政务服务机构和有关部门、公用企事业单位不得索要证明。
直接禁止行为
-/
def check_d525f3e32ae3_30 : Rule := ⟨.direct, "证明事项清单之外，政务服务机构和有关部门、公用企事业单位", "", "索要证明"⟩
theorem rule_d525f3e32ae3_30 (e : Evidence) :
    review check_d525f3e32ae3_30 e = .conflict ↔ conflictFacts check_d525f3e32ae3_30 e :=
  conflict_iff check_d525f3e32ae3_30 e
example : tests check_d525f3e32ae3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十三条（节选）　公用企事业单位和自然资源、住建、消防、人防等部门不得违背市场竞争原则强迫市场主体接受指定设计单位、采购单位、施工安装单位、监理单位等不合理条件。
直接禁止行为
-/
def check_d525f3e32ae3_63 : Rule := ⟨.direct, "公用企事业单位和自然资源、住建、消防、人防等部门", "", "违背市场竞争原则强迫市场主体接受指定设计单位、采购单位、施工安装单位、监理单位等不合理条件"⟩
theorem rule_d525f3e32ae3_63 (e : Evidence) :
    review check_d525f3e32ae3_63 e = .conflict ↔ conflictFacts check_d525f3e32ae3_63 e :=
  conflict_iff check_d525f3e32ae3_63 e
example : tests check_d525f3e32ae3_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十六条（节选）　任何部门、单位和个人，不得以任何理由截留或者挪用。
直接禁止行为
-/
def check_bb38994544c2_36 : Rule := ⟨.direct, "任何部门、单位和个人，", "", "以任何理由截留或者挪用"⟩
theorem rule_bb38994544c2_36 (e : Evidence) :
    review check_bb38994544c2_36 e = .conflict ↔ conflictFacts check_bb38994544c2_36 e :=
  conflict_iff check_bb38994544c2_36 e
example : tests check_bb38994544c2_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十四条（节选）　禁止伪造、涂改、转让、租借及买卖体育经营活动证件。
直接禁止行为
-/
def check_cb96892ab8e8_14 : Rule := ⟨.direct, "", "", "伪造、涂改、转让、租借及买卖体育经营活动证件"⟩
theorem rule_cb96892ab8e8_14 (e : Evidence) :
    review check_cb96892ab8e8_14 e = .conflict ↔ conflictFacts check_cb96892ab8e8_14 e :=
  conflict_iff check_cb96892ab8e8_14 e
example : tests check_cb96892ab8e8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十七条（节选）　体育经营活动项目、时间、地点不得随意改变。
直接禁止行为
-/
def check_cb96892ab8e8_17 : Rule := ⟨.direct, "体育经营活动项目、时间、地点", "", "随意改变"⟩
theorem rule_cb96892ab8e8_17 (e : Evidence) :
    review check_cb96892ab8e8_17 e = .conflict ↔ conflictFacts check_cb96892ab8e8_17 e :=
  conflict_iff check_cb96892ab8e8_17 e
example : tests check_cb96892ab8e8_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十九条（节选）　不得通过算法歧视、流量造假等行为影响市场秩序和社会秩序。
直接禁止行为
-/
def check_c60da1b0126d_39 : Rule := ⟨.direct, "", "", "通过算法歧视、流量造假等行为影响市场秩序和社会秩序"⟩
theorem rule_c60da1b0126d_39 (e : Evidence) :
    review check_c60da1b0126d_39 e = .conflict ↔ conflictFacts check_c60da1b0126d_39 e :=
  conflict_iff check_c60da1b0126d_39 e
example : tests check_c60da1b0126d_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第三十七条（节选）　担任领导职务的科技人员，不得利用职权侵占他人科技成果转化收益。
直接禁止行为
-/
def check_e2406d99cb28_37 : Rule := ⟨.direct, "担任领导职务的科技人员，", "", "利用职权侵占他人科技成果转化收益"⟩
theorem rule_e2406d99cb28_37 (e : Evidence) :
    review check_e2406d99cb28_37 e = .conflict ↔ conflictFacts check_e2406d99cb28_37 e :=
  conflict_iff check_e2406d99cb28_37 e
example : tests check_e2406d99cb28_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三十一条（节选）　国家机关及其工作人员不得指定或者变相指定安全技术防范产品的品牌、销售单位或者安全技术防范系统的设计、安装、运营服务单位；
直接禁止行为
-/
def check_4291c2ce2b84_31 : Rule := ⟨.direct, "国家机关及其工作人员", "", "指定或者变相指定安全技术防范产品的品牌、销售单位或者安全技术防范系统的设计、安装、运营服务单位"⟩
theorem rule_4291c2ce2b84_31 (e : Evidence) :
    review check_4291c2ce2b84_31 e = .conflict ↔ conflictFacts check_4291c2ce2b84_31 e :=
  conflict_iff check_4291c2ce2b84_31 e
example : tests check_4291c2ce2b84_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第六条（节选）　禁止任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_847340ced319_6 : Rule := ⟨.direct, "", "", "任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆"⟩
theorem rule_847340ced319_6 (e : Evidence) :
    review check_847340ced319_6 e = .conflict ↔ conflictFacts check_847340ced319_6 e :=
  conflict_iff check_847340ced319_6 e
example : tests check_847340ced319_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十三条（节选）　公路建设的设计、施工和监理单位，不得转包业务。
直接禁止行为
-/
def check_847340ced319_13 : Rule := ⟨.direct, "公路建设的设计、施工和监理单位，", "", "转包业务"⟩
theorem rule_847340ced319_13 (e : Evidence) :
    review check_847340ced319_13 e = .conflict ↔ conflictFacts check_847340ced319_13 e :=
  conflict_iff check_847340ced319_13 e
example : tests check_847340ced319_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十五条（节选）　禁止将公路作为检验车辆制动性能的试车场地。
直接禁止行为
-/
def check_847340ced319_25 : Rule := ⟨.direct, "", "", "将公路作为检验车辆制动性能的试车场地"⟩
theorem rule_847340ced319_25 (e : Evidence) :
    review check_847340ced319_25 e = .conflict ↔ conflictFacts check_847340ced319_25 e :=
  conflict_iff check_847340ced319_25 e
example : tests check_847340ced319_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十七条（节选）　禁止采用暴力、胁迫、欺骗、贿选等不正当手段进行选举、表决。
直接禁止行为
-/
def check_dfdb2f762c2a_17 : Rule := ⟨.direct, "", "", "采用暴力、胁迫、欺骗、贿选等不正当手段进行选举、表决"⟩
theorem rule_dfdb2f762c2a_17 (e : Evidence) :
    review check_dfdb2f762c2a_17 e = .conflict ↔ conflictFacts check_dfdb2f762c2a_17 e :=
  conflict_iff check_dfdb2f762c2a_17 e
example : tests check_dfdb2f762c2a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第七条（节选）　人力资源和社会保障行政部门依法实施劳动保障监察，任何组织、个人不得非法干预或者阻挠。
直接禁止行为
-/
def check_87247e0a3ac6_7 : Rule := ⟨.direct, "人力资源和社会保障行政部门依法实施劳动保障监察，任何组织、个人", "", "非法干预或者阻挠"⟩
theorem rule_87247e0a3ac6_7 (e : Evidence) :
    review check_87247e0a3ac6_7 e = .conflict ↔ conflictFacts check_87247e0a3ac6_7 e :=
  conflict_iff check_87247e0a3ac6_7 e
example : tests check_87247e0a3ac6_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第二十三条（节选）　医疗保障基金专款专用，任何组织和个人不得侵占或者挪用。
直接禁止行为
-/
def check_afcbd31cdcbd_23 : Rule := ⟨.direct, "医疗保障基金专款专用，任何组织和个人", "", "侵占或者挪用"⟩
theorem rule_afcbd31cdcbd_23 (e : Evidence) :
    review check_afcbd31cdcbd_23 e = .conflict ↔ conflictFacts check_afcbd31cdcbd_23 e :=
  conflict_iff check_afcbd31cdcbd_23 e
example : tests check_afcbd31cdcbd_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十五条（节选）　正式代表候选人以及与其有夫妻关系、直系血亲关系和三代以内旁系血亲关系的人不得担任监票人、计票人和流动票箱的工作人员。
直接禁止行为
-/
def check_187968d4aeae_45 : Rule := ⟨.direct, "正式代表候选人以及与其有夫妻关系、直系血亲关系和三代以内旁系血亲关系的人", "", "担任监票人、计票人和流动票箱的工作人员"⟩
theorem rule_187968d4aeae_45 (e : Evidence) :
    review check_187968d4aeae_45 e = .conflict ↔ conflictFacts check_187968d4aeae_45 e :=
  conflict_iff check_187968d4aeae_45 e
example : tests check_187968d4aeae_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第五条（节选）　司法鉴定机构和司法鉴定人依法独立开展司法鉴定活动受法律保护，任何组织和个人不得非法干预。
直接禁止行为
-/
def check_a7757cac9279_5 : Rule := ⟨.direct, "司法鉴定机构和司法鉴定人依法独立开展司法鉴定活动受法律保护，任何组织和个人", "", "非法干预"⟩
theorem rule_a7757cac9279_5 (e : Evidence) :
    review check_a7757cac9279_5 e = .conflict ↔ conflictFacts check_a7757cac9279_5 e :=
  conflict_iff check_a7757cac9279_5 e
example : tests check_a7757cac9279_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第二十四条（节选）　司法鉴定机构统一受理司法鉴定委托，司法鉴定人不得私自接受司法鉴定委托。
直接禁止行为
-/
def check_a7757cac9279_24 : Rule := ⟨.direct, "司法鉴定机构统一受理司法鉴定委托，司法鉴定人", "", "私自接受司法鉴定委托"⟩
theorem rule_a7757cac9279_24 (e : Evidence) :
    review check_a7757cac9279_24 e = .conflict ↔ conflictFacts check_a7757cac9279_24 e :=
  conflict_iff check_a7757cac9279_24 e
example : tests check_a7757cac9279_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十条（节选）　未经省人民政府批准不得修改新区总体规划。
须事先取得批准
-/
def check_f25e31399f35_10 : Rule := ⟨.prior .approval, "未经省人民政府批准", "未经省人民政府批准", "修改新区总体规划"⟩
theorem rule_f25e31399f35_10 (e : Evidence) :
    review check_f25e31399f35_10 e = .conflict ↔ conflictFacts check_f25e31399f35_10 e :=
  conflict_iff check_f25e31399f35_10 e
example : tests check_f25e31399f35_10 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十六条（节选）　依法作出的规划、行政决定等不得随意改变。
直接禁止行为
-/
def check_f25e31399f35_56 : Rule := ⟨.direct, "依法作出的规划、行政决定等", "", "随意改变"⟩
theorem rule_f25e31399f35_56 (e : Evidence) :
    review check_f25e31399f35_56 e = .conflict ↔ conflictFacts check_f25e31399f35_56 e :=
  conflict_iff check_f25e31399f35_56 e
example : tests check_f25e31399f35_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第二十条（节选）　新成立或者变更法定代表人的供热单位申领《供热许可证》，其法定代表人或者股东不得为5年内有弃管记录的供热单位的法定代表人或者股东。
直接禁止行为
-/
def check_4e963ceef32e_20 : Rule := ⟨.direct, "新成立或者变更法定代表人的供热单位申领《供热许可证》，其法定代表人或者股东", "", "为5年内有弃管记录的供热单位的法定代表人或者股东"⟩
theorem rule_4e963ceef32e_20 (e : Evidence) :
    review check_4e963ceef32e_20 e = .conflict ↔ conflictFacts check_4e963ceef32e_20 e :=
  conflict_iff check_4e963ceef32e_20 e
example : tests check_4e963ceef32e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第二十五条（节选）　合同是供用热双方收交热费、投诉维权的法定依据，任何单位和个人不得随意拒签。
直接禁止行为
-/
def check_4e963ceef32e_25 : Rule := ⟨.direct, "合同是供用热双方收交热费、投诉维权的法定依据，任何单位和个人", "", "随意拒签"⟩
theorem rule_4e963ceef32e_25 (e : Evidence) :
    review check_4e963ceef32e_25 e = .conflict ↔ conflictFacts check_4e963ceef32e_25 e :=
  conflict_iff check_4e963ceef32e_25 e
example : tests check_4e963ceef32e_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十三条（节选）　主要街道两侧建筑物阳台和门窗外，不得吊挂、摆放影响观瞻的物品。
直接禁止行为
-/
def check_0de4efdd2590_13 : Rule := ⟨.direct, "主要街道两侧建筑物阳台和门窗外，", "", "吊挂、摆放影响观瞻的物品"⟩
theorem rule_0de4efdd2590_13 (e : Evidence) :
    review check_0de4efdd2590_13 e = .conflict ↔ conflictFacts check_0de4efdd2590_13 e :=
  conflict_iff check_0de4efdd2590_13 e
example : tests check_0de4efdd2590_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十六条（节选）　建筑垃圾不得擅自堆放、倾倒或者混入生活垃圾。
擅自行为限制
-/
def check_0de4efdd2590_36 : Rule := ⟨.unilateral, "建筑垃圾", "擅自", "堆放、倾倒或者混入生活垃圾"⟩
theorem rule_0de4efdd2590_36 (e : Evidence) :
    review check_0de4efdd2590_36 e = .conflict ↔ conflictFacts check_0de4efdd2590_36 e :=
  conflict_iff check_0de4efdd2590_36 e
example : tests check_0de4efdd2590_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十条（节选）　机动车在行驶过程中不得排放黑烟等明显可视大气污染物。
直接禁止行为
-/
def check_97badc8bd6e7_40 : Rule := ⟨.direct, "机动车在行驶过程中", "", "排放黑烟等明显可视大气污染物"⟩
theorem rule_97badc8bd6e7_40 (e : Evidence) :
    review check_97badc8bd6e7_40 e = .conflict ↔ conflictFacts check_97badc8bd6e7_40 e :=
  conflict_iff check_97badc8bd6e7_40 e
example : tests check_97badc8bd6e7_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十条（节选）　禁止生产和销售不符合产品质量标准、掺杂使假、有毒有害、过期变质、假冒伪劣的乳制品。
直接禁止行为
-/
def check_0256bb63654b_40 : Rule := ⟨.direct, "", "", "生产和销售不符合产品质量标准、掺杂使假、有毒有害、过期变质、假冒伪劣的乳制品"⟩
theorem rule_0256bb63654b_40 (e : Evidence) :
    review check_0256bb63654b_40 e = .conflict ↔ conflictFacts check_0256bb63654b_40 e :=
  conflict_iff check_0256bb63654b_40 e
example : tests check_0256bb63654b_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十六条（节选）　宗教团体、宗教院校、宗教活动场所以外的组织和个人不得以宗教名义组织开展放生活动。
直接禁止行为
-/
def check_38e54e2cbd06_36 : Rule := ⟨.direct, "宗教团体、宗教院校、宗教活动场所以外的组织和个人", "", "以宗教名义组织开展放生活动"⟩
theorem rule_38e54e2cbd06_36 (e : Evidence) :
    review check_38e54e2cbd06_36 e = .conflict ↔ conflictFacts check_38e54e2cbd06_36 e :=
  conflict_iff check_38e54e2cbd06_36 e
example : tests check_38e54e2cbd06_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_4c1bc09cc0a7_60 : Rule := ⟨.direct, "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_4c1bc09cc0a7_60 (e : Evidence) :
    review check_4c1bc09cc0a7_60 e = .conflict ↔ conflictFacts check_4c1bc09cc0a7_60 e :=
  conflict_iff check_4c1bc09cc0a7_60 e
example : tests check_4c1bc09cc0a7_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十五条（节选）　妇女对家庭的共有财产享有同其他家庭成员同样的占有、使用、收益、处分权利，其他家庭成员不得以妇女劳动收入少或者无劳动收入而加以限制或者剥夺。
直接禁止行为
-/
def check_2e9ac0e0265f_25 : Rule := ⟨.direct, "妇女对家庭的共有财产享有同其他家庭成员同样的占有、使用、收益、处分权利，其他家庭成员", "", "以妇女劳动收入少或者无劳动收入而加以限制或者剥夺"⟩
theorem rule_2e9ac0e0265f_25 (e : Evidence) :
    review check_2e9ac0e0265f_25 e = .conflict ↔ conflictFacts check_2e9ac0e0265f_25 e :=
  conflict_iff check_2e9ac0e0265f_25 e
example : tests check_2e9ac0e0265f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十六条（节选）　村民会议、村民代表会议的决定或者村规民约不得有侵害农村妇女土地承包经营等权益的内容。
直接禁止行为
-/
def check_2e9ac0e0265f_26 : Rule := ⟨.direct, "村民会议、村民代表会议的决定或者村规民约", "", "有侵害农村妇女土地承包经营等权益的内容"⟩
theorem rule_2e9ac0e0265f_26 (e : Evidence) :
    review check_2e9ac0e0265f_26 e = .conflict ↔ conflictFacts check_2e9ac0e0265f_26 e :=
  conflict_iff check_2e9ac0e0265f_26 e
example : tests check_2e9ac0e0265f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十条（节选）　商场、超市等商业经营单位不得指使保安人员或者其他工作人员以任何理由搜查女性消费者的身体。
直接禁止行为
-/
def check_2e9ac0e0265f_30 : Rule := ⟨.direct, "商场、超市等商业经营单位", "", "指使保安人员或者其他工作人员以任何理由搜查女性消费者的身体"⟩
theorem rule_2e9ac0e0265f_30 (e : Evidence) :
    review check_2e9ac0e0265f_30 e = .conflict ↔ conflictFacts check_2e9ac0e0265f_30 e :=
  conflict_iff check_2e9ac0e0265f_30 e
example : tests check_2e9ac0e0265f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第八条（节选）　其依法拥有的财产，任何组织或者个人不得侵占、损害。
直接禁止行为
-/
def check_4a7fc570db0b_8 : Rule := ⟨.direct, "其依法拥有的财产，任何组织或者个人", "", "侵占、损害"⟩
theorem rule_4a7fc570db0b_8 (e : Evidence) :
    review check_4a7fc570db0b_8 e = .conflict ↔ conflictFacts check_4a7fc570db0b_8 e :=
  conflict_iff check_4a7fc570db0b_8 e
example : tests check_4a7fc570db0b_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十六条（节选）　禁止传播虚假气象信息。
直接禁止行为
-/
def check_7e0b5c96dda3_16 : Rule := ⟨.direct, "", "", "传播虚假气象信息"⟩
theorem rule_7e0b5c96dda3_16 (e : Evidence) :
    review check_7e0b5c96dda3_16 e = .conflict ↔ conflictFacts check_7e0b5c96dda3_16 e :=
  conflict_iff check_7e0b5c96dda3_16 e
example : tests check_7e0b5c96dda3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十二条（节选）　工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_d15cef4cd80c_32 : Rule := ⟨.direct, "工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_d15cef4cd80c_32 (e : Evidence) :
    review check_d15cef4cd80c_32 e = .conflict ↔ conflictFacts check_d15cef4cd80c_32 e :=
  conflict_iff check_d15cef4cd80c_32 e
example : tests check_d15cef4cd80c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十条（节选）　对工程技术上紧密相连、不可分割的单位工程不得分割标段。
直接禁止行为
-/
def check_ad3088d52116_20 : Rule := ⟨.direct, "对工程技术上紧密相连、不可分割的单位工程", "", "分割标段"⟩
theorem rule_ad3088d52116_20 (e : Evidence) :
    review check_ad3088d52116_20 e = .conflict ↔ conflictFacts check_ad3088d52116_20 e :=
  conflict_iff check_ad3088d52116_20 e
example : tests check_ad3088d52116_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十四条（节选）　投标人不得以借用资质、串通价格、轮流中标、陪标补偿等不正当方式相互串通投标。
直接禁止行为
-/
def check_ad3088d52116_24 : Rule := ⟨.direct, "投标人", "", "以借用资质、串通价格、轮流中标、陪标补偿等不正当方式相互串通投标"⟩
theorem rule_ad3088d52116_24 (e : Evidence) :
    review check_ad3088d52116_24 e = .conflict ↔ conflictFacts check_ad3088d52116_24 e :=
  conflict_iff check_ad3088d52116_24 e
example : tests check_ad3088d52116_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第五十一条（节选）　不得违反法律规定超额超期查封、扣押、冻结。
直接禁止行为
-/
def check_ad3088d52116_51 : Rule := ⟨.direct, "", "", "违反法律规定超额超期查封、扣押、冻结"⟩
theorem rule_ad3088d52116_51 (e : Evidence) :
    review check_ad3088d52116_51 e = .conflict ↔ conflictFacts check_ad3088d52116_51 e :=
  conflict_iff check_ad3088d52116_51 e
example : tests check_ad3088d52116_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第五条（节选）　不得采用已经淘汰或者不符合标准的技术、设备、工艺和材料。
直接禁止行为
-/
def check_c2c080fa5a85_5 : Rule := ⟨.direct, "", "", "采用已经淘汰或者不符合标准的技术、设备、工艺和材料"⟩
theorem rule_c2c080fa5a85_5 (e : Evidence) :
    review check_c2c080fa5a85_5 e = .conflict ↔ conflictFacts check_c2c080fa5a85_5 e :=
  conflict_iff check_c2c080fa5a85_5 e
example : tests check_c2c080fa5a85_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十三条（节选）　严禁转让、出借、涂改、伪造资质证书、执业人员注册证书、执业印章、出图专用章、施工图审查专用章和施工图审查人员资格证书。
直接禁止行为
-/
def check_c2c080fa5a85_13 : Rule := ⟨.direct, "", "", "转让、出借、涂改、伪造资质证书、执业人员注册证书、执业印章、出图专用章、施工图审查专用章和施工图审查人员资格证书"⟩
theorem rule_c2c080fa5a85_13 (e : Evidence) :
    review check_c2c080fa5a85_13 e = .conflict ↔ conflictFacts check_c2c080fa5a85_13 e :=
  conflict_iff check_c2c080fa5a85_13 e
example : tests check_c2c080fa5a85_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十四条（节选）　任何地区、任何部门不得分割、垄断、封闭勘察、设计市场。
直接禁止行为
-/
def check_c2c080fa5a85_14 : Rule := ⟨.direct, "任何地区、任何部门", "", "分割、垄断、封闭勘察、设计市场"⟩
theorem rule_c2c080fa5a85_14 (e : Evidence) :
    review check_c2c080fa5a85_14 e = .conflict ↔ conflictFacts check_c2c080fa5a85_14 e :=
  conflict_iff check_c2c080fa5a85_14 e
example : tests check_c2c080fa5a85_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十八条（节选）　承包部分勘察、设计业务的单位作为分承包方不得将承包的业务再分包。
直接禁止行为
-/
def check_c2c080fa5a85_18 : Rule := ⟨.direct, "承包部分勘察、设计业务的单位作为分承包方", "", "将承包的业务再分包"⟩
theorem rule_c2c080fa5a85_18 (e : Evidence) :
    review check_c2c080fa5a85_18 e = .conflict ↔ conflictFacts check_c2c080fa5a85_18 e :=
  conflict_iff check_c2c080fa5a85_18 e
example : tests check_c2c080fa5a85_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十一条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_73d48fc7b4ed_11 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_73d48fc7b4ed_11 (e : Evidence) :
    review check_73d48fc7b4ed_11 e = .conflict ↔ conflictFacts check_73d48fc7b4ed_11 e :=
  conflict_iff check_73d48fc7b4ed_11 e
example : tests check_73d48fc7b4ed_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十八条（节选）　中小学校周边直线距离二百米内不得设置营业性歌舞娱乐场所、互联网上网服务营业场所等不适宜未成年人活动场所。
直接禁止行为
-/
def check_8e306630cda0_38 : Rule := ⟨.direct, "中小学校周边直线距离二百米内", "", "设置营业性歌舞娱乐场所、互联网上网服务营业场所等不适宜未成年人活动场所"⟩
theorem rule_8e306630cda0_38 (e : Evidence) :
    review check_8e306630cda0_38 e = .conflict ↔ conflictFacts check_8e306630cda0_38 e :=
  conflict_iff check_8e306630cda0_38 e
example : tests check_8e306630cda0_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十条（节选）　彩票发行机构、彩票销售机构、彩票代销者，不得向未成年人销售彩票和兑奖。
直接禁止行为
-/
def check_8e306630cda0_40 : Rule := ⟨.direct, "彩票发行机构、彩票销售机构、彩票代销者，", "", "向未成年人销售彩票和兑奖"⟩
theorem rule_8e306630cda0_40 (e : Evidence) :
    review check_8e306630cda0_40 e = .conflict ↔ conflictFacts check_8e306630cda0_40 e :=
  conflict_iff check_8e306630cda0_40 e
example : tests check_8e306630cda0_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十五条（节选）　严禁出卖、赠送给外国人或者外国组织。
直接禁止行为
-/
def check_ed81c7c294a7_25 : Rule := ⟨.direct, "", "", "出卖、赠送给外国人或者外国组织"⟩
theorem rule_ed81c7c294a7_25 (e : Evidence) :
    review check_ed81c7c294a7_25 e = .conflict ↔ conflictFacts check_ed81c7c294a7_25 e :=
  conflict_iff check_ed81c7c294a7_25 e
example : tests check_ed81c7c294a7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十三条（节选）　森林防火期内，不得将火种带入旅游景区。
直接禁止行为
-/
def check_ca5fde6b4452_23 : Rule := ⟨.direct, "森林防火期内，", "", "将火种带入旅游景区"⟩
theorem rule_ca5fde6b4452_23 (e : Evidence) :
    review check_ca5fde6b4452_23 e = .conflict ↔ conflictFacts check_ca5fde6b4452_23 e :=
  conflict_iff check_ca5fde6b4452_23 e
example : tests check_ca5fde6b4452_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十四条（节选）　实施职业资格考试和职业技能鉴定的机构不得举办与其所实施的考试、鉴定相关的民办学校。
直接禁止行为
-/
def check_22f965fc617c_24 : Rule := ⟨.direct, "实施职业资格考试和职业技能鉴定的机构", "", "举办与其所实施的考试、鉴定相关的民办学校"⟩
theorem rule_22f965fc617c_24 (e : Evidence) :
    review check_22f965fc617c_24 e = .conflict ↔ conflictFacts check_22f965fc617c_24 e :=
  conflict_iff check_22f965fc617c_24 e
example : tests check_22f965fc617c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第九条（节选）　其他任何组织或者个人不得向社会发布公众气象预报、灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_c50aadf5543a_9 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布公众气象预报、灾害性天气警报和气象灾害预警信号"⟩
theorem rule_c50aadf5543a_9 (e : Evidence) :
    review check_c50aadf5543a_9 e = .conflict ↔ conflictFacts check_c50aadf5543a_9 e :=
  conflict_iff check_c50aadf5543a_9 e
example : tests check_c50aadf5543a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十五条（节选）　水利工程及其附属设施受国家保护，任何单位和个人不得侵占、毁坏。
直接禁止行为
-/
def check_8db6c6f9919e_15 : Rule := ⟨.direct, "水利工程及其附属设施受国家保护，任何单位和个人", "", "侵占、毁坏"⟩
theorem rule_8db6c6f9919e_15 (e : Evidence) :
    review check_8db6c6f9919e_15 e = .conflict ↔ conflictFacts check_8db6c6f9919e_15 e :=
  conflict_iff check_8db6c6f9919e_15 e
example : tests check_8db6c6f9919e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十七条（节选）　禁止在排涝、输水河道和渠道内设置影响行水的建筑物、障碍物或种植高杆植物。
直接禁止行为
-/
def check_8db6c6f9919e_17 : Rule := ⟨.direct, "", "", "在排涝、输水河道和渠道内设置影响行水的建筑物、障碍物或种植高杆植物"⟩
theorem rule_8db6c6f9919e_17 (e : Evidence) :
    review check_8db6c6f9919e_17 e = .conflict ↔ conflictFacts check_8db6c6f9919e_17 e :=
  conflict_iff check_8db6c6f9919e_17 e
example : tests check_8db6c6f9919e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十一条（节选）　禁止在限制航速的河段内超速行驶船舶。
直接禁止行为
-/
def check_8db6c6f9919e_21 : Rule := ⟨.direct, "", "", "在限制航速的河段内超速行驶船舶"⟩
theorem rule_8db6c6f9919e_21 (e : Evidence) :
    review check_8db6c6f9919e_21 e = .conflict ↔ conflictFacts check_8db6c6f9919e_21 e :=
  conflict_iff check_8db6c6f9919e_21 e
example : tests check_8db6c6f9919e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十三条（节选）　禁止在河道、渠道、水库等水域或水利工程管理范围内倾倒垃圾、废渣、煤灰、残土等废弃物。
直接禁止行为
-/
def check_8db6c6f9919e_23 : Rule := ⟨.direct, "", "", "在河道、渠道、水库等水域或水利工程管理范围内倾倒垃圾、废渣、煤灰、残土等废弃物"⟩
theorem rule_8db6c6f9919e_23 (e : Evidence) :
    review check_8db6c6f9919e_23 e = .conflict ↔ conflictFacts check_8db6c6f9919e_23 e :=
  conflict_iff check_8db6c6f9919e_23 e
example : tests check_8db6c6f9919e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十一条（节选）　禁止在十五度以上的坡地开垦种植农作物。
直接禁止行为
-/
def check_6a7349b3b443_21 : Rule := ⟨.direct, "", "", "在十五度以上的坡地开垦种植农作物"⟩
theorem rule_6a7349b3b443_21 (e : Evidence) :
    review check_6a7349b3b443_21 e = .conflict ↔ conflictFacts check_6a7349b3b443_21 e :=
  conflict_iff check_6a7349b3b443_21 e
example : tests check_6a7349b3b443_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十一条（节选）　在城镇雨污分流地区，任何单位和个人不得向雨水收集口、雨水管道排放污水。
直接禁止行为
-/
def check_2c25f6946a96_31 : Rule := ⟨.direct, "在城镇雨污分流地区，任何单位和个人", "", "向雨水收集口、雨水管道排放污水"⟩
theorem rule_2c25f6946a96_31 (e : Evidence) :
    review check_2c25f6946a96_31 e = .conflict ↔ conflictFacts check_2c25f6946a96_31 e :=
  conflict_iff check_2c25f6946a96_31 e
example : tests check_2c25f6946a96_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十七条（节选）　江河的故道、旧堤、原有工程设施等，不得擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_e30c4a30459d_27 : Rule := ⟨.unilateral, "江河的故道、旧堤、原有工程设施等，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_e30c4a30459d_27 (e : Evidence) :
    review check_e30c4a30459d_27 e = .conflict ↔ conflictFacts check_e30c4a30459d_27 e :=
  conflict_iff check_e30c4a30459d_27 e
example : tests check_e30c4a30459d_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三十一条（节选）　依法整治疏浚河道、航道和涉水工程产生的砂石一般不得在市场经营销售；
直接禁止行为
-/
def check_e30c4a30459d_31 : Rule := ⟨.direct, "依法整治疏浚河道、航道和涉水工程产生的砂石一般", "", "在市场经营销售"⟩
theorem rule_e30c4a30459d_31 (e : Evidence) :
    review check_e30c4a30459d_31 e = .conflict ↔ conflictFacts check_e30c4a30459d_31 e :=
  conflict_iff check_e30c4a30459d_31 e
example : tests check_e30c4a30459d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十七条（节选）　经营者不得有谩骂、侮辱、搜查、拘禁消费者等侵害消费者合法权益的行为。
直接禁止行为
-/
def check_5f56872ff003_17 : Rule := ⟨.direct, "经营者", "", "有谩骂、侮辱、搜查、拘禁消费者等侵害消费者合法权益的行为"⟩
theorem rule_5f56872ff003_17 (e : Evidence) :
    review check_5f56872ff003_17 e = .conflict ↔ conflictFacts check_5f56872ff003_17 e :=
  conflict_iff check_5f56872ff003_17 e
example : tests check_5f56872ff003_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十六条（节选）　人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_b3b514684164_26 : Rule := ⟨.direct, "人员密集场所的门窗", "", "设置影响逃生和灭火救援的障碍物"⟩
theorem rule_b3b514684164_26 (e : Evidence) :
    review check_b3b514684164_26 e = .conflict ↔ conflictFacts check_b3b514684164_26 e :=
  conflict_iff check_b3b514684164_26 e
example : tests check_b3b514684164_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第八条（节选）　生产、经营清真食品的从业人员不得将清真饮食习俗禁忌的食品、原料带入清真食品的生产、经营场所。
直接禁止行为
-/
def check_08b29f66ad82_8 : Rule := ⟨.direct, "生产、经营清真食品的从业人员", "", "将清真饮食习俗禁忌的食品、原料带入清真食品的生产、经营场所"⟩
theorem rule_08b29f66ad82_8 (e : Evidence) :
    review check_08b29f66ad82_8 e = .conflict ↔ conflictFacts check_08b29f66ad82_8 e :=
  conflict_iff check_08b29f66ad82_8 e
example : tests check_08b29f66ad82_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十一条（节选）　任何单位或者个人不得擅自改动或者迁移他人的电信线路及其他电信设施；
擅自行为限制
-/
def check_dd381af9db56_31 : Rule := ⟨.unilateral, "任何单位或者个人", "擅自", "改动或者迁移他人的电信线路及其他电信设施"⟩
theorem rule_dd381af9db56_31 (e : Evidence) :
    review check_dd381af9db56_31 e = .conflict ↔ conflictFacts check_dd381af9db56_31 e :=
  conflict_iff check_dd381af9db56_31 e
example : tests check_dd381af9db56_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第九条（节选）　依法取得的电力设施用地和依法划定的架空输电线路走廊、电力电缆通道，任何单位和个人不得非法占用或者改变其用途。
直接禁止行为
-/
def check_6609f2a8cf6b_9 : Rule := ⟨.direct, "依法取得的电力设施用地和依法划定的架空输电线路走廊、电力电缆通道，任何单位和个人", "", "非法占用或者改变其用途"⟩
theorem rule_6609f2a8cf6b_9 (e : Evidence) :
    review check_6609f2a8cf6b_9 e = .conflict ↔ conflictFacts check_6609f2a8cf6b_9 e :=
  conflict_iff check_6609f2a8cf6b_9 e
example : tests check_6609f2a8cf6b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十条（节选）　禁止在架空电力线路保护区内钓鱼。
直接禁止行为
-/
def check_6609f2a8cf6b_30 : Rule := ⟨.direct, "", "", "在架空电力线路保护区内钓鱼"⟩
theorem rule_6609f2a8cf6b_30 (e : Evidence) :
    review check_6609f2a8cf6b_30 e = .conflict ↔ conflictFacts check_6609f2a8cf6b_30 e :=
  conflict_iff check_6609f2a8cf6b_30 e
example : tests check_6609f2a8cf6b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十五条（节选）　在架空电力线路保护区内不得种植乔木。
直接禁止行为
-/
def check_6609f2a8cf6b_35 : Rule := ⟨.direct, "在架空电力线路保护区内", "", "种植乔木"⟩
theorem rule_6609f2a8cf6b_35 (e : Evidence) :
    review check_6609f2a8cf6b_35 e = .conflict ↔ conflictFacts check_6609f2a8cf6b_35 e :=
  conflict_iff check_6609f2a8cf6b_35 e
example : tests check_6609f2a8cf6b_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十二条（节选）　特种设备检验机构不得从事电梯生产、经营等活动。
直接禁止行为
-/
def check_d706d33accc0_32 : Rule := ⟨.direct, "特种设备检验机构", "", "从事电梯生产、经营等活动"⟩
theorem rule_d706d33accc0_32 (e : Evidence) :
    review check_d706d33accc0_32 e = .conflict ↔ conflictFacts check_d706d33accc0_32 e :=
  conflict_iff check_d706d33accc0_32 e
example : tests check_d706d33accc0_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十三条（节选）　油气勘探开发生产作业场地内禁止无关人员进入。
直接禁止行为
-/
def check_e1b3c5ba3ab0_13 : Rule := ⟨.direct, "油气勘探开发生产作业场地内", "", "无关人员进入"⟩
theorem rule_e1b3c5ba3ab0_13 (e : Evidence) :
    review check_e1b3c5ba3ab0_13 e = .conflict ↔ conflictFacts check_e1b3c5ba3ab0_13 e :=
  conflict_iff check_e1b3c5ba3ab0_13 e
example : tests check_e1b3c5ba3ab0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十二条（节选）　严禁破坏矿产资源。
直接禁止行为
-/
def check_0ec45ceee83f_42 : Rule := ⟨.direct, "", "", "破坏矿产资源"⟩
theorem rule_0ec45ceee83f_42 (e : Evidence) :
    review check_0ec45ceee83f_42 e = .conflict ↔ conflictFacts check_0ec45ceee83f_42 e :=
  conflict_iff check_0ec45ceee83f_42 e
example : tests check_0ec45ceee83f_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十条（节选）　禁止实施未向社会公布的失信约束和惩戒措施。
直接禁止行为
-/
def check_2d20dc786b57_30 : Rule := ⟨.direct, "", "", "实施未向社会公布的失信约束和惩戒措施"⟩
theorem rule_2d20dc786b57_30 (e : Evidence) :
    review check_2d20dc786b57_30 e = .conflict ↔ conflictFacts check_2d20dc786b57_30 e :=
  conflict_iff check_2d20dc786b57_30 e
example : tests check_2d20dc786b57_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十九条（节选）　人民法院对行政机关、公证机构、人民调解组织、商事调解组织、行业调解组织等调解达成的调解协议进行司法确认，不得收取任何费用。
直接禁止行为
-/
def check_982cf178c284_49 : Rule := ⟨.direct, "人民法院对行政机关、公证机构、人民调解组织、商事调解组织、行业调解组织等调解达成的调解协议进行司法确认，", "", "收取任何费用"⟩
theorem rule_982cf178c284_49 (e : Evidence) :
    review check_982cf178c284_49 e = .conflict ↔ conflictFacts check_982cf178c284_49 e :=
  conflict_iff check_982cf178c284_49 e
example : tests check_982cf178c284_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_73a0691bbe17_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_73a0691bbe17_3 (e : Evidence) :
    review check_73a0691bbe17_3 e = .conflict ↔ conflictFacts check_73a0691bbe17_3 e :=
  conflict_iff check_73a0691bbe17_3 e
example : tests check_73a0691bbe17_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十四条（节选）　赡养人不得以任何方式侵犯老年人的土地承包经营权。
直接禁止行为
-/
def check_73a0691bbe17_14 : Rule := ⟨.direct, "赡养人", "", "以任何方式侵犯老年人的土地承包经营权"⟩
theorem rule_73a0691bbe17_14 (e : Evidence) :
    review check_73a0691bbe17_14 e = .conflict ↔ conflictFacts check_73a0691bbe17_14 e :=
  conflict_iff check_73a0691bbe17_14 e
example : tests check_73a0691bbe17_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十九条（节选）　养老服务设施用地，非经法定程序不得改变用途。
直接禁止行为
-/
def check_73a0691bbe17_39 : Rule := ⟨.direct, "养老服务设施用地，非经法定程序", "", "改变用途"⟩
theorem rule_73a0691bbe17_39 (e : Evidence) :
    review check_73a0691bbe17_39 e = .conflict ↔ conflictFacts check_73a0691bbe17_39 e :=
  conflict_iff check_73a0691bbe17_39 e
example : tests check_73a0691bbe17_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十三条（节选）　禁止在十五度以上的坡地开垦耕地。
直接禁止行为
-/
def check_cb770fcd9e39_43 : Rule := ⟨.direct, "", "", "在十五度以上的坡地开垦耕地"⟩
theorem rule_cb770fcd9e39_43 (e : Evidence) :
    review check_cb770fcd9e39_43 e = .conflict ↔ conflictFacts check_cb770fcd9e39_43 e :=
  conflict_iff check_cb770fcd9e39_43 e
example : tests check_cb770fcd9e39_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十二条（节选）　航道及其设施受国家保护，任何单位和个人不得侵占、破坏。
直接禁止行为
-/
def check_05babb19b552_12 : Rule := ⟨.direct, "航道及其设施受国家保护，任何单位和个人", "", "侵占、破坏"⟩
theorem rule_05babb19b552_12 (e : Evidence) :
    review check_05babb19b552_12 e = .conflict ↔ conflictFacts check_05babb19b552_12 e :=
  conflict_iff check_05babb19b552_12 e
example : tests check_05babb19b552_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第五十八条（节选）　电、煤气、天然气等能源生产经营单位，不得向本单位职工或者其他居民无偿提供能源产品。
直接禁止行为
-/
def check_bfb2189f743e_58 : Rule := ⟨.direct, "电、煤气、天然气等能源生产经营单位，", "", "向本单位职工或者其他居民无偿提供能源产品"⟩
theorem rule_bfb2189f743e_58 (e : Evidence) :
    review check_bfb2189f743e_58 e = .conflict ↔ conflictFacts check_bfb2189f743e_58 e :=
  conflict_iff check_bfb2189f743e_58 e
example : tests check_bfb2189f743e_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五条（节选）　地方性法规、省人民政府规章以外的地方政府规章和规范性文件不得设定行政许可。
直接禁止行为
-/
def check_5c0b07f7e66c_5 : Rule := ⟨.direct, "地方性法规、省人民政府规章以外的地方政府规章和规范性文件", "", "设定行政许可"⟩
theorem rule_5c0b07f7e66c_5 (e : Evidence) :
    review check_5c0b07f7e66c_5 e = .conflict ↔ conflictFacts check_5c0b07f7e66c_5 e :=
  conflict_iff check_5c0b07f7e66c_5 e
example : tests check_5c0b07f7e66c_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第八条（节选）　地方性法规、政府规章以及规范性文件不得以备案、定期检验、监制、换证等形式变相设定行政许可。
直接禁止行为
-/
def check_5c0b07f7e66c_8 : Rule := ⟨.direct, "地方性法规、政府规章以及规范性文件", "", "以备案、定期检验、监制、换证等形式变相设定行政许可"⟩
theorem rule_5c0b07f7e66c_8 (e : Evidence) :
    review check_5c0b07f7e66c_8 e = .conflict ↔ conflictFacts check_5c0b07f7e66c_8 e :=
  conflict_iff check_5c0b07f7e66c_8 e
example : tests check_5c0b07f7e66c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第十九条（节选）　纳入行政许可平台办理的行政许可，不得在行政许可平台以外的其他场所办理。
直接禁止行为
-/
def check_5c0b07f7e66c_19 : Rule := ⟨.direct, "纳入行政许可平台办理的行政许可，", "", "在行政许可平台以外的其他场所办理"⟩
theorem rule_5c0b07f7e66c_19 (e : Evidence) :
    review check_5c0b07f7e66c_19 e = .conflict ↔ conflictFacts check_5c0b07f7e66c_19 e :=
  conflict_iff check_5c0b07f7e66c_19 e
example : tests check_5c0b07f7e66c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十条（节选）　行政机关网上办理行政许可，不得拒绝公民、法人和其他组织在窗口申请和接受送达。
直接禁止行为
-/
def check_5c0b07f7e66c_20 : Rule := ⟨.direct, "行政机关网上办理行政许可，", "", "拒绝公民、法人和其他组织在窗口申请和接受送达"⟩
theorem rule_5c0b07f7e66c_20 (e : Evidence) :
    review check_5c0b07f7e66c_20 e = .conflict ↔ conflictFacts check_5c0b07f7e66c_20 e :=
  conflict_iff check_5c0b07f7e66c_20 e
example : tests check_5c0b07f7e66c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十四条（节选）　行政机关不得将本机关实施的行政许可事项或者环节转由事业单位、行业协会实施有偿服务。
直接禁止行为
-/
def check_5c0b07f7e66c_34 : Rule := ⟨.direct, "行政机关", "", "将本机关实施的行政许可事项或者环节转由事业单位、行业协会实施有偿服务"⟩
theorem rule_5c0b07f7e66c_34 (e : Evidence) :
    review check_5c0b07f7e66c_34 e = .conflict ↔ conflictFacts check_5c0b07f7e66c_34 e :=
  conflict_iff check_5c0b07f7e66c_34 e
example : tests check_5c0b07f7e66c_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十五条（节选）　依法登记的律师调解组织进驻人民法院、公共法律服务机构开展调解服务，不得向当事人收取费用。
直接禁止行为
-/
def check_018ffe94b876_25 : Rule := ⟨.direct, "依法登记的律师调解组织进驻人民法院、公共法律服务机构开展调解服务，", "", "向当事人收取费用"⟩
theorem rule_018ffe94b876_25 (e : Evidence) :
    review check_018ffe94b876_25 e = .conflict ↔ conflictFacts check_018ffe94b876_25 e :=
  conflict_iff check_018ffe94b876_25 e
example : tests check_018ffe94b876_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第八条（节选）　界标受法律保护，任何组织或者个人不得擅自移动、损毁。
擅自行为限制
-/
def check_745591c921d2_8 : Rule := ⟨.unilateral, "界标受法律保护，任何组织或者个人", "擅自", "移动、损毁"⟩
theorem rule_745591c921d2_8 (e : Evidence) :
    review check_745591c921d2_8 e = .conflict ↔ conflictFacts check_745591c921d2_8 e :=
  conflict_iff check_745591c921d2_8 e
example : tests check_745591c921d2_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第九条（节选）　禁止在边界林间通视道内进行耕种、挖掘、修建设施或者其他经济活动。
直接禁止行为
-/
def check_745591c921d2_9 : Rule := ⟨.direct, "", "", "在边界林间通视道内进行耕种、挖掘、修建设施或者其他经济活动"⟩
theorem rule_745591c921d2_9 (e : Evidence) :
    review check_745591c921d2_9 e = .conflict ↔ conflictFacts check_745591c921d2_9 e :=
  conflict_iff check_745591c921d2_9 e
example : tests check_745591c921d2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十一条（节选）　边防基础设施受法律保护，任何组织或者个人不得擅自移动、损毁。
擅自行为限制
-/
def check_745591c921d2_11 : Rule := ⟨.unilateral, "边防基础设施受法律保护，任何组织或者个人", "擅自", "移动、损毁"⟩
theorem rule_745591c921d2_11 (e : Evidence) :
    review check_745591c921d2_11 e = .conflict ↔ conflictFacts check_745591c921d2_11 e :=
  conflict_iff check_745591c921d2_11 e
example : tests check_745591c921d2_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十四条（节选）　任何组织或者个人未经有关主管部门批准不得在陆地国界附近操控无人驾驶航空器飞行。
须事先取得批准
-/
def check_745591c921d2_14 : Rule := ⟨.prior .approval, "任何组织或者个人未经有关主管部门批准", "未经有关主管部门批准", "在陆地国界附近操控无人驾驶航空器飞行"⟩
theorem rule_745591c921d2_14 (e : Evidence) :
    review check_745591c921d2_14 e = .conflict ↔ conflictFacts check_745591c921d2_14 e :=
  conflict_iff check_745591c921d2_14 e
example : tests check_745591c921d2_14 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十四条（节选）　在界河（江、湖）进行垂钓的，禁止使用严重破坏水生生物资源的钓具、钓法及各类探鱼设备、视频辅助装置和含有毒有害物质的钓饵、窝料、添加剂。
直接禁止行为
-/
def check_745591c921d2_24 : Rule := ⟨.direct, "在界河（江、湖）进行垂钓的，", "", "使用严重破坏水生生物资源的钓具、钓法及各类探鱼设备、视频辅助装置和含有毒有害物质的钓饵、窝料、添加剂"⟩
theorem rule_745591c921d2_24 (e : Evidence) :
    review check_745591c921d2_24 e = .conflict ↔ conflictFacts check_745591c921d2_24 e :=
  conflict_iff check_745591c921d2_24 e
example : tests check_745591c921d2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五条（节选）　志愿服务人员和公安机关警务辅助人员不得实施行政执法行为。
直接禁止行为
-/
def check_d3f68cd1e21b_5 : Rule := ⟨.direct, "志愿服务人员和公安机关警务辅助人员", "", "实施行政执法行为"⟩
theorem rule_d3f68cd1e21b_5 (e : Evidence) :
    review check_d3f68cd1e21b_5 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_5 e :=
  conflict_iff check_d3f68cd1e21b_5 e
example : tests check_d3f68cd1e21b_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十三条（节选）　机动车不得加装、使用妨碍道路交通安全的光电设备、高音喇叭、大功率音响以及影响交通安全管理设施功能和其他车辆安全通行的装置。
直接禁止行为
-/
def check_d3f68cd1e21b_33 : Rule := ⟨.direct, "机动车", "", "加装、使用妨碍道路交通安全的光电设备、高音喇叭、大功率音响以及影响交通安全管理设施功能和其他车辆安全通行的装置"⟩
theorem rule_d3f68cd1e21b_33 (e : Evidence) :
    review check_d3f68cd1e21b_33 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_33 e :=
  conflict_iff check_d3f68cd1e21b_33 e
example : tests check_d3f68cd1e21b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十一条（节选）　禁止擅自改装残疾人机动轮椅车。
擅自行为限制
-/
def check_d3f68cd1e21b_41 : Rule := ⟨.unilateral, "", "擅自", "改装残疾人机动轮椅车"⟩
theorem rule_d3f68cd1e21b_41 (e : Evidence) :
    review check_d3f68cd1e21b_41 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_41 e :=
  conflict_iff check_d3f68cd1e21b_41 e
example : tests check_d3f68cd1e21b_41 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十七条（节选）　禁止在道路交通安全设施上晾晒物品、悬挂商业性条幅和广告牌匾等。
直接禁止行为
-/
def check_d3f68cd1e21b_57 : Rule := ⟨.direct, "", "", "在道路交通安全设施上晾晒物品、悬挂商业性条幅和广告牌匾等"⟩
theorem rule_d3f68cd1e21b_57 (e : Evidence) :
    review check_d3f68cd1e21b_57 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_57 e :=
  conflict_iff check_d3f68cd1e21b_57 e
example : tests check_d3f68cd1e21b_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十八条（节选）　在道路两侧不得设置与交通信号灯、交通标志颜色和式样相同或者相似的广告牌匾和灯饰。
直接禁止行为
-/
def check_d3f68cd1e21b_58 : Rule := ⟨.direct, "在道路两侧", "", "设置与交通信号灯、交通标志颜色和式样相同或者相似的广告牌匾和灯饰"⟩
theorem rule_d3f68cd1e21b_58 (e : Evidence) :
    review check_d3f68cd1e21b_58 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_58 e :=
  conflict_iff check_d3f68cd1e21b_58 e
example : tests check_d3f68cd1e21b_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十五条（节选）　禁止在高速公路、城市快速路和机动车专用路上赶放牲畜。
直接禁止行为
-/
def check_d3f68cd1e21b_75 : Rule := ⟨.direct, "", "", "在高速公路、城市快速路和机动车专用路上赶放牲畜"⟩
theorem rule_d3f68cd1e21b_75 (e : Evidence) :
    review check_d3f68cd1e21b_75 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_75 e :=
  conflict_iff check_d3f68cd1e21b_75 e
example : tests check_d3f68cd1e21b_75 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十三条（节选）　在道路上驾驶机动车不得互相追逐、竞驶、频繁变更车道或者实施其他危害道路交通安全的行为。
直接禁止行为
-/
def check_d3f68cd1e21b_93 : Rule := ⟨.direct, "在道路上驾驶机动车", "", "互相追逐、竞驶、频繁变更车道或者实施其他危害道路交通安全的行为"⟩
theorem rule_d3f68cd1e21b_93 (e : Evidence) :
    review check_d3f68cd1e21b_93 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_93 e :=
  conflict_iff check_d3f68cd1e21b_93 e
example : tests check_d3f68cd1e21b_93 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十八条（节选）　机动车未停稳或者停车等待信号时不得上下车。
直接禁止行为
-/
def check_d3f68cd1e21b_98 : Rule := ⟨.direct, "机动车未停稳或者停车等待信号时", "", "上下车"⟩
theorem rule_d3f68cd1e21b_98 (e : Evidence) :
    review check_d3f68cd1e21b_98 e = .conflict ↔ conflictFacts check_d3f68cd1e21b_98 e :=
  conflict_iff check_d3f68cd1e21b_98 e
example : tests check_d3f68cd1e21b_98 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十七条（节选）　在预防保护区内，禁止砍挖林草植被以及放牧、开垦、采矿、挖沙、取土等破坏植被的活动。
直接禁止行为
-/
def check_f772b2d3d01d_17 : Rule := ⟨.direct, "在预防保护区内，", "", "砍挖林草植被以及放牧、开垦、采矿、挖沙、取土等破坏植被的活动"⟩
theorem rule_f772b2d3d01d_17 (e : Evidence) :
    review check_f772b2d3d01d_17 e = .conflict ↔ conflictFacts check_f772b2d3d01d_17 e :=
  conflict_iff check_f772b2d3d01d_17 e
example : tests check_f772b2d3d01d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十八条（节选）　在治理利用区内，禁止砍挖灌木、药材及其他固沙植物。
直接禁止行为
-/
def check_f772b2d3d01d_18 : Rule := ⟨.direct, "在治理利用区内，", "", "砍挖灌木、药材及其他固沙植物"⟩
theorem rule_f772b2d3d01d_18 (e : Evidence) :
    review check_f772b2d3d01d_18 e = .conflict ↔ conflictFacts check_f772b2d3d01d_18 e :=
  conflict_iff check_f772b2d3d01d_18 e
example : tests check_f772b2d3d01d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十六条（节选）　禁止冒用食用农产品质量标志。
直接禁止行为
-/
def check_0060519ef94d_66 : Rule := ⟨.direct, "", "", "冒用食用农产品质量标志"⟩
theorem rule_0060519ef94d_66 (e : Evidence) :
    review check_0060519ef94d_66 e = .conflict ↔ conflictFacts check_0060519ef94d_66 e :=
  conflict_iff check_0060519ef94d_66 e
example : tests check_0060519ef94d_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第九十八条（节选）　实施监督检查，不得妨碍食品生产经营者的正常生产经营活动。
直接禁止行为
-/
def check_0060519ef94d_98 : Rule := ⟨.direct, "实施监督检查，", "", "妨碍食品生产经营者的正常生产经营活动"⟩
theorem rule_0060519ef94d_98 (e : Evidence) :
    review check_0060519ef94d_98 e = .conflict ↔ conflictFacts check_0060519ef94d_98 e :=
  conflict_iff check_0060519ef94d_98 e
example : tests check_0060519ef94d_98 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十七条（节选）　禁止行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于70公里的机动车进入高速公路。
直接禁止行为
-/
def check_41a05fc83c29_37 : Rule := ⟨.direct, "", "", "行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于70公里的机动车进入高速公路"⟩
theorem rule_41a05fc83c29_37 (e : Evidence) :
    review check_41a05fc83c29_37 e = .conflict ↔ conflictFacts check_41a05fc83c29_37 e :=
  conflict_iff check_41a05fc83c29_37 e
example : tests check_41a05fc83c29_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三十三条（节选）　禁止将有毒有害废物用作肥料或者用于造田和土地复垦。
直接禁止行为
-/
def check_66727f392d76_33 : Rule := ⟨.direct, "", "", "将有毒有害废物用作肥料或者用于造田和土地复垦"⟩
theorem rule_66727f392d76_33 (e : Evidence) :
    review check_66727f392d76_33 e = .conflict ↔ conflictFacts check_66727f392d76_33 e :=
  conflict_iff check_66727f392d76_33 e
example : tests check_66727f392d76_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第五十四条（节选）　禁止在荒漠、半荒漠和严重退化、沙化、盐碱化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动。
直接禁止行为
-/
def check_66727f392d76_54 : Rule := ⟨.direct, "", "", "在荒漠、半荒漠和严重退化、沙化、盐碱化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动"⟩
theorem rule_66727f392d76_54 (e : Evidence) :
    review check_66727f392d76_54 e = .conflict ↔ conflictFacts check_66727f392d76_54 e :=
  conflict_iff check_66727f392d76_54 e
example : tests check_66727f392d76_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
