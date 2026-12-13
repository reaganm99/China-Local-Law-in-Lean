import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十八条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_98c09cfc92aa_48 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_98c09cfc92aa_48 (e : Evidence) :
    review check_98c09cfc92aa_48 e = success check_98c09cfc92aa_48.mode ↔
    e.scope check_98c09cfc92aa_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98c09cfc92aa_48.authority = .yes ∧ e.version check_98c09cfc92aa_48.authority = .yes ∧
    route check_98c09cfc92aa_48 e = .yes ∧ e.performed check_98c09cfc92aa_48.act = .yes ∧
    e.conformity check_98c09cfc92aa_48.authority check_98c09cfc92aa_48.act = .yes :=
  success_iff check_98c09cfc92aa_48 e
example : tests check_98c09cfc92aa_48 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第三十二条（节选）　区域、行业工资集体协商代表人数、协商程序、审查程序、协议履行的监督检查以及争议处理等按照本条例有关规定执行。
按明文援引核对办理
-/
def check_4b1ba96c0783_32 : Rule :=
  ⟨"区域、行业工资集体协商代表人数、协商程序、审查程序、协议履行的监督检查以及争议处理等", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_4b1ba96c0783_32 (e : Evidence) :
    review check_4b1ba96c0783_32 e = success check_4b1ba96c0783_32.mode ↔
    e.scope check_4b1ba96c0783_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b1ba96c0783_32.authority = .yes ∧ e.version check_4b1ba96c0783_32.authority = .yes ∧
    route check_4b1ba96c0783_32 e = .yes ∧ e.performed check_4b1ba96c0783_32.act = .yes ∧
    e.conformity check_4b1ba96c0783_32.authority check_4b1ba96c0783_32.act = .yes :=
  success_iff check_4b1ba96c0783_32 e
example : tests check_4b1ba96c0783_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第七条（节选）　编制省道和县道规划，按照国家有关规定执行。
按明文援引核对办理
-/
def check_fe13ece2359a_7 : Rule :=
  ⟨"编制省道和县道规划，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_fe13ece2359a_7 (e : Evidence) :
    review check_fe13ece2359a_7 e = success check_fe13ece2359a_7.mode ↔
    e.scope check_fe13ece2359a_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fe13ece2359a_7.authority = .yes ∧ e.version check_fe13ece2359a_7.authority = .yes ∧
    route check_fe13ece2359a_7 e = .yes ∧ e.performed check_fe13ece2359a_7.act = .yes ∧
    e.conformity check_fe13ece2359a_7.authority check_fe13ece2359a_7.act = .yes :=
  success_iff check_fe13ece2359a_7 e
example : tests check_fe13ece2359a_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十三条（节选）　省、市州两级财政投入的农村公路养护资金，由县级人民政府交通运输主管部门按照财政国库管理相关规定实行专帐核算、专款专用。
按明文援引核对办理
-/
def check_fe13ece2359a_43 : Rule :=
  ⟨"省、市州两级财政投入的农村公路养护资金，由县级人民政府交通运输主管部门", "按照", "财政国库管理相关规定", "实行专帐核算、专款专用", .direct⟩
theorem rule_fe13ece2359a_43 (e : Evidence) :
    review check_fe13ece2359a_43 e = success check_fe13ece2359a_43.mode ↔
    e.scope check_fe13ece2359a_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fe13ece2359a_43.authority = .yes ∧ e.version check_fe13ece2359a_43.authority = .yes ∧
    route check_fe13ece2359a_43 e = .yes ∧ e.performed check_fe13ece2359a_43.act = .yes ∧
    e.conformity check_fe13ece2359a_43.authority check_fe13ece2359a_43.act = .yes :=
  success_iff check_fe13ece2359a_43 e
example : tests check_fe13ece2359a_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十三条（节选）　任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源以及从境外引进种质资源的，依照国家有关规定办理。
按明文援引核对办理
-/
def check_b2202d0dd9e2_13 : Rule :=
  ⟨"任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源以及从境外引进种质资源的，", "依照", "国家有关规定", "办理", .direct⟩
theorem rule_b2202d0dd9e2_13 (e : Evidence) :
    review check_b2202d0dd9e2_13 e = success check_b2202d0dd9e2_13.mode ↔
    e.scope check_b2202d0dd9e2_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2202d0dd9e2_13.authority = .yes ∧ e.version check_b2202d0dd9e2_13.authority = .yes ∧
    route check_b2202d0dd9e2_13 e = .yes ∧ e.performed check_b2202d0dd9e2_13.act = .yes ∧
    e.conformity check_b2202d0dd9e2_13.authority check_b2202d0dd9e2_13.act = .yes :=
  success_iff check_b2202d0dd9e2_13 e
