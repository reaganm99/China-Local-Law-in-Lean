import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五条（节选）　完善考核评价机制，对自贸试验区制度创新、改革试点任务完成和产业发展作出重要贡献的单位和个人，按照有关规定给予表彰、奖励或者其他激励措施。
按明文援引核对办理
-/
def check_47349151b751_5 : Rule :=
  ⟨"完善考核评价机制，对自贸试验区制度创新、改革试点任务完成和产业发展作出重要贡献的单位和个人，", "按照", "有关规定", "给予表彰、奖励或者其他激励措施", .direct⟩
theorem rule_47349151b751_5 (e : Evidence) :
    review check_47349151b751_5 e = success check_47349151b751_5.mode ↔
    e.scope check_47349151b751_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47349151b751_5.authority = .yes ∧ e.version check_47349151b751_5.authority = .yes ∧
    route check_47349151b751_5 e = .yes ∧ e.performed check_47349151b751_5.act = .yes ∧
    e.conformity check_47349151b751_5.authority check_47349151b751_5.act = .yes :=
  success_iff check_47349151b751_5 e
example : tests check_47349151b751_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第三条（节选）　济源示范区人大工委由主任、副主任、委员组成，其办事机构根据有关规定与济源市人大常委会相关办事机构套合。
按明文援引核对办理
-/
def check_c4b9f16e0b73_3 : Rule :=
  ⟨"济源示范区人大工委由主任、副主任、委员组成，其办事机构", "根据", "有关规定", "与济源市人大常委会相关办事机构套合", .direct⟩
theorem rule_c4b9f16e0b73_3 (e : Evidence) :
    review check_c4b9f16e0b73_3 e = success check_c4b9f16e0b73_3.mode ↔
    e.scope check_c4b9f16e0b73_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c4b9f16e0b73_3.authority = .yes ∧ e.version check_c4b9f16e0b73_3.authority = .yes ∧
    route check_c4b9f16e0b73_3 e = .yes ∧ e.performed check_c4b9f16e0b73_3.act = .yes ∧
    e.conformity check_c4b9f16e0b73_3.authority check_c4b9f16e0b73_3.act = .yes :=
  success_iff check_c4b9f16e0b73_3 e
example : tests check_c4b9f16e0b73_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二条（节选）　省人大常委会是省人民代表大会的常设机关，在省人民代表大会闭会期间，依照宪法、法律规定行使职权。
按明文援引核对办理
-/
def check_eeb93629a5ec_2 : Rule :=
  ⟨"省人大常委会是省人民代表大会的常设机关，在省人民代表大会闭会期间，", "依照", "宪法、法律规定", "行使职权", .direct⟩
theorem rule_eeb93629a5ec_2 (e : Evidence) :
    review check_eeb93629a5ec_2 e = success check_eeb93629a5ec_2.mode ↔
    e.scope check_eeb93629a5ec_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eeb93629a5ec_2.authority = .yes ∧ e.version check_eeb93629a5ec_2.authority = .yes ∧
    route check_eeb93629a5ec_2 e = .yes ∧ e.performed check_eeb93629a5ec_2.act = .yes ∧
    e.conformity check_eeb93629a5ec_2.authority check_eeb93629a5ec_2.act = .yes :=
  success_iff check_eeb93629a5ec_2 e
example : tests check_eeb93629a5ec_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十八条（节选）　代表向省人民代表大会提出的对于各方面工作的建议、批评和意见，按照《河南省人民代表大会代表建议、批评和意见办理办法》的规定执行。
按明文援引核对办理
-/
def check_f58f26040028_38 : Rule :=
  ⟨"代表向省人民代表大会提出的对于各方面工作的建议、批评和意见，", "按照", "《河南省人民代表大会代表建议、批评和意见办理办法》的规定", "执行", .direct⟩
theorem rule_f58f26040028_38 (e : Evidence) :
    review check_f58f26040028_38 e = success check_f58f26040028_38.mode ↔
    e.scope check_f58f26040028_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f58f26040028_38.authority = .yes ∧ e.version check_f58f26040028_38.authority = .yes ∧
    route check_f58f26040028_38 e = .yes ∧ e.performed check_f58f26040028_38.act = .yes ∧
    e.conformity check_f58f26040028_38.authority check_f58f26040028_38.act = .yes :=
  success_iff check_f58f26040028_38 e
example : tests check_f58f26040028_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_f58f26040028_43 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_f58f26040028_43 (e : Evidence) :
    review check_f58f26040028_43 e = success check_f58f26040028_43.mode ↔
    e.scope check_f58f26040028_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f58f26040028_43.authority = .yes ∧ e.version check_f58f26040028_43.authority = .yes ∧
    route check_f58f26040028_43 e = .yes ∧ e.performed check_f58f26040028_43.act = .yes ∧
    e.conformity check_f58f26040028_43.authority check_f58f26040028_43.act = .yes :=
  success_iff check_f58f26040028_43 e
example : tests check_f58f26040028_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十五条（节选）　职工代表对选举单位的职工负责，选举单位的职工有权依照规定监督、撤换本单位职工代表。
按明文援引核对办理
-/
def check_f0fc8ef0cdff_15 : Rule :=
  ⟨"职工代表对选举单位的职工负责，选举单位的职工有权", "依照", "规定", "监督、撤换本单位职工代表", .direct⟩
theorem rule_f0fc8ef0cdff_15 (e : Evidence) :
    review check_f0fc8ef0cdff_15 e = success check_f0fc8ef0cdff_15.mode ↔
    e.scope check_f0fc8ef0cdff_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0fc8ef0cdff_15.authority = .yes ∧ e.version check_f0fc8ef0cdff_15.authority = .yes ∧
    route check_f0fc8ef0cdff_15 e = .yes ∧ e.performed check_f0fc8ef0cdff_15.act = .yes ∧
    e.conformity check_f0fc8ef0cdff_15.authority check_f0fc8ef0cdff_15.act = .yes :=
  success_iff check_f0fc8ef0cdff_15 e
