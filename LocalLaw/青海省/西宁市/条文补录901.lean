import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十四条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_7e740532c39c_54 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_7e740532c39c_54 (x : Request) :
    basis check_7e740532c39c_54 x = .allowed ↔ established check_7e740532c39c_54 x :=
  basis_iff check_7e740532c39c_54 x
example : tests check_7e740532c39c_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第六条（节选）　一年内尽责折算量超过五株的，可以获得国土绿化荣誉电子证书。
条件许可行为
-/
def check_57a001b8b52d_6 : Rule := ⟨.may, some "一年内尽责折算量超过五株的", none, "获得国土绿化荣誉电子证书"⟩
theorem rule_57a001b8b52d_6 (x : Request) :
    basis check_57a001b8b52d_6 x = .allowed ↔ established check_57a001b8b52d_6 x :=
  basis_iff check_57a001b8b52d_6 x
example : tests check_57a001b8b52d_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第三十二条（节选）　其他单位和个人发现走失犬只、无主犬只的，可以将其送至犬只收容所或者报告城市管理部门、公安机关进行处理。
条件许可行为
-/
def check_b4919a16664c_32 : Rule := ⟨.may, some "其他单位和个人发现走失犬只、无主犬只的", none, "将其送至犬只收容所或者报告城市管理部门、公安机关进行处理"⟩
theorem rule_b4919a16664c_32 (x : Request) :
    basis check_b4919a16664c_32 x = .allowed ↔ established check_b4919a16664c_32 x :=
  basis_iff check_b4919a16664c_32 x
example : tests check_b4919a16664c_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第六条（节选）　任何单位和个人有权制止、投诉和举报损害南北山绿化、破坏生态环境的行为。
主体权利行使
-/
def check_313ea1f1c963_6 : Rule := ⟨.right, none, some "任何单位和个人", "制止、投诉和举报损害南北山绿化、破坏生态环境的行为"⟩
theorem rule_313ea1f1c963_6 (x : Request) :
    basis check_313ea1f1c963_6 x = .entitled ↔ established check_313ea1f1c963_6 x :=
  basis_iff check_313ea1f1c963_6 x
example : tests check_313ea1f1c963_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第七条（节选）　投资、捐赠、认建认养的单位和个人可以享受绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_1afd785b7837_7 : Rule := ⟨.may, none, some "投资、捐赠、认建认养的单位和个人", "享受绿地、树木一定期限的冠名权"⟩
theorem rule_1afd785b7837_7 (x : Request) :
    basis check_1afd785b7837_7 x = .allowed ↔ established check_1afd785b7837_7 x :=
  basis_iff check_1afd785b7837_7 x
example : tests check_1afd785b7837_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第六条（节选）　任何组织和个人有权对损毁、侵占管廊及管线等行为进行举报。
主体权利行使
-/
def check_fc1a75d9e9cf_6 : Rule := ⟨.right, none, some "任何组织和个人", "对损毁、侵占管廊及管线等行为进行举报"⟩
theorem rule_fc1a75d9e9cf_6 (x : Request) :
    basis check_fc1a75d9e9cf_6 x = .entitled ↔ established check_fc1a75d9e9cf_6 x :=
  basis_iff check_fc1a75d9e9cf_6 x
example : tests check_fc1a75d9e9cf_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十八条（节选）　管廊运营期间不能通过收费弥补成本的，市、县（区）人民政府可以根据实际情况给予补贴。
条件许可行为
-/
def check_fc1a75d9e9cf_18 : Rule := ⟨.may, some "管廊运营期间不能通过收费弥补成本的", some "市、县（区）人民政府", "根据实际情况给予补贴"⟩
theorem rule_fc1a75d9e9cf_18 (x : Request) :
    basis check_fc1a75d9e9cf_18 x = .allowed ↔ established check_fc1a75d9e9cf_18 x :=
  basis_iff check_fc1a75d9e9cf_18 x
example : tests check_fc1a75d9e9cf_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十三条（节选）　没有仲裁协议的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_c66e1fa99fdb_13 : Rule := ⟨.may, some "没有仲裁协议的", none, "向人民法院提起诉讼"⟩
theorem rule_c66e1fa99fdb_13 (x : Request) :
    basis check_c66e1fa99fdb_13 x = .allowed ↔ established check_c66e1fa99fdb_13 x :=
  basis_iff check_c66e1fa99fdb_13 x