example : tests check_b2202d0dd9e2_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第二十一条（节选）　农作物种子生产经营许可管理按照国家有关规定执行。
按明文援引核对办理
-/
def check_b2202d0dd9e2_21 : Rule :=
  ⟨"农作物种子生产经营许可管理", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_b2202d0dd9e2_21 (e : Evidence) :
    review check_b2202d0dd9e2_21 e = success check_b2202d0dd9e2_21.mode ↔
    e.scope check_b2202d0dd9e2_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2202d0dd9e2_21.authority = .yes ∧ e.version check_b2202d0dd9e2_21.authority = .yes ∧
    route check_b2202d0dd9e2_21 e = .yes ∧ e.performed check_b2202d0dd9e2_21.act = .yes ∧
    e.conformity check_b2202d0dd9e2_21.authority check_b2202d0dd9e2_21.act = .yes :=
  success_iff check_b2202d0dd9e2_21 e
example : tests check_b2202d0dd9e2_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十六条（节选）　窃电金额按照本条例第十五条规定认定的窃电量乘以当时目录电价计算。
按明文援引核对办理
-/
def check_2774958a63df_16 : Rule :=
  ⟨"窃电金额", "按照", "本条例第十五条规定", "认定的窃电量乘以当时目录电价计算", .direct⟩
theorem rule_2774958a63df_16 (e : Evidence) :
    review check_2774958a63df_16 e = success check_2774958a63df_16.mode ↔
    e.scope check_2774958a63df_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2774958a63df_16.authority = .yes ∧ e.version check_2774958a63df_16.authority = .yes ∧
    route check_2774958a63df_16 e = .yes ∧ e.performed check_2774958a63df_16.act = .yes ∧
    e.conformity check_2774958a63df_16.authority check_2774958a63df_16.act = .yes :=
  success_iff check_2774958a63df_16 e
example : tests check_2774958a63df_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十一条（节选）　确需修改的，经规划审批机关同意后，方可按照有关规定进行修改。
按明文援引核对办理
-/
def check_8fb18be3bb51_11 : Rule :=
  ⟨"确需修改的，经规划审批机关同意后，方可", "按照", "有关规定", "进行修改", .direct⟩
theorem rule_8fb18be3bb51_11 (e : Evidence) :
    review check_8fb18be3bb51_11 e = success check_8fb18be3bb51_11.mode ↔
    e.scope check_8fb18be3bb51_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8fb18be3bb51_11.authority = .yes ∧ e.version check_8fb18be3bb51_11.authority = .yes ∧
    route check_8fb18be3bb51_11 e = .yes ∧ e.performed check_8fb18be3bb51_11.act = .yes ∧
    e.conformity check_8fb18be3bb51_11.authority check_8fb18be3bb51_11.act = .yes :=
  success_iff check_8fb18be3bb51_11 e
example : tests check_8fb18be3bb51_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十三条（节选）　被征地农民社会保障费用的筹集、管理和使用，按照省人民政府有关规定执行。
按明文援引核对办理
-/
def check_8fb18be3bb51_33 : Rule :=
  ⟨"被征地农民社会保障费用的筹集、管理和使用，", "按照", "省人民政府有关规定", "执行", .direct⟩
theorem rule_8fb18be3bb51_33 (e : Evidence) :
    review check_8fb18be3bb51_33 e = success check_8fb18be3bb51_33.mode ↔
    e.scope check_8fb18be3bb51_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8fb18be3bb51_33.authority = .yes ∧ e.version check_8fb18be3bb51_33.authority = .yes ∧
    route check_8fb18be3bb51_33 e = .yes ∧ e.performed check_8fb18be3bb51_33.act = .yes ∧
    e.conformity check_8fb18be3bb51_33.authority check_8fb18be3bb51_33.act = .yes :=
  success_iff check_8fb18be3bb51_33 e
example : tests check_8fb18be3bb51_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十六条（节选）　对以县级以上行政区域名称冠名的地方志书进行审查验收的主体、程序等依照《地方志工作条例》规定执行。
按明文援引核对办理
-/
def check_351b49f9a7e9_16 : Rule :=
  ⟨"对以县级以上行政区域名称冠名的地方志书进行审查验收的主体、程序等", "依照", "《地方志工作条例》规定", "执行", .direct⟩
