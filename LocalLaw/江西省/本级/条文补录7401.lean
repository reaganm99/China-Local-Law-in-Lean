import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十二条（节选）　三清山风景名胜区内宗教活动场所的管理和文物保护，依照有关法律、法规、规章的规定执行。
明列依据与办理记录核对
-/
def check_ecad950d4b36_32 : Rule :=
  ⟨"三清山风景名胜区内宗教活动场所的管理和文物保护，", .record, .rule, "依照有关法律、法规、规章的规定", "执行"⟩
theorem rule_ecad950d4b36_32 (e : Evidence) :
    review check_ecad950d4b36_32 e = .matched ↔ confirmed check_ecad950d4b36_32 e :=
  matched_iff check_ecad950d4b36_32 e
example : tests check_ecad950d4b36_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十六条（节选）　质押项目符合科技计划立项条件的，按照省人民政府有关规定给予借（贷）款机构、担保机构一定的风险补助。
明列依据与办理记录核对
-/
def check_a0df11f840b3_16 : Rule :=
  ⟨"质押项目符合科技计划立项条件的，", .record, .rule, "按照省人民政府有关规定", "给予借（贷）款机构、担保机构一定的风险补助"⟩
theorem rule_a0df11f840b3_16 (e : Evidence) :
    review check_a0df11f840b3_16 e = .matched ↔ confirmed check_a0df11f840b3_16 e :=
  matched_iff check_a0df11f840b3_16 e
example : tests check_a0df11f840b3_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第十条（节选）　设区的市和县级人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金。
实际情况和需要核对
-/
def check_b953d58365b5_10 : Rule :=
  ⟨"设区的市和县级人民政府", .duty, .circumstance, "根据实际情况", "在本级财政预算中安排中小企业发展专项资金"⟩
theorem rule_b953d58365b5_10 (e : Evidence) :
    review check_b953d58365b5_10 e = .matched ↔ confirmed check_b953d58365b5_10 e :=
  matched_iff check_b953d58365b5_10 e
example : tests check_b953d58365b5_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第六十四条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照《中华人民共和国民办教育促进法》和其他有关法律、法规规定执行；
明列依据与办理记录核对
-/
def check_2df52d3c7884_64 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照《中华人民共和国民办教育促进法》和其他有关法律、法规规定", "执行"⟩
theorem rule_2df52d3c7884_64 (e : Evidence) :
    review check_2df52d3c7884_64 e = .matched ↔ confirmed check_2df52d3c7884_64 e :=
  matched_iff check_2df52d3c7884_64 e
example : tests check_2df52d3c7884_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第九条（节选）　根据工作需要，省人民代表大会专门委员会和常务委员会工作机构负责人或者有关人员列席主任会议。
实际情况和需要核对
-/
def check_cd2936a0c4cb_9 : Rule :=
  ⟨"", .record, .need, "根据工作需要", "省人民代表大会专门委员会和常务委员会工作机构负责人或者有关人员列席主任会议"⟩
theorem rule_cd2936a0c4cb_9 (e : Evidence) :
    review check_cd2936a0c4cb_9 e = .matched ↔ confirmed check_cd2936a0c4cb_9 e :=
  matched_iff check_cd2936a0c4cb_9 e
example : tests check_cd2936a0c4cb_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第六条（节选）　水泥、预拌混凝土生产企业应当按照国家规定取得相应资质，
明列依据与办理记录核对
-/
def check_e9342f51833b_6 : Rule :=
  ⟨"水泥、预拌混凝土生产企业", .duty, .rule, "按照国家规定", "取得相应资质"⟩
theorem rule_e9342f51833b_6 (e : Evidence) :
    review check_e9342f51833b_6 e = .matched ↔ confirmed check_e9342f51833b_6 e :=
  matched_iff check_e9342f51833b_6 e
example : tests check_e9342f51833b_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第四十条（节选）　县级以上人民政府林业主管部门以及其他部门依照有关法律法规和本条例规定，对候鸟保护进行监督检查，
明列依据与办理记录核对
-/
def check_8654a3aeaf9c_40 : Rule :=
  ⟨"县级以上人民政府林业主管部门以及其他部门", .record, .rule, "依照有关法律法规和本条例规定", "对候鸟保护进行监督检查"⟩
