import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十四条（节选）　公安机关设置和调整道路停车泊位，应当书面征求有关市政设施主管部门意见。
书面方式
-/
def check_3a606ca755fe_14 : Rule := ⟨.written, "公安机关设置和调整道路停车泊位，", "书面", "征求有关市政设施主管部门意见"⟩
theorem rule_3a606ca755fe_14 (e : Evidence) :
    review check_3a606ca755fe_14 e = .complete ↔ fulfilled check_3a606ca755fe_14 e :=
  complete_iff check_3a606ca755fe_14 e
example : tests check_3a606ca755fe_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十五条（节选）　生态环境主管部门应当定期对农村生活污水处理设施出水水质进行监测。
周期办理
-/
def check_81b68c1c9d14_15 : Rule := ⟨.period, "生态环境主管部门", "定期", "对农村生活污水处理设施出水水质进行监测"⟩
theorem rule_81b68c1c9d14_15 (e : Evidence) :
    review check_81b68c1c9d14_15 e = .complete ↔ fulfilled check_81b68c1c9d14_15 e :=
  complete_iff check_81b68c1c9d14_15 e
example : tests check_81b68c1c9d14_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十五条（节选）　生态环境主管部门应当会同水行政、城管执法、海洋渔业、气象等主管部门建立枯水期、汛期会商机制，
会同办理
-/
def check_81b68c1c9d14_25 : Rule := ⟨.joint, "生态环境主管部门", "会同水行政、城管执法、海洋渔业、气象等主管部门", "建立枯水期、汛期会商机制"⟩
theorem rule_81b68c1c9d14_25 (e : Evidence) :
    review check_81b68c1c9d14_25 e = .complete ↔ fulfilled check_81b68c1c9d14_25 e :=
  complete_iff check_81b68c1c9d14_25 e
example : tests check_81b68c1c9d14_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十八条（节选）　生态环境主管部门应当每年向社会公布全市入海河流水环境质量状况和改善率。
逐年办理
-/
def check_81b68c1c9d14_28 : Rule := ⟨.period, "生态环境主管部门", "每年", "向社会公布全市入海河流水环境质量状况和改善率"⟩
theorem rule_81b68c1c9d14_28 (e : Evidence) :
    review check_81b68c1c9d14_28 e = .complete ↔ fulfilled check_81b68c1c9d14_28 e :=
  complete_iff check_81b68c1c9d14_28 e
example : tests check_81b68c1c9d14_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十二条（节选）　可能发生水污染事故的企业事业单位，应当按照有关规定制定水污染事故的应急方案，
依指定依据办理
-/
def check_81b68c1c9d14_32 : Rule := ⟨.basis, "可能发生水污染事故的企业事业单位，", "按照有关规定", "制定水污染事故的应急方案"⟩
theorem rule_81b68c1c9d14_32 (e : Evidence) :
    review check_81b68c1c9d14_32 e = .complete ↔ fulfilled check_81b68c1c9d14_32 e :=
  complete_iff check_81b68c1c9d14_32 e
example : tests check_81b68c1c9d14_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十八条（节选）　养犬管理服务费的收取和使用情况应当定期向社会公布。
周期办理
-/
def check_f0827efcffa1_18 : Rule := ⟨.period, "养犬管理服务费的收取和使用情况", "定期", "向社会公布"⟩
theorem rule_f0827efcffa1_18 (e : Evidence) :
    review check_f0827efcffa1_18 e = .complete ↔ fulfilled check_f0827efcffa1_18 e :=
  complete_iff check_f0827efcffa1_18 e
example : tests check_f0827efcffa1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将被犬只伤害人送至医疗机构就医，
立即办理
-/
def check_f0827efcffa1_27 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被犬只伤害人送至医疗机构就医"⟩
theorem rule_f0827efcffa1_27 (e : Evidence) :
    review check_f0827efcffa1_27 e = .complete ↔ fulfilled check_f0827efcffa1_27 e :=
  complete_iff check_f0827efcffa1_27 e
example : tests check_f0827efcffa1_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第九条（节选）　编制立法规划和拟订年度立法计划，应当向社会公开征集立法建议项目。
社会公开
-/
def check_cc8a510eee99_9 : Rule := ⟨.publicNotice, "编制立法规划和拟订年度立法计划，", "向社会", "公开征集立法建议项目"⟩
theorem rule_cc8a510eee99_9 (e : Evidence) :
    review check_cc8a510eee99_9 e = .complete ↔ fulfilled check_cc8a510eee99_9 e :=
  complete_iff check_cc8a510eee99_9 e
example : tests check_cc8a510eee99_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十一条（节选）　市、县（区）旅游主管部门应当会同有关部门组织开展旅游安全宣传、教育和培训，
会同办理
-/
def check_c2c9a1e27bee_31 : Rule := ⟨.joint, "市、县（区）旅游主管部门", "会同有关部门", "组织开展旅游安全宣传、教育和培训"⟩
theorem rule_c2c9a1e27bee_31 (e : Evidence) :
    review check_c2c9a1e27bee_31 e = .complete ↔ fulfilled check_c2c9a1e27bee_31 e :=
  complete_iff check_c2c9a1e27bee_31 e
example : tests check_c2c9a1e27bee_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十六条（节选）　城镇污水处理设施进水水质、水量出现重大变化或者污水处理设施设备发生突发情况，可能导致出水水质超标时，维护运营单位应当立即启动本单位应急预案，
立即办理
-/
def check_fad214dbd945_26 : Rule := ⟨.time, "城镇污水处理设施进水水质、水量出现重大变化或者污水处理设施设备发生突发情况，可能导致出水水质超标时，维护运营单位", "立即", "启动本单位应急预案"⟩
theorem rule_fad214dbd945_26 (e : Evidence) :
    review check_fad214dbd945_26 e = .complete ↔ fulfilled check_fad214dbd945_26 e :=
  complete_iff check_fad214dbd945_26 e