theorem rule_351b49f9a7e9_16 (e : Evidence) :
    review check_351b49f9a7e9_16 e = success check_351b49f9a7e9_16.mode ↔
    e.scope check_351b49f9a7e9_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_351b49f9a7e9_16.authority = .yes ∧ e.version check_351b49f9a7e9_16.authority = .yes ∧
    route check_351b49f9a7e9_16 e = .yes ∧ e.performed check_351b49f9a7e9_16.act = .yes ∧
    e.conformity check_351b49f9a7e9_16.authority check_351b49f9a7e9_16.act = .yes :=
  success_iff check_351b49f9a7e9_16 e
example : tests check_351b49f9a7e9_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十三条（节选）　本条例第二条所规定的志书、年鉴著作权和署名权等依照法律、行政法规规定执行。
按明文援引核对办理
-/
def check_351b49f9a7e9_23 : Rule :=
  ⟨"本条例第二条所规定的志书、年鉴著作权和署名权等", "依照", "法律、行政法规规定", "执行", .direct⟩
theorem rule_351b49f9a7e9_23 (e : Evidence) :
    review check_351b49f9a7e9_23 e = success check_351b49f9a7e9_23.mode ↔
    e.scope check_351b49f9a7e9_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_351b49f9a7e9_23.authority = .yes ∧ e.version check_351b49f9a7e9_23.authority = .yes ∧
    route check_351b49f9a7e9_23 e = .yes ∧ e.performed check_351b49f9a7e9_23.act = .yes ∧
    e.conformity check_351b49f9a7e9_23.authority check_351b49f9a7e9_23.act = .yes :=
  success_iff check_351b49f9a7e9_23 e
example : tests check_351b49f9a7e9_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十六条（节选）　补选程序参照《中华人民共和国城市居民委员会组织法》关于补选的规定办理。
按参照援引核对办理
-/
def check_4b702b7d787b_36 : Rule :=
  ⟨"补选程序", "参照", "《中华人民共和国城市居民委员会组织法》关于补选的规定", "办理", .analogous⟩
theorem rule_4b702b7d787b_36 (e : Evidence) :
    review check_4b702b7d787b_36 e = success check_4b702b7d787b_36.mode ↔
    e.scope check_4b702b7d787b_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b702b7d787b_36.authority = .yes ∧ e.version check_4b702b7d787b_36.authority = .yes ∧
    route check_4b702b7d787b_36 e = .yes ∧ e.performed check_4b702b7d787b_36.act = .yes ∧
    e.conformity check_4b702b7d787b_36.authority check_4b702b7d787b_36.act = .yes :=
  success_iff check_4b702b7d787b_36 e
example : tests check_4b702b7d787b_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十二条（节选）　从事互联网宗教信息服务，应当经省级以上人民政府宗教事务部门审核同意后，按照国家互联网信息服务管理有关规定办理。
按明文援引核对办理
-/
def check_5ca8e990f689_42 : Rule :=
  ⟨"从事互联网宗教信息服务，应当经省级以上人民政府宗教事务部门审核同意后，", "按照", "国家互联网信息服务管理有关规定", "办理", .direct⟩
theorem rule_5ca8e990f689_42 (e : Evidence) :
    review check_5ca8e990f689_42 e = success check_5ca8e990f689_42.mode ↔
    e.scope check_5ca8e990f689_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5ca8e990f689_42.authority = .yes ∧ e.version check_5ca8e990f689_42.authority = .yes ∧
    route check_5ca8e990f689_42 e = .yes ∧ e.performed check_5ca8e990f689_42.act = .yes ∧
    e.conformity check_5ca8e990f689_42.authority check_5ca8e990f689_42.act = .yes :=
  success_iff check_5ca8e990f689_42 e
example : tests check_5ca8e990f689_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十六条（节选）　同时担任两级以上人民代表大会代表职务的代表，除现行犯外，被实施法律规定的限制人身自由的措施，执行机关在执行前，应当分别按照法律的规定提请许可或者立即报告。
按明文援引核对办理
-/
def check_e614d2d8eabb_36 : Rule :=
  ⟨"同时担任两级以上人民代表大会代表职务的代表，除现行犯外，被实施法律规定的限制人身自由的措施，执行机关在执行前，应当分别", "按照", "法律的规定", "提请许可或者立即报告", .direct⟩
