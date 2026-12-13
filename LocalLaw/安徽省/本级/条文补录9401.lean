import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第七条（节选）　人力资源服务行业协会依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争。
按明文援引核对办理
-/
def check_9979e6132a52_7 : Rule :=
  ⟨"人力资源服务行业协会", "依照", "法律、法规、规章及其章程的规定", "制定行业自律规范，推进行业诚信建设，提高服务质量，对会员的人力资源服务活动进行指导、监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争", .direct⟩
theorem rule_9979e6132a52_7 (e : Evidence) :
    review check_9979e6132a52_7 e = success check_9979e6132a52_7.mode ↔
    e.scope check_9979e6132a52_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9979e6132a52_7.authority = .yes ∧ e.version check_9979e6132a52_7.authority = .yes ∧
    route check_9979e6132a52_7 e = .yes ∧ e.performed check_9979e6132a52_7.act = .yes ∧
    e.conformity check_9979e6132a52_7.authority check_9979e6132a52_7.act = .yes :=
  success_iff check_9979e6132a52_7 e
example : tests check_9979e6132a52_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十六条（节选）　常务委员会审议、批准法规案，听取审议报告，实施财政经济工作监督，开展专题询问，主任会议、常务委员会组成人员提出质询案、免职案和撤职案，提议组织关于特定问题的调查委员会，依照有关法律、法规的规定进行。
按明文援引核对办理
-/
def check_2ae63ddb6c9a_26 : Rule :=
  ⟨"常务委员会审议、批准法规案，听取审议报告，实施财政经济工作监督，开展专题询问，主任会议、常务委员会组成人员提出质询案、免职案和撤职案，提议组织关于特定问题的调查委员会，", "依照", "有关法律、法规的规定", "进行", .direct⟩
theorem rule_2ae63ddb6c9a_26 (e : Evidence) :
    review check_2ae63ddb6c9a_26 e = success check_2ae63ddb6c9a_26.mode ↔
    e.scope check_2ae63ddb6c9a_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2ae63ddb6c9a_26.authority = .yes ∧ e.version check_2ae63ddb6c9a_26.authority = .yes ∧
    route check_2ae63ddb6c9a_26 e = .yes ∧ e.performed check_2ae63ddb6c9a_26.act = .yes ∧
    e.conformity check_2ae63ddb6c9a_26.authority check_2ae63ddb6c9a_26.act = .yes :=
  success_iff check_2ae63ddb6c9a_26 e
example : tests check_2ae63ddb6c9a_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十一条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_718df954bca4_51 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_718df954bca4_51 (e : Evidence) :
    review check_718df954bca4_51 e = success check_718df954bca4_51.mode ↔
    e.scope check_718df954bca4_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_718df954bca4_51.authority = .yes ∧ e.version check_718df954bca4_51.authority = .yes ∧
    route check_718df954bca4_51 e = .yes ∧ e.performed check_718df954bca4_51.act = .yes ∧
    e.conformity check_718df954bca4_51.authority check_718df954bca4_51.act = .yes :=
  success_iff check_718df954bca4_51 e
example : tests check_718df954bca4_51 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第四十五条（节选）　传统村落保护范围外的传统建筑的保护传承利用，参照本条例关于传统村落保护范围内传统建筑的有关规定执行。
按参照援引核对办理
-/
def check_83b51928d353_45 : Rule :=
  ⟨"传统村落保护范围外的传统建筑的保护传承利用，", "参照", "本条例关于传统村落保护范围内传统建筑的有关规定", "执行", .analogous⟩
theorem rule_83b51928d353_45 (e : Evidence) :
    review check_83b51928d353_45 e = success check_83b51928d353_45.mode ↔
    e.scope check_83b51928d353_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_83b51928d353_45.authority = .yes ∧ e.version check_83b51928d353_45.authority = .yes ∧
    route check_83b51928d353_45 e = .yes ∧ e.performed check_83b51928d353_45.act = .yes ∧
    e.conformity check_83b51928d353_45.authority check_83b51928d353_45.act = .yes :=
  success_iff check_83b51928d353_45 e