theorem rule_8654a3aeaf9c_40 (e : Evidence) :
    review check_8654a3aeaf9c_40 e = .matched ↔ confirmed check_8654a3aeaf9c_40 e :=
  matched_iff check_8654a3aeaf9c_40 e
example : tests check_8654a3aeaf9c_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十条（节选）　烈士遗属依照《烈士褒扬条例》的规定享受优待。
明列依据与办理记录核对
-/
def check_4fc0fa2ae057_20 : Rule :=
  ⟨"烈士遗属", .record, .rule, "依照《烈士褒扬条例》的规定", "享受优待"⟩
theorem rule_4fc0fa2ae057_20 (e : Evidence) :
    review check_4fc0fa2ae057_20 e = .matched ↔ confirmed check_4fc0fa2ae057_20 e :=
  matched_iff check_4fc0fa2ae057_20 e
example : tests check_4fc0fa2ae057_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第八条（节选）　乡镇农机管理服务机构按照《江西省实施〈中华人民共和国农业技术推广法〉办法》第七条规定，实行县乡双重领导、以县为主的管理体制。
明列依据与办理记录核对
-/
def check_da1a1e9ed21e_8 : Rule :=
  ⟨"乡镇农机管理服务机构", .record, .rule, "按照《江西省实施〈中华人民共和国农业技术推广法〉办法》第七条规定", "实行县乡双重领导、以县为主的管理体制"⟩
theorem rule_da1a1e9ed21e_8 (e : Evidence) :
    review check_da1a1e9ed21e_8 e = .matched ↔ confirmed check_da1a1e9ed21e_8 e :=
  matched_iff check_da1a1e9ed21e_8 e
example : tests check_da1a1e9ed21e_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十一条（节选）　编制控制性详细规划，应当根据经济社会可持续发展需要，以城市、镇总体规划为依据，
实际情况和需要核对
-/
def check_466bca7dd46a_11 : Rule :=
  ⟨"编制控制性详细规划，", .duty, .need, "根据经济社会可持续发展需要", "以城市、镇总体规划为依据"⟩
theorem rule_466bca7dd46a_11 (e : Evidence) :
    review check_466bca7dd46a_11 e = .matched ↔ confirmed check_466bca7dd46a_11 e :=
  matched_iff check_466bca7dd46a_11 e
example : tests check_466bca7dd46a_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第九条（节选）　土地使用权出让的批准权限，按《江西省实施〈中华人民共和国土地管理法〉办法》关于征收土地审批权限的规定办理，
明列依据与办理记录核对
-/
def check_0a05f7f7fd9a_9 : Rule :=
  ⟨"土地使用权出让的批准权限，", .record, .rule, "按《江西省实施〈中华人民共和国土地管理法〉办法》关于征收土地审批权限的规定", "办理"⟩
theorem rule_0a05f7f7fd9a_9 (e : Evidence) :
    review check_0a05f7f7fd9a_9 e = .matched ↔ confirmed check_0a05f7f7fd9a_9 e :=
  matched_iff check_0a05f7f7fd9a_9 e
example : tests check_0a05f7f7fd9a_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、自然资源、地方金融管理等部门和税务机关等单位，按照各自职责推进城市更新相关工作。
明列依据与办理记录核对
-/
def check_17ff11528cde_6 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、自然资源、地方金融管理等部门和税务机关等单位，", .record, .division, "按照各自职责", "推进城市更新相关工作"⟩
theorem rule_17ff11528cde_6 (e : Evidence) :
    review check_17ff11528cde_6 e = .matched ↔ confirmed check_17ff11528cde_6 e :=
  matched_iff check_17ff11528cde_6 e
example : tests check_17ff11528cde_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十三条（节选）　设立宗教活动场所的审批，依照国务院《宗教事务条例》第十三条的规定办理。
明列依据与办理记录核对
-/
def check_6d7e5fd787dc_13 : Rule :=
  ⟨"设立宗教活动场所的审批，", .record, .rule, "依照国务院《宗教事务条例》第十三条的规定", "办理"⟩