theorem rule_e614d2d8eabb_36 (e : Evidence) :
    review check_e614d2d8eabb_36 e = success check_e614d2d8eabb_36.mode ↔
    e.scope check_e614d2d8eabb_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e614d2d8eabb_36.authority = .yes ∧ e.version check_e614d2d8eabb_36.authority = .yes ∧
    route check_e614d2d8eabb_36 e = .yes ∧ e.performed check_e614d2d8eabb_36.act = .yes ∧
    e.conformity check_e614d2d8eabb_36.authority check_e614d2d8eabb_36.act = .yes :=
  success_iff check_e614d2d8eabb_36 e
example : tests check_e614d2d8eabb_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二十八条（节选）　妇女在经期、孕期、产期、哺乳期受特殊保护，并依照国家和本省规定享受相应的假期、待遇。
按明文援引核对办理
-/
def check_8c87335f528a_28 : Rule :=
  ⟨"妇女在经期、孕期、产期、哺乳期受特殊保护，并", "依照", "国家和本省规定", "享受相应的假期、待遇", .direct⟩
theorem rule_8c87335f528a_28 (e : Evidence) :
    review check_8c87335f528a_28 e = success check_8c87335f528a_28.mode ↔
    e.scope check_8c87335f528a_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8c87335f528a_28.authority = .yes ∧ e.version check_8c87335f528a_28.authority = .yes ∧
    route check_8c87335f528a_28 e = .yes ∧ e.performed check_8c87335f528a_28.act = .yes ∧
    e.conformity check_8c87335f528a_28.authority check_8c87335f528a_28.act = .yes :=
  success_iff check_8c87335f528a_28 e
example : tests check_8c87335f528a_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十二条（节选）　职工因工致残被鉴定为五级至十级伤残的，按照国家有关规定办理。
按明文援引核对办理
-/
def check_7494040a8b7c_22 : Rule :=
  ⟨"职工因工致残被鉴定为五级至十级伤残的，", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_7494040a8b7c_22 (e : Evidence) :
    review check_7494040a8b7c_22 e = success check_7494040a8b7c_22.mode ↔
    e.scope check_7494040a8b7c_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7494040a8b7c_22.authority = .yes ∧ e.version check_7494040a8b7c_22.authority = .yes ∧
    route check_7494040a8b7c_22 e = .yes ∧ e.performed check_7494040a8b7c_22.act = .yes ∧
    e.conformity check_7494040a8b7c_22.authority check_7494040a8b7c_22.act = .yes :=
  success_iff check_7494040a8b7c_22 e
example : tests check_7494040a8b7c_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十七条（节选）　鼓励支持企业、高等院校、科研机构以及其他组织在开发区兴办各类孵化器，按照规定享受有关优惠政策。
按明文援引核对办理
-/
def check_0a3fa4418af9_37 : Rule :=
  ⟨"鼓励支持企业、高等院校、科研机构以及其他组织在开发区兴办各类孵化器，", "按照", "规定", "享受有关优惠政策", .direct⟩
theorem rule_0a3fa4418af9_37 (e : Evidence) :
    review check_0a3fa4418af9_37 e = success check_0a3fa4418af9_37.mode ↔
    e.scope check_0a3fa4418af9_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0a3fa4418af9_37.authority = .yes ∧ e.version check_0a3fa4418af9_37.authority = .yes ∧
    route check_0a3fa4418af9_37 e = .yes ∧ e.performed check_0a3fa4418af9_37.act = .yes ∧
    e.conformity check_0a3fa4418af9_37.authority check_0a3fa4418af9_37.act = .yes :=
  success_iff check_0a3fa4418af9_37 e
example : tests check_0a3fa4418af9_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第七条（节选）　市州、县级人民政府根据国家和省有关规定对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织予以表彰。
按明文援引核对办理
-/
def check_d6c709412b76_7 : Rule :=
  ⟨"市州、县级人民政府", "根据", "国家和省有关规定", "对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织予以表彰", .direct⟩
theorem rule_d6c709412b76_7 (e : Evidence) :
    review check_d6c709412b76_7 e = success check_d6c709412b76_7.mode ↔
    e.scope check_d6c709412b76_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d6c709412b76_7.authority = .yes ∧ e.version check_d6c709412b76_7.authority = .yes ∧
    route check_d6c709412b76_7 e = .yes ∧ e.performed check_d6c709412b76_7.act = .yes ∧
    e.conformity check_d6c709412b76_7.authority check_d6c709412b76_7.act = .yes :=
  success_iff check_d6c709412b76_7 e