example : tests check_83b51928d353_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十条（节选）　县道、乡道的命名和编号，由省人民政府交通运输行政主管部门按照国务院交通运输行政主管部门的规定确定。
按明文援引核对办理
-/
def check_77511b143c63_10 : Rule :=
  ⟨"县道、乡道的命名和编号，由省人民政府交通运输行政主管部门", "按照", "国务院交通运输行政主管部门的规定", "确定", .direct⟩
theorem rule_77511b143c63_10 (e : Evidence) :
    review check_77511b143c63_10 e = success check_77511b143c63_10.mode ↔
    e.scope check_77511b143c63_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77511b143c63_10.authority = .yes ∧ e.version check_77511b143c63_10.authority = .yes ∧
    route check_77511b143c63_10 e = .yes ∧ e.performed check_77511b143c63_10.act = .yes ∧
    e.conformity check_77511b143c63_10.authority check_77511b143c63_10.act = .yes :=
  success_iff check_77511b143c63_10 e
example : tests check_77511b143c63_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十九条（节选）　审查和批准本级决算、预算调整方案，听取和审议国民经济和社会发展五年规划纲要实施情况报告，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告等的具体办法，依照有关法律法规的规定执行。
按明文援引核对办理
-/
def check_4c700194e7f5_29 : Rule :=
  ⟨"审查和批准本级决算、预算调整方案，听取和审议国民经济和社会发展五年规划纲要实施情况报告，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告等的具体办法，", "依照", "有关法律法规的规定", "执行", .direct⟩
theorem rule_4c700194e7f5_29 (e : Evidence) :
    review check_4c700194e7f5_29 e = success check_4c700194e7f5_29.mode ↔
    e.scope check_4c700194e7f5_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4c700194e7f5_29.authority = .yes ∧ e.version check_4c700194e7f5_29.authority = .yes ∧
    route check_4c700194e7f5_29 e = .yes ∧ e.performed check_4c700194e7f5_29.act = .yes ∧
    e.conformity check_4c700194e7f5_29.authority check_4c700194e7f5_29.act = .yes :=
  success_iff check_4c700194e7f5_29 e
example : tests check_4c700194e7f5_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十四条（节选）　设置大型户外广告，应当经城市人民政府市容环境卫生行政主管部门同意后，按照省人民政府有关户外广告监督管理的规定办理审批手续。
按明文援引核对办理
-/
def check_1c86b9f9bc44_14 : Rule :=
  ⟨"设置大型户外广告，应当经城市人民政府市容环境卫生行政主管部门同意后，", "按照", "省人民政府有关户外广告监督管理的规定", "办理审批手续", .direct⟩
theorem rule_1c86b9f9bc44_14 (e : Evidence) :
    review check_1c86b9f9bc44_14 e = success check_1c86b9f9bc44_14.mode ↔
    e.scope check_1c86b9f9bc44_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c86b9f9bc44_14.authority = .yes ∧ e.version check_1c86b9f9bc44_14.authority = .yes ∧
    route check_1c86b9f9bc44_14 e = .yes ∧ e.performed check_1c86b9f9bc44_14.act = .yes ∧
    e.conformity check_1c86b9f9bc44_14.authority check_1c86b9f9bc44_14.act = .yes :=
  success_iff check_1c86b9f9bc44_14 e
example : tests check_1c86b9f9bc44_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十四条（节选）　在宗教活动场所内经销宗教用品、宗教艺术品和宗教出版物的，应当按照国家有关规定办理营业执照等证照。
按明文援引核对办理
-/
def check_761811f510b9_24 : Rule :=
  ⟨"在宗教活动场所内经销宗教用品、宗教艺术品和宗教出版物的，应当", "按照", "国家有关规定", "办理营业执照等证照", .direct⟩
theorem rule_761811f510b9_24 (e : Evidence) :
    review check_761811f510b9_24 e = success check_761811f510b9_24.mode ↔
    e.scope check_761811f510b9_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_761811f510b9_24.authority = .yes ∧ e.version check_761811f510b9_24.authority = .yes ∧
    route check_761811f510b9_24 e = .yes ∧ e.performed check_761811f510b9_24.act = .yes ∧
    e.conformity check_761811f510b9_24.authority check_761811f510b9_24.act = .yes :=
  success_iff check_761811f510b9_24 e