theorem rule_6d7e5fd787dc_13 (e : Evidence) :
    review check_6d7e5fd787dc_13 e = .matched ↔ confirmed check_6d7e5fd787dc_13 e :=
  matched_iff check_6d7e5fd787dc_13 e
example : tests check_6d7e5fd787dc_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十九条（节选）　宗教团体、宗教活动场所可以按照国家、省有关规定，兴办社会公益事业，
明列依据与可选行为核对
-/
def check_6d7e5fd787dc_29 : Rule :=
  ⟨"宗教团体、宗教活动场所", .option, .rule, "按照国家、省有关规定", "兴办社会公益事业"⟩
theorem rule_6d7e5fd787dc_29 (e : Evidence) :
    review check_6d7e5fd787dc_29 e = .matched ↔ confirmed check_6d7e5fd787dc_29 e :=
  matched_iff check_6d7e5fd787dc_29 e
example : tests check_6d7e5fd787dc_29 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十九条（节选）　本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，按照法律、行政法规和国家有关规定办理。
明列依据与办理记录核对
-/
def check_6d7e5fd787dc_39 : Rule :=
  ⟨"本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，", .record, .rule, "按照法律、行政法规和国家有关规定", "办理"⟩
theorem rule_6d7e5fd787dc_39 (e : Evidence) :
    review check_6d7e5fd787dc_39 e = .matched ↔ confirmed check_6d7e5fd787dc_39 e :=
  matched_iff check_6d7e5fd787dc_39 e
example : tests check_6d7e5fd787dc_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十二条（节选）　常务委员会开展质询、特定问题调查、撤职案的审议和决定的具体程序和要求等，依照监督法等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_269aa5382a83_62 : Rule :=
  ⟨"常务委员会开展质询、特定问题调查、撤职案的审议和决定的具体程序和要求等，", .record, .rule, "依照监督法等法律、法规的规定", "执行"⟩
theorem rule_269aa5382a83_62 (e : Evidence) :
    review check_269aa5382a83_62 e = .matched ↔ confirmed check_269aa5382a83_62 e :=
  matched_iff check_269aa5382a83_62 e
example : tests check_269aa5382a83_62 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十九条（节选）　企业、事业单位应当按国家规定提取劳动竞赛奖励经费，
明列依据与办理记录核对
-/
def check_3d0fd4af6e80_29 : Rule :=
  ⟨"企业、事业单位", .duty, .rule, "按国家规定", "提取劳动竞赛奖励经费"⟩
theorem rule_3d0fd4af6e80_29 (e : Evidence) :
    review check_3d0fd4af6e80_29 e = .matched ↔ confirmed check_3d0fd4af6e80_29 e :=
  matched_iff check_3d0fd4af6e80_29 e
example : tests check_3d0fd4af6e80_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二十六条（节选）　其他防雷装置的检测按照省人民政府的规定执行。
明列依据与办理记录核对
-/
def check_f9cd050fb1b9_26 : Rule :=
  ⟨"其他防雷装置的检测", .record, .rule, "按照省人民政府的规定", "执行"⟩
theorem rule_f9cd050fb1b9_26 (e : Evidence) :
    review check_f9cd050fb1b9_26 e = .matched ↔ confirmed check_f9cd050fb1b9_26 e :=
  matched_iff check_f9cd050fb1b9_26 e
example : tests check_f9cd050fb1b9_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三十三条（节选）　省人民政府农业农村主管部门根据国家畜禽屠宰质量安全风险监测计划，制定省家畜屠宰质量安全风险监测方案并组织实施，
明列依据与办理记录核对
-/
def check_8049c53ef6ec_33 : Rule :=
  ⟨"省人民政府农业农村主管部门", .record, .plan, "根据国家畜禽屠宰质量安全风险监测计划", "制定省家畜屠宰质量安全风险监测方案并组织实施"⟩
