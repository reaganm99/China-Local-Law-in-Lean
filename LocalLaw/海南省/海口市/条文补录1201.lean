import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第十五条（节选）　承办单位对答复代表予以解决的问题，应当及时组织实施落实。
及时办理
-/
def check_d452c2f4128a_15 : Rule := ⟨.time, "承办单位对答复代表予以解决的问题，", "及时", "组织实施落实"⟩
theorem rule_d452c2f4128a_15 (e : Evidence) :
    review check_d452c2f4128a_15 e = .complete ↔ fulfilled check_d452c2f4128a_15 e :=
  complete_iff check_d452c2f4128a_15 e
example : tests check_d452c2f4128a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十五条（节选）　市人民代表大会通过的地方性法规、报告、决议、决定以及选举结果等，应当及时在常务委员会公报、海口人大网站和海口日报等主要媒体上刊载。
及时办理
-/
def check_7088bbed4a44_65 : Rule := ⟨.time, "市人民代表大会通过的地方性法规、报告、决议、决定以及选举结果等，", "及时", "在常务委员会公报、海口人大网站和海口日报等主要媒体上刊载"⟩
theorem rule_7088bbed4a44_65 (e : Evidence) :
    review check_7088bbed4a44_65 e = .complete ↔ fulfilled check_7088bbed4a44_65 e :=
  complete_iff check_7088bbed4a44_65 e
example : tests check_7088bbed4a44_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十六条（节选）　市、区住房和城乡建设行政主管部门应当会同自然资源和规划、旅游和文化广电体育等部门对传统村落开展调查，
会同办理
-/
def check_4ad65a9a9418_16 : Rule := ⟨.joint, "市、区住房和城乡建设行政主管部门", "会同自然资源和规划、旅游和文化广电体育等部门", "对传统村落开展调查"⟩
theorem rule_4ad65a9a9418_16 (e : Evidence) :
    review check_4ad65a9a9418_16 e = .complete ↔ fulfilled check_4ad65a9a9418_16 e :=
  complete_iff check_4ad65a9a9418_16 e
example : tests check_4ad65a9a9418_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十条（节选）　用地规模在四公顷以上的公园，市园林绿化行政主管部门应当会同市规划行政主管部门组织编制修建性详细规划。
会同办理
-/
def check_91a3e2e534f7_10 : Rule := ⟨.joint, "用地规模在四公顷以上的公园，市园林绿化行政主管部门", "会同市规划行政主管部门", "组织编制修建性详细规划"⟩
theorem rule_91a3e2e534f7_10 (e : Evidence) :
    review check_91a3e2e534f7_10 e = .complete ↔ fulfilled check_91a3e2e534f7_10 e :=
  complete_iff check_91a3e2e534f7_10 e
example : tests check_91a3e2e534f7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十条（节选）　具备建设防灾避险场所条件的公园应当按照有关规定设置防灾避险场所，
依指定依据办理
-/
def check_91a3e2e534f7_20 : Rule := ⟨.basis, "具备建设防灾避险场所条件的公园", "按照有关规定", "设置防灾避险场所"⟩
theorem rule_91a3e2e534f7_20 (e : Evidence) :
    review check_91a3e2e534f7_20 e = .complete ↔ fulfilled check_91a3e2e534f7_20 e :=
  complete_iff check_91a3e2e534f7_20 e
example : tests check_91a3e2e534f7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第三十一条（节选）　犬只伤害他人的，养犬人应当立即将伤者送至医疗机构诊治，
立即办理
-/
def check_46551f9efa12_31 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将伤者送至医疗机构诊治"⟩
theorem rule_46551f9efa12_31 (e : Evidence) :
    review check_46551f9efa12_31 e = .complete ↔ fulfilled check_46551f9efa12_31 e :=
  complete_iff check_46551f9efa12_31 e
example : tests check_46551f9efa12_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第五条（节选）　造成噪声污染的单位和个人，应当及时治理、排除噪声污染。
及时办理
-/
def check_c6b1965e2153_5 : Rule := ⟨.time, "造成噪声污染的单位和个人，", "及时", "治理、排除噪声污染"⟩
theorem rule_c6b1965e2153_5 (e : Evidence) :
    review check_c6b1965e2153_5 e = .complete ↔ fulfilled check_c6b1965e2153_5 e :=
  complete_iff check_c6b1965e2153_5 e
