import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十九条（节选）　在自贸试验区内登记设立的市场主体可以到区外再投资或者开展业务，国家有专项规定要求办理相关手续的，按照规定办理。
按明文援引核对办理
-/
def check_fa197034e485_19 : Rule :=
  ⟨"在自贸试验区内登记设立的市场主体可以到区外再投资或者开展业务，国家有专项规定要求办理相关手续的，", "按照", "规定", "办理", .direct⟩
theorem rule_fa197034e485_19 (e : Evidence) :
    review check_fa197034e485_19 e = success check_fa197034e485_19.mode ↔
    e.scope check_fa197034e485_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa197034e485_19.authority = .yes ∧ e.version check_fa197034e485_19.authority = .yes ∧
    route check_fa197034e485_19 e = .yes ∧ e.performed check_fa197034e485_19.act = .yes ∧
    e.conformity check_fa197034e485_19.authority check_fa197034e485_19.act = .yes :=
  success_iff check_fa197034e485_19 e
example : tests check_fa197034e485_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十七条（节选）　国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于自贸试验区的，按照国家规定执行。
按明文援引核对办理
-/
def check_fa197034e485_67 : Rule :=
  ⟨"国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于自贸试验区的，", "按照", "国家规定", "执行", .direct⟩
theorem rule_fa197034e485_67 (e : Evidence) :
    review check_fa197034e485_67 e = success check_fa197034e485_67.mode ↔
    e.scope check_fa197034e485_67.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa197034e485_67.authority = .yes ∧ e.version check_fa197034e485_67.authority = .yes ∧
    route check_fa197034e485_67 e = .yes ∧ e.performed check_fa197034e485_67.act = .yes ∧
    e.conformity check_fa197034e485_67.authority check_fa197034e485_67.act = .yes :=
  success_iff check_fa197034e485_67 e
example : tests check_fa197034e485_67 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十七条（节选）　区和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，可以参照本条例规定执行。
按参照援引核对办理
-/
def check_6d1388a5ca37_37 : Rule :=
  ⟨"区和乡、民族乡、镇人民代表大会代表建议、批评和意见工作，可以", "参照", "本条例规定", "执行", .analogous⟩
theorem rule_6d1388a5ca37_37 (e : Evidence) :
    review check_6d1388a5ca37_37 e = success check_6d1388a5ca37_37.mode ↔
    e.scope check_6d1388a5ca37_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d1388a5ca37_37.authority = .yes ∧ e.version check_6d1388a5ca37_37.authority = .yes ∧
    route check_6d1388a5ca37_37 e = .yes ∧ e.performed check_6d1388a5ca37_37.act = .yes ∧
    e.conformity check_6d1388a5ca37_37.authority check_6d1388a5ca37_37.act = .yes :=
  success_iff check_6d1388a5ca37_37 e
example : tests check_6d1388a5ca37_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十五条（节选）　市人民代表大会制定地方性法规，按照《天津市地方性法规制定条例》的规定执行。
按明文援引核对办理
-/
def check_afc2181346ad_35 : Rule :=
  ⟨"市人民代表大会制定地方性法规，", "按照", "《天津市地方性法规制定条例》的规定", "执行", .direct⟩
theorem rule_afc2181346ad_35 (e : Evidence) :
    review check_afc2181346ad_35 e = success check_afc2181346ad_35.mode ↔
    e.scope check_afc2181346ad_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_afc2181346ad_35.authority = .yes ∧ e.version check_afc2181346ad_35.authority = .yes ∧
    route check_afc2181346ad_35 e = .yes ∧ e.performed check_afc2181346ad_35.act = .yes ∧
    e.conformity check_afc2181346ad_35.authority check_afc2181346ad_35.act = .yes :=
  success_iff check_afc2181346ad_35 e