example : tests check_d6c709412b76_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十六条（节选）　依法应当进行公开招标的项目的资格预审公告或者招标公告，应当按照规定在国家或者省人民政府发展改革部门的指定媒介发布。
按明文援引核对办理
-/
def check_f3c80488bb5b_16 : Rule :=
  ⟨"依法应当进行公开招标的项目的资格预审公告或者招标公告，应当", "按照", "规定", "在国家或者省人民政府发展改革部门的指定媒介发布", .direct⟩
theorem rule_f3c80488bb5b_16 (e : Evidence) :
    review check_f3c80488bb5b_16 e = success check_f3c80488bb5b_16.mode ↔
    e.scope check_f3c80488bb5b_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3c80488bb5b_16.authority = .yes ∧ e.version check_f3c80488bb5b_16.authority = .yes ∧
    route check_f3c80488bb5b_16 e = .yes ∧ e.performed check_f3c80488bb5b_16.act = .yes ∧
    e.conformity check_f3c80488bb5b_16.authority check_f3c80488bb5b_16.act = .yes :=
  success_iff check_f3c80488bb5b_16 e
example : tests check_f3c80488bb5b_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十五条（节选）　教师资格的认定、丧失和撤销，按照《教师法》、《教师资格条例》的规定执行。
按明文援引核对办理
-/
def check_94309a0da2f0_15 : Rule :=
  ⟨"教师资格的认定、丧失和撤销，", "按照", "《教师法》、《教师资格条例》的规定", "执行", .direct⟩
theorem rule_94309a0da2f0_15 (e : Evidence) :
    review check_94309a0da2f0_15 e = success check_94309a0da2f0_15.mode ↔
    e.scope check_94309a0da2f0_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_94309a0da2f0_15.authority = .yes ∧ e.version check_94309a0da2f0_15.authority = .yes ∧
    route check_94309a0da2f0_15 e = .yes ∧ e.performed check_94309a0da2f0_15.act = .yes ∧
    e.conformity check_94309a0da2f0_15.authority check_94309a0da2f0_15.act = .yes :=
  success_iff check_94309a0da2f0_15 e
example : tests check_94309a0da2f0_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十六条（节选）　补选程序参照《中华人民共和国村民委员会组织法》关于补选的规定办理。
按参照援引核对办理
-/
def check_62ffca8ef43f_36 : Rule :=
  ⟨"补选程序", "参照", "《中华人民共和国村民委员会组织法》关于补选的规定", "办理", .analogous⟩
theorem rule_62ffca8ef43f_36 (e : Evidence) :
    review check_62ffca8ef43f_36 e = success check_62ffca8ef43f_36.mode ↔
    e.scope check_62ffca8ef43f_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_62ffca8ef43f_36.authority = .yes ∧ e.version check_62ffca8ef43f_36.authority = .yes ∧
    route check_62ffca8ef43f_36 e = .yes ∧ e.performed check_62ffca8ef43f_36.act = .yes ∧
    e.conformity check_62ffca8ef43f_36.authority check_62ffca8ef43f_36.act = .yes :=
  success_iff check_62ffca8ef43f_36 e
example : tests check_62ffca8ef43f_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第六条（节选）　在林木种质资源保护、品种选育、良种繁育推广、种苗质量监督管理以及林木种苗产业发展中成绩显著的单位和个人，按照国家和省有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_bf9b91065aed_6 : Rule :=
  ⟨"在林木种质资源保护、品种选育、良种繁育推广、种苗质量监督管理以及林木种苗产业发展中成绩显著的单位和个人，", "按照", "国家和省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_bf9b91065aed_6 (e : Evidence) :
    review check_bf9b91065aed_6 e = success check_bf9b91065aed_6.mode ↔
    e.scope check_bf9b91065aed_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf9b91065aed_6.authority = .yes ∧ e.version check_bf9b91065aed_6.authority = .yes ∧
    route check_bf9b91065aed_6 e = .yes ∧ e.performed check_bf9b91065aed_6.act = .yes ∧
    e.conformity check_bf9b91065aed_6.authority check_bf9b91065aed_6.act = .yes :=
  success_iff check_bf9b91065aed_6 e