example : tests check_fad214dbd945_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十二条（节选）　区城管执法主管部门应当会同区资源规划、市场监管等主管部门编制店牌店招、户外广告管理专项规划，
会同办理
-/
def check_0dc296fb761a_22 : Rule := ⟨.joint, "区城管执法主管部门", "会同区资源规划、市场监管等主管部门", "编制店牌店招、户外广告管理专项规划"⟩
theorem rule_0dc296fb761a_22 (e : Evidence) :
    review check_0dc296fb761a_22 e = .complete ↔ fulfilled check_0dc296fb761a_22 e :=
  complete_iff check_0dc296fb761a_22 e
example : tests check_0dc296fb761a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十条（节选）　市、县（区）人民政府以及有关部门、精神文明建设委员会及其办公室，应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，
周期办理
-/
def check_c340d8a07de7_20 : Rule := ⟨.period, "市、县（区）人民政府以及有关部门、精神文明建设委员会及其办公室，", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_c340d8a07de7_20 (e : Evidence) :
    review check_c340d8a07de7_20 e = .complete ↔ fulfilled check_c340d8a07de7_20 e :=
  complete_iff check_c340d8a07de7_20 e
example : tests check_c340d8a07de7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十七条（节选）　属于违法行为的，应当及时予以制止，
及时办理
-/
def check_c340d8a07de7_27 : Rule := ⟨.time, "属于违法行为的，", "及时", "予以制止"⟩
theorem rule_c340d8a07de7_27 (e : Evidence) :
    review check_c340d8a07de7_27 e = .complete ↔ fulfilled check_c340d8a07de7_27 e :=
  complete_iff check_c340d8a07de7_27 e
example : tests check_c340d8a07de7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十五条（节选）　旅游景区举办大型节庆娱乐活动，应当按照《大型群众性活动安全管理条例》《营业性演出管理条例》等有关法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_c815a808ddc9_25 : Rule := ⟨.basis, "旅游景区举办大型节庆娱乐活动，", "按照《大型群众性活动安全管理条例》《营业性演出管理条例》等有关法律、法规的规定", "办理相关手续"⟩
theorem rule_c815a808ddc9_25 (e : Evidence) :
    review check_c815a808ddc9_25 e = .complete ↔ fulfilled check_c815a808ddc9_25 e :=
  complete_iff check_c815a808ddc9_25 e
example : tests check_c815a808ddc9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第十九条（节选）　筹备组应当按照国家、省的有关规定做好制定业主委员会委员候选人产生办法、草拟管理规约、业主大会议事规则和确定业主委员会委员候选人名单等召开首次业主大会会议的各项筹备工作，
依指定依据办理
-/
def check_a896823fe225_19 : Rule := ⟨.basis, "筹备组", "按照国家、省的有关规定", "做好制定业主委员会委员候选人产生办法、草拟管理规约、业主大会议事规则和确定业主委员会委员候选人名单等召开首次业主大会会议的各项筹备工作"⟩
theorem rule_a896823fe225_19 (e : Evidence) :
    review check_a896823fe225_19 e = .complete ↔ fulfilled check_a896823fe225_19 e :=
  complete_iff check_a896823fe225_19 e
example : tests check_a896823fe225_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第二条（节选）　尚未建立餐厨废弃物投放、收集、运输和处置体系的其他农村地区，应当按照《河北省城乡生活垃圾分类管理条例》的规定对餐厨废弃物进行管理，
依指定依据办理
-/
def check_20ee58507ca0_2 : Rule := ⟨.basis, "尚未建立餐厨废弃物投放、收集、运输和处置体系的其他农村地区，", "按照《河北省城乡生活垃圾分类管理条例》的规定", "对餐厨废弃物进行管理"⟩
theorem rule_20ee58507ca0_2 (e : Evidence) :
    review check_20ee58507ca0_2 e = .complete ↔ fulfilled check_20ee58507ca0_2 e :=
  complete_iff check_20ee58507ca0_2 e
example : tests check_20ee58507ca0_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第十三条（节选）　市行政审批主管部门和市、县级人民政府市容和环境卫生主管部门应当向社会公布取得经营服务许可的餐厨废弃物收集、运输和处置企业名单。
社会公开
-/
def check_20ee58507ca0_13 : Rule := ⟨.publicNotice, "市行政审批主管部门和市、县级人民政府市容和环境卫生主管部门", "向社会", "公布取得经营服务许可的餐厨废弃物收集、运输和处置企业名单"⟩
theorem rule_20ee58507ca0_13 (e : Evidence) :
    review check_20ee58507ca0_13 e = .complete ↔ fulfilled check_20ee58507ca0_13 e :=
  complete_iff check_20ee58507ca0_13 e
example : tests check_20ee58507ca0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十四条（节选）　河流、湖泊、水库交界断面水质未达到水质保护目标的，上游地区县级人民政府应当及时查明原因，
及时办理
-/
def check_52659eff2075_14 : Rule := ⟨.time, "河流、湖泊、水库交界断面水质未达到水质保护目标的，上游地区县级人民政府", "及时", "查明原因"⟩
theorem rule_52659eff2075_14 (e : Evidence) :
    review check_52659eff2075_14 e = .complete ↔ fulfilled check_52659eff2075_14 e :=
  complete_iff check_52659eff2075_14 e
example : tests check_52659eff2075_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