theorem rule_8049c53ef6ec_33 (e : Evidence) :
    review check_8049c53ef6ec_33 e = .matched ↔ confirmed check_8049c53ef6ec_33 e :=
  matched_iff check_8049c53ef6ec_33 e
example : tests check_8049c53ef6ec_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十六条（节选）　进城或者返乡就业的农村劳动者等失业人员参加就业培训的，按照有关规定享受政府培训补贴。
明列依据与办理记录核对
-/
def check_57e3d3b5b0ff_46 : Rule :=
  ⟨"进城或者返乡就业的农村劳动者等失业人员参加就业培训的，", .record, .rule, "按照有关规定", "享受政府培训补贴"⟩
theorem rule_57e3d3b5b0ff_46 (e : Evidence) :
    review check_57e3d3b5b0ff_46 e = .matched ↔ confirmed check_57e3d3b5b0ff_46 e :=
  matched_iff check_57e3d3b5b0ff_46 e
example : tests check_57e3d3b5b0ff_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二条（节选）　本省与邻省发生的山林权属争议的调处按国家有关规定办理。
明列依据与办理记录核对
-/
def check_a044e6e804ab_2 : Rule :=
  ⟨"本省与邻省发生的山林权属争议的调处", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_a044e6e804ab_2 (e : Evidence) :
    review check_a044e6e804ab_2 e = .matched ↔ confirmed check_a044e6e804ab_2 e :=
  matched_iff check_a044e6e804ab_2 e
example : tests check_a044e6e804ab_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第四十一条（节选）　制作和使用广播电视节目涉及著作权的，依照《中华人民共和国著作权法》的有关规定执行。
明列依据与办理记录核对
-/
def check_3c7c0a43d31e_41 : Rule :=
  ⟨"制作和使用广播电视节目涉及著作权的，", .record, .rule, "依照《中华人民共和国著作权法》的有关规定", "执行"⟩
theorem rule_3c7c0a43d31e_41 (e : Evidence) :
    review check_3c7c0a43d31e_41 e = .matched ↔ confirmed check_3c7c0a43d31e_41 e :=
  matched_iff check_3c7c0a43d31e_41 e
example : tests check_3c7c0a43d31e_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十九条（节选）　开发区名称变更、规划面积或者区位调整，按照设立申报程序报请批准。
明列依据与办理记录核对
-/
def check_6acfc96cd556_19 : Rule :=
  ⟨"开发区名称变更、规划面积或者区位调整，", .record, .process, "按照设立申报程序", "报请批准"⟩
theorem rule_6acfc96cd556_19 (e : Evidence) :
    review check_6acfc96cd556_19 e = .matched ↔ confirmed check_6acfc96cd556_19 e :=
  matched_iff check_6acfc96cd556_19 e
example : tests check_6acfc96cd556_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十条（节选）　开发区所在地的县级以上人民政府可以根据经济和社会发展需要，以国家级开发区和发展水平较高的省级开发区为主体，
明列依据与可选行为核对
-/
def check_6acfc96cd556_20 : Rule :=
  ⟨"开发区所在地的县级以上人民政府", .option, .need, "根据经济和社会发展需要", "以国家级开发区和发展水平较高的省级开发区为主体"⟩
theorem rule_6acfc96cd556_20 (e : Evidence) :
    review check_6acfc96cd556_20 e = .matched ↔ confirmed check_6acfc96cd556_20 e :=
  matched_iff check_6acfc96cd556_20 e
example : tests check_6acfc96cd556_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十八条（节选）　对女性公民的征集，按照国务院、中央军委征兵命令的规定执行。
明列依据与办理记录核对
-/
def check_b1f4b07838ae_38 : Rule :=
  ⟨"对女性公民的征集，", .record, .rule, "按照国务院、中央军委征兵命令的规定", "执行"⟩
theorem rule_b1f4b07838ae_38 (e : Evidence) :
    review check_b1f4b07838ae_38 e = .matched ↔ confirmed check_b1f4b07838ae_38 e :=
  matched_iff check_b1f4b07838ae_38 e