example : tests check_f0fc8ef0cdff_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十七条（节选）　国有和集体控股企业的企业职工民主权利保障工作参照本条例有关国有、集体企业的规定执行。
按参照援引核对办理
-/
def check_f0fc8ef0cdff_37 : Rule :=
  ⟨"国有和集体控股企业的企业职工民主权利保障工作", "参照", "本条例有关国有、集体企业的规定", "执行", .analogous⟩
theorem rule_f0fc8ef0cdff_37 (e : Evidence) :
    review check_f0fc8ef0cdff_37 e = success check_f0fc8ef0cdff_37.mode ↔
    e.scope check_f0fc8ef0cdff_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0fc8ef0cdff_37.authority = .yes ∧ e.version check_f0fc8ef0cdff_37.authority = .yes ∧
    route check_f0fc8ef0cdff_37 e = .yes ∧ e.performed check_f0fc8ef0cdff_37.act = .yes ∧
    e.conformity check_f0fc8ef0cdff_37.authority check_f0fc8ef0cdff_37.act = .yes :=
  success_iff check_f0fc8ef0cdff_37 e
example : tests check_f0fc8ef0cdff_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第六十一条（节选）　南水北调工程管理单位有上述行为之一的，依照前款规定处理。
按明文援引核对办理
-/
def check_8c4887704ab6_61 : Rule :=
  ⟨"南水北调工程管理单位有上述行为之一的，", "依照", "前款规定", "处理", .direct⟩
theorem rule_8c4887704ab6_61 (e : Evidence) :
    review check_8c4887704ab6_61 e = success check_8c4887704ab6_61.mode ↔
    e.scope check_8c4887704ab6_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8c4887704ab6_61.authority = .yes ∧ e.version check_8c4887704ab6_61.authority = .yes ∧
    route check_8c4887704ab6_61 e = .yes ∧ e.performed check_8c4887704ab6_61.act = .yes ∧
    e.conformity check_8c4887704ab6_61.authority check_8c4887704ab6_61.act = .yes :=
  success_iff check_8c4887704ab6_61 e
example : tests check_8c4887704ab6_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十五条（节选）　面向社会服务的司法鉴定机构的设立、变更、注销、年检和公告等按照有关法律、法规、规章的规定执行。
按明文援引核对办理
-/
def check_d3a4547c00b5_15 : Rule :=
  ⟨"面向社会服务的司法鉴定机构的设立、变更、注销、年检和公告等", "按照", "有关法律、法规、规章的规定", "执行", .direct⟩
theorem rule_d3a4547c00b5_15 (e : Evidence) :
    review check_d3a4547c00b5_15 e = success check_d3a4547c00b5_15.mode ↔
    e.scope check_d3a4547c00b5_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d3a4547c00b5_15.authority = .yes ∧ e.version check_d3a4547c00b5_15.authority = .yes ∧
    route check_d3a4547c00b5_15 e = .yes ∧ e.performed check_d3a4547c00b5_15.act = .yes ∧
    e.conformity check_d3a4547c00b5_15.authority check_d3a4547c00b5_15.act = .yes :=
  success_iff check_d3a4547c00b5_15 e
example : tests check_d3a4547c00b5_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十九条（节选）　人大常委会派出机构开展规范性文件备案审查工作，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_d76a9909748f_39 : Rule :=
  ⟨"人大常委会派出机构开展规范性文件备案审查工作，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_d76a9909748f_39 (e : Evidence) :
    review check_d76a9909748f_39 e = success check_d76a9909748f_39.mode ↔
    e.scope check_d76a9909748f_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d76a9909748f_39.authority = .yes ∧ e.version check_d76a9909748f_39.authority = .yes ∧
    route check_d76a9909748f_39 e = .yes ∧ e.performed check_d76a9909748f_39.act = .yes ∧
    e.conformity check_d76a9909748f_39.authority check_d76a9909748f_39.act = .yes :=
  success_iff check_d76a9909748f_39 e
example : tests check_d76a9909748f_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第八条（节选）　地方铁路运输企业应按照有关规定，组织实施运营计划，搞好经营管理，完成各项经济技术指标。
按明文援引核对办理
-/
def check_0a94fb1f6351_8 : Rule :=
  ⟨"地方铁路运输企业应", "按照", "有关规定", "组织实施运营计划，搞好经营管理，完成各项经济技术指标", .direct⟩
theorem rule_0a94fb1f6351_8 (e : Evidence) :
    review check_0a94fb1f6351_8 e = success check_0a94fb1f6351_8.mode ↔
    e.scope check_0a94fb1f6351_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0a94fb1f6351_8.authority = .yes ∧ e.version check_0a94fb1f6351_8.authority = .yes ∧
    route check_0a94fb1f6351_8 e = .yes ∧ e.performed check_0a94fb1f6351_8.act = .yes ∧
    e.conformity check_0a94fb1f6351_8.authority check_0a94fb1f6351_8.act = .yes :=
  success_iff check_0a94fb1f6351_8 e
example : tests check_0a94fb1f6351_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十二条（节选）　土地使用者需要改变土地使用权出让合同约定的土地用途的，应当征得出让方同意并经县级以上人民政府土地管理部门和城市规划行政主管部门批准，依照本章的有关规定重新签订土地使用权出让合同，调整土地使用权出让金，并办理登记。
按明文援引核对办理
-/
def check_169e13b00238_22 : Rule :=
  ⟨"土地使用者需要改变土地使用权出让合同约定的土地用途的，应当征得出让方同意并经县级以上人民政府土地管理部门和城市规划行政主管部门批准，", "依照", "本章的有关规定", "重新签订土地使用权出让合同，调整土地使用权出让金，并办理登记", .direct⟩
theorem rule_169e13b00238_22 (e : Evidence) :
    review check_169e13b00238_22 e = success check_169e13b00238_22.mode ↔
    e.scope check_169e13b00238_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_169e13b00238_22.authority = .yes ∧ e.version check_169e13b00238_22.authority = .yes ∧
    route check_169e13b00238_22 e = .yes ∧ e.performed check_169e13b00238_22.act = .yes ∧
    e.conformity check_169e13b00238_22.authority check_169e13b00238_22.act = .yes :=
  success_iff check_169e13b00238_22 e