example : tests check_c66e1fa99fdb_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十九条（节选）　当事人对行政管理部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c66e1fa99fdb_29 : Rule := ⟨.may, some "当事人对行政管理部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c66e1fa99fdb_29 (x : Request) :
    basis check_c66e1fa99fdb_29 x = .allowed ↔ established check_c66e1fa99fdb_29 x :=
  basis_iff check_c66e1fa99fdb_29 x
example : tests check_c66e1fa99fdb_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十六条（节选）　任何单位和个人有权向民政部门举报。
主体权利行使
-/
def check_907ec1880fad_26 : Rule := ⟨.right, none, some "任何单位和个人", "向民政部门举报"⟩
theorem rule_907ec1880fad_26 (x : Request) :
    basis check_907ec1880fad_26 x = .entitled ↔ established check_907ec1880fad_26 x :=
  basis_iff check_907ec1880fad_26 x
example : tests check_907ec1880fad_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三十六条（节选）　换届后，新一届业主委员会可以委托有资质的审计机构对上一届业主委员会进行审计。
条件许可行为
-/
def check_0e50ab69a8e7_36 : Rule := ⟨.may, some "换届后", some "新一届业主委员会", "委托有资质的审计机构对上一届业主委员会进行审计"⟩
theorem rule_0e50ab69a8e7_36 (x : Request) :
    basis check_0e50ab69a8e7_36 x = .allowed ↔ established check_0e50ab69a8e7_36 x :=
  basis_iff check_0e50ab69a8e7_36 x
example : tests check_0e50ab69a8e7_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第六十三条（节选）　在物业管理区域内发现违反法律、法规、规章以及临时管理规约、管理规约行为的，业主、物业使用人有权劝阻、制止、投诉、举报。
条件权利行使
-/
def check_0e50ab69a8e7_63 : Rule := ⟨.right, some "在物业管理区域内发现违反法律、法规、规章以及临时管理规约、管理规约行为的", some "业主、物业使用人", "劝阻、制止、投诉、举报"⟩
theorem rule_0e50ab69a8e7_63 (x : Request) :
    basis check_0e50ab69a8e7_63 x = .entitled ↔ established check_0e50ab69a8e7_63 x :=
  basis_iff check_0e50ab69a8e7_63 x
example : tests check_0e50ab69a8e7_63 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十一条（节选）　市人民政府可以指定有关主管部门负责开展生态环境损害赔偿工作。
主体许可行为
-/
def check_666ea80f18bf_21 : Rule := ⟨.may, none, some "市人民政府", "指定有关主管部门负责开展生态环境损害赔偿工作"⟩
theorem rule_666ea80f18bf_21 (x : Request) :
    basis check_666ea80f18bf_21 x = .allowed ↔ established check_666ea80f18bf_21 x :=
  basis_iff check_666ea80f18bf_21 x
example : tests check_666ea80f18bf_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十三条（节选）　企业事业单位和其他生产经营者可以委托第三方机构运营其防治污染设施或者实施污染治理。
主体许可行为
-/
def check_666ea80f18bf_33 : Rule := ⟨.may, none, some "企业事业单位和其他生产经营者", "委托第三方机构运营其防治污染设施或者实施污染治理"⟩
theorem rule_666ea80f18bf_33 (x : Request) :
    basis check_666ea80f18bf_33 x = .allowed ↔ established check_666ea80f18bf_33 x :=
  basis_iff check_666ea80f18bf_33 x
example : tests check_666ea80f18bf_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十九条（节选）　超过无害化焚烧能力或者因紧急情况不能焚烧的，可以进行应急卫生填埋。
条件许可行为
-/
def check_31c67b253720_39 : Rule := ⟨.may, some "超过无害化焚烧能力或者因紧急情况不能焚烧的", none, "进行应急卫生填埋"⟩
theorem rule_31c67b253720_39 (x : Request) :
    basis check_31c67b253720_39 x = .allowed ↔ established check_31c67b253720_39 x :=
  basis_iff check_31c67b253720_39 x
example : tests check_31c67b253720_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十条（节选）　任何单位和个人有权向负责特种设备安全监督管理的部门及其他有关部门投诉、举报涉及电梯安全的违法行为。
主体权利行使
-/
def check_fa6a11f072a8_10 : Rule := ⟨.right, none, some "任何单位和个人", "向负责特种设备安全监督管理的部门及其他有关部门投诉、举报涉及电梯安全的违法行为"⟩
theorem rule_fa6a11f072a8_10 (x : Request) :
    basis check_fa6a11f072a8_10 x = .entitled ↔ established check_fa6a11f072a8_10 x :=
  basis_iff check_fa6a11f072a8_10 x
example : tests check_fa6a11f072a8_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
