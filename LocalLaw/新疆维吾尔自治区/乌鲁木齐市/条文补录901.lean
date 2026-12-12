import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第八条（节选）　任何单位和个人有权对违法养犬行为进行批评、劝阻、举报、投诉。
主体权利行使
-/
def check_9526c430861e_8 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬行为进行批评、劝阻、举报、投诉"⟩
theorem rule_9526c430861e_8 (x : Request) :
    basis check_9526c430861e_8 x = .entitled ↔ established check_9526c430861e_8 x :=
  basis_iff check_9526c430861e_8 x
example : tests check_9526c430861e_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_4fb05441b184_9 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_4fb05441b184_9 (x : Request) :
    basis check_4fb05441b184_9 x = .allowed ↔ established check_4fb05441b184_9 x :=
  basis_iff check_4fb05441b184_9 x
example : tests check_4fb05441b184_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十六条（节选）　市人民代表大会财政经济委员会可以对五年规划、计划和预算执行中的突出问题向市发改委和财政局发出监督意见书。
主体许可行为
-/
def check_55f0e797b17b_36 : Rule := ⟨.may, none, some "市人民代表大会财政经济委员会", "对五年规划、计划和预算执行中的突出问题向市发改委和财政局发出监督意见书"⟩
theorem rule_55f0e797b17b_36 (x : Request) :
    basis check_55f0e797b17b_36 x = .allowed ↔ established check_55f0e797b17b_36 x :=
  basis_iff check_55f0e797b17b_36 x
example : tests check_55f0e797b17b_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十一条（节选）　协商未能达成一致的，可以参照市发展和改革部门制定的参考收费标准执行。
条件许可行为
-/
def check_34e5a026d9a4_21 : Rule := ⟨.may, some "协商未能达成一致的", none, "参照市发展和改革部门制定的参考收费标准执行"⟩
theorem rule_34e5a026d9a4_21 (x : Request) :
    basis check_34e5a026d9a4_21 x = .allowed ↔ established check_34e5a026d9a4_21 x :=
  basis_iff check_34e5a026d9a4_21 x
example : tests check_34e5a026d9a4_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第五十四条（节选）　当事人对城乡规划主管部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4c38efe96492_54 : Rule := ⟨.may, some "当事人对城乡规划主管部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_4c38efe96492_54 (x : Request) :
    basis check_4c38efe96492_54 x = .allowed ↔ established check_4c38efe96492_54 x :=
  basis_iff check_4c38efe96492_54 x
example : tests check_4c38efe96492_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十五条（节选）　对自管供热设施无管理能力的，可以委托供热企业有偿代管。
条件许可行为
-/
def check_b5316fb27c78_15 : Rule := ⟨.may, some "对自管供热设施无管理能力的", none, "委托供热企业有偿代管"⟩
theorem rule_b5316fb27c78_15 (x : Request) :
    basis check_b5316fb27c78_15 x = .allowed ↔ established check_b5316fb27c78_15 x :=
  basis_iff check_b5316fb27c78_15 x
example : tests check_b5316fb27c78_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第三十二条（节选）　当事人对城市管理行政综合执法机关作出的具体行政行为不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_bc659efdb77f_32 : Rule := ⟨.may, some "当事人对城市管理行政综合执法机关作出的具体行政行为不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_bc659efdb77f_32 (x : Request) :
    basis check_bc659efdb77f_32 x = .allowed ↔ established check_bc659efdb77f_32 x :=
  basis_iff check_bc659efdb77f_32 x
example : tests check_bc659efdb77f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第七条（节选）　捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_ac4ce39fa7fc_7 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_ac4ce39fa7fc_7 (x : Request) :
    basis check_ac4ce39fa7fc_7 x = .allowed ↔ established check_ac4ce39fa7fc_7 x :=
  basis_iff check_ac4ce39fa7fc_7 x