example : tests check_169e13b00238_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十五条（节选）　出租人或承租人发生变更的，应重新签订租赁合同，并依照前款的规定执行。
按明文援引核对办理
-/
def check_169e13b00238_35 : Rule :=
  ⟨"出租人或承租人发生变更的，应重新签订租赁合同，并", "依照", "前款的规定", "执行", .direct⟩
theorem rule_169e13b00238_35 (e : Evidence) :
    review check_169e13b00238_35 e = success check_169e13b00238_35.mode ↔
    e.scope check_169e13b00238_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_169e13b00238_35.authority = .yes ∧ e.version check_169e13b00238_35.authority = .yes ∧
    route check_169e13b00238_35 e = .yes ∧ e.performed check_169e13b00238_35.act = .yes ∧
    e.conformity check_169e13b00238_35.authority check_169e13b00238_35.act = .yes :=
  success_iff check_169e13b00238_35 e
example : tests check_169e13b00238_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十条（节选）　失业人员在领取失业保险金期间死亡的，参照全省对在职职工死亡的规定，向其遗属发给一次性丧葬补助金和抚恤金。
按参照援引核对办理
-/
def check_7cb307de9bd4_20 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的，", "参照", "全省对在职职工死亡的规定", "向其遗属发给一次性丧葬补助金和抚恤金", .analogous⟩
theorem rule_7cb307de9bd4_20 (e : Evidence) :
    review check_7cb307de9bd4_20 e = success check_7cb307de9bd4_20.mode ↔
    e.scope check_7cb307de9bd4_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7cb307de9bd4_20.authority = .yes ∧ e.version check_7cb307de9bd4_20.authority = .yes ∧
    route check_7cb307de9bd4_20 e = .yes ∧ e.performed check_7cb307de9bd4_20.act = .yes ∧
    e.conformity check_7cb307de9bd4_20.authority check_7cb307de9bd4_20.act = .yes :=
  success_iff check_7cb307de9bd4_20 e
example : tests check_7cb307de9bd4_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二条（节选）　本省各级人民代表大会常务委员会依据宪法、法律和本办法的规定，行使监督职权。
按明文援引核对办理
-/
def check_139da42093eb_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", "依据", "宪法、法律和本办法的规定", "行使监督职权", .direct⟩
theorem rule_139da42093eb_2 (e : Evidence) :
    review check_139da42093eb_2 e = success check_139da42093eb_2.mode ↔
    e.scope check_139da42093eb_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_139da42093eb_2.authority = .yes ∧ e.version check_139da42093eb_2.authority = .yes ∧
    route check_139da42093eb_2 e = .yes ∧ e.performed check_139da42093eb_2.act = .yes ∧
    e.conformity check_139da42093eb_2.authority check_139da42093eb_2.act = .yes :=
  success_iff check_139da42093eb_2 e
example : tests check_139da42093eb_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七条（节选）　在保护和开发土地资源、合理利用土地以及有关土地科学研究等方面成绩显著的单位和个人，由县级以上人民政府按照规定给予奖励。
按明文援引核对办理
-/
def check_c587b7d92cc5_7 : Rule :=
  ⟨"在保护和开发土地资源、合理利用土地以及有关土地科学研究等方面成绩显著的单位和个人，由县级以上人民政府", "按照", "规定", "给予奖励", .direct⟩
theorem rule_c587b7d92cc5_7 (e : Evidence) :
    review check_c587b7d92cc5_7 e = success check_c587b7d92cc5_7.mode ↔
    e.scope check_c587b7d92cc5_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c587b7d92cc5_7.authority = .yes ∧ e.version check_c587b7d92cc5_7.authority = .yes ∧
    route check_c587b7d92cc5_7 e = .yes ∧ e.performed check_c587b7d92cc5_7.act = .yes ∧
    e.conformity check_c587b7d92cc5_7.authority check_c587b7d92cc5_7.act = .yes :=
  success_iff check_c587b7d92cc5_7 e
example : tests check_c587b7d92cc5_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十七条（节选）　因建设需要，经批准收回农民依法耕种的国有土地，按照本办法有关规定支付地上附着物和青苗补偿费，对困难人员给予适当补贴。
按明文援引核对办理
-/
def check_c587b7d92cc5_47 : Rule :=
  ⟨"因建设需要，经批准收回农民依法耕种的国有土地，", "按照", "本办法有关规定", "支付地上附着物和青苗补偿费，对困难人员给予适当补贴", .direct⟩
theorem rule_c587b7d92cc5_47 (e : Evidence) :
    review check_c587b7d92cc5_47 e = success check_c587b7d92cc5_47.mode ↔
    e.scope check_c587b7d92cc5_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c587b7d92cc5_47.authority = .yes ∧ e.version check_c587b7d92cc5_47.authority = .yes ∧
    route check_c587b7d92cc5_47 e = .yes ∧ e.performed check_c587b7d92cc5_47.act = .yes ∧
    e.conformity check_c587b7d92cc5_47.authority check_c587b7d92cc5_47.act = .yes :=
  success_iff check_c587b7d92cc5_47 e
example : tests check_c587b7d92cc5_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十九条（节选）　集体经营性建设用地出让、出租等的具体办法按照法律、行政法规和国家有关规定执行。
按明文援引核对办理
-/
def check_c587b7d92cc5_49 : Rule :=
  ⟨"集体经营性建设用地出让、出租等的具体办法", "按照", "法律、行政法规和国家有关规定", "执行", .direct⟩
theorem rule_c587b7d92cc5_49 (e : Evidence) :
    review check_c587b7d92cc5_49 e = success check_c587b7d92cc5_49.mode ↔
    e.scope check_c587b7d92cc5_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c587b7d92cc5_49.authority = .yes ∧ e.version check_c587b7d92cc5_49.authority = .yes ∧
    route check_c587b7d92cc5_49 e = .yes ∧ e.performed check_c587b7d92cc5_49.act = .yes ∧
    e.conformity check_c587b7d92cc5_49.authority check_c587b7d92cc5_49.act = .yes :=
  success_iff check_c587b7d92cc5_49 e
