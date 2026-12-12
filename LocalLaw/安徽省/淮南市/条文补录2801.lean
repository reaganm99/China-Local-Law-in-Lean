import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十一条（节选）　县区住房和城乡建设管理部门负责制作包含辖区相关行政管理部门、专业经营单位以及街道办事处、乡镇人民政府物业管理机构联系方式在内的公示牌（栏）并在住宅小区显著位置公示，相关部门和单位应当配合提供更新信息。
配合职责核对
-/
def check_07db8bafcc31_41 : Rule := ⟨"县区住房和城乡建设管理部门负责制作包含辖区相关行政管理部门、专业经营单位以及街道办事处、乡镇人民政府物业管理机构联系方式在内的公示牌（栏）并在住宅小区显著位置公示，相关部门和单位", .assistance, "配合", "提供更新信息"⟩
theorem rule_07db8bafcc31_41 (e : Evidence) :
    review check_07db8bafcc31_41 e = .met ↔ fulfilled check_07db8bafcc31_41 e :=
  met_iff check_07db8bafcc31_41 e
example : tests check_07db8bafcc31_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十三条（节选）　学校、幼儿园应当加强宣传教育，
加强工作力度核对
-/
def check_6d7eafdbf981_13 : Rule := ⟨"学校、幼儿园", .strengthen, "加强", "宣传教育"⟩
theorem rule_6d7eafdbf981_13 (e : Evidence) :
    review check_6d7eafdbf981_13 e = .met ↔ fulfilled check_6d7eafdbf981_13 e :=
  met_iff check_6d7eafdbf981_13 e
example : tests check_6d7eafdbf981_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十条（节选）　村民（社区居民）委员会应当协助乡镇人民政府（街道办事处）做好城市管理工作，
协助职责核对
-/
def check_46977e581c83_10 : Rule := ⟨"村民（社区居民）委员会", .assistance, "协助", "乡镇人民政府（街道办事处）做好城市管理工作"⟩
theorem rule_46977e581c83_10 (e : Evidence) :
    review check_46977e581c83_10 e = .met ↔ fulfilled check_46977e581c83_10 e :=
  met_iff check_46977e581c83_10 e
example : tests check_46977e581c83_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十四条（节选）　县（区）人民政府应当组织有关部门、乡镇人民政府（街道办事处）对辖区内学前教育机构的食品卫生安全、建筑及设施设备安全、交通安全、消防安全及内部保卫工作等进行专项检查，
组织职责核对
-/
def check_ce006ee71984_34 : Rule := ⟨"县（区）人民政府", .coordination, "组织", "有关部门、乡镇人民政府（街道办事处）对辖区内学前教育机构的食品卫生安全、建筑及设施设备安全、交通安全、消防安全及内部保卫工作等进行专项检查"⟩
theorem rule_ce006ee71984_34 (e : Evidence) :
    review check_ce006ee71984_34 e = .met ↔ fulfilled check_ce006ee71984_34 e :=
  met_iff check_ce006ee71984_34 e
example : tests check_ce006ee71984_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十二条（节选）　市和县、区人民政府及其有关部门、乡镇人民政府、街道办事处应当组织开展多种形式的节水宣传教育和知识普及活动。
组织开展职责核对
-/
def check_7faa80535d7c_22 : Rule := ⟨"市和县、区人民政府及其有关部门、乡镇人民政府、街道办事处", .combined, "组织开展", "多种形式的节水宣传教育和知识普及活动"⟩
theorem rule_7faa80535d7c_22 (e : Evidence) :
    review check_7faa80535d7c_22 e = .met ↔ fulfilled check_7faa80535d7c_22 e :=
  met_iff check_7faa80535d7c_22 e
example : tests check_7faa80535d7c_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十九条（节选）　每年12月4日国家宪法日，司法行政部门应当组织国家机关、企业事业单位、社会团体和其他组织集中开展形式多样的法治宣传教育活动。
组织职责核对
-/
def check_ab71613475ed_19 : Rule := ⟨"每年12月4日国家宪法日，司法行政部门", .coordination, "组织", "国家机关、企业事业单位、社会团体和其他组织集中开展形式多样的法治宣传教育活动"⟩
theorem rule_ab71613475ed_19 (e : Evidence) :
    review check_ab71613475ed_19 e = .met ↔ fulfilled check_ab71613475ed_19 e :=
  met_iff check_ab71613475ed_19 e