example : tests check_761811f510b9_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十八条（节选）　宗教活动场所应当按照国家有关法律法规的规定，保护文物、历史建筑和环境，并接受有关部门的指导、监督、检查。
按明文援引核对办理
-/
def check_761811f510b9_28 : Rule :=
  ⟨"宗教活动场所应当", "按照", "国家有关法律法规的规定", "保护文物、历史建筑和环境，并接受有关部门的指导、监督、检查", .direct⟩
theorem rule_761811f510b9_28 (e : Evidence) :
    review check_761811f510b9_28 e = success check_761811f510b9_28.mode ↔
    e.scope check_761811f510b9_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_761811f510b9_28.authority = .yes ∧ e.version check_761811f510b9_28.authority = .yes ∧
    route check_761811f510b9_28 e = .yes ∧ e.performed check_761811f510b9_28.act = .yes ∧
    e.conformity check_761811f510b9_28.authority check_761811f510b9_28.act = .yes :=
  success_iff check_761811f510b9_28 e
example : tests check_761811f510b9_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第六十二条（节选）　与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，侨居国外的中国公民，香港特别行政区、澳门特别行政区和台湾地区的居民在本省进行宗教活动，按照法律、行政法规和国家有关规定办理。
按明文援引核对办理
-/
def check_761811f510b9_62 : Rule :=
  ⟨"与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，侨居国外的中国公民，香港特别行政区、澳门特别行政区和台湾地区的居民在本省进行宗教活动，", "按照", "法律、行政法规和国家有关规定", "办理", .direct⟩
theorem rule_761811f510b9_62 (e : Evidence) :
    review check_761811f510b9_62 e = success check_761811f510b9_62.mode ↔
    e.scope check_761811f510b9_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_761811f510b9_62.authority = .yes ∧ e.version check_761811f510b9_62.authority = .yes ∧
    route check_761811f510b9_62 e = .yes ∧ e.performed check_761811f510b9_62.act = .yes ∧
    e.conformity check_761811f510b9_62.authority check_761811f510b9_62.act = .yes :=
  success_iff check_761811f510b9_62 e
example : tests check_761811f510b9_62 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十九条（节选）　土地承包经营权的再流转，按照土地承包经营权流转的规定执行。
按明文援引核对办理
-/
def check_f13257741bc5_39 : Rule :=
  ⟨"土地承包经营权的再流转，", "按照", "土地承包经营权流转的规定", "执行", .direct⟩
theorem rule_f13257741bc5_39 (e : Evidence) :
    review check_f13257741bc5_39 e = success check_f13257741bc5_39.mode ↔
    e.scope check_f13257741bc5_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f13257741bc5_39.authority = .yes ∧ e.version check_f13257741bc5_39.authority = .yes ∧
    route check_f13257741bc5_39 e = .yes ∧ e.performed check_f13257741bc5_39.act = .yes ∧
    e.conformity check_f13257741bc5_39.authority check_f13257741bc5_39.act = .yes :=
  success_iff check_f13257741bc5_39 e
example : tests check_f13257741bc5_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十条（节选）　国有土地上房屋征收，涉及国有土地使用权补偿的，按照国务院《国有土地上房屋征收与补偿条例》的规定给予补偿。
按明文援引核对办理
-/
def check_9f8569187095_60 : Rule :=
  ⟨"国有土地上房屋征收，涉及国有土地使用权补偿的，", "按照", "国务院《国有土地上房屋征收与补偿条例》的规定", "给予补偿", .direct⟩
theorem rule_9f8569187095_60 (e : Evidence) :
    review check_9f8569187095_60 e = success check_9f8569187095_60.mode ↔
    e.scope check_9f8569187095_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9f8569187095_60.authority = .yes ∧ e.version check_9f8569187095_60.authority = .yes ∧
    route check_9f8569187095_60 e = .yes ∧ e.performed check_9f8569187095_60.act = .yes ∧
    e.conformity check_9f8569187095_60.authority check_9f8569187095_60.act = .yes :=
  success_iff check_9f8569187095_60 e