example : tests check_c587b7d92cc5_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七十二条（节选）　土地管理涉及街道办事处的，参照本办法关于乡镇人民政府的有关规定执行。
按参照援引核对办理
-/
def check_c587b7d92cc5_72 : Rule :=
  ⟨"土地管理涉及街道办事处的，", "参照", "本办法关于乡镇人民政府的有关规定", "执行", .analogous⟩
theorem rule_c587b7d92cc5_72 (e : Evidence) :
    review check_c587b7d92cc5_72 e = success check_c587b7d92cc5_72.mode ↔
    e.scope check_c587b7d92cc5_72.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c587b7d92cc5_72.authority = .yes ∧ e.version check_c587b7d92cc5_72.authority = .yes ∧
    route check_c587b7d92cc5_72 e = .yes ∧ e.performed check_c587b7d92cc5_72.act = .yes ∧
    e.conformity check_c587b7d92cc5_72.authority check_c587b7d92cc5_72.act = .yes :=
  success_iff check_c587b7d92cc5_72 e
example : tests check_c587b7d92cc5_72 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十九条（节选）　村民会议的组成和召集，按照《中华人民共和国村民委员会组织法》的规定执行。
按明文援引核对办理
-/
def check_d0c5150030bb_39 : Rule :=
  ⟨"村民会议的组成和召集，", "按照", "《中华人民共和国村民委员会组织法》的规定", "执行", .direct⟩
theorem rule_d0c5150030bb_39 (e : Evidence) :
    review check_d0c5150030bb_39 e = success check_d0c5150030bb_39.mode ↔
    e.scope check_d0c5150030bb_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d0c5150030bb_39.authority = .yes ∧ e.version check_d0c5150030bb_39.authority = .yes ∧
    route check_d0c5150030bb_39 e = .yes ∧ e.performed check_d0c5150030bb_39.act = .yes ∧
    e.conformity check_d0c5150030bb_39.authority check_d0c5150030bb_39.act = .yes :=
  success_iff check_d0c5150030bb_39 e
example : tests check_d0c5150030bb_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十一条（节选）　直接从河道、水库或者地下取用水资源的单位和个人，必须按照国家和本省有关规定，向水行政主管部门申请领取取水许可证，并交纳水资源费，取得取水权。
按明文援引核对办理
-/
def check_3241d34b8d9a_31 : Rule :=
  ⟨"直接从河道、水库或者地下取用水资源的单位和个人，必须", "按照", "国家和本省有关规定", "向水行政主管部门申请领取取水许可证，并交纳水资源费，取得取水权", .direct⟩
theorem rule_3241d34b8d9a_31 (e : Evidence) :
    review check_3241d34b8d9a_31 e = success check_3241d34b8d9a_31.mode ↔
    e.scope check_3241d34b8d9a_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3241d34b8d9a_31.authority = .yes ∧ e.version check_3241d34b8d9a_31.authority = .yes ∧
    route check_3241d34b8d9a_31 e = .yes ∧ e.performed check_3241d34b8d9a_31.act = .yes ∧
    e.conformity check_3241d34b8d9a_31.authority check_3241d34b8d9a_31.act = .yes :=
  success_iff check_3241d34b8d9a_31 e
example : tests check_3241d34b8d9a_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十一条（节选）　矿山安全监督人员的资格和任命按照国家劳动行政主管部门的规定办理。
按明文援引核对办理
-/
def check_6ecc53321c72_31 : Rule :=
  ⟨"矿山安全监督人员的资格和任命", "按照", "国家劳动行政主管部门的规定", "办理", .direct⟩
theorem rule_6ecc53321c72_31 (e : Evidence) :
    review check_6ecc53321c72_31 e = success check_6ecc53321c72_31.mode ↔
    e.scope check_6ecc53321c72_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6ecc53321c72_31.authority = .yes ∧ e.version check_6ecc53321c72_31.authority = .yes ∧
    route check_6ecc53321c72_31 e = .yes ∧ e.performed check_6ecc53321c72_31.act = .yes ∧
    e.conformity check_6ecc53321c72_31.authority check_6ecc53321c72_31.act = .yes :=
  success_iff check_6ecc53321c72_31 e
example : tests check_6ecc53321c72_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第三十六条（节选）　对城镇登记失业人员、就业困难人员等符合规定条件的人员，参加职业技能培训、创业培训的，按照有关规定给予职业培训补贴。
按明文援引核对办理
-/
def check_c4e74e50d9c5_36 : Rule :=
  ⟨"对城镇登记失业人员、就业困难人员等符合规定条件的人员，参加职业技能培训、创业培训的，", "按照", "有关规定", "给予职业培训补贴", .direct⟩
theorem rule_c4e74e50d9c5_36 (e : Evidence) :
    review check_c4e74e50d9c5_36 e = success check_c4e74e50d9c5_36.mode ↔
    e.scope check_c4e74e50d9c5_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c4e74e50d9c5_36.authority = .yes ∧ e.version check_c4e74e50d9c5_36.authority = .yes ∧
    route check_c4e74e50d9c5_36 e = .yes ∧ e.performed check_c4e74e50d9c5_36.act = .yes ∧
    e.conformity check_c4e74e50d9c5_36.authority check_c4e74e50d9c5_36.act = .yes :=
  success_iff check_c4e74e50d9c5_36 e
example : tests check_c4e74e50d9c5_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第六条（节选）　工会组织和教育职工依照宪法和法律的规定行使民主权利，动员和组织职工积极参加经济建设，加强对职工的思想政治引领，引导职工践行社会主义核心价值观，弘扬劳模精神、劳动精神、工匠精神。
按明文援引核对办理
-/
def check_7ed7c9915be5_6 : Rule :=
  ⟨"工会组织和教育职工", "依照", "宪法和法律的规定", "行使民主权利，动员和组织职工积极参加经济建设，加强对职工的思想政治引领，引导职工践行社会主义核心价值观，弘扬劳模精神、劳动精神、工匠精神", .direct⟩