example : tests check_afc2181346ad_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十七条（节选）　在市人民代表大会会议期间，代表对各方面工作提出建议、批评和意见，按照《天津市人民代表大会代表建议、批评和意见工作条例》的规定执行。
按明文援引核对办理
-/
def check_afc2181346ad_37 : Rule :=
  ⟨"在市人民代表大会会议期间，代表对各方面工作提出建议、批评和意见，", "按照", "《天津市人民代表大会代表建议、批评和意见工作条例》的规定", "执行", .direct⟩
theorem rule_afc2181346ad_37 (e : Evidence) :
    review check_afc2181346ad_37 e = success check_afc2181346ad_37.mode ↔
    e.scope check_afc2181346ad_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_afc2181346ad_37.authority = .yes ∧ e.version check_afc2181346ad_37.authority = .yes ∧
    route check_afc2181346ad_37 e = .yes ∧ e.performed check_afc2181346ad_37.act = .yes ∧
    e.conformity check_afc2181346ad_37.authority check_afc2181346ad_37.act = .yes :=
  success_iff check_afc2181346ad_37 e
example : tests check_afc2181346ad_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_afc2181346ad_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_afc2181346ad_42 (e : Evidence) :
    review check_afc2181346ad_42 e = success check_afc2181346ad_42.mode ↔
    e.scope check_afc2181346ad_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_afc2181346ad_42.authority = .yes ∧ e.version check_afc2181346ad_42.authority = .yes ∧
    route check_afc2181346ad_42 e = .yes ∧ e.performed check_afc2181346ad_42.act = .yes ∧
    e.conformity check_afc2181346ad_42.authority check_afc2181346ad_42.act = .yes :=
  success_iff check_afc2181346ad_42 e
example : tests check_afc2181346ad_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十八条（节选）　市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长的选举，按照有关法律规定进行，选举办法由市人民代表大会决定。
按明文援引核对办理
-/
def check_afc2181346ad_48 : Rule :=
  ⟨"市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长的选举，", "按照", "有关法律规定", "进行，选举办法由市人民代表大会决定", .direct⟩
theorem rule_afc2181346ad_48 (e : Evidence) :
    review check_afc2181346ad_48 e = success check_afc2181346ad_48.mode ↔
    e.scope check_afc2181346ad_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_afc2181346ad_48.authority = .yes ∧ e.version check_afc2181346ad_48.authority = .yes ∧
    route check_afc2181346ad_48 e = .yes ∧ e.performed check_afc2181346ad_48.act = .yes ∧
    e.conformity check_afc2181346ad_48.authority check_afc2181346ad_48.act = .yes :=
  success_iff check_afc2181346ad_48 e
example : tests check_afc2181346ad_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二条（节选）　本市行政区域内各类企业依照法律规定开展工资集体协商，签订工资集体协议，适用本条例。
按明文援引核对办理
-/
def check_47fa301e08d2_2 : Rule :=
  ⟨"本市行政区域内各类企业", "依照", "法律规定", "开展工资集体协商，签订工资集体协议，适用本条例", .direct⟩
theorem rule_47fa301e08d2_2 (e : Evidence) :
    review check_47fa301e08d2_2 e = success check_47fa301e08d2_2.mode ↔
    e.scope check_47fa301e08d2_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47fa301e08d2_2.authority = .yes ∧ e.version check_47fa301e08d2_2.authority = .yes ∧
    route check_47fa301e08d2_2 e = .yes ∧ e.performed check_47fa301e08d2_2.act = .yes ∧
    e.conformity check_47fa301e08d2_2.authority check_47fa301e08d2_2.act = .yes :=
  success_iff check_47fa301e08d2_2 e
example : tests check_47fa301e08d2_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十六条（节选）　人民法院、人民检察院等国家机关的相关数据，可以参照本条例关于政务数据的规定执行。
按参照援引核对办理
-/
def check_2523c83fab3b_56 : Rule :=
  ⟨"人民法院、人民检察院等国家机关的相关数据，可以", "参照", "本条例关于政务数据的规定", "执行", .analogous⟩