example : tests check_b1f4b07838ae_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十四条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_d543a621503f_14 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_d543a621503f_14 (e : Evidence) :
    review check_d543a621503f_14 e = .matched ↔ confirmed check_d543a621503f_14 e :=
  matched_iff check_d543a621503f_14 e
example : tests check_d543a621503f_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十条（节选）　县级以上人民政府或者有关部门按照法律、法规和国家、省有关规定，对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织予以表彰、奖励。
明列依据与办理记录核对
-/
def check_d543a621503f_30 : Rule :=
  ⟨"县级以上人民政府或者有关部门", .record, .rule, "按照法律、法规和国家、省有关规定", "对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织予以表彰、奖励"⟩
theorem rule_d543a621503f_30 (e : Evidence) :
    review check_d543a621503f_30 e = .matched ↔ confirmed check_d543a621503f_30 e :=
  matched_iff check_d543a621503f_30 e
example : tests check_d543a621503f_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四十八条（节选）　因抗旱发生的水事纠纷，依照《中华人民共和国水法》等有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_71cb889bf1d7_48 : Rule :=
  ⟨"因抗旱发生的水事纠纷，", .record, .rule, "依照《中华人民共和国水法》等有关法律、法规的规定", "处理"⟩
theorem rule_71cb889bf1d7_48 (e : Evidence) :
    review check_71cb889bf1d7_48 e = .matched ↔ confirmed check_71cb889bf1d7_48 e :=
  matched_iff check_71cb889bf1d7_48 e
example : tests check_71cb889bf1d7_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第八条（节选）　专项收入、罚没项目的设立，按照法律、法规、规章以及国家有关规定执行。
明列依据与办理记录核对
-/
def check_1034aad14dff_8 : Rule :=
  ⟨"专项收入、罚没项目的设立，", .record, .rule, "按照法律、法规、规章以及国家有关规定", "执行"⟩
theorem rule_1034aad14dff_8 (e : Evidence) :
    review check_1034aad14dff_8 e = .matched ↔ confirmed check_1034aad14dff_8 e :=
  matched_iff check_1034aad14dff_8 e
example : tests check_1034aad14dff_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十二条（节选）　国有资源、国有资产有偿使用收入和国有资本经营收益项目的设立，按照有关法律、法规、规章、国务院和省人民政府及其财政主管部门的有关规定执行。
明列依据与办理记录核对
-/
def check_1034aad14dff_12 : Rule :=
  ⟨"国有资源、国有资产有偿使用收入和国有资本经营收益项目的设立，", .record, .rule, "按照有关法律、法规、规章、国务院和省人民政府及其财政主管部门的有关规定", "执行"⟩
theorem rule_1034aad14dff_12 (e : Evidence) :
    review check_1034aad14dff_12 e = .matched ↔ confirmed check_1034aad14dff_12 e :=
  matched_iff check_1034aad14dff_12 e
example : tests check_1034aad14dff_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十八条（节选）　省人民政府林业主管部门根据林木种子结实丰歉规律、造林绿化及应对灾害的需要，建立省级保障性苗圃，
实际情况和需要核对
-/
def check_061885a49bbc_28 : Rule :=
  ⟨"省人民政府林业主管部门", .record, .need, "根据林木种子结实丰歉规律、造林绿化及应对灾害的需要", "建立省级保障性苗圃"⟩
theorem rule_061885a49bbc_28 (e : Evidence) :
    review check_061885a49bbc_28 e = .matched ↔ confirmed check_061885a49bbc_28 e :=
  matched_iff check_061885a49bbc_28 e
example : tests check_061885a49bbc_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十三条（节选）　已依法实行承包经营的集体森林资源需要流转的，按《中华人民共和国农村土地承包法》的规定办理；
明列依据与办理记录核对
-/
def check_9b197cccc512_13 : Rule :=
  ⟨"已依法实行承包经营的集体森林资源需要流转的，", .record, .rule, "按《中华人民共和国农村土地承包法》的规定", "办理"⟩
theorem rule_9b197cccc512_13 (e : Evidence) :
    review check_9b197cccc512_13 e = .matched ↔ confirmed check_9b197cccc512_13 e :=
  matched_iff check_9b197cccc512_13 e
