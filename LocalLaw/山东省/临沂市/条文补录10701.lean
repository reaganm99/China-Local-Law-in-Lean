import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_a839ff582847_5 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_a839ff582847_5 (e : Evidence) :
    review check_a839ff582847_5 e = .supports ↔ e.scope check_a839ff582847_5.lead = .yes ∧
      e.subject check_a839ff582847_5.lead = .yes ∧ frameMatches check_a839ff582847_5 e = .yes ∧ e.excepted = .no ∧
      found check_a839ff582847_5 e true = true ∧ found check_a839ff582847_5 e false = false :=
  support_iff check_a839ff582847_5 e
example : tests check_a839ff582847_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十八条（节选）　市、县（区）人民政府及其负有大气污染防治监督管理职责的部门应当与周边区域相关市、县（区）人民政府及其有关部门建立沟通、协调和合作机制，及时研究区域大气污染防治重大问题，强化协同管控，促进区域大气环境质量稳步改善。
主语或事项与履行记录
-/
def check_e9af02c37e22_18 : Rule :=
  ⟨"市、县（区）人民政府及其负有大气污染防治监督管理职责的部门", .subject, "应当与周边区域相关市、县（区）人民政府及其有关部门建立沟通、协调和合作机制，及时研究区域大气污染防治重大问题，强化协同管控，促进区域大气环境质量稳步改善"⟩
theorem rule_e9af02c37e22_18 (e : Evidence) :
    review check_e9af02c37e22_18 e = .supports ↔ e.scope check_e9af02c37e22_18.lead = .yes ∧
      e.subject check_e9af02c37e22_18.lead = .yes ∧ frameMatches check_e9af02c37e22_18 e = .yes ∧ e.excepted = .no ∧
      found check_e9af02c37e22_18 e true = true ∧ found check_e9af02c37e22_18 e false = false :=
  support_iff check_e9af02c37e22_18 e
example : tests check_e9af02c37e22_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十五条（节选）　农村满月、祝寿、升学、乔迁等喜事庆贺应当文明、节俭，提倡以家宴庆贺为主。
主语或事项与履行记录
-/
def check_5697bfb4a235_15 : Rule :=
  ⟨"农村满月、祝寿、升学、乔迁等喜事庆贺", .subject, "应当文明、节俭，提倡以家宴庆贺为主"⟩
theorem rule_5697bfb4a235_15 (e : Evidence) :
    review check_5697bfb4a235_15 e = .supports ↔ e.scope check_5697bfb4a235_15.lead = .yes ∧
      e.subject check_5697bfb4a235_15.lead = .yes ∧ frameMatches check_5697bfb4a235_15 e = .yes ∧ e.excepted = .no ∧
      found check_5697bfb4a235_15 e true = true ∧ found check_5697bfb4a235_15 e false = false :=
  support_iff check_5697bfb4a235_15 e
example : tests check_5697bfb4a235_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十七条（节选）　市、县（区）人民政府及其有关部门应当根据有关法律、法规和本条例，建立完善文明乡村工作机制，推进村民自治，保障村民主体地位，突出村规民约作用，加强对文明乡村工作的监督和管理。
主语或事项与履行记录
-/
def check_5697bfb4a235_47 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", .subject, "应当根据有关法律、法规和本条例，建立完善文明乡村工作机制，推进村民自治，保障村民主体地位，突出村规民约作用，加强对文明乡村工作的监督和管理"⟩
theorem rule_5697bfb4a235_47 (e : Evidence) :
    review check_5697bfb4a235_47 e = .supports ↔ e.scope check_5697bfb4a235_47.lead = .yes ∧
      e.subject check_5697bfb4a235_47.lead = .yes ∧ frameMatches check_5697bfb4a235_47 e = .yes ∧ e.excepted = .no ∧
      found check_5697bfb4a235_47 e true = true ∧ found check_5697bfb4a235_47 e false = false :=
  support_iff check_5697bfb4a235_47 e
example : tests check_5697bfb4a235_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五十条（节选）　新时代文明实践中心（所、站）应当组织和引导志愿者组建新时代文明实践志愿服务队伍，依托志愿服务供需对接平台，开展文艺服务、科学普及、扶弱帮困、心理疏导等志愿服务活动，满足村民个性化、多样化需求。
主语或事项与履行记录
-/
def check_5697bfb4a235_50 : Rule :=
  ⟨"新时代文明实践中心（所、站）", .subject, "应当组织和引导志愿者组建新时代文明实践志愿服务队伍，依托志愿服务供需对接平台，开展文艺服务、科学普及、扶弱帮困、心理疏导等志愿服务活动，满足村民个性化、多样化需求"⟩
theorem rule_5697bfb4a235_50 (e : Evidence) :
    review check_5697bfb4a235_50 e = .supports ↔ e.scope check_5697bfb4a235_50.lead = .yes ∧
      e.subject check_5697bfb4a235_50.lead = .yes ∧ frameMatches check_5697bfb4a235_50 e = .yes ∧ e.excepted = .no ∧
      found check_5697bfb4a235_50 e true = true ∧ found check_5697bfb4a235_50 e false = false :=
  support_iff check_5697bfb4a235_50 e