example : tests check_bf9b91065aed_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十条（节选）　营利性民办学校的举办者可以取得办学收益，学校的办学结余依照公司法等有关法律、行政法规的规定处理。
按明文援引核对办理
-/
def check_eaf112ff735c_10 : Rule :=
  ⟨"营利性民办学校的举办者可以取得办学收益，学校的办学结余", "依照", "公司法等有关法律、行政法规的规定", "处理", .direct⟩
theorem rule_eaf112ff735c_10 (e : Evidence) :
    review check_eaf112ff735c_10 e = success check_eaf112ff735c_10.mode ↔
    e.scope check_eaf112ff735c_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eaf112ff735c_10.authority = .yes ∧ e.version check_eaf112ff735c_10.authority = .yes ∧
    route check_eaf112ff735c_10 e = .yes ∧ e.performed check_eaf112ff735c_10.act = .yes ∧
    e.conformity check_eaf112ff735c_10.authority check_eaf112ff735c_10.act = .yes :=
  success_iff check_eaf112ff735c_10 e
example : tests check_eaf112ff735c_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第十七条（节选）　县级以上人民政府鼓励、引导企业和其他社会力量到民族乡投资兴业，投资者按照规定享受相关优惠政策。
按明文援引核对办理
-/
def check_ed8ac5f24ffd_17 : Rule :=
  ⟨"县级以上人民政府鼓励、引导企业和其他社会力量到民族乡投资兴业，投资者", "按照", "规定", "享受相关优惠政策", .direct⟩
theorem rule_ed8ac5f24ffd_17 (e : Evidence) :
    review check_ed8ac5f24ffd_17 e = success check_ed8ac5f24ffd_17.mode ↔
    e.scope check_ed8ac5f24ffd_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed8ac5f24ffd_17.authority = .yes ∧ e.version check_ed8ac5f24ffd_17.authority = .yes ∧
    route check_ed8ac5f24ffd_17 e = .yes ∧ e.performed check_ed8ac5f24ffd_17.act = .yes ∧
    e.conformity check_ed8ac5f24ffd_17.authority check_ed8ac5f24ffd_17.act = .yes :=
  success_iff check_ed8ac5f24ffd_17 e
example : tests check_ed8ac5f24ffd_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十六条（节选）　机场控制区和其内部功能区域范围、通道的划定或者调整，由机场运营主体按照有关规定确定，并报机场管理机构备案。
按明文援引核对办理
-/
def check_c16980c9bd82_16 : Rule :=
  ⟨"机场控制区和其内部功能区域范围、通道的划定或者调整，由机场运营主体", "按照", "有关规定", "确定，并报机场管理机构备案", .direct⟩
theorem rule_c16980c9bd82_16 (e : Evidence) :
    review check_c16980c9bd82_16 e = success check_c16980c9bd82_16.mode ↔
    e.scope check_c16980c9bd82_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c16980c9bd82_16.authority = .yes ∧ e.version check_c16980c9bd82_16.authority = .yes ∧
    route check_c16980c9bd82_16 e = .yes ∧ e.performed check_c16980c9bd82_16.act = .yes ∧
    e.conformity check_c16980c9bd82_16.authority check_c16980c9bd82_16.act = .yes :=
  success_iff check_c16980c9bd82_16 e
example : tests check_c16980c9bd82_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十二条（节选）　矿业权出让应当按照国家规定纳入统一的公共资源交易平台体系。
按明文援引核对办理
-/
def check_7d8b127ab40a_12 : Rule :=
  ⟨"矿业权出让应当", "按照", "国家规定", "纳入统一的公共资源交易平台体系", .direct⟩
theorem rule_7d8b127ab40a_12 (e : Evidence) :
    review check_7d8b127ab40a_12 e = success check_7d8b127ab40a_12.mode ↔
    e.scope check_7d8b127ab40a_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7d8b127ab40a_12.authority = .yes ∧ e.version check_7d8b127ab40a_12.authority = .yes ∧
    route check_7d8b127ab40a_12 e = .yes ∧ e.performed check_7d8b127ab40a_12.act = .yes ∧
    e.conformity check_7d8b127ab40a_12.authority check_7d8b127ab40a_12.act = .yes :=
  success_iff check_7d8b127ab40a_12 e
example : tests check_7d8b127ab40a_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十八条（节选）　企业事业单位从事科技活动享受国家减免的税金，按照有关规定使用。
按明文援引核对办理
-/
def check_4f9d5559754f_18 : Rule :=
  ⟨"企业事业单位从事科技活动享受国家减免的税金，", "按照", "有关规定", "使用", .direct⟩