example : tests check_9f8569187095_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十八条（节选）　妇女在经期、孕期、产期、哺乳期受特殊保护，并按照国家及省有关规定享受相应的待遇。
按明文援引核对办理
-/
def check_a8e4bc7c704c_28 : Rule :=
  ⟨"妇女在经期、孕期、产期、哺乳期受特殊保护，并", "按照", "国家及省有关规定", "享受相应的待遇", .direct⟩
theorem rule_a8e4bc7c704c_28 (e : Evidence) :
    review check_a8e4bc7c704c_28 e = success check_a8e4bc7c704c_28.mode ↔
    e.scope check_a8e4bc7c704c_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a8e4bc7c704c_28.authority = .yes ∧ e.version check_a8e4bc7c704c_28.authority = .yes ∧
    route check_a8e4bc7c704c_28 e = .yes ∧ e.performed check_a8e4bc7c704c_28.act = .yes ∧
    e.conformity check_a8e4bc7c704c_28.authority check_a8e4bc7c704c_28.act = .yes :=
  success_iff check_a8e4bc7c704c_28 e
example : tests check_a8e4bc7c704c_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十五条（节选）　就业困难人员通过非全日制用工等方式灵活就业并进行就业登记、缴纳社会保险费的，按照国家和省有关规定享受一定数额的社会保险补贴。
按明文援引核对办理
-/
def check_f70dffa541a2_45 : Rule :=
  ⟨"就业困难人员通过非全日制用工等方式灵活就业并进行就业登记、缴纳社会保险费的，", "按照", "国家和省有关规定", "享受一定数额的社会保险补贴", .direct⟩
theorem rule_f70dffa541a2_45 (e : Evidence) :
    review check_f70dffa541a2_45 e = success check_f70dffa541a2_45.mode ↔
    e.scope check_f70dffa541a2_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f70dffa541a2_45.authority = .yes ∧ e.version check_f70dffa541a2_45.authority = .yes ∧
    route check_f70dffa541a2_45 e = .yes ∧ e.performed check_f70dffa541a2_45.act = .yes ∧
    e.conformity check_f70dffa541a2_45.authority check_f70dffa541a2_45.act = .yes :=
  success_iff check_f70dffa541a2_45 e
example : tests check_f70dffa541a2_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十三条（节选）　因国家建设依法拆迁归侨、侨眷私有房屋的，建设单位应当按照国家和本省的有关规定给予相应补偿和妥善安置。
按明文援引核对办理
-/
def check_e5efa481b26e_13 : Rule :=
  ⟨"因国家建设依法拆迁归侨、侨眷私有房屋的，建设单位应当", "按照", "国家和本省的有关规定", "给予相应补偿和妥善安置", .direct⟩
theorem rule_e5efa481b26e_13 (e : Evidence) :
    review check_e5efa481b26e_13 e = success check_e5efa481b26e_13.mode ↔
    e.scope check_e5efa481b26e_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e5efa481b26e_13.authority = .yes ∧ e.version check_e5efa481b26e_13.authority = .yes ∧
    route check_e5efa481b26e_13 e = .yes ∧ e.performed check_e5efa481b26e_13.act = .yes ∧
    e.conformity check_e5efa481b26e_13.authority check_e5efa481b26e_13.act = .yes :=
  success_iff check_e5efa481b26e_13 e
example : tests check_e5efa481b26e_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十五条（节选）　学校及其他教育机构应按照国家有关教师考核的规定，建立健全教师年度考核制度，对教师的政治思想、业务水平、工作态度和工作成绩进行考核。
按明文援引核对办理
-/
def check_1c27c6e89571_15 : Rule :=
  ⟨"学校及其他教育机构应", "按照", "国家有关教师考核的规定", "建立健全教师年度考核制度，对教师的政治思想、业务水平、工作态度和工作成绩进行考核", .direct⟩
theorem rule_1c27c6e89571_15 (e : Evidence) :
    review check_1c27c6e89571_15 e = success check_1c27c6e89571_15.mode ↔
    e.scope check_1c27c6e89571_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c27c6e89571_15.authority = .yes ∧ e.version check_1c27c6e89571_15.authority = .yes ∧
    route check_1c27c6e89571_15 e = .yes ∧ e.performed check_1c27c6e89571_15.act = .yes ∧
    e.conformity check_1c27c6e89571_15.authority check_1c27c6e89571_15.act = .yes :=
  success_iff check_1c27c6e89571_15 e