example : tests check_5697bfb4a235_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门、精神文明建设工作机构应当根据有关法律、法规和本条例，完善教育指导、监督检查、奖励惩戒、投诉举报等文明行为促进工作机制，加强对文明行为促进工作的监督和管理。
主语或事项与履行记录
-/
def check_73eaa93fea6d_28 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、精神文明建设工作机构", .subject, "应当根据有关法律、法规和本条例，完善教育指导、监督检查、奖励惩戒、投诉举报等文明行为促进工作机制，加强对文明行为促进工作的监督和管理"⟩
theorem rule_73eaa93fea6d_28 (e : Evidence) :
    review check_73eaa93fea6d_28 e = .supports ↔ e.scope check_73eaa93fea6d_28.lead = .yes ∧
      e.subject check_73eaa93fea6d_28.lead = .yes ∧ frameMatches check_73eaa93fea6d_28 e = .yes ∧ e.excepted = .no ∧
      found check_73eaa93fea6d_28 e true = true ∧ found check_73eaa93fea6d_28 e false = false :=
  support_iff check_73eaa93fea6d_28 e
example : tests check_73eaa93fea6d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第七条（节选）　市、县（区）地方金融主管部门应当会同中央金融管理部门驻临沂机构，按照国家、省有关规定，结合本地实际，引导金融机构、地方金融组织优化服务体系，推动服务下沉，扩大农村地区金融服务覆盖面。
主语或事项与履行记录
-/
def check_3fefb085defd_7 : Rule :=
  ⟨"市、县（区）地方金融主管部门", .subject, "应当会同中央金融管理部门驻临沂机构，按照国家、省有关规定，结合本地实际，引导金融机构、地方金融组织优化服务体系，推动服务下沉，扩大农村地区金融服务覆盖面"⟩
theorem rule_3fefb085defd_7 (e : Evidence) :
    review check_3fefb085defd_7 e = .supports ↔ e.scope check_3fefb085defd_7.lead = .yes ∧
      e.subject check_3fefb085defd_7.lead = .yes ∧ frameMatches check_3fefb085defd_7 e = .yes ∧ e.excepted = .no ∧
      found check_3fefb085defd_7 e true = true ∧ found check_3fefb085defd_7 e false = false :=
  support_iff check_3fefb085defd_7 e
example : tests check_3fefb085defd_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十八条（节选）　国家工作人员特别是领导干部应当带头尊法、学法、守法、用法，积极参与农村法治宣传教育活动。
主语或事项与履行记录
-/
def check_a625f311ba97_18 : Rule :=
  ⟨"国家工作人员特别是领导干部", .subject, "应当带头尊法、学法、守法、用法，积极参与农村法治宣传教育活动"⟩
theorem rule_a625f311ba97_18 (e : Evidence) :
    review check_a625f311ba97_18 e = .supports ↔ e.scope check_a625f311ba97_18.lead = .yes ∧
      e.subject check_a625f311ba97_18.lead = .yes ∧ frameMatches check_a625f311ba97_18 e = .yes ∧ e.excepted = .no ∧
      found check_a625f311ba97_18 e true = true ∧ found check_a625f311ba97_18 e false = false :=
  support_iff check_a625f311ba97_18 e
example : tests check_a625f311ba97_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十五条（节选）　市、县（区）人民政府自然资源和规划部门供应城市建设用地时，应当将雨水年径流总量控制率等海绵城市建设控制指标依法纳入规划条件。
办理场合与履行记录
-/
def check_8e079a8d6a6a_15 : Rule :=
  ⟨"市、县（区）人民政府自然资源和规划部门供应城市建设用地时，", .event, "应当将雨水年径流总量控制率等海绵城市建设控制指标依法纳入规划条件"⟩
theorem rule_8e079a8d6a6a_15 (e : Evidence) :
    review check_8e079a8d6a6a_15 e = .supports ↔ e.scope check_8e079a8d6a6a_15.lead = .yes ∧
      e.subject check_8e079a8d6a6a_15.lead = .yes ∧ frameMatches check_8e079a8d6a6a_15 e = .yes ∧ e.excepted = .no ∧
      found check_8e079a8d6a6a_15 e true = true ∧ found check_8e079a8d6a6a_15 e false = false :=
  support_iff check_8e079a8d6a6a_15 e
example : tests check_8e079a8d6a6a_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第七条（节选）　业主委员会、业主大会筹备组和业主委员会换届选举工作组，应当在业主大会选举、表决前核实业主身份。
主语或事项与履行记录
-/
def check_690be2bd64f6_7 : Rule :=
  ⟨"业主委员会、业主大会筹备组和业主委员会换届选举工作组，", .subject, "应当在业主大会选举、表决前核实业主身份"⟩