theorem rule_2523c83fab3b_56 (e : Evidence) :
    review check_2523c83fab3b_56 e = success check_2523c83fab3b_56.mode ↔
    e.scope check_2523c83fab3b_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2523c83fab3b_56.authority = .yes ∧ e.version check_2523c83fab3b_56.authority = .yes ∧
    route check_2523c83fab3b_56 e = .yes ∧ e.performed check_2523c83fab3b_56.act = .yes ∧
    e.conformity check_2523c83fab3b_56.authority check_2523c83fab3b_56.act = .yes :=
  success_iff check_2523c83fab3b_56 e
example : tests check_2523c83fab3b_56 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十四条（节选）　利用财政资金设立的研究开发机构、高等院校依照本条例规定，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，纳入本单位统一管理，但不纳入当年本单位绩效工资总额。
按明文援引核对办理
-/
def check_6fa23c517bf7_24 : Rule :=
  ⟨"利用财政资金设立的研究开发机构、高等院校", "依照", "本条例规定", "对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，纳入本单位统一管理，但不纳入当年本单位绩效工资总额", .direct⟩
theorem rule_6fa23c517bf7_24 (e : Evidence) :
    review check_6fa23c517bf7_24 e = success check_6fa23c517bf7_24.mode ↔
    e.scope check_6fa23c517bf7_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6fa23c517bf7_24.authority = .yes ∧ e.version check_6fa23c517bf7_24.authority = .yes ∧
    route check_6fa23c517bf7_24 e = .yes ∧ e.performed check_6fa23c517bf7_24.act = .yes ∧
    e.conformity check_6fa23c517bf7_24.authority check_6fa23c517bf7_24.act = .yes :=
  success_iff check_6fa23c517bf7_24 e
example : tests check_6fa23c517bf7_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十九条（节选）　收费公路养护计划由收费公路经营企业参照前款规定编制，并报市交通运输主管部门备案。
按参照援引核对办理
-/
def check_14204e7dde11_19 : Rule :=
  ⟨"收费公路养护计划由收费公路经营企业", "参照", "前款规定", "编制，并报市交通运输主管部门备案", .analogous⟩
theorem rule_14204e7dde11_19 (e : Evidence) :
    review check_14204e7dde11_19 e = success check_14204e7dde11_19.mode ↔
    e.scope check_14204e7dde11_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_14204e7dde11_19.authority = .yes ∧ e.version check_14204e7dde11_19.authority = .yes ∧
    route check_14204e7dde11_19 e = .yes ∧ e.performed check_14204e7dde11_19.act = .yes ∧
    e.conformity check_14204e7dde11_19.authority check_14204e7dde11_19.act = .yes :=
  success_iff check_14204e7dde11_19 e
example : tests check_14204e7dde11_19 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第六十一条（节选）　对补选产生的代表，依照本实施细则第五十三条的规定进行代表资格审查。
按明文援引核对办理
-/
def check_6c08b68ed8d9_61 : Rule :=
  ⟨"对补选产生的代表，", "依照", "本实施细则第五十三条的规定", "进行代表资格审查", .direct⟩
theorem rule_6c08b68ed8d9_61 (e : Evidence) :
    review check_6c08b68ed8d9_61 e = success check_6c08b68ed8d9_61.mode ↔
    e.scope check_6c08b68ed8d9_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6c08b68ed8d9_61.authority = .yes ∧ e.version check_6c08b68ed8d9_61.authority = .yes ∧
    route check_6c08b68ed8d9_61 e = .yes ∧ e.performed check_6c08b68ed8d9_61.act = .yes ∧
    e.conformity check_6c08b68ed8d9_61.authority check_6c08b68ed8d9_61.act = .yes :=
  success_iff check_6c08b68ed8d9_61 e