example : tests check_1c27c6e89571_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第三十一条（节选）　属于国家专家库管理的专家，依照相关规定报送国家主管部门处理。
按明文援引核对办理
-/
def check_ae52862f7280_31 : Rule :=
  ⟨"属于国家专家库管理的专家，", "依照", "相关规定", "报送国家主管部门处理", .direct⟩
theorem rule_ae52862f7280_31 (e : Evidence) :
    review check_ae52862f7280_31 e = success check_ae52862f7280_31.mode ↔
    e.scope check_ae52862f7280_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ae52862f7280_31.authority = .yes ∧ e.version check_ae52862f7280_31.authority = .yes ∧
    route check_ae52862f7280_31 e = .yes ∧ e.performed check_ae52862f7280_31.act = .yes ∧
    e.conformity check_ae52862f7280_31.authority check_ae52862f7280_31.act = .yes :=
  success_iff check_ae52862f7280_31 e
example : tests check_ae52862f7280_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三十一条（节选）　发电、输配电和重要用电设备并网运行，应当按照国家或者电力行业标准及相关规定，接受电力技术监督管理，保障电力系统安全、稳定和经济运行。
按明文援引核对办理
-/
def check_b06286f3bb1d_31 : Rule :=
  ⟨"发电、输配电和重要用电设备并网运行，应当", "按照", "国家或者电力行业标准及相关规定", "接受电力技术监督管理，保障电力系统安全、稳定和经济运行", .direct⟩
theorem rule_b06286f3bb1d_31 (e : Evidence) :
    review check_b06286f3bb1d_31 e = success check_b06286f3bb1d_31.mode ↔
    e.scope check_b06286f3bb1d_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b06286f3bb1d_31.authority = .yes ∧ e.version check_b06286f3bb1d_31.authority = .yes ∧
    route check_b06286f3bb1d_31 e = .yes ∧ e.performed check_b06286f3bb1d_31.act = .yes ∧
    e.conformity check_b06286f3bb1d_31.authority check_b06286f3bb1d_31.act = .yes :=
  success_iff check_b06286f3bb1d_31 e
example : tests check_b06286f3bb1d_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十条（节选）　矿山企业可根据国家有关法律、法规的规定，建立职工安全保险。
按明文援引核对办理
-/
def check_f641ea2e23fc_30 : Rule :=
  ⟨"矿山企业可", "根据", "国家有关法律、法规的规定", "建立职工安全保险", .direct⟩
theorem rule_f641ea2e23fc_30 (e : Evidence) :
    review check_f641ea2e23fc_30 e = success check_f641ea2e23fc_30.mode ↔
    e.scope check_f641ea2e23fc_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f641ea2e23fc_30.authority = .yes ∧ e.version check_f641ea2e23fc_30.authority = .yes ∧
    route check_f641ea2e23fc_30 e = .yes ∧ e.performed check_f641ea2e23fc_30.act = .yes ∧
    e.conformity check_f641ea2e23fc_30.authority check_f641ea2e23fc_30.act = .yes :=
  success_iff check_f641ea2e23fc_30 e
example : tests check_f641ea2e23fc_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第二十三条（节选）　职业学校普通教师可以按照有关规定在校企合作企业兼职取酬。
按明文援引核对办理
-/
def check_43547675e9f6_23 : Rule :=
  ⟨"职业学校普通教师可以", "按照", "有关规定", "在校企合作企业兼职取酬", .direct⟩
theorem rule_43547675e9f6_23 (e : Evidence) :
    review check_43547675e9f6_23 e = success check_43547675e9f6_23.mode ↔
    e.scope check_43547675e9f6_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43547675e9f6_23.authority = .yes ∧ e.version check_43547675e9f6_23.authority = .yes ∧
    route check_43547675e9f6_23 e = .yes ∧ e.performed check_43547675e9f6_23.act = .yes ∧
    e.conformity check_43547675e9f6_23.authority check_43547675e9f6_23.act = .yes :=
  success_iff check_43547675e9f6_23 e