theorem rule_7ed7c9915be5_6 (e : Evidence) :
    review check_7ed7c9915be5_6 e = success check_7ed7c9915be5_6.mode ↔
    e.scope check_7ed7c9915be5_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ed7c9915be5_6.authority = .yes ∧ e.version check_7ed7c9915be5_6.authority = .yes ∧
    route check_7ed7c9915be5_6 e = .yes ∧ e.performed check_7ed7c9915be5_6.act = .yes ∧
    e.conformity check_7ed7c9915be5_6.authority check_7ed7c9915be5_6.act = .yes :=
  success_iff check_7ed7c9915be5_6 e
example : tests check_7ed7c9915be5_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十条（节选）　事业单位参照前款规定执行。
按参照援引核对办理
-/
def check_7ed7c9915be5_30 : Rule :=
  ⟨"事业单位", "参照", "前款规定", "执行", .analogous⟩
theorem rule_7ed7c9915be5_30 (e : Evidence) :
    review check_7ed7c9915be5_30 e = success check_7ed7c9915be5_30.mode ↔
    e.scope check_7ed7c9915be5_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ed7c9915be5_30.authority = .yes ∧ e.version check_7ed7c9915be5_30.authority = .yes ∧
    route check_7ed7c9915be5_30 e = .yes ∧ e.performed check_7ed7c9915be5_30.act = .yes ∧
    e.conformity check_7ed7c9915be5_30.authority check_7ed7c9915be5_30.act = .yes :=
  success_iff check_7ed7c9915be5_30 e
example : tests check_7ed7c9915be5_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十一条（节选）　各级地方工会及其所属的事业单位和编制列在地方工会的产业工会离休、退休人员的费用，按照国家有关规定执行。
按明文援引核对办理
-/
def check_7ed7c9915be5_41 : Rule :=
  ⟨"各级地方工会及其所属的事业单位和编制列在地方工会的产业工会离休、退休人员的费用，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_7ed7c9915be5_41 (e : Evidence) :
    review check_7ed7c9915be5_41 e = success check_7ed7c9915be5_41.mode ↔
    e.scope check_7ed7c9915be5_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ed7c9915be5_41.authority = .yes ∧ e.version check_7ed7c9915be5_41.authority = .yes ∧
    route check_7ed7c9915be5_41 e = .yes ∧ e.performed check_7ed7c9915be5_41.act = .yes ∧
    e.conformity check_7ed7c9915be5_41.authority check_7ed7c9915be5_41.act = .yes :=
  success_iff check_7ed7c9915be5_41 e
example : tests check_7ed7c9915be5_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十五条（节选）　工伤职工达到法定退休年龄并办理退休手续后，停发伤残津贴，按照国家有关规定享受基本养老保险待遇。
按明文援引核对办理
-/
def check_8c347c7af640_35 : Rule :=
  ⟨"工伤职工达到法定退休年龄并办理退休手续后，停发伤残津贴，", "按照", "国家有关规定", "享受基本养老保险待遇", .direct⟩
theorem rule_8c347c7af640_35 (e : Evidence) :
    review check_8c347c7af640_35 e = success check_8c347c7af640_35.mode ↔
    e.scope check_8c347c7af640_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8c347c7af640_35.authority = .yes ∧ e.version check_8c347c7af640_35.authority = .yes ∧
    route check_8c347c7af640_35 e = .yes ∧ e.performed check_8c347c7af640_35.act = .yes ∧
    e.conformity check_8c347c7af640_35.authority check_8c347c7af640_35.act = .yes :=
  success_iff check_8c347c7af640_35 e
example : tests check_8c347c7af640_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十二条（节选）　依法核定作为文物保护的古建筑、近代现代重要史迹和代表性建筑等的修缮，依照文物保护的有关法律、法规规定执行。
按明文援引核对办理
-/
def check_7e283fb819b8_62 : Rule :=
  ⟨"依法核定作为文物保护的古建筑、近代现代重要史迹和代表性建筑等的修缮，", "依照", "文物保护的有关法律、法规规定", "执行", .direct⟩
theorem rule_7e283fb819b8_62 (e : Evidence) :
    review check_7e283fb819b8_62 e = success check_7e283fb819b8_62.mode ↔
    e.scope check_7e283fb819b8_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e283fb819b8_62.authority = .yes ∧ e.version check_7e283fb819b8_62.authority = .yes ∧
    route check_7e283fb819b8_62 e = .yes ∧ e.performed check_7e283fb819b8_62.act = .yes ∧
    e.conformity check_7e283fb819b8_62.authority check_7e283fb819b8_62.act = .yes :=
  success_iff check_7e283fb819b8_62 e
example : tests check_7e283fb819b8_62 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第二十三条（节选）　开发区绩效工资按照规定由县级以上人民政府财政部门单独列支预算。
按明文援引核对办理
-/
def check_1674a4dea68b_23 : Rule :=
  ⟨"开发区绩效工资", "按照", "规定", "由县级以上人民政府财政部门单独列支预算", .direct⟩
theorem rule_1674a4dea68b_23 (e : Evidence) :
    review check_1674a4dea68b_23 e = success check_1674a4dea68b_23.mode ↔
    e.scope check_1674a4dea68b_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1674a4dea68b_23.authority = .yes ∧ e.version check_1674a4dea68b_23.authority = .yes ∧
    route check_1674a4dea68b_23 e = .yes ∧ e.performed check_1674a4dea68b_23.act = .yes ∧
    e.conformity check_1674a4dea68b_23.authority check_1674a4dea68b_23.act = .yes :=
  success_iff check_1674a4dea68b_23 e
example : tests check_1674a4dea68b_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十条（节选）　自行招募志愿者提供志愿服务的，参照本条例关于志愿服务组织开展志愿服务活动的规定执行。
按参照援引核对办理
-/
def check_e57ef731a3a7_30 : Rule :=
  ⟨"自行招募志愿者提供志愿服务的，", "参照", "本条例关于志愿服务组织开展志愿服务活动的规定", "执行", .analogous⟩
