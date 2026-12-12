import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十八条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和湖北省法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关法规的建议。
及时办理
-/
def check_e2c60e2ae236_68 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和湖北省法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关法规的建议"⟩
theorem rule_e2c60e2ae236_68 (e : Evidence) :
    review check_e2c60e2ae236_68 e = .complete ↔ fulfilled check_e2c60e2ae236_68 e :=
  complete_iff check_e2c60e2ae236_68 e
example : tests check_e2c60e2ae236_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十五条（节选）　市、县（市、区）人民政府国土资源行政主管部门应当会同水行政、地震等相关部门建立地热资源监测系统，
会同办理
-/
def check_78057e6cea68_25 : Rule := ⟨.joint, "市、县（市、区）人民政府国土资源行政主管部门", "会同水行政、地震等相关部门", "建立地热资源监测系统"⟩
theorem rule_78057e6cea68_25 (e : Evidence) :
    review check_78057e6cea68_25 e = .complete ↔ fulfilled check_78057e6cea68_25 e :=
  complete_iff check_78057e6cea68_25 e
example : tests check_78057e6cea68_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第九条（节选）　市、县（市、区）人民政府对在城市管理工作中做出突出贡献的单位和个人，应当按照有关规定给予表彰奖励。
依指定依据办理
-/
def check_750efd66a66d_9 : Rule := ⟨.basis, "市、县（市、区）人民政府对在城市管理工作中做出突出贡献的单位和个人，", "按照有关规定", "给予表彰奖励"⟩
theorem rule_750efd66a66d_9 (e : Evidence) :
    review check_750efd66a66d_9 e = .complete ↔ fulfilled check_750efd66a66d_9 e :=
  complete_iff check_750efd66a66d_9 e
example : tests check_750efd66a66d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十六条（节选）　城市排水设施维护单位应当定期对排水设施进行全面检查、维护、清疏，
周期办理
-/
def check_750efd66a66d_26 : Rule := ⟨.period, "城市排水设施维护单位", "定期", "对排水设施进行全面检查、维护、清疏"⟩
theorem rule_750efd66a66d_26 (e : Evidence) :
    review check_750efd66a66d_26 e = .complete ↔ fulfilled check_750efd66a66d_26 e :=
  complete_iff check_750efd66a66d_26 e
example : tests check_750efd66a66d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十二条（节选）　市、县（市、区）精神文明建设指导机构的办事机构应当会同有关单位建立健全文明行为促进工作考核评价制度，
会同办理
-/
def check_fadb820f5d6d_32 : Rule := ⟨.joint, "市、县（市、区）精神文明建设指导机构的办事机构", "会同有关单位", "建立健全文明行为促进工作考核评价制度"⟩
theorem rule_fadb820f5d6d_32 (e : Evidence) :
    review check_fadb820f5d6d_32 e = .complete ↔ fulfilled check_fadb820f5d6d_32 e :=
  complete_iff check_fadb820f5d6d_32 e
example : tests check_fadb820f5d6d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十四条（节选）　政务大厅、文体场馆、医院、车站、商场、公园、旅游景区等公共场所应当按照有关规定配备独立母婴室、第三卫生间、无障碍厕所或者厕位等便民设施，
依指定依据办理
-/
def check_fadb820f5d6d_34 : Rule := ⟨.basis, "政务大厅、文体场馆、医院、车站、商场、公园、旅游景区等公共场所", "按照有关规定", "配备独立母婴室、第三卫生间、无障碍厕所或者厕位等便民设施"⟩
theorem rule_fadb820f5d6d_34 (e : Evidence) :
    review check_fadb820f5d6d_34 e = .complete ↔ fulfilled check_fadb820f5d6d_34 e :=
  complete_iff check_fadb820f5d6d_34 e
example : tests check_fadb820f5d6d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第六条（节选）　有关主管部门接到举报后应当及时依法予以处理。
及时办理
-/
def check_a89886fb643f_6 : Rule := ⟨.time, "有关主管部门接到举报后", "及时", "依法予以处理"⟩
theorem rule_a89886fb643f_6 (e : Evidence) :
    review check_a89886fb643f_6 e = .complete ↔ fulfilled check_a89886fb643f_6 e :=
  complete_iff check_a89886fb643f_6 e
example : tests check_a89886fb643f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十五条（节选）　保洁责任人应当及时清除淦河流域河库水域的漂浮物、水生植物残体、有害水生植物等。
及时办理
-/
def check_a89886fb643f_15 : Rule := ⟨.time, "保洁责任人", "及时", "清除淦河流域河库水域的漂浮物、水生植物残体、有害水生植物等"⟩
theorem rule_a89886fb643f_15 (e : Evidence) :
    review check_a89886fb643f_15 e = .complete ↔ fulfilled check_a89886fb643f_15 e :=
  complete_iff check_a89886fb643f_15 e
example : tests check_a89886fb643f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
原文节选
第九条（节选）　公安、安全生产监督管理等部门接到举报后应当及时调查处理，
及时办理
-/
def check_dfb7c87b5ac0_9 : Rule := ⟨.time, "公安、安全生产监督管理等部门接到举报后", "及时", "调查处理"⟩
theorem rule_dfb7c87b5ac0_9 (e : Evidence) :
    review check_dfb7c87b5ac0_9 e = .complete ↔ fulfilled check_dfb7c87b5ac0_9 e :=
  complete_iff check_dfb7c87b5ac0_9 e
example : tests check_dfb7c87b5ac0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第五条（节选）　市、流域县（市、区）人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府西凉湖生态环境保护和修复工作等情况。
周期办理
-/
def check_d9d13e4a2565_5 : Rule := ⟨.period, "市、流域县（市、区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告本级人民政府西凉湖生态环境保护和修复工作等情况"⟩
theorem rule_d9d13e4a2565_5 (e : Evidence) :
    review check_d9d13e4a2565_5 e = .complete ↔ fulfilled check_d9d13e4a2565_5 e :=
  complete_iff check_d9d13e4a2565_5 e
example : tests check_d9d13e4a2565_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十一条（节选）　采砂结束后应当及时撤离采砂船（机具）、清运砂石、平整弃料堆体或者采砂坑槽。
及时办理
-/
def check_4f9ed77475b2_21 : Rule := ⟨.time, "采砂结束后", "及时", "撤离采砂船（机具）、清运砂石、平整弃料堆体或者采砂坑槽"⟩
theorem rule_4f9ed77475b2_21 (e : Evidence) :
    review check_4f9ed77475b2_21 e = .complete ↔ fulfilled check_4f9ed77475b2_21 e :=
  complete_iff check_4f9ed77475b2_21 e
example : tests check_4f9ed77475b2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十二条（节选）　陆水水域的漂浮物和有害藻类等应当及时打捞清理，
及时办理
-/
def check_4f9ed77475b2_32 : Rule := ⟨.time, "陆水水域的漂浮物和有害藻类等", "及时", "打捞清理"⟩
theorem rule_4f9ed77475b2_32 (e : Evidence) :
    review check_4f9ed77475b2_32 e = .complete ↔ fulfilled check_4f9ed77475b2_32 e :=
  complete_iff check_4f9ed77475b2_32 e
example : tests check_4f9ed77475b2_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