example : tests check_c6b1965e2153_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十九条（节选）　市、区城乡规划主管部门对依法立案查处的违法建设项目，应当及时依法下达停止施工通知书，
及时办理
-/
def check_bfbbf9ab7d58_69 : Rule := ⟨.time, "市、区城乡规划主管部门对依法立案查处的违法建设项目，", "及时", "依法下达停止施工通知书"⟩
theorem rule_bfbbf9ab7d58_69 (e : Evidence) :
    review check_bfbbf9ab7d58_69 e = .complete ↔ fulfilled check_bfbbf9ab7d58_69 e :=
  complete_iff check_bfbbf9ab7d58_69 e
example : tests check_bfbbf9ab7d58_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第四十一条（节选）　市交通部门采取扣押措施后，应当及时查清事实，
及时办理
-/
def check_11d0d8697cc2_41 : Rule := ⟨.time, "市交通部门采取扣押措施后，", "及时", "查清事实"⟩
theorem rule_11d0d8697cc2_41 (e : Evidence) :
    review check_11d0d8697cc2_41 e = .complete ↔ fulfilled check_11d0d8697cc2_41 e :=
  complete_iff check_11d0d8697cc2_41 e
example : tests check_11d0d8697cc2_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十三条（节选）　综合执法部门采取查封、扣押措施后，应当及时查清事实，
及时办理
-/
def check_d98fb19957b8_23 : Rule := ⟨.time, "综合执法部门采取查封、扣押措施后，", "及时", "查清事实"⟩
theorem rule_d98fb19957b8_23 (e : Evidence) :
    review check_d98fb19957b8_23 e = .complete ↔ fulfilled check_d98fb19957b8_23 e :=
  complete_iff check_d98fb19957b8_23 e
example : tests check_d98fb19957b8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第三十五条（节选）　居(村)民委员会、物业服务企业对本区域内违反城市管理秩序的行为，应当及时报告并协助综合执法部门依法处理。
及时办理
-/
def check_d98fb19957b8_35 : Rule := ⟨.time, "居(村)民委员会、物业服务企业对本区域内违反城市管理秩序的行为，", "及时", "报告并协助综合执法部门依法处理"⟩
theorem rule_d98fb19957b8_35 (e : Evidence) :
    review check_d98fb19957b8_35 e = .complete ↔ fulfilled check_d98fb19957b8_35 e :=
  complete_iff check_d98fb19957b8_35 e
example : tests check_d98fb19957b8_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第十七条（节选）　因城市建设或者其他特殊情形，需要临时占用城市绿线内用地的，应当按照《海口市城镇园林绿化条例》的规定办理相关的审批手续。
依指定依据办理
-/
def check_478a8727bc8a_17 : Rule := ⟨.basis, "因城市建设或者其他特殊情形，需要临时占用城市绿线内用地的，", "按照《海口市城镇园林绿化条例》的规定", "办理相关的审批手续"⟩
theorem rule_478a8727bc8a_17 (e : Evidence) :
    review check_478a8727bc8a_17 e = .complete ↔ fulfilled check_478a8727bc8a_17 e :=
  complete_iff check_478a8727bc8a_17 e
example : tests check_478a8727bc8a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十八条（节选）　市人民政府应当按照有关规定对提供家庭养老床位的机构及其所服务的老年人给予适当补贴，
依指定依据办理
-/
def check_53b99561f587_18 : Rule := ⟨.basis, "市人民政府", "按照有关规定", "对提供家庭养老床位的机构及其所服务的老年人给予适当补贴"⟩
theorem rule_53b99561f587_18 (e : Evidence) :
    review check_53b99561f587_18 e = .complete ↔ fulfilled check_53b99561f587_18 e :=
  complete_iff check_53b99561f587_18 e
example : tests check_53b99561f587_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十七条（节选）　市城市管理部门应当会同市住房和城乡建设、自然资源和规划、公安交通管理、综合行政执法等部门加强对占用城市道路的管理，
会同办理
-/
def check_49e1a0e23cd7_37 : Rule := ⟨.joint, "市城市管理部门", "会同市住房和城乡建设、自然资源和规划、公安交通管理、综合行政执法等部门", "加强对占用城市道路的管理"⟩
theorem rule_49e1a0e23cd7_37 (e : Evidence) :
    review check_49e1a0e23cd7_37 e = .complete ↔ fulfilled check_49e1a0e23cd7_37 e :=
  complete_iff check_49e1a0e23cd7_37 e
example : tests check_49e1a0e23cd7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第五十二条（节选）　因自然灾害或者其他事故造成城市道路照明设施损坏的，城市管理部门应当及时组织抢修，
及时办理
-/
def check_49e1a0e23cd7_52 : Rule := ⟨.time, "因自然灾害或者其他事故造成城市道路照明设施损坏的，城市管理部门", "及时", "组织抢修"⟩
theorem rule_49e1a0e23cd7_52 (e : Evidence) :
    review check_49e1a0e23cd7_52 e = .complete ↔ fulfilled check_49e1a0e23cd7_52 e :=
  complete_iff check_49e1a0e23cd7_52 e