example : tests check_6c08b68ed8d9_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十二条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当依照有关法律、法规的规定办理相关手续。
按明文援引核对办理
-/
def check_cb0a147a2168_32 : Rule :=
  ⟨"对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当", "依照", "有关法律、法规的规定", "办理相关手续", .direct⟩
theorem rule_cb0a147a2168_32 (e : Evidence) :
    review check_cb0a147a2168_32 e = success check_cb0a147a2168_32.mode ↔
    e.scope check_cb0a147a2168_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cb0a147a2168_32.authority = .yes ∧ e.version check_cb0a147a2168_32.authority = .yes ∧
    route check_cb0a147a2168_32 e = .yes ∧ e.performed check_cb0a147a2168_32.act = .yes ∧
    e.conformity check_cb0a147a2168_32.authority check_cb0a147a2168_32.act = .yes :=
  success_iff check_cb0a147a2168_32 e
example : tests check_cb0a147a2168_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十五条（节选）　国有土地使用权出让、国有土地租赁等应当依照国家有关规定通过公开的交易平台进行交易，并纳入统一的公共资源交易平台体系。
按明文援引核对办理
-/
def check_a4b35057b5bb_45 : Rule :=
  ⟨"国有土地使用权出让、国有土地租赁等应当", "依照", "国家有关规定", "通过公开的交易平台进行交易，并纳入统一的公共资源交易平台体系", .direct⟩
theorem rule_a4b35057b5bb_45 (e : Evidence) :
    review check_a4b35057b5bb_45 e = success check_a4b35057b5bb_45.mode ↔
    e.scope check_a4b35057b5bb_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4b35057b5bb_45.authority = .yes ∧ e.version check_a4b35057b5bb_45.authority = .yes ∧
    route check_a4b35057b5bb_45 e = .yes ∧ e.performed check_a4b35057b5bb_45.act = .yes ∧
    e.conformity check_a4b35057b5bb_45.authority check_a4b35057b5bb_45.act = .yes :=
  success_iff check_a4b35057b5bb_45 e
example : tests check_a4b35057b5bb_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第九条（节选）　市人民代表大会和市人民代表大会常务委员会依照法律规定行使地方性法规制定权。
按明文援引核对办理
-/
def check_2f5eb3d9452c_9 : Rule :=
  ⟨"市人民代表大会和市人民代表大会常务委员会", "依照", "法律规定", "行使地方性法规制定权", .direct⟩
theorem rule_2f5eb3d9452c_9 (e : Evidence) :
    review check_2f5eb3d9452c_9 e = success check_2f5eb3d9452c_9.mode ↔
    e.scope check_2f5eb3d9452c_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2f5eb3d9452c_9.authority = .yes ∧ e.version check_2f5eb3d9452c_9.authority = .yes ∧
    route check_2f5eb3d9452c_9 e = .yes ∧ e.performed check_2f5eb3d9452c_9.act = .yes ∧
    e.conformity check_2f5eb3d9452c_9.authority check_2f5eb3d9452c_9.act = .yes :=
  success_iff check_2f5eb3d9452c_9 e
example : tests check_2f5eb3d9452c_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十七条（节选）　市人民政府确定的重点地区、重点项目，由市城乡规划主管部门按照城乡规划和相关规定组织编制城市设计，制定城市设计导则。
按明文援引核对办理
-/
def check_c2f1437f4504_37 : Rule :=
  ⟨"市人民政府确定的重点地区、重点项目，由市城乡规划主管部门", "按照", "城乡规划和相关规定", "组织编制城市设计，制定城市设计导则", .direct⟩
theorem rule_c2f1437f4504_37 (e : Evidence) :
    review check_c2f1437f4504_37 e = success check_c2f1437f4504_37.mode ↔
    e.scope check_c2f1437f4504_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c2f1437f4504_37.authority = .yes ∧ e.version check_c2f1437f4504_37.authority = .yes ∧
    route check_c2f1437f4504_37 e = .yes ∧ e.performed check_c2f1437f4504_37.act = .yes ∧
    e.conformity check_c2f1437f4504_37.authority check_c2f1437f4504_37.act = .yes :=
  success_iff check_c2f1437f4504_37 e