example : tests check_43547675e9f6_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十二条（节选）　发挥失业保险基金作用，支持职工提升职业技能，按照规定对职工领取失业保险金期间接受职业培训、职业介绍的给予补贴，促进职工再就业或者自主创业。
按明文援引核对办理
-/
def check_43547675e9f6_32 : Rule :=
  ⟨"发挥失业保险基金作用，支持职工提升职业技能，", "按照", "规定", "对职工领取失业保险金期间接受职业培训、职业介绍的给予补贴，促进职工再就业或者自主创业", .direct⟩
theorem rule_43547675e9f6_32 (e : Evidence) :
    review check_43547675e9f6_32 e = success check_43547675e9f6_32.mode ↔
    e.scope check_43547675e9f6_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43547675e9f6_32.authority = .yes ∧ e.version check_43547675e9f6_32.authority = .yes ∧
    route check_43547675e9f6_32 e = .yes ∧ e.performed check_43547675e9f6_32.act = .yes ∧
    e.conformity check_43547675e9f6_32.authority check_43547675e9f6_32.act = .yes :=
  success_iff check_43547675e9f6_32 e
example : tests check_43547675e9f6_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十四条（节选）　城市排水设施覆盖范围内的排水单位和个人，应当按照法律法规和国家有关规定将污水排入城市排水设施。
按明文援引核对办理
-/
def check_e721475e534e_34 : Rule :=
  ⟨"城市排水设施覆盖范围内的排水单位和个人，应当", "按照", "法律法规和国家有关规定", "将污水排入城市排水设施", .direct⟩
theorem rule_e721475e534e_34 (e : Evidence) :
    review check_e721475e534e_34 e = success check_e721475e534e_34.mode ↔
    e.scope check_e721475e534e_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e721475e534e_34.authority = .yes ∧ e.version check_e721475e534e_34.authority = .yes ∧
    route check_e721475e534e_34 e = .yes ∧ e.performed check_e721475e534e_34.act = .yes ∧
    e.conformity check_e721475e534e_34.authority check_e721475e534e_34.act = .yes :=
  success_iff check_e721475e534e_34 e
example : tests check_e721475e534e_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十六条（节选）　依法必须进行招标的工程建设项目的具体范围和规模标准，按照国家有关规定执行。
按明文援引核对办理
-/
def check_7e4076edc1b0_16 : Rule :=
  ⟨"依法必须进行招标的工程建设项目的具体范围和规模标准，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_7e4076edc1b0_16 (e : Evidence) :
    review check_7e4076edc1b0_16 e = success check_7e4076edc1b0_16.mode ↔
    e.scope check_7e4076edc1b0_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e4076edc1b0_16.authority = .yes ∧ e.version check_7e4076edc1b0_16.authority = .yes ∧
    route check_7e4076edc1b0_16 e = .yes ∧ e.performed check_7e4076edc1b0_16.act = .yes ∧
    e.conformity check_7e4076edc1b0_16.authority check_7e4076edc1b0_16.act = .yes :=
  success_iff check_7e4076edc1b0_16 e
example : tests check_7e4076edc1b0_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十二条（节选）　前款第三项规定涉及河道、湖泊的，其管理范围按照相关法律、法规的规定划定。
按明文援引核对办理
-/
def check_69948308459d_12 : Rule :=
  ⟨"前款第三项规定涉及河道、湖泊的，其管理范围", "按照", "相关法律、法规的规定", "划定", .direct⟩
theorem rule_69948308459d_12 (e : Evidence) :
    review check_69948308459d_12 e = success check_69948308459d_12.mode ↔
    e.scope check_69948308459d_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69948308459d_12.authority = .yes ∧ e.version check_69948308459d_12.authority = .yes ∧
    route check_69948308459d_12 e = .yes ∧ e.performed check_69948308459d_12.act = .yes ∧
    e.conformity check_69948308459d_12.authority check_69948308459d_12.act = .yes :=
  success_iff check_69948308459d_12 e