theorem rule_4f9d5559754f_18 (e : Evidence) :
    review check_4f9d5559754f_18 e = success check_4f9d5559754f_18.mode ↔
    e.scope check_4f9d5559754f_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f9d5559754f_18.authority = .yes ∧ e.version check_4f9d5559754f_18.authority = .yes ∧
    route check_4f9d5559754f_18 e = .yes ∧ e.performed check_4f9d5559754f_18.act = .yes ∧
    e.conformity check_4f9d5559754f_18.authority check_4f9d5559754f_18.act = .yes :=
  success_iff check_4f9d5559754f_18 e
example : tests check_4f9d5559754f_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第十三条（节选）　技术开发、技术咨询、技术服务等活动的奖酬金提取，按照科技成果转化有关规定执行。
按明文援引核对办理
-/
def check_48c96caf5639_13 : Rule :=
  ⟨"技术开发、技术咨询、技术服务等活动的奖酬金提取，", "按照", "科技成果转化有关规定", "执行", .direct⟩
theorem rule_48c96caf5639_13 (e : Evidence) :
    review check_48c96caf5639_13 e = success check_48c96caf5639_13.mode ↔
    e.scope check_48c96caf5639_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_48c96caf5639_13.authority = .yes ∧ e.version check_48c96caf5639_13.authority = .yes ∧
    route check_48c96caf5639_13 e = .yes ∧ e.performed check_48c96caf5639_13.act = .yes ∧
    e.conformity check_48c96caf5639_13.authority check_48c96caf5639_13.act = .yes :=
  success_iff check_48c96caf5639_13 e
example : tests check_48c96caf5639_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第五条（节选）　省、市州按照规定建立以党委宣传部门牵头，有关部门和机构为成员单位的红色资源保护管理利用工作联席会议机制，统筹谋划、研究讨论、协调推进红色资源保护传承利用工作。
按明文援引核对办理
-/
def check_de3c6091d0b1_5 : Rule :=
  ⟨"省、市州", "按照", "规定", "建立以党委宣传部门牵头，有关部门和机构为成员单位的红色资源保护管理利用工作联席会议机制，统筹谋划、研究讨论、协调推进红色资源保护传承利用工作", .direct⟩
theorem rule_de3c6091d0b1_5 (e : Evidence) :
    review check_de3c6091d0b1_5 e = success check_de3c6091d0b1_5.mode ↔
    e.scope check_de3c6091d0b1_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de3c6091d0b1_5.authority = .yes ∧ e.version check_de3c6091d0b1_5.authority = .yes ∧
    route check_de3c6091d0b1_5 e = .yes ∧ e.performed check_de3c6091d0b1_5.act = .yes ∧
    e.conformity check_de3c6091d0b1_5.authority check_de3c6091d0b1_5.act = .yes :=
  success_iff check_de3c6091d0b1_5 e
example : tests check_de3c6091d0b1_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十一条（节选）　支持职业学校按照规定申报高层次人才培养支持工程相关项目，提高人才培养质量。
按明文援引核对办理
-/
def check_9955a6bf07c3_31 : Rule :=
  ⟨"支持职业学校", "按照", "规定", "申报高层次人才培养支持工程相关项目，提高人才培养质量", .direct⟩
theorem rule_9955a6bf07c3_31 (e : Evidence) :
    review check_9955a6bf07c3_31 e = success check_9955a6bf07c3_31.mode ↔
    e.scope check_9955a6bf07c3_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9955a6bf07c3_31.authority = .yes ∧ e.version check_9955a6bf07c3_31.authority = .yes ∧
    route check_9955a6bf07c3_31 e = .yes ∧ e.performed check_9955a6bf07c3_31.act = .yes ∧
    e.conformity check_9955a6bf07c3_31.authority check_9955a6bf07c3_31.act = .yes :=
  success_iff check_9955a6bf07c3_31 e
example : tests check_9955a6bf07c3_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十九条（节选）　涉及民办职业学校、民办职业培训机构的，按照国家有关规定执行。
按明文援引核对办理
-/
def check_9955a6bf07c3_39 : Rule :=
  ⟨"涉及民办职业学校、民办职业培训机构的，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_9955a6bf07c3_39 (e : Evidence) :
    review check_9955a6bf07c3_39 e = success check_9955a6bf07c3_39.mode ↔
    e.scope check_9955a6bf07c3_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9955a6bf07c3_39.authority = .yes ∧ e.version check_9955a6bf07c3_39.authority = .yes ∧
    route check_9955a6bf07c3_39 e = .yes ∧ e.performed check_9955a6bf07c3_39.act = .yes ∧
    e.conformity check_9955a6bf07c3_39.authority check_9955a6bf07c3_39.act = .yes :=
  success_iff check_9955a6bf07c3_39 e