example : tests check_c2f1437f4504_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十四条（节选）　本条例实施前退休的职工，在原退休待遇的基础上，每年可以按照本条例第二十三条的规定调整养老金。
按明文援引核对办理
-/
def check_8f06f2d45a09_24 : Rule :=
  ⟨"本条例实施前退休的职工，在原退休待遇的基础上，每年可以", "按照", "本条例第二十三条的规定", "调整养老金", .direct⟩
theorem rule_8f06f2d45a09_24 (e : Evidence) :
    review check_8f06f2d45a09_24 e = success check_8f06f2d45a09_24.mode ↔
    e.scope check_8f06f2d45a09_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8f06f2d45a09_24.authority = .yes ∧ e.version check_8f06f2d45a09_24.authority = .yes ∧
    route check_8f06f2d45a09_24 e = .yes ∧ e.performed check_8f06f2d45a09_24.act = .yes ∧
    e.conformity check_8f06f2d45a09_24.authority check_8f06f2d45a09_24.act = .yes :=
  success_iff check_8f06f2d45a09_24 e
example : tests check_8f06f2d45a09_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第四十条（节选）　灵活就业人员参加基本养老保险的，按照本条例有关个体工商户的规定执行。
按明文援引核对办理
-/
def check_8f06f2d45a09_40 : Rule :=
  ⟨"灵活就业人员参加基本养老保险的，", "按照", "本条例有关个体工商户的规定", "执行", .direct⟩
theorem rule_8f06f2d45a09_40 (e : Evidence) :
    review check_8f06f2d45a09_40 e = success check_8f06f2d45a09_40.mode ↔
    e.scope check_8f06f2d45a09_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8f06f2d45a09_40.authority = .yes ∧ e.version check_8f06f2d45a09_40.authority = .yes ∧
    route check_8f06f2d45a09_40 e = .yes ∧ e.performed check_8f06f2d45a09_40.act = .yes ∧
    e.conformity check_8f06f2d45a09_40.authority check_8f06f2d45a09_40.act = .yes :=
  success_iff check_8f06f2d45a09_40 e
example : tests check_8f06f2d45a09_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第四十条（节选）　负有农业技术推广职责的街道办事处，参照本办法中乡镇人民政府的有关规定执行。
按参照援引核对办理
-/
def check_dbe5e9489fa4_40 : Rule :=
  ⟨"负有农业技术推广职责的街道办事处，", "参照", "本办法中乡镇人民政府的有关规定", "执行", .analogous⟩
theorem rule_dbe5e9489fa4_40 (e : Evidence) :
    review check_dbe5e9489fa4_40 e = success check_dbe5e9489fa4_40.mode ↔
    e.scope check_dbe5e9489fa4_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dbe5e9489fa4_40.authority = .yes ∧ e.version check_dbe5e9489fa4_40.authority = .yes ∧
    route check_dbe5e9489fa4_40 e = .yes ∧ e.performed check_dbe5e9489fa4_40.act = .yes ∧
    e.conformity check_dbe5e9489fa4_40.authority check_dbe5e9489fa4_40.act = .yes :=
  success_iff check_dbe5e9489fa4_40 e
example : tests check_dbe5e9489fa4_40 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第七条（节选）　各级人民政府及其有关部门对居民委员会兴办的便民利民的生产、生活服务事业，在审批场地、办理营业执照、物资供应、征收费用、税收等方面，依照有关规定给予扶持。
按明文援引核对办理
-/
def check_20c636b1e497_7 : Rule :=
  ⟨"各级人民政府及其有关部门对居民委员会兴办的便民利民的生产、生活服务事业，在审批场地、办理营业执照、物资供应、征收费用、税收等方面，", "依照", "有关规定", "给予扶持", .direct⟩