theorem rule_e57ef731a3a7_30 (e : Evidence) :
    review check_e57ef731a3a7_30 e = success check_e57ef731a3a7_30.mode ↔
    e.scope check_e57ef731a3a7_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e57ef731a3a7_30.authority = .yes ∧ e.version check_e57ef731a3a7_30.authority = .yes ∧
    route check_e57ef731a3a7_30 e = .yes ∧ e.performed check_e57ef731a3a7_30.act = .yes ∧
    e.conformity check_e57ef731a3a7_30.authority check_e57ef731a3a7_30.act = .yes :=
  success_iff check_e57ef731a3a7_30 e
example : tests check_e57ef731a3a7_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第四条（节选）　纳入政府非税收入管理的具体项目目录，由省财政部门或者省财政部门会同相关部门按照规定向社会公布。
按明文援引核对办理
-/
def check_f9862573d194_4 : Rule :=
  ⟨"纳入政府非税收入管理的具体项目目录，由省财政部门或者省财政部门会同相关部门", "按照", "规定", "向社会公布", .direct⟩
theorem rule_f9862573d194_4 (e : Evidence) :
    review check_f9862573d194_4 e = success check_f9862573d194_4.mode ↔
    e.scope check_f9862573d194_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9862573d194_4.authority = .yes ∧ e.version check_f9862573d194_4.authority = .yes ∧
    route check_f9862573d194_4 e = .yes ∧ e.performed check_f9862573d194_4.act = .yes ∧
    e.conformity check_f9862573d194_4.authority check_f9862573d194_4.act = .yes :=
  success_iff check_f9862573d194_4 e
example : tests check_f9862573d194_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十七条（节选）　财政专户和财政汇缴结算账户由财政部门按照规定在商业银行开设。
按明文援引核对办理
-/
def check_f9862573d194_17 : Rule :=
  ⟨"财政专户和财政汇缴结算账户由财政部门", "按照", "规定", "在商业银行开设", .direct⟩
theorem rule_f9862573d194_17 (e : Evidence) :
    review check_f9862573d194_17 e = success check_f9862573d194_17.mode ↔
    e.scope check_f9862573d194_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9862573d194_17.authority = .yes ∧ e.version check_f9862573d194_17.authority = .yes ∧
    route check_f9862573d194_17 e = .yes ∧ e.performed check_f9862573d194_17.act = .yes ∧
    e.conformity check_f9862573d194_17.authority check_f9862573d194_17.act = .yes :=
  success_iff check_f9862573d194_17 e
example : tests check_f9862573d194_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十二条（节选）　各级机关按照规定负责本机关使用资产的日常管理维护，接受本级机关事务管理部门和财政部门的指导监督。
按明文援引核对办理
-/
def check_adac27b83a11_12 : Rule :=
  ⟨"各级机关", "按照", "规定", "负责本机关使用资产的日常管理维护，接受本级机关事务管理部门和财政部门的指导监督", .direct⟩
theorem rule_adac27b83a11_12 (e : Evidence) :
    review check_adac27b83a11_12 e = success check_adac27b83a11_12.mode ↔
    e.scope check_adac27b83a11_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_adac27b83a11_12.authority = .yes ∧ e.version check_adac27b83a11_12.authority = .yes ∧
    route check_adac27b83a11_12 e = .yes ∧ e.performed check_adac27b83a11_12.act = .yes ∧
    e.conformity check_adac27b83a11_12.authority check_adac27b83a11_12.act = .yes :=
  success_iff check_adac27b83a11_12 e
example : tests check_adac27b83a11_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十一条（节选）　为有利于经营管理，林地可以调换，但应当签订协议书，并按照前款规定办理有关手续。
按明文援引核对办理
-/
def check_d27e3fa95473_11 : Rule :=
  ⟨"为有利于经营管理，林地可以调换，但应当签订协议书，并", "按照", "前款规定", "办理有关手续", .direct⟩
theorem rule_d27e3fa95473_11 (e : Evidence) :
    review check_d27e3fa95473_11 e = success check_d27e3fa95473_11.mode ↔
    e.scope check_d27e3fa95473_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d27e3fa95473_11.authority = .yes ∧ e.version check_d27e3fa95473_11.authority = .yes ∧
    route check_d27e3fa95473_11 e = .yes ∧ e.performed check_d27e3fa95473_11.act = .yes ∧
    e.conformity check_d27e3fa95473_11.authority check_d27e3fa95473_11.act = .yes :=
  success_iff check_d27e3fa95473_11 e
example : tests check_d27e3fa95473_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十三条（节选）　林地所有权或者使用权发生争议，按照《中华人民共和国森林法》、《中华人民共和国土地管理法》及有关法律、法规的规定处理。
按明文援引核对办理
-/
def check_d27e3fa95473_13 : Rule :=
  ⟨"林地所有权或者使用权发生争议，", "按照", "《中华人民共和国森林法》、《中华人民共和国土地管理法》及有关法律、法规的规定", "处理", .direct⟩
theorem rule_d27e3fa95473_13 (e : Evidence) :
    review check_d27e3fa95473_13 e = success check_d27e3fa95473_13.mode ↔
    e.scope check_d27e3fa95473_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d27e3fa95473_13.authority = .yes ∧ e.version check_d27e3fa95473_13.authority = .yes ∧
    route check_d27e3fa95473_13 e = .yes ∧ e.performed check_d27e3fa95473_13.act = .yes ∧
    e.conformity check_d27e3fa95473_13.authority check_d27e3fa95473_13.act = .yes :=
  success_iff check_d27e3fa95473_13 e
example : tests check_d27e3fa95473_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十二条（节选）　涉及政府信息公开事项的档案，在移交档案馆前已经公开的部分，移交档案馆后应当保持其公开属性，按照规定及时开放或者提供利用。
按明文援引核对办理
-/
def check_072672fd3846_32 : Rule :=
  ⟨"涉及政府信息公开事项的档案，在移交档案馆前已经公开的部分，移交档案馆后应当保持其公开属性，", "按照", "规定", "及时开放或者提供利用", .direct⟩