example : tests check_9955a6bf07c3_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十六条（节选）　对见义勇为人员及其遗属的抚恤、补助、救助，国家和省已有规定的，按照有关规定执行。
按明文援引核对办理
-/
def check_fd11b7e61055_36 : Rule :=
  ⟨"对见义勇为人员及其遗属的抚恤、补助、救助，国家和省已有规定的，", "按照", "有关规定", "执行", .direct⟩
theorem rule_fd11b7e61055_36 (e : Evidence) :
    review check_fd11b7e61055_36 e = success check_fd11b7e61055_36.mode ↔
    e.scope check_fd11b7e61055_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fd11b7e61055_36.authority = .yes ∧ e.version check_fd11b7e61055_36.authority = .yes ∧
    route check_fd11b7e61055_36 e = .yes ∧ e.performed check_fd11b7e61055_36.act = .yes ∧
    e.conformity check_fd11b7e61055_36.authority check_fd11b7e61055_36.act = .yes :=
  success_iff check_fd11b7e61055_36 e
example : tests check_fd11b7e61055_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四十四条（节选）　对见义勇为群体的表彰、奖励和保护，按照本条例的规定执行。
按明文援引核对办理
-/
def check_fd11b7e61055_44 : Rule :=
  ⟨"对见义勇为群体的表彰、奖励和保护，", "按照", "本条例的规定", "执行", .direct⟩
theorem rule_fd11b7e61055_44 (e : Evidence) :
    review check_fd11b7e61055_44 e = success check_fd11b7e61055_44.mode ↔
    e.scope check_fd11b7e61055_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fd11b7e61055_44.authority = .yes ∧ e.version check_fd11b7e61055_44.authority = .yes ∧
    route check_fd11b7e61055_44 e = .yes ∧ e.performed check_fd11b7e61055_44.act = .yes ∧
    e.conformity check_fd11b7e61055_44.authority check_fd11b7e61055_44.act = .yes :=
  success_iff check_fd11b7e61055_44 e
example : tests check_fd11b7e61055_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十一条（节选）　采取种群调控措施的，按照国家有关规定执行。
按明文援引核对办理
-/
def check_e5c89c2fbe26_21 : Rule :=
  ⟨"采取种群调控措施的，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_e5c89c2fbe26_21 (e : Evidence) :
    review check_e5c89c2fbe26_21 e = success check_e5c89c2fbe26_21.mode ↔
    e.scope check_e5c89c2fbe26_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e5c89c2fbe26_21.authority = .yes ∧ e.version check_e5c89c2fbe26_21.authority = .yes ∧
    route check_e5c89c2fbe26_21 e = .yes ∧ e.performed check_e5c89c2fbe26_21.act = .yes ∧
    e.conformity check_e5c89c2fbe26_21.authority check_e5c89c2fbe26_21.act = .yes :=
  success_iff check_e5c89c2fbe26_21 e
example : tests check_e5c89c2fbe26_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十三条（节选）　河道、湖泊、水库的管理范围由县级以上人民政府水行政部门会同有关行政部门依照有关规定划定，报同级人民政府批准。
按明文援引核对办理
-/
def check_a817a50ad380_13 : Rule :=
  ⟨"河道、湖泊、水库的管理范围由县级以上人民政府水行政部门会同有关行政部门", "依照", "有关规定", "划定，报同级人民政府批准", .direct⟩
theorem rule_a817a50ad380_13 (e : Evidence) :
    review check_a817a50ad380_13 e = success check_a817a50ad380_13.mode ↔
    e.scope check_a817a50ad380_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a817a50ad380_13.authority = .yes ∧ e.version check_a817a50ad380_13.authority = .yes ∧
    route check_a817a50ad380_13 e = .yes ∧ e.performed check_a817a50ad380_13.act = .yes ∧
    e.conformity check_a817a50ad380_13.authority check_a817a50ad380_13.act = .yes :=
  success_iff check_a817a50ad380_13 e
example : tests check_a817a50ad380_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