theorem rule_20c636b1e497_7 (e : Evidence) :
    review check_20c636b1e497_7 e = success check_20c636b1e497_7.mode ↔
    e.scope check_20c636b1e497_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_20c636b1e497_7.authority = .yes ∧ e.version check_20c636b1e497_7.authority = .yes ∧
    route check_20c636b1e497_7 e = .yes ∧ e.performed check_20c636b1e497_7.act = .yes ∧
    e.conformity check_20c636b1e497_7.authority check_20c636b1e497_7.act = .yes :=
  success_iff check_20c636b1e497_7 e
example : tests check_20c636b1e497_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十九条（节选）　既有公共建筑采用合同能源管理方式实施节能改造，达到国家或者本市规定节能量的，依照有关规定给予适当奖励。
按明文援引核对办理
-/
def check_733c1a1fa6bb_39 : Rule :=
  ⟨"既有公共建筑采用合同能源管理方式实施节能改造，达到国家或者本市规定节能量的，", "依照", "有关规定", "给予适当奖励", .direct⟩
theorem rule_733c1a1fa6bb_39 (e : Evidence) :
    review check_733c1a1fa6bb_39 e = success check_733c1a1fa6bb_39.mode ↔
    e.scope check_733c1a1fa6bb_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_733c1a1fa6bb_39.authority = .yes ∧ e.version check_733c1a1fa6bb_39.authority = .yes ∧
    route check_733c1a1fa6bb_39 e = .yes ∧ e.performed check_733c1a1fa6bb_39.act = .yes ∧
    e.conformity check_733c1a1fa6bb_39.authority check_733c1a1fa6bb_39.act = .yes :=
  success_iff check_733c1a1fa6bb_39 e
example : tests check_733c1a1fa6bb_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十三条（节选）　市无线电管理部门依法实施国家无线电管理机构确定范围内的无线电频率使用许可，许可的范围、条件、期限、程序等按照国家有关规定执行。
按明文援引核对办理
-/
def check_a9f4e770646b_13 : Rule :=
  ⟨"市无线电管理部门依法实施国家无线电管理机构确定范围内的无线电频率使用许可，许可的范围、条件、期限、程序等", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_a9f4e770646b_13 (e : Evidence) :
    review check_a9f4e770646b_13 e = success check_a9f4e770646b_13.mode ↔
    e.scope check_a9f4e770646b_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a9f4e770646b_13.authority = .yes ∧ e.version check_a9f4e770646b_13.authority = .yes ∧
    route check_a9f4e770646b_13 e = .yes ∧ e.performed check_a9f4e770646b_13.act = .yes ∧
    e.conformity check_a9f4e770646b_13.authority check_a9f4e770646b_13.act = .yes :=
  success_iff check_a9f4e770646b_13 e
example : tests check_a9f4e770646b_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十一条（节选）　残疾人联合会根据评定的残疾等级和联合会章程的有关规定，核发残疾人证。
按明文援引核对办理
-/
def check_f1feda06fcc4_11 : Rule :=
  ⟨"残疾人联合会", "根据", "评定的残疾等级和联合会章程的有关规定", "核发残疾人证", .direct⟩
theorem rule_f1feda06fcc4_11 (e : Evidence) :
    review check_f1feda06fcc4_11 e = success check_f1feda06fcc4_11.mode ↔
    e.scope check_f1feda06fcc4_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f1feda06fcc4_11.authority = .yes ∧ e.version check_f1feda06fcc4_11.authority = .yes ∧
    route check_f1feda06fcc4_11 e = .yes ∧ e.performed check_f1feda06fcc4_11.act = .yes ∧
    e.conformity check_f1feda06fcc4_11.authority check_f1feda06fcc4_11.act = .yes :=
  success_iff check_f1feda06fcc4_11 e