example : tests check_69948308459d_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十六条（节选）　烈士未安葬在其亲属户籍所在地或者常住地，烈士亲属前往烈士安葬地或者纪念地开展祭扫纪念活动，县级以上人民政府有关部门按照规定提供异地祭扫组织服务保障。
按明文援引核对办理
-/
def check_95cb8e645411_36 : Rule :=
  ⟨"烈士未安葬在其亲属户籍所在地或者常住地，烈士亲属前往烈士安葬地或者纪念地开展祭扫纪念活动，县级以上人民政府有关部门", "按照", "规定", "提供异地祭扫组织服务保障", .direct⟩
theorem rule_95cb8e645411_36 (e : Evidence) :
    review check_95cb8e645411_36 e = success check_95cb8e645411_36.mode ↔
    e.scope check_95cb8e645411_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_95cb8e645411_36.authority = .yes ∧ e.version check_95cb8e645411_36.authority = .yes ∧
    route check_95cb8e645411_36 e = .yes ∧ e.performed check_95cb8e645411_36.act = .yes ∧
    e.conformity check_95cb8e645411_36.authority check_95cb8e645411_36.act = .yes :=
  success_iff check_95cb8e645411_36 e
example : tests check_95cb8e645411_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第十六条（节选）　林地使用权和森林、林木的所有权或者使用权，可以依照法律、行政法规规定，通过转包、租赁、互换、转让、入股、抵押等方式进行流转。
按明文援引核对办理
-/
def check_bad1e7055965_16 : Rule :=
  ⟨"林地使用权和森林、林木的所有权或者使用权，可以", "依照", "法律、行政法规规定", "通过转包、租赁、互换、转让、入股、抵押等方式进行流转", .direct⟩
theorem rule_bad1e7055965_16 (e : Evidence) :
    review check_bad1e7055965_16 e = success check_bad1e7055965_16.mode ↔
    e.scope check_bad1e7055965_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bad1e7055965_16.authority = .yes ∧ e.version check_bad1e7055965_16.authority = .yes ∧
    route check_bad1e7055965_16 e = .yes ∧ e.performed check_bad1e7055965_16.act = .yes ∧
    e.conformity check_bad1e7055965_16.authority check_bad1e7055965_16.act = .yes :=
  success_iff check_bad1e7055965_16 e
example : tests check_bad1e7055965_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十四条（节选）　地方性法规、政府规章的制定机关应当依照有关规定及时通过本机关网站和其他媒体，向社会公布法规、规章草案征求意见稿，开展公民旁听立法活动，以多种形式对法规、规章的内容进行宣传、解读。
按明文援引核对办理
-/
def check_2c3c4f340eb3_14 : Rule :=
  ⟨"地方性法规、政府规章的制定机关应当", "依照", "有关规定", "及时通过本机关网站和其他媒体，向社会公布法规、规章草案征求意见稿，开展公民旁听立法活动，以多种形式对法规、规章的内容进行宣传、解读", .direct⟩
theorem rule_2c3c4f340eb3_14 (e : Evidence) :
    review check_2c3c4f340eb3_14 e = success check_2c3c4f340eb3_14.mode ↔
    e.scope check_2c3c4f340eb3_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2c3c4f340eb3_14.authority = .yes ∧ e.version check_2c3c4f340eb3_14.authority = .yes ∧
    route check_2c3c4f340eb3_14 e = .yes ∧ e.performed check_2c3c4f340eb3_14.act = .yes ∧
    e.conformity check_2c3c4f340eb3_14.authority check_2c3c4f340eb3_14.act = .yes :=
  success_iff check_2c3c4f340eb3_14 e
example : tests check_2c3c4f340eb3_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百一十三条（节选）　业主决定对物业管理区域实施自行管理或者委托其他管理人管理的，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_4e5abe519af4_113 : Rule :=
  ⟨"业主决定对物业管理区域实施自行管理或者委托其他管理人管理的，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_4e5abe519af4_113 (e : Evidence) :
    review check_4e5abe519af4_113 e = success check_4e5abe519af4_113.mode ↔
    e.scope check_4e5abe519af4_113.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4e5abe519af4_113.authority = .yes ∧ e.version check_4e5abe519af4_113.authority = .yes ∧
    route check_4e5abe519af4_113 e = .yes ∧ e.performed check_4e5abe519af4_113.act = .yes ∧
    e.conformity check_4e5abe519af4_113.authority check_4e5abe519af4_113.act = .yes :=
  success_iff check_4e5abe519af4_113 e
