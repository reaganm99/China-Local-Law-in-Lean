import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十一条（节选）　供热单位与热用户应当依法签订供热用热合同。
行动合法性核对
-/
def check_9320edbd03ef_21 : Rule := ⟨"供热单位与热用户", .lawful, "依法", "签订供热用热合同"⟩
theorem rule_9320edbd03ef_21 (e : Evidence) :
    review check_9320edbd03ef_21 e = .met ↔ fulfilled check_9320edbd03ef_21 e :=
  met_iff check_9320edbd03ef_21 e
example : tests check_9320edbd03ef_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四条（节选）　市、县（市、区）人民政府应当依法保障公民参加全民健身活动的权利，
行动合法性核对
-/
def check_538ab0144956_4 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "保障公民参加全民健身活动的权利"⟩
theorem rule_538ab0144956_4 (e : Evidence) :
    review check_538ab0144956_4 e = .met ↔ fulfilled check_538ab0144956_4 e :=
  met_iff check_538ab0144956_4 e
example : tests check_538ab0144956_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十一条（节选）　市、县（市、区）人民政府应当合理利用公园、广场等开阔地建设露天球类运动场地，
办理程度核对
-/
def check_538ab0144956_11 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "利用公园、广场等开阔地建设露天球类运动场地"⟩
theorem rule_538ab0144956_11 (e : Evidence) :
    review check_538ab0144956_11 e = .met ↔ fulfilled check_538ab0144956_11 e :=
  met_iff check_538ab0144956_11 e
example : tests check_538ab0144956_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当合理配置本级体育公职人员。
办理程度核对
-/
def check_538ab0144956_39 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "配置本级体育公职人员"⟩
theorem rule_538ab0144956_39 (e : Evidence) :
    review check_538ab0144956_39 e = .met ↔ fulfilled check_538ab0144956_39 e :=
  met_iff check_538ab0144956_39 e
example : tests check_538ab0144956_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第七条（节选）　国家机关、企业事业单位、社会组织、基层群众性自治组织和公民应当积极参与公共文明行为推进工作。
办理程度核对
-/
def check_c660a187536d_7 : Rule := ⟨"国家机关、企业事业单位、社会组织、基层群众性自治组织和公民", .quality, "积极", "参与公共文明行为推进工作"⟩
theorem rule_c660a187536d_7 (e : Evidence) :
    review check_c660a187536d_7 e = .met ↔ fulfilled check_c660a187536d_7 e :=
  met_iff check_c660a187536d_7 e
example : tests check_c660a187536d_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十五条（节选）　市和县（市、区）人民政府应当依法建立不文明行为信用惩戒制度。
行动合法性核对
-/
def check_c660a187536d_15 : Rule := ⟨"市和县（市、区）人民政府", .lawful, "依法", "建立不文明行为信用惩戒制度"⟩
theorem rule_c660a187536d_15 (e : Evidence) :
    review check_c660a187536d_15 e = .met ↔ fulfilled check_c660a187536d_15 e :=
  met_iff check_c660a187536d_15 e
example : tests check_c660a187536d_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第十五条（节选）　再生资源回收经营者，应当依法办理营业执照。
行动合法性核对
-/
def check_ec3a1caf3f7f_15 : Rule := ⟨"再生资源回收经营者，", .lawful, "依法", "办理营业执照"⟩
theorem rule_ec3a1caf3f7f_15 (e : Evidence) :
    review check_ec3a1caf3f7f_15 e = .met ↔ fulfilled check_ec3a1caf3f7f_15 e :=
  met_iff check_ec3a1caf3f7f_15 e
example : tests check_ec3a1caf3f7f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十九条（节选）　城市园林绿化工程的设计，应当按照规定委托具有相应资质等级的单位承担。
行动与明示依据核对
-/
def check_0e413a032353_19 : Rule := ⟨"城市园林绿化工程的设计，", .reference, "按照规定", "委托具有相应资质等级的单位承担"⟩
theorem rule_0e413a032353_19 (e : Evidence) :
    review check_0e413a032353_19 e = .met ↔ fulfilled check_0e413a032353_19 e :=
  met_iff check_0e413a032353_19 e
example : tests check_0e413a032353_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十六条（节选）　对纳入城市更新年度计划的项目，更新项目实施主体应当根据更新单元策划方案编制更新项目实施方案。
行动与明示依据核对
-/
def check_f15c3b689913_16 : Rule := ⟨"对纳入城市更新年度计划的项目，更新项目实施主体", .reference, "根据更新单元策划方案", "编制更新项目实施方案"⟩
theorem rule_f15c3b689913_16 (e : Evidence) :
    review check_f15c3b689913_16 e = .met ↔ fulfilled check_f15c3b689913_16 e :=
  met_iff check_f15c3b689913_16 e
example : tests check_f15c3b689913_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当依据相关职责组织、引导、动员辖区居民参与城市管理。
行动与明示依据核对
-/
def check_9a37abb5fb9a_5 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", .reference, "依据相关职责", "组织、引导、动员辖区居民参与城市管理"⟩
theorem rule_9a37abb5fb9a_5 (e : Evidence) :
    review check_9a37abb5fb9a_5 e = .met ↔ fulfilled check_9a37abb5fb9a_5 e :=
  met_iff check_9a37abb5fb9a_5 e
example : tests check_9a37abb5fb9a_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第八条（节选）　市、县（市、区）人民政府应当积极构建全民共治共享的城市管理格局。
办理程度核对
-/
def check_9a37abb5fb9a_8 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "构建全民共治共享的城市管理格局"⟩
theorem rule_9a37abb5fb9a_8 (e : Evidence) :
    review check_9a37abb5fb9a_8 e = .met ↔ fulfilled check_9a37abb5fb9a_8 e :=
  met_iff check_9a37abb5fb9a_8 e