example : tests check_f1feda06fcc4_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十六条（节选）　民办学校依法设立决策机构，并依照法律、法规和学校章程的规定履行职责。
按明文援引核对办理
-/
def check_34d0618c519f_16 : Rule :=
  ⟨"民办学校依法设立决策机构，并", "依照", "法律、法规和学校章程的规定", "履行职责", .direct⟩
theorem rule_34d0618c519f_16 (e : Evidence) :
    review check_34d0618c519f_16 e = success check_34d0618c519f_16.mode ↔
    e.scope check_34d0618c519f_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34d0618c519f_16.authority = .yes ∧ e.version check_34d0618c519f_16.authority = .yes ∧
    route check_34d0618c519f_16 e = .yes ∧ e.performed check_34d0618c519f_16.act = .yes ∧
    e.conformity check_34d0618c519f_16.authority check_34d0618c519f_16.act = .yes :=
  success_iff check_34d0618c519f_16 e
example : tests check_34d0618c519f_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十五条（节选）　新建、扩建民办学校,按照公益事业用地及建设的有关规定给予优惠。
按明文援引核对办理
-/
def check_34d0618c519f_35 : Rule :=
  ⟨"新建、扩建民办学校,", "按照", "公益事业用地及建设的有关规定", "给予优惠", .direct⟩
theorem rule_34d0618c519f_35 (e : Evidence) :
    review check_34d0618c519f_35 e = success check_34d0618c519f_35.mode ↔
    e.scope check_34d0618c519f_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34d0618c519f_35.authority = .yes ∧ e.version check_34d0618c519f_35.authority = .yes ∧
    route check_34d0618c519f_35 e = .yes ∧ e.performed check_34d0618c519f_35.act = .yes ∧
    e.conformity check_34d0618c519f_35.authority check_34d0618c519f_35.act = .yes :=
  success_iff check_34d0618c519f_35 e
example : tests check_34d0618c519f_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十七条（节选）　推动靠港船舶按照规定使用岸电，提升船舶岸电使用率。
按明文援引核对办理
-/
def check_c4127df071bb_47 : Rule :=
  ⟨"推动靠港船舶", "按照", "规定", "使用岸电，提升船舶岸电使用率", .direct⟩
theorem rule_c4127df071bb_47 (e : Evidence) :
    review check_c4127df071bb_47 e = success check_c4127df071bb_47.mode ↔
    e.scope check_c4127df071bb_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c4127df071bb_47.authority = .yes ∧ e.version check_c4127df071bb_47.authority = .yes ∧
    route check_c4127df071bb_47 e = .yes ∧ e.performed check_c4127df071bb_47.act = .yes ∧
    e.conformity check_c4127df071bb_47.authority check_c4127df071bb_47.act = .yes :=
  success_iff check_c4127df071bb_47 e
example : tests check_c4127df071bb_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第七条（节选）　在绿色生态屏障一级管控区建设前款规定的项目，应当按照法律、法规和国家及本市有关规定履行相关程序。
按明文援引核对办理
-/
def check_61ba3e15cbbf_7 : Rule :=
  ⟨"在绿色生态屏障一级管控区建设前款规定的项目，应当", "按照", "法律、法规和国家及本市有关规定", "履行相关程序", .direct⟩
theorem rule_61ba3e15cbbf_7 (e : Evidence) :
    review check_61ba3e15cbbf_7 e = success check_61ba3e15cbbf_7.mode ↔
    e.scope check_61ba3e15cbbf_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61ba3e15cbbf_7.authority = .yes ∧ e.version check_61ba3e15cbbf_7.authority = .yes ∧
    route check_61ba3e15cbbf_7 e = .yes ∧ e.performed check_61ba3e15cbbf_7.act = .yes ∧
    e.conformity check_61ba3e15cbbf_7.authority check_61ba3e15cbbf_7.act = .yes :=
  success_iff check_61ba3e15cbbf_7 e