example : tests check_49e1a0e23cd7_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十五条（节选）　劝止无效的，应当及时向所在地的区房屋行政管理部门报告，
及时办理
-/
def check_60382a2061a4_15 : Rule := ⟨.time, "劝止无效的，", "及时", "向所在地的区房屋行政管理部门报告"⟩
theorem rule_60382a2061a4_15 (e : Evidence) :
    review check_60382a2061a4_15 e = .complete ↔ fulfilled check_60382a2061a4_15 e :=
  complete_iff check_60382a2061a4_15 e
example : tests check_60382a2061a4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十一条（节选）　发现成片危险房屋或者整栋危险房屋的情形，需要群体性迁出的，房屋所在地的区房屋行政管理部门应当及时向区人民政府报告，
及时办理
-/
def check_60382a2061a4_31 : Rule := ⟨.time, "发现成片危险房屋或者整栋危险房屋的情形，需要群体性迁出的，房屋所在地的区房屋行政管理部门", "及时", "向区人民政府报告"⟩
theorem rule_60382a2061a4_31 (e : Evidence) :
    review check_60382a2061a4_31 e = .complete ↔ fulfilled check_60382a2061a4_31 e :=
  complete_iff check_60382a2061a4_31 e
example : tests check_60382a2061a4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十九条（节选）　规划等行政管理部门应当及时提供相关的房屋安全信息。
及时办理
-/
def check_60382a2061a4_49 : Rule := ⟨.time, "规划等行政管理部门", "及时", "提供相关的房屋安全信息"⟩
theorem rule_60382a2061a4_49 (e : Evidence) :
    review check_60382a2061a4_49 e = .complete ↔ fulfilled check_60382a2061a4_49 e :=
  complete_iff check_60382a2061a4_49 e
example : tests check_60382a2061a4_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五十三条（节选）　因突发事件和自然灾害导致房屋出现突发性险情时，市、区人民政府应当立即启动应急抢险预案，
立即办理
-/
def check_60382a2061a4_53 : Rule := ⟨.time, "因突发事件和自然灾害导致房屋出现突发性险情时，市、区人民政府", "立即", "启动应急抢险预案"⟩
theorem rule_60382a2061a4_53 (e : Evidence) :
    review check_60382a2061a4_53 e = .complete ↔ fulfilled check_60382a2061a4_53 e :=
  complete_iff check_60382a2061a4_53 e
example : tests check_60382a2061a4_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第五条（节选）　居（村）民委员会对本区域内违反扬尘污染防治规定的行为，应当及时报告并协助有关行政主管部门依法处理。
及时办理
-/
def check_11e05a88ce23_5 : Rule := ⟨.time, "居（村）民委员会对本区域内违反扬尘污染防治规定的行为，", "及时", "报告并协助有关行政主管部门依法处理"⟩
theorem rule_11e05a88ce23_5 (e : Evidence) :
    review check_11e05a88ce23_5 e = .complete ↔ fulfilled check_11e05a88ce23_5 e :=
  complete_iff check_11e05a88ce23_5 e
example : tests check_11e05a88ce23_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十一条（节选）　市总湾长、市级湾长以及市湾长制工作机构应当定期组织研究解决湾长制工作中的问题，
周期办理
-/
def check_cf4085c03796_11 : Rule := ⟨.period, "市总湾长、市级湾长以及市湾长制工作机构", "定期", "组织研究解决湾长制工作中的问题"⟩
theorem rule_cf4085c03796_11 (e : Evidence) :
    review check_cf4085c03796_11 e = .complete ↔ fulfilled check_cf4085c03796_11 e :=
  complete_iff check_cf4085c03796_11 e
example : tests check_cf4085c03796_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第五条（节选）　市燃气行政主管部门应当会同有关部门组织编制市燃气发展规划，
会同办理
-/
def check_a85441047056_5 : Rule := ⟨.joint, "市燃气行政主管部门", "会同有关部门", "组织编制市燃气发展规划"⟩
theorem rule_a85441047056_5 (e : Evidence) :
    review check_a85441047056_5 e = .complete ↔ fulfilled check_a85441047056_5 e :=
  complete_iff check_a85441047056_5 e