example : tests check_9b197cccc512_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十一条（节选）　县级以上人民政府有关部门和供电、供水等企业依法向民办学校收取费用时，按照同级同类公办学校的标准执行。
明列依据与办理记录核对
-/
def check_f367c1328ca0_41 : Rule :=
  ⟨"县级以上人民政府有关部门和供电、供水等企业依法向民办学校收取费用时，", .record, .standard, "按照同级同类公办学校的标准", "执行"⟩
theorem rule_f367c1328ca0_41 (e : Evidence) :
    review check_f367c1328ca0_41 e = .matched ↔ confirmed check_f367c1328ca0_41 e :=
  matched_iff check_f367c1328ca0_41 e
example : tests check_f367c1328ca0_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十八条（节选）　河道清障工作，按照《中华人民共和国河道管理条例》有关规定执行。
明列依据与办理记录核对
-/
def check_228549236539_38 : Rule :=
  ⟨"河道清障工作，", .record, .rule, "按照《中华人民共和国河道管理条例》有关规定", "执行"⟩
theorem rule_228549236539_38 (e : Evidence) :
    review check_228549236539_38 e = .matched ↔ confirmed check_228549236539_38 e :=
  matched_iff check_228549236539_38 e
example : tests check_228549236539_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十七条（节选）　国家级湿地自然保护区的建立，按照《中华人民共和国自然保护区条例》的规定办理。
明列依据与办理记录核对
-/
def check_017f367cf7cb_17 : Rule :=
  ⟨"国家级湿地自然保护区的建立，", .record, .rule, "按照《中华人民共和国自然保护区条例》的规定", "办理"⟩
theorem rule_017f367cf7cb_17 (e : Evidence) :
    review check_017f367cf7cb_17 e = .matched ↔ confirmed check_017f367cf7cb_17 e :=
  matched_iff check_017f367cf7cb_17 e
example : tests check_017f367cf7cb_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十三条（节选）　采矿权人应当依照国家和本省有关规定，在地质矿产主管部门通过招标等公平竞争的方式确定的银行开设专户存储矿山地质环境恢复治理保证金，
明列依据与办理记录核对
-/
def check_bf45389dc0e3_63 : Rule :=
  ⟨"采矿权人", .duty, .rule, "依照国家和本省有关规定", "在地质矿产主管部门通过招标等公平竞争的方式确定的银行开设专户存储矿山地质环境恢复治理保证金"⟩
theorem rule_bf45389dc0e3_63 (e : Evidence) :
    review check_bf45389dc0e3_63 e = .matched ↔ confirmed check_bf45389dc0e3_63 e :=
  matched_iff check_bf45389dc0e3_63 e
example : tests check_bf45389dc0e3_63 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十三条（节选）　县级以上人民政府对于在社会科学普及事业中做出重要贡献的组织和个人，按照有关规定予以表彰或者奖励。
明列依据与办理记录核对
-/
def check_3812f88f3c4d_23 : Rule :=
  ⟨"县级以上人民政府对于在社会科学普及事业中做出重要贡献的组织和个人，", .record, .rule, "按照有关规定", "予以表彰或者奖励"⟩
theorem rule_3812f88f3c4d_23 (e : Evidence) :
    review check_3812f88f3c4d_23 e = .matched ↔ confirmed check_3812f88f3c4d_23 e :=
  matched_iff check_3812f88f3c4d_23 e
example : tests check_3812f88f3c4d_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二条（节选）　本省行政区域内的国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，必须依照统计法和国家及本省有关规定，真实、准确、完整、及时地提供统计调查所需的资料，
明列依据与办理记录核对
-/
def check_a56f8a6a5c0d_2 : Rule :=
  ⟨"本省行政区域内的国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", .duty, .rule, "依照统计法和国家及本省有关规定", "真实、准确、完整、及时地提供统计调查所需的资料"⟩
theorem rule_a56f8a6a5c0d_2 (e : Evidence) :
    review check_a56f8a6a5c0d_2 e = .matched ↔ confirmed check_a56f8a6a5c0d_2 e :=
  matched_iff check_a56f8a6a5c0d_2 e