example : tests check_ac4ce39fa7fc_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_fcff33f0bec0_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_fcff33f0bec0_42 (x : Request) :
    basis check_fcff33f0bec0_42 x = .allowed ↔ established check_fcff33f0bec0_42 x :=
  basis_iff check_fcff33f0bec0_42 x
example : tests check_fcff33f0bec0_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十一条（节选）　大型建筑物的不同朝向有其他出入口的，可以在每个出入口设置一处户外招牌广告设施。
条件许可行为
-/
def check_b8a3b682fcd5_21 : Rule := ⟨.may, some "大型建筑物的不同朝向有其他出入口的", none, "在每个出入口设置一处户外招牌广告设施"⟩
theorem rule_b8a3b682fcd5_21 (x : Request) :
    basis check_b8a3b682fcd5_21 x = .allowed ↔ established check_b8a3b682fcd5_21 x :=
  basis_iff check_b8a3b682fcd5_21 x
example : tests check_b8a3b682fcd5_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十六条（节选）　对收取其他费用的，企业有权拒绝缴纳。
条件权利行使
-/
def check_55bb1cc815a9_36 : Rule := ⟨.right, some "对收取其他费用的", some "企业", "拒绝缴纳"⟩
theorem rule_55bb1cc815a9_36 (x : Request) :
    basis check_55bb1cc815a9_36 x = .entitled ↔ established check_55bb1cc815a9_36 x :=
  basis_iff check_55bb1cc815a9_36 x
example : tests check_55bb1cc815a9_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十六条（节选）　投资者和企业认为本市行政机关的规范性文件与法律、法规、规章相抵触的，可以向市人大常委会或市人民政府提出审查建议。
条件许可行为
-/
def check_55bb1cc815a9_56 : Rule := ⟨.may, some "投资者和企业认为本市行政机关的规范性文件与法律、法规、规章相抵触的", none, "向市人大常委会或市人民政府提出审查建议"⟩
theorem rule_55bb1cc815a9_56 (x : Request) :
    basis check_55bb1cc815a9_56 x = .allowed ↔ established check_55bb1cc815a9_56 x :=
  basis_iff check_55bb1cc815a9_56 x
example : tests check_55bb1cc815a9_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十七条（节选）　环境保护行政主管部门可以在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_bb0aee8de5a2_17 : Rule := ⟨.may, none, some "环境保护行政主管部门", "在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_bb0aee8de5a2_17 (x : Request) :
    basis check_bb0aee8de5a2_17 x = .allowed ↔ established check_bb0aee8de5a2_17 x :=
  basis_iff check_bb0aee8de5a2_17 x
example : tests check_bb0aee8de5a2_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第十一条（节选）　开发建设单位未及时提出筹备业主大会书面申请的，业主可以向物业所在地街道办事处或者乡镇人民政府提出筹备业主大会书面申请。
条件许可行为
-/
def check_5a700e25ed78_11 : Rule := ⟨.may, some "开发建设单位未及时提出筹备业主大会书面申请的", some "业主", "向物业所在地街道办事处或者乡镇人民政府提出筹备业主大会书面申请"⟩
theorem rule_5a700e25ed78_11 (x : Request) :
    basis check_5a700e25ed78_11 x = .allowed ↔ established check_5a700e25ed78_11 x :=
  basis_iff check_5a700e25ed78_11 x
example : tests check_5a700e25ed78_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第二十六条（节选）　任何单位和个人有权向市、区（县）人民政府及其有关部门报告突发公共卫生事件隐患。
主体权利行使
-/
def check_69ddfbab9c65_26 : Rule := ⟨.right, none, some "任何单位和个人", "向市、区（县）人民政府及其有关部门报告突发公共卫生事件隐患"⟩
theorem rule_69ddfbab9c65_26 (x : Request) :
    basis check_69ddfbab9c65_26 x = .entitled ↔ established check_69ddfbab9c65_26 x :=
  basis_iff check_69ddfbab9c65_26 x
example : tests check_69ddfbab9c65_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