theorem rule_072672fd3846_32 (e : Evidence) :
    review check_072672fd3846_32 e = success check_072672fd3846_32.mode ↔
    e.scope check_072672fd3846_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_072672fd3846_32.authority = .yes ∧ e.version check_072672fd3846_32.authority = .yes ∧
    route check_072672fd3846_32 e = .yes ∧ e.performed check_072672fd3846_32.act = .yes ∧
    e.conformity check_072672fd3846_32.authority check_072672fd3846_32.act = .yes :=
  success_iff check_072672fd3846_32 e
example : tests check_072672fd3846_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十五条（节选）　华侨、港澳台同胞以及外国人的殡葬事宜，按照国家有关规定执行。
按明文援引核对办理
-/
def check_64bafba1d763_45 : Rule :=
  ⟨"华侨、港澳台同胞以及外国人的殡葬事宜，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_64bafba1d763_45 (e : Evidence) :
    review check_64bafba1d763_45 e = success check_64bafba1d763_45.mode ↔
    e.scope check_64bafba1d763_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_64bafba1d763_45.authority = .yes ∧ e.version check_64bafba1d763_45.authority = .yes ∧
    route check_64bafba1d763_45 e = .yes ∧ e.performed check_64bafba1d763_45.act = .yes ∧
    e.conformity check_64bafba1d763_45.authority check_64bafba1d763_45.act = .yes :=
  success_iff check_64bafba1d763_45 e
example : tests check_64bafba1d763_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十条（节选）　社会资本投资建设的水利工程按照核准或者备案管理规定执行。
按明文援引核对办理
-/
def check_f39e607db339_10 : Rule :=
  ⟨"社会资本投资建设的水利工程", "按照", "核准或者备案管理规定", "执行", .direct⟩
theorem rule_f39e607db339_10 (e : Evidence) :
    review check_f39e607db339_10 e = success check_f39e607db339_10.mode ↔
    e.scope check_f39e607db339_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f39e607db339_10.authority = .yes ∧ e.version check_f39e607db339_10.authority = .yes ∧
    route check_f39e607db339_10 e = .yes ∧ e.performed check_f39e607db339_10.act = .yes ∧
    e.conformity check_f39e607db339_10.authority check_f39e607db339_10.act = .yes :=
  success_iff check_f39e607db339_10 e
example : tests check_f39e607db339_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第四十三条（节选）　电子烟等新型烟草制品参照卷烟的有关规定执行。
按参照援引核对办理
-/
def check_c80d7d012819_43 : Rule :=
  ⟨"电子烟等新型烟草制品", "参照", "卷烟的有关规定", "执行", .analogous⟩
theorem rule_c80d7d012819_43 (e : Evidence) :
    review check_c80d7d012819_43 e = success check_c80d7d012819_43.mode ↔
    e.scope check_c80d7d012819_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c80d7d012819_43.authority = .yes ∧ e.version check_c80d7d012819_43.authority = .yes ∧
    route check_c80d7d012819_43 e = .yes ∧ e.performed check_c80d7d012819_43.act = .yes ∧
    e.conformity check_c80d7d012819_43.authority check_c80d7d012819_43.act = .yes :=
  success_iff check_c80d7d012819_43 e
example : tests check_c80d7d012819_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十四条（节选）　业主大会自行管理物业专项维修资金的，按照前款规定执行。
按明文援引核对办理
-/
def check_f97e84ca3def_74 : Rule :=
  ⟨"业主大会自行管理物业专项维修资金的，", "按照", "前款规定", "执行", .direct⟩
theorem rule_f97e84ca3def_74 (e : Evidence) :
    review check_f97e84ca3def_74 e = success check_f97e84ca3def_74.mode ↔
    e.scope check_f97e84ca3def_74.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f97e84ca3def_74.authority = .yes ∧ e.version check_f97e84ca3def_74.authority = .yes ∧
    route check_f97e84ca3def_74 e = .yes ∧ e.performed check_f97e84ca3def_74.act = .yes ∧
    e.conformity check_f97e84ca3def_74.authority check_f97e84ca3def_74.act = .yes :=
  success_iff check_f97e84ca3def_74 e
example : tests check_f97e84ca3def_74 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十一条（节选）　县级以上人民政府有关部门统计调查取得的统计资料，由本部门按照有关规定公布、报送同级人民政府统计机构。
按明文援引核对办理
-/
def check_13b32714f667_31 : Rule :=
  ⟨"县级以上人民政府有关部门统计调查取得的统计资料，由本部门", "按照", "有关规定", "公布、报送同级人民政府统计机构", .direct⟩
theorem rule_13b32714f667_31 (e : Evidence) :
    review check_13b32714f667_31 e = success check_13b32714f667_31.mode ↔
    e.scope check_13b32714f667_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_13b32714f667_31.authority = .yes ∧ e.version check_13b32714f667_31.authority = .yes ∧
    route check_13b32714f667_31 e = .yes ∧ e.performed check_13b32714f667_31.act = .yes ∧
    e.conformity check_13b32714f667_31.authority check_13b32714f667_31.act = .yes :=
  success_iff check_13b32714f667_31 e
example : tests check_13b32714f667_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十六条（节选）　老年人无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府依照有关规定给予供养或者救助。
按明文援引核对办理
-/
def check_74d5716a033c_26 : Rule :=
  ⟨"老年人无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府", "依照", "有关规定", "给予供养或者救助", .direct⟩
theorem rule_74d5716a033c_26 (e : Evidence) :
    review check_74d5716a033c_26 e = success check_74d5716a033c_26.mode ↔
    e.scope check_74d5716a033c_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74d5716a033c_26.authority = .yes ∧ e.version check_74d5716a033c_26.authority = .yes ∧
    route check_74d5716a033c_26 e = .yes ∧ e.performed check_74d5716a033c_26.act = .yes ∧
    e.conformity check_74d5716a033c_26.authority check_74d5716a033c_26.act = .yes :=
  success_iff check_74d5716a033c_26 e
example : tests check_74d5716a033c_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四十三条（节选）　企业应当按照国家有关规定提取和使用职工教育经费。
按明文援引核对办理
-/
def check_c0c90a627d25_43 : Rule :=
  ⟨"企业应当", "按照", "国家有关规定", "提取和使用职工教育经费", .direct⟩