example : tests check_a56f8a6a5c0d_2 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十六条（节选）　(六)企业按照法律、法规和政策规定享受的优惠，
明列依据与办理记录核对
-/
def check_05dc7d1961b0_26 : Rule :=
  ⟨"(六)企业", .record, .rule, "按照法律、法规和政策规定", "享受的优惠"⟩
theorem rule_05dc7d1961b0_26 (e : Evidence) :
    review check_05dc7d1961b0_26 e = .matched ↔ confirmed check_05dc7d1961b0_26 e :=
  matched_iff check_05dc7d1961b0_26 e
example : tests check_05dc7d1961b0_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十五条（节选）　企业因本条例第四十四条第一款第三项所列原因终止的，依照《中华人民共和国企业破产法》的有关规定进行清算和清偿。
明列依据与办理记录核对
-/
def check_05dc7d1961b0_45 : Rule :=
  ⟨"企业因本条例第四十四条第一款第三项所列原因终止的，", .record, .rule, "依照《中华人民共和国企业破产法》的有关规定", "进行清算和清偿"⟩
theorem rule_05dc7d1961b0_45 (e : Evidence) :
    review check_05dc7d1961b0_45 e = .matched ↔ confirmed check_05dc7d1961b0_45 e :=
  matched_iff check_05dc7d1961b0_45 e
example : tests check_05dc7d1961b0_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十七条（节选）　灌区内发生的水事纠纷按照《中华人民共和国水法》的有关规定处理。
明列依据与办理记录核对
-/
def check_8b6d3b098901_27 : Rule :=
  ⟨"灌区内发生的水事纠纷", .record, .rule, "按照《中华人民共和国水法》的有关规定", "处理"⟩
theorem rule_8b6d3b098901_27 (e : Evidence) :
    review check_8b6d3b098901_27 e = .matched ↔ confirmed check_8b6d3b098901_27 e :=
  matched_iff check_8b6d3b098901_27 e
example : tests check_8b6d3b098901_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第五条（节选）　国家海事管理机构和通航水域所在地县级以上人民政府交通运输主管部门（以下统称船舶污染防治主管部门），按照职责分工对船舶污染防治实施监督管理。
明列依据与办理记录核对
-/
def check_9105903affcf_5 : Rule :=
  ⟨"国家海事管理机构和通航水域所在地县级以上人民政府交通运输主管部门（以下统称船舶污染防治主管部门），", .record, .division, "按照职责分工", "对船舶污染防治实施监督管理"⟩
theorem rule_9105903affcf_5 (e : Evidence) :
    review check_9105903affcf_5 e = .matched ↔ confirmed check_9105903affcf_5 e :=
  matched_iff check_9105903affcf_5 e
example : tests check_9105903affcf_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十五条（节选）　碘剂购置费用以及因加工碘盐而发生的其他各种费用按国家有关规定执行。
明列依据与办理记录核对
-/
def check_b01f28c022a5_15 : Rule :=
  ⟨"碘剂购置费用以及因加工碘盐而发生的其他各种费用", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_b01f28c022a5_15 (e : Evidence) :
    review check_b01f28c022a5_15 e = .matched ↔ confirmed check_b01f28c022a5_15 e :=
  matched_iff check_b01f28c022a5_15 e
example : tests check_b01f28c022a5_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第三十二条（节选）　龙虎山和龟峰风景名胜区内宗教活动场所的管理和文物古迹的保护，依照有关法律、法规、规章和国家规定执行。
明列依据与办理记录核对
-/
def check_f49e4e0b1b01_32 : Rule :=
  ⟨"龙虎山和龟峰风景名胜区内宗教活动场所的管理和文物古迹的保护，", .record, .rule, "依照有关法律、法规、规章和国家规定", "执行"⟩
theorem rule_f49e4e0b1b01_32 (e : Evidence) :
    review check_f49e4e0b1b01_32 e = .matched ↔ confirmed check_f49e4e0b1b01_32 e :=
  matched_iff check_f49e4e0b1b01_32 e
example : tests check_f49e4e0b1b01_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