example : tests check_ab71613475ed_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第二十一条（节选）　报刊、网络、广播、电视等大众传播媒介应当加强法治新闻报道和宣传，
加强工作力度核对
-/
def check_ab71613475ed_21 : Rule := ⟨"报刊、网络、广播、电视等大众传播媒介", .strengthen, "加强", "法治新闻报道和宣传"⟩
theorem rule_ab71613475ed_21 (e : Evidence) :
    review check_ab71613475ed_21 e = .met ↔ fulfilled check_ab71613475ed_21 e :=
  met_iff check_ab71613475ed_21 e
example : tests check_ab71613475ed_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十六条（节选）　市和县、区人民政府及其有关部门应当推动淮南牛肉汤餐饮门店改造升级和标准化、品牌化、连锁化发展，
推动职责核对
-/
def check_ee3e9f77467a_16 : Rule := ⟨"市和县、区人民政府及其有关部门", .promotion, "推动", "淮南牛肉汤餐饮门店改造升级和标准化、品牌化、连锁化发展"⟩
theorem rule_ee3e9f77467a_16 (e : Evidence) :
    review check_ee3e9f77467a_16 e = .met ↔ fulfilled check_ee3e9f77467a_16 e :=
  met_iff check_ee3e9f77467a_16 e
example : tests check_ee3e9f77467a_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十九条（节选）　市和县、区人民政府应当推动淮南牛肉汤产业集群发展，
推动职责核对
-/
def check_ee3e9f77467a_29 : Rule := ⟨"市和县、区人民政府", .promotion, "推动", "淮南牛肉汤产业集群发展"⟩
theorem rule_ee3e9f77467a_29 (e : Evidence) :
    review check_ee3e9f77467a_29 e = .met ↔ fulfilled check_ee3e9f77467a_29 e :=
  met_iff check_ee3e9f77467a_29 e
example : tests check_ee3e9f77467a_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十七条（节选）　市和县、区人民政府应当推动淮南牛肉汤产业与文化旅游、休闲度假、观光体验、历史文化、健康养生等融合发展，
推动职责核对
-/
def check_ee3e9f77467a_37 : Rule := ⟨"市和县、区人民政府", .promotion, "推动", "淮南牛肉汤产业与文化旅游、休闲度假、观光体验、历史文化、健康养生等融合发展"⟩
theorem rule_ee3e9f77467a_37 (e : Evidence) :
    review check_ee3e9f77467a_37 e = .met ↔ fulfilled check_ee3e9f77467a_37 e :=
  met_iff check_ee3e9f77467a_37 e
example : tests check_ee3e9f77467a_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十八条（节选）　市和县、区人民政府及其有关部门应当支持淮南牛肉汤文化设施和场所建设，
支持职责核对
-/
def check_ee3e9f77467a_38 : Rule := ⟨"市和县、区人民政府及其有关部门", .assistance, "支持", "淮南牛肉汤文化设施和场所建设"⟩
theorem rule_ee3e9f77467a_38 (e : Evidence) :
    review check_ee3e9f77467a_38 e = .met ↔ fulfilled check_ee3e9f77467a_38 e :=
  met_iff check_ee3e9f77467a_38 e
example : tests check_ee3e9f77467a_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十三条（节选）　市和县、区人民政府应当支持银行业金融机构为科技企业提供知识产权质押贷款、高新技术产品订单贷款等金融服务。
支持职责核对
-/
def check_f6f7d46389e4_23 : Rule := ⟨"市和县、区人民政府", .assistance, "支持", "银行业金融机构为科技企业提供知识产权质押贷款、高新技术产品订单贷款等金融服务"⟩
theorem rule_f6f7d46389e4_23 (e : Evidence) :
    review check_f6f7d46389e4_23 e = .met ↔ fulfilled check_f6f7d46389e4_23 e :=
  met_iff check_f6f7d46389e4_23 e
example : tests check_f6f7d46389e4_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