example : tests check_61ba3e15cbbf_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第十条（节选）　农业生产用水管理按照国家和本市有关规定执行。
按明文援引核对办理
-/
def check_4d01c3ceb63c_10 : Rule :=
  ⟨"农业生产用水管理", "按照", "国家和本市有关规定", "执行", .direct⟩
theorem rule_4d01c3ceb63c_10 (e : Evidence) :
    review check_4d01c3ceb63c_10 e = success check_4d01c3ceb63c_10.mode ↔
    e.scope check_4d01c3ceb63c_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d01c3ceb63c_10.authority = .yes ∧ e.version check_4d01c3ceb63c_10.authority = .yes ∧
    route check_4d01c3ceb63c_10 e = .yes ∧ e.performed check_4d01c3ceb63c_10.act = .yes ∧
    e.conformity check_4d01c3ceb63c_10.authority check_4d01c3ceb63c_10.act = .yes :=
  success_iff check_4d01c3ceb63c_10 e
example : tests check_4d01c3ceb63c_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十条（节选）　直接取用水资源的，按照国家和本市有关规定执行。
按明文援引核对办理
-/
def check_4d01c3ceb63c_40 : Rule :=
  ⟨"直接取用水资源的，", "按照", "国家和本市有关规定", "执行", .direct⟩
theorem rule_4d01c3ceb63c_40 (e : Evidence) :
    review check_4d01c3ceb63c_40 e = success check_4d01c3ceb63c_40.mode ↔
    e.scope check_4d01c3ceb63c_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d01c3ceb63c_40.authority = .yes ∧ e.version check_4d01c3ceb63c_40.authority = .yes ∧
    route check_4d01c3ceb63c_40 e = .yes ∧ e.performed check_4d01c3ceb63c_40.act = .yes ∧
    e.conformity check_4d01c3ceb63c_40.authority check_4d01c3ceb63c_40.act = .yes :=
  success_iff check_4d01c3ceb63c_40 e
example : tests check_4d01c3ceb63c_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十七条（节选）　对采用合同能源管理方式实施的节能改造项目，按照国家和本市有关规定，给予税收扶持和资金补助、奖励。
按明文援引核对办理
-/
def check_bd5974a5473a_27 : Rule :=
  ⟨"对采用合同能源管理方式实施的节能改造项目，", "按照", "国家和本市有关规定", "给予税收扶持和资金补助、奖励", .direct⟩
theorem rule_bd5974a5473a_27 (e : Evidence) :
    review check_bd5974a5473a_27 e = success check_bd5974a5473a_27.mode ↔
    e.scope check_bd5974a5473a_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bd5974a5473a_27.authority = .yes ∧ e.version check_bd5974a5473a_27.authority = .yes ∧
    route check_bd5974a5473a_27 e = .yes ∧ e.performed check_bd5974a5473a_27.act = .yes ∧
    e.conformity check_bd5974a5473a_27.authority check_bd5974a5473a_27.act = .yes :=
  success_iff check_bd5974a5473a_27 e
example : tests check_bd5974a5473a_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十五条（节选）　本市居民在外地见义勇为的，可以参照本条例的规定予以奖励和保护。
按参照援引核对办理
-/
def check_43572fc1f7f1_35 : Rule :=
  ⟨"本市居民在外地见义勇为的，可以", "参照", "本条例的规定", "予以奖励和保护", .analogous⟩
theorem rule_43572fc1f7f1_35 (e : Evidence) :
    review check_43572fc1f7f1_35 e = success check_43572fc1f7f1_35.mode ↔
    e.scope check_43572fc1f7f1_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43572fc1f7f1_35.authority = .yes ∧ e.version check_43572fc1f7f1_35.authority = .yes ∧
    route check_43572fc1f7f1_35 e = .yes ∧ e.performed check_43572fc1f7f1_35.act = .yes ∧
    e.conformity check_43572fc1f7f1_35.authority check_43572fc1f7f1_35.act = .yes :=
  success_iff check_43572fc1f7f1_35 e
example : tests check_43572fc1f7f1_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