theorem rule_690be2bd64f6_7 (e : Evidence) :
    review check_690be2bd64f6_7 e = .supports ↔ e.scope check_690be2bd64f6_7.lead = .yes ∧
      e.subject check_690be2bd64f6_7.lead = .yes ∧ frameMatches check_690be2bd64f6_7 e = .yes ∧ e.excepted = .no ∧
      found check_690be2bd64f6_7 e true = true ∧ found check_690be2bd64f6_7 e false = false :=
  support_iff check_690be2bd64f6_7 e
example : tests check_690be2bd64f6_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十条（节选）　传承与弘扬沂蒙精神应当以习近平新时代中国特色社会主义思想为指导，围绕水乳交融、生死与共的核心特质，深化研究阐发，创新宣传普及，加强教育传承，促进融合转化，凝聚加快发展的强大精神力量。
主语或事项与履行记录
-/
def check_8f262eb76525_30 : Rule :=
  ⟨"传承与弘扬沂蒙精神", .subject, "应当以习近平新时代中国特色社会主义思想为指导，围绕水乳交融、生死与共的核心特质，深化研究阐发，创新宣传普及，加强教育传承，促进融合转化，凝聚加快发展的强大精神力量"⟩
theorem rule_8f262eb76525_30 (e : Evidence) :
    review check_8f262eb76525_30 e = .supports ↔ e.scope check_8f262eb76525_30.lead = .yes ∧
      e.subject check_8f262eb76525_30.lead = .yes ∧ frameMatches check_8f262eb76525_30 e = .yes ∧ e.excepted = .no ∧
      found check_8f262eb76525_30 e true = true ∧ found check_8f262eb76525_30 e false = false :=
  support_iff check_8f262eb76525_30 e
example : tests check_8f262eb76525_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十四条（节选）　市、县（区）有关部门、单位应当以红色教育培训、红色文化旅游、红色文化创意为重点，搭建红色文化产业发展平台，建立红色文化产业发展标准体系，打造具有地方特色的文化产业品牌。
主语或事项与履行记录
-/
def check_8f262eb76525_44 : Rule :=
  ⟨"市、县（区）有关部门、单位", .subject, "应当以红色教育培训、红色文化旅游、红色文化创意为重点，搭建红色文化产业发展平台，建立红色文化产业发展标准体系，打造具有地方特色的文化产业品牌"⟩
theorem rule_8f262eb76525_44 (e : Evidence) :
    review check_8f262eb76525_44 e = .supports ↔ e.scope check_8f262eb76525_44.lead = .yes ∧
      e.subject check_8f262eb76525_44.lead = .yes ∧ frameMatches check_8f262eb76525_44 e = .yes ∧ e.excepted = .no ∧
      found check_8f262eb76525_44 e true = true ∧ found check_8f262eb76525_44 e false = false :=
  support_iff check_8f262eb76525_44 e
example : tests check_8f262eb76525_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十四条（节选）　编制蒙山保护范围内各类规划，应当突出蒙山的自然特性、文化内涵和地方特色，严格保护自然资源和历史文化遗产，保持传统风貌，维持生态平衡。
主语或事项与履行记录
-/
def check_211ac0401dbe_14 : Rule :=
  ⟨"编制蒙山保护范围内各类规划，", .subject, "应当突出蒙山的自然特性、文化内涵和地方特色，严格保护自然资源和历史文化遗产，保持传统风貌，维持生态平衡"⟩
theorem rule_211ac0401dbe_14 (e : Evidence) :
    review check_211ac0401dbe_14 e = .supports ↔ e.scope check_211ac0401dbe_14.lead = .yes ∧
      e.subject check_211ac0401dbe_14.lead = .yes ∧ frameMatches check_211ac0401dbe_14 e = .yes ∧ e.excepted = .no ∧
      found check_211ac0401dbe_14 e true = true ∧ found check_211ac0401dbe_14 e false = false :=
  support_iff check_211ac0401dbe_14 e
example : tests check_211ac0401dbe_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十一条（节选）　蒙山保护范围内的山体、森林植被、野生动植物、地形地貌、河道水体、地质遗迹、矿产奇石、历史遗迹遗址、人文遗存、传统村落等自然资源和人文资源及其所处的环境均属蒙山资源，应当严格保护。
主语或事项与履行记录
-/
def check_211ac0401dbe_21 : Rule :=
  ⟨"蒙山保护范围内的山体、森林植被、野生动植物、地形地貌、河道水体、地质遗迹、矿产奇石、历史遗迹遗址、人文遗存、传统村落等自然资源和人文资源及其所处的环境均属蒙山资源，", .subject, "应当严格保护"⟩
theorem rule_211ac0401dbe_21 (e : Evidence) :
    review check_211ac0401dbe_21 e = .supports ↔ e.scope check_211ac0401dbe_21.lead = .yes ∧
      e.subject check_211ac0401dbe_21.lead = .yes ∧ frameMatches check_211ac0401dbe_21 e = .yes ∧ e.excepted = .no ∧
      found check_211ac0401dbe_21 e true = true ∧ found check_211ac0401dbe_21 e false = false :=
  support_iff check_211ac0401dbe_21 e
example : tests check_211ac0401dbe_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