example : tests check_a85441047056_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十八条（节选）　有关单位应当及时受理、调查举报事项，
及时办理
-/
def check_6b5b02c7cf71_38 : Rule := ⟨.time, "有关单位", "及时", "受理、调查举报事项"⟩
theorem rule_6b5b02c7cf71_38 (e : Evidence) :
    review check_6b5b02c7cf71_38 e = .complete ↔ fulfilled check_6b5b02c7cf71_38 e :=
  complete_iff check_6b5b02c7cf71_38 e
example : tests check_6b5b02c7cf71_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第四十二条（节选）　对取得爱国卫生先进单位称号的，市、区人民政府或者爱卫会应当根据有关规定定期进行复审，
依指定依据办理
-/
def check_6b5b02c7cf71_42 : Rule := ⟨.basis, "对取得爱国卫生先进单位称号的，市、区人民政府或者爱卫会", "根据有关规定", "定期进行复审"⟩
theorem rule_6b5b02c7cf71_42 (e : Evidence) :
    review check_6b5b02c7cf71_42 e = .complete ↔ fulfilled check_6b5b02c7cf71_42 e :=
  complete_iff check_6b5b02c7cf71_42 e
example : tests check_6b5b02c7cf71_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第八条（节选）　对违法生产、销售超标电动自行车的行为，任何单位或者个人均可向质监部门、工商部门举报或者投诉，质监部门、工商部门应当及时予以处理。
及时办理
-/
def check_c6156c519629_8 : Rule := ⟨.time, "对违法生产、销售超标电动自行车的行为，任何单位或者个人均可向质监部门、工商部门举报或者投诉，质监部门、工商部门", "及时", "予以处理"⟩
theorem rule_c6156c519629_8 (e : Evidence) :
    review check_c6156c519629_8 e = .complete ↔ fulfilled check_c6156c519629_8 e :=
  complete_iff check_c6156c519629_8 e
example : tests check_c6156c519629_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第二十八条（节选）　市爱卫办应当向社会公告从事病媒生物预防控制有偿服务的单位的备案情况以及违法经营行为等信息，
社会公开
-/
def check_8d2962a991d6_28 : Rule := ⟨.publicNotice, "市爱卫办", "向社会", "公告从事病媒生物预防控制有偿服务的单位的备案情况以及违法经营行为等信息"⟩
theorem rule_8d2962a991d6_28 (e : Evidence) :
    review check_8d2962a991d6_28 e = .complete ↔ fulfilled check_8d2962a991d6_28 e :=
  complete_iff check_8d2962a991d6_28 e
example : tests check_8d2962a991d6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十九条（节选）　文化、科技和农业等有关行政主管部门应当每年根据农民需要，
逐年办理
-/
def check_beea3571e9a6_29 : Rule := ⟨.period, "文化、科技和农业等有关行政主管部门", "每年", "根据农民需要"⟩
theorem rule_beea3571e9a6_29 (e : Evidence) :
    review check_beea3571e9a6_29 e = .complete ↔ fulfilled check_beea3571e9a6_29 e :=
  complete_iff check_beea3571e9a6_29 e
example : tests check_beea3571e9a6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第十四条（节选）　旅游和文化主管部门应当会同有关部门组织制定保护规划，
会同办理
-/
def check_52658ddc8f99_14 : Rule := ⟨.joint, "旅游和文化主管部门", "会同有关部门", "组织制定保护规划"⟩
theorem rule_52658ddc8f99_14 (e : Evidence) :
    review check_52658ddc8f99_14 e = .complete ↔ fulfilled check_52658ddc8f99_14 e :=
  complete_iff check_52658ddc8f99_14 e
example : tests check_52658ddc8f99_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十条（节选）　具备开放条件的国有革命历史文化遗存应当免费向社会开放。
免费办理
-/
def check_b695aa2c037e_20 : Rule := ⟨.free, "具备开放条件的国有革命历史文化遗存", "免费", "向社会开放"⟩
theorem rule_b695aa2c037e_20 (e : Evidence) :
    review check_b695aa2c037e_20 e = .complete ↔ fulfilled check_b695aa2c037e_20 e :=
  complete_iff check_b695aa2c037e_20 e
example : tests check_b695aa2c037e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第十七条（节选）　市生态环境保护、水行政主管部门应当按照相关规定对龙塘饮用水水源的水质状况进行实时监测。
依指定依据办理
-/
def check_c3860c10e9f3_17 : Rule := ⟨.basis, "市生态环境保护、水行政主管部门", "按照相关规定", "对龙塘饮用水水源的水质状况进行实时监测"⟩
theorem rule_c3860c10e9f3_17 (e : Evidence) :
    review check_c3860c10e9f3_17 e = .complete ↔ fulfilled check_c3860c10e9f3_17 e :=
  complete_iff check_c3860c10e9f3_17 e
example : tests check_c3860c10e9f3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