example : tests check_4e5abe519af4_113 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十三条（节选）　暂时不能搬迁的原有居民，可以按照国家规定开展必要的、基本的生产活动，但不能扩大发展。
按明文援引核对办理
-/
def check_49216ee8e179_23 : Rule :=
  ⟨"暂时不能搬迁的原有居民，可以", "按照", "国家规定", "开展必要的、基本的生产活动，但不能扩大发展", .direct⟩
theorem rule_49216ee8e179_23 (e : Evidence) :
    review check_49216ee8e179_23 e = success check_49216ee8e179_23.mode ↔
    e.scope check_49216ee8e179_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_49216ee8e179_23.authority = .yes ∧ e.version check_49216ee8e179_23.authority = .yes ∧
    route check_49216ee8e179_23 e = .yes ∧ e.performed check_49216ee8e179_23.act = .yes ∧
    e.conformity check_49216ee8e179_23.authority check_49216ee8e179_23.act = .yes :=
  success_iff check_49216ee8e179_23 e
example : tests check_49216ee8e179_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十七条（节选）　未被认定为因公牺牲、视同工伤情形的，按照国家和本省有关规定发放一次性补助金。
按明文援引核对办理
-/
def check_24a5bc6495e9_27 : Rule :=
  ⟨"未被认定为因公牺牲、视同工伤情形的，", "按照", "国家和本省有关规定", "发放一次性补助金", .direct⟩
theorem rule_24a5bc6495e9_27 (e : Evidence) :
    review check_24a5bc6495e9_27 e = success check_24a5bc6495e9_27.mode ↔
    e.scope check_24a5bc6495e9_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_24a5bc6495e9_27.authority = .yes ∧ e.version check_24a5bc6495e9_27.authority = .yes ∧
    route check_24a5bc6495e9_27 e = .yes ∧ e.performed check_24a5bc6495e9_27.act = .yes ∧
    e.conformity check_24a5bc6495e9_27.authority check_24a5bc6495e9_27.act = .yes :=
  success_iff check_24a5bc6495e9_27 e
example : tests check_24a5bc6495e9_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第八条（节选）　邮政设施用地符合划拨用地目录规定的，由市、县人民政府按照规定划拨。
按明文援引核对办理
-/
def check_38ca8aab94c8_8 : Rule :=
  ⟨"邮政设施用地符合划拨用地目录规定的，由市、县人民政府", "按照", "规定", "划拨", .direct⟩
theorem rule_38ca8aab94c8_8 (e : Evidence) :
    review check_38ca8aab94c8_8 e = success check_38ca8aab94c8_8.mode ↔
    e.scope check_38ca8aab94c8_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_38ca8aab94c8_8.authority = .yes ∧ e.version check_38ca8aab94c8_8.authority = .yes ∧
    route check_38ca8aab94c8_8 e = .yes ∧ e.performed check_38ca8aab94c8_8.act = .yes ∧
    e.conformity check_38ca8aab94c8_8.authority check_38ca8aab94c8_8.act = .yes :=
  success_iff check_38ca8aab94c8_8 e
example : tests check_38ca8aab94c8_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十九条（节选）　传承人的认定程序，参照本条例关于代表性项目评审程序的规定执行。
按参照援引核对办理
-/
def check_68013b865e6c_19 : Rule :=
  ⟨"传承人的认定程序，", "参照", "本条例关于代表性项目评审程序的规定", "执行", .analogous⟩
theorem rule_68013b865e6c_19 (e : Evidence) :
    review check_68013b865e6c_19 e = success check_68013b865e6c_19.mode ↔
    e.scope check_68013b865e6c_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_68013b865e6c_19.authority = .yes ∧ e.version check_68013b865e6c_19.authority = .yes ∧
    route check_68013b865e6c_19 e = .yes ∧ e.performed check_68013b865e6c_19.act = .yes ∧
    e.conformity check_68013b865e6c_19.authority check_68013b865e6c_19.act = .yes :=
  success_iff check_68013b865e6c_19 e
example : tests check_68013b865e6c_19 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