theorem rule_c0c90a627d25_43 (e : Evidence) :
    review check_c0c90a627d25_43 e = success check_c0c90a627d25_43.mode ↔
    e.scope check_c0c90a627d25_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c0c90a627d25_43.authority = .yes ∧ e.version check_c0c90a627d25_43.authority = .yes ∧
    route check_c0c90a627d25_43 e = .yes ∧ e.performed check_c0c90a627d25_43.act = .yes ∧
    e.conformity check_c0c90a627d25_43.authority check_c0c90a627d25_43.act = .yes :=
  success_iff check_c0c90a627d25_43 e
example : tests check_c0c90a627d25_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第七条（节选）　在节约用水宣传、管理、科学技术研究以及新技术的推广、应用等方面做出显著成绩的单位和个人，由县级以上人民政府及其有关部门按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_4e4c26197269_7 : Rule :=
  ⟨"在节约用水宣传、管理、科学技术研究以及新技术的推广、应用等方面做出显著成绩的单位和个人，由县级以上人民政府及其有关部门", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_4e4c26197269_7 (e : Evidence) :
    review check_4e4c26197269_7 e = success check_4e4c26197269_7.mode ↔
    e.scope check_4e4c26197269_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4e4c26197269_7.authority = .yes ∧ e.version check_4e4c26197269_7.authority = .yes ∧
    route check_4e4c26197269_7 e = .yes ∧ e.performed check_4e4c26197269_7.act = .yes ∧
    e.conformity check_4e4c26197269_7.authority check_4e4c26197269_7.act = .yes :=
  success_iff check_4e4c26197269_7 e
example : tests check_4e4c26197269_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十九条（节选）　采用合同能源管理方式实施的节能改造项目，按照有关规定享受税收优惠和资金支持。
按明文援引核对办理
-/
def check_2c3736ee30c7_39 : Rule :=
  ⟨"采用合同能源管理方式实施的节能改造项目，", "按照", "有关规定", "享受税收优惠和资金支持", .direct⟩
theorem rule_2c3736ee30c7_39 (e : Evidence) :
    review check_2c3736ee30c7_39 e = success check_2c3736ee30c7_39.mode ↔
    e.scope check_2c3736ee30c7_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2c3736ee30c7_39.authority = .yes ∧ e.version check_2c3736ee30c7_39.authority = .yes ∧
    route check_2c3736ee30c7_39 e = .yes ∧ e.performed check_2c3736ee30c7_39.act = .yes ∧
    e.conformity check_2c3736ee30c7_39.authority check_2c3736ee30c7_39.act = .yes :=
  success_iff check_2c3736ee30c7_39 e
example : tests check_2c3736ee30c7_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十四条（节选）　对见义勇为群体的权益保护、表彰奖励和社会保障，按照本条例的规定执行。
按明文援引核对办理
-/
def check_2ddc3bb664dd_34 : Rule :=
  ⟨"对见义勇为群体的权益保护、表彰奖励和社会保障，", "按照", "本条例的规定", "执行", .direct⟩
theorem rule_2ddc3bb664dd_34 (e : Evidence) :
    review check_2ddc3bb664dd_34 e = success check_2ddc3bb664dd_34.mode ↔
    e.scope check_2ddc3bb664dd_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2ddc3bb664dd_34.authority = .yes ∧ e.version check_2ddc3bb664dd_34.authority = .yes ∧
    route check_2ddc3bb664dd_34 e = .yes ∧ e.performed check_2ddc3bb664dd_34.act = .yes ∧
    e.conformity check_2ddc3bb664dd_34.authority check_2ddc3bb664dd_34.act = .yes :=
  success_iff check_2ddc3bb664dd_34 e
example : tests check_2ddc3bb664dd_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第十八条（节选）　经过省人民政府交通运输主管部门和邮政主管部门核定后的带有邮政专用标志的邮政普遍服务运邮车辆，按照国家有关规定享受优惠政策。
按明文援引核对办理
-/
def check_4bce119aadf3_18 : Rule :=
  ⟨"经过省人民政府交通运输主管部门和邮政主管部门核定后的带有邮政专用标志的邮政普遍服务运邮车辆，", "按照", "国家有关规定", "享受优惠政策", .direct⟩
theorem rule_4bce119aadf3_18 (e : Evidence) :
    review check_4bce119aadf3_18 e = success check_4bce119aadf3_18.mode ↔
    e.scope check_4bce119aadf3_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4bce119aadf3_18.authority = .yes ∧ e.version check_4bce119aadf3_18.authority = .yes ∧
    route check_4bce119aadf3_18 e = .yes ∧ e.performed check_4bce119aadf3_18.act = .yes ∧
    e.conformity check_4bce119aadf3_18.authority check_4bce119aadf3_18.act = .yes :=
  success_iff check_4bce119aadf3_18 e
example : tests check_4bce119aadf3_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二条（节选）　黄河干流上的三门峡与小浪底水库及黄河支流上的伊河陆浑水库、洛河故县水库、沁河河口村水库的防洪防凌调度，按照国家有关规定执行。
按明文援引核对办理
-/
def check_ae42efeacc0d_2 : Rule :=
  ⟨"黄河干流上的三门峡与小浪底水库及黄河支流上的伊河陆浑水库、洛河故县水库、沁河河口村水库的防洪防凌调度，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_ae42efeacc0d_2 (e : Evidence) :
    review check_ae42efeacc0d_2 e = success check_ae42efeacc0d_2.mode ↔
    e.scope check_ae42efeacc0d_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ae42efeacc0d_2.authority = .yes ∧ e.version check_ae42efeacc0d_2.authority = .yes ∧
    route check_ae42efeacc0d_2 e = .yes ∧ e.performed check_ae42efeacc0d_2.act = .yes ∧
    e.conformity check_ae42efeacc0d_2.authority check_ae42efeacc0d_2.act = .yes :=
  success_iff check_ae42efeacc0d_2 e
example : tests check_ae42efeacc0d_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