example : tests check_9a37abb5fb9a_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五条（节选）　市、县（市、区）有关部门应当按照职责分工做好数字经济发展相关工作。
行动与明示依据核对
-/
def check_fc1a52ed38b8_5 : Rule := ⟨"市、县（市、区）有关部门", .reference, "按照职责分工", "做好数字经济发展相关工作"⟩
theorem rule_fc1a52ed38b8_5 (e : Evidence) :
    review check_fc1a52ed38b8_5 e = .met ↔ fulfilled check_fc1a52ed38b8_5 e :=
  met_iff check_fc1a52ed38b8_5 e
example : tests check_fc1a52ed38b8_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十七条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工、降尘以及生态景观等用水，应当优先使用符合标准要求的再生水。
行动优先性核对
-/
def check_c434f227a4e4_17 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工、降尘以及生态景观等用水，", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_c434f227a4e4_17 (e : Evidence) :
    review check_c434f227a4e4_17 e = .met ↔ fulfilled check_c434f227a4e4_17 e :=
  met_iff check_c434f227a4e4_17 e
example : tests check_c434f227a4e4_17 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第四十条（节选）　市、县应当按照规定设立河长制工作机构，
行动与明示依据核对
-/
def check_9f9076951686_40 : Rule := ⟨"市、县", .reference, "按照规定", "设立河长制工作机构"⟩
theorem rule_9f9076951686_40 (e : Evidence) :
    review check_9f9076951686_40 e = .met ↔ fulfilled check_9f9076951686_40 e :=
  met_iff check_9f9076951686_40 e
example : tests check_9f9076951686_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四条（节选）　滹沱河应当严格实行生态环境保护制度，
办理程度核对
-/
def check_63307f983d56_4 : Rule := ⟨"滹沱河", .quality, "严格", "实行生态环境保护制度"⟩
theorem rule_63307f983d56_4 (e : Evidence) :
    review check_63307f983d56_4 e = .met ↔ fulfilled check_63307f983d56_4 e :=
  met_iff check_63307f983d56_4 e
example : tests check_63307f983d56_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十五条（节选）　市、沿河县（市、区）人民政府应当全面建设城镇雨水收集和调蓄设施，
办理程度核对
-/
def check_63307f983d56_15 : Rule := ⟨"市、沿河县（市、区）人民政府", .quality, "全面", "建设城镇雨水收集和调蓄设施"⟩
theorem rule_63307f983d56_15 (e : Evidence) :
    review check_63307f983d56_15 e = .met ↔ fulfilled check_63307f983d56_15 e :=
  met_iff check_63307f983d56_15 e
example : tests check_63307f983d56_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十三条（节选）　滹沱河管理范围内的园林绿化应当按照河道功能、生态和景观要求进行科学规划，
行动与明示依据核对
-/
def check_63307f983d56_23 : Rule := ⟨"滹沱河管理范围内的园林绿化", .reference, "按照河道功能、生态和景观要求", "进行科学规划"⟩
theorem rule_63307f983d56_23 (e : Evidence) :
    review check_63307f983d56_23 e = .met ↔ fulfilled check_63307f983d56_23 e :=
  met_iff check_63307f983d56_23 e
example : tests check_63307f983d56_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十二条（节选）　生活垃圾处理设施专项规划应当依法纳入国土空间规划，
行动合法性核对
-/
def check_675c1008128c_12 : Rule := ⟨"生活垃圾处理设施专项规划", .lawful, "依法", "纳入国土空间规划"⟩
theorem rule_675c1008128c_12 (e : Evidence) :
    review check_675c1008128c_12 e = .met ↔ fulfilled check_675c1008128c_12 e :=
  met_iff check_675c1008128c_12 e
example : tests check_675c1008128c_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十四条（节选）　生活垃圾应当按照国家和本省有关标准进行资源化和无害化分类处理。
行动与明示依据核对
-/
def check_675c1008128c_34 : Rule := ⟨"生活垃圾", .reference, "按照国家和本省有关标准", "进行资源化和无害化分类处理"⟩
theorem rule_675c1008128c_34 (e : Evidence) :
    review check_675c1008128c_34 e = .met ↔ fulfilled check_675c1008128c_34 e :=
  met_iff check_675c1008128c_34 e
example : tests check_675c1008128c_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第九条（节选）　装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑等应当按照有关要求进行规划、设计、建设。
行动与明示依据核对
-/
def check_28825b784aff_9 : Rule := ⟨"装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑等", .reference, "按照有关要求", "进行规划、设计、建设"⟩
theorem rule_28825b784aff_9 (e : Evidence) :
    review check_28825b784aff_9 e = .met ↔ fulfilled check_28825b784aff_9 e :=
  met_iff check_28825b784aff_9 e
example : tests check_28825b784aff_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第二十二条（节选）　平山县发展改革、市场监督管理部门应当依法加强对西柏坡红色旅游区内商品和服务价格的审核与监管，
行动合法性核对
-/
def check_529e4f948d9e_22 : Rule := ⟨"平山县发展改革、市场监督管理部门", .lawful, "依法", "加强对西柏坡红色旅游区内商品和服务价格的审核与监管"⟩
theorem rule_529e4f948d9e_22 (e : Evidence) :
    review check_529e4f948d9e_22 e = .met ↔ fulfilled check_529e4f948d9e_22 e :=
  met_iff check_529e4f948d9e_22 e
example : tests check_529e4f948d9e_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
