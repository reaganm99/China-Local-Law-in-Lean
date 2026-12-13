import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第一条（节选）　为加强学校校园校舍管理，创造良好的教学环境，促进教育事业发展，根据国家和省有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee55bc2ed5d7_1 : Rule :=
  ⟨"加强学校校园校舍管理", "创造良好的教学环境", ["促进教育事业发展"], (some "根据国家和省有关法律、法规"), (some "结合我市实际")⟩
theorem rule_ee55bc2ed5d7_1 (e : Evidence) :
    review check_ee55bc2ed5d7_1 e = .allSupported ↔ aligned check_ee55bc2ed5d7_1 e :=
  allSupported_iff check_ee55bc2ed5d7_1 e
example : tests check_ee55bc2ed5d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第一条（节选）　为保证市人民代表大会依法行使职权，提高会议质量，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《中华人民共和国监察法》以及其他法律的有关规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_f5f90def05f0_1 : Rule :=
  ⟨"保证市人民代表大会依法行使职权", "提高会议质量", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《中华人民共和国监察法》以及其他法律的有关规定"), (some "结合本市实际")⟩
theorem rule_f5f90def05f0_1 (e : Evidence) :
    review check_f5f90def05f0_1 e = .allSupported ↔ aligned check_f5f90def05f0_1 e :=
  allSupported_iff check_f5f90def05f0_1 e
example : tests check_f5f90def05f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，改善人民群众的居住和生活环境，根据《中华人民共和国民法典》《物业管理条例》《吉林省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b1d0031dabf_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["改善人民群众的居住和生活环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《吉林省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8b1d0031dabf_1 (e : Evidence) :
    review check_8b1d0031dabf_1 e = .allSupported ↔ aligned check_8b1d0031dabf_1 e :=
  allSupported_iff check_8b1d0031dabf_1 e
example : tests check_8b1d0031dabf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第一条（节选）　为加强住房公积金的管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47b0e6591889_1 : Rule :=
  ⟨"加强住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_47b0e6591889_1 (e : Evidence) :
    review check_47b0e6591889_1 e = .allSupported ↔ aligned check_47b0e6591889_1 e :=
  allSupported_iff check_47b0e6591889_1 e
example : tests check_47b0e6591889_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人（以下称被征收人）的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8504fb5c92d5_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人（以下称被征收人）的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8504fb5c92d5_1 (e : Evidence) :
    review check_8504fb5c92d5_1 e = .allSupported ↔ aligned check_8504fb5c92d5_1 e :=
  allSupported_iff check_8504fb5c92d5_1 e
example : tests check_8504fb5c92d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第一条（节选）　为了充分发挥人民代表大会及其常务委员会的监督职能，进一步规范对国民经济和社会发展计划的审批和监督，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《吉林省各级人民代表大会常务委员会监督条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23b58d4111ba_1 : Rule :=
  ⟨"充分发挥人民代表大会及其常务委员会的监督职能", "进一步规范对国民经济和社会发展计划的审批和监督", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《吉林省各级人民代表大会常务委员会监督条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_23b58d4111ba_1 (e : Evidence) :
    review check_23b58d4111ba_1 e = .allSupported ↔ aligned check_23b58d4111ba_1 e :=
  allSupported_iff check_23b58d4111ba_1 e
example : tests check_23b58d4111ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第一条（节选）　为了规范我市地方立法活动，提高地方立法质量，推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《吉林省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e18200e5f990_1 : Rule :=
  ⟨"规范我市地方立法活动", "提高地方立法质量", ["推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《吉林省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_e18200e5f990_1 (e : Evidence) :
    review check_e18200e5f990_1 e = .allSupported ↔ aligned check_e18200e5f990_1 e :=
  allSupported_iff check_e18200e5f990_1 e
example : tests check_e18200e5f990_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第一条（节选）　为了加强供热管理，维护热用户、供热经营企业和热源生产企业的合法权益，保障安全稳定供热，促进供热事业的发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e87e7ba3a0c_1 : Rule :=
  ⟨"加强供热管理", "维护热用户、供热经营企业和热源生产企业的合法权益", ["保障安全稳定供热", "促进供热事业的发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2e87e7ba3a0c_1 (e : Evidence) :
    review check_2e87e7ba3a0c_1 e = .allSupported ↔ aligned check_2e87e7ba3a0c_1 e :=
  allSupported_iff check_2e87e7ba3a0c_1 e
example : tests check_2e87e7ba3a0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第一条（节选）　为加强城市园林绿化建设和管理，改善城市生态环境，建设整洁、优美的现代化城市，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64316005f936_1 : Rule :=
  ⟨"加强城市园林绿化建设和管理", "改善城市生态环境", ["建设整洁、优美的现代化城市"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_64316005f936_1 (e : Evidence) :
    review check_64316005f936_1 e = .allSupported ↔ aligned check_64316005f936_1 e :=
  allSupported_iff check_64316005f936_1 e
example : tests check_64316005f936_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第一条（节选）　为加强城市客运出租汽车管理，提高客运出租汽车服务质量，保障乘客、用户和客运出租汽车经营企业、个体业户（以下简称经营者）及其从业人员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c7313950453_1 : Rule :=
  ⟨"加强城市客运出租汽车管理", "提高客运出租汽车服务质量", ["保障乘客、用户和客运出租汽车经营企业、个体业户（以下简称经营者）及其从业人员的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0c7313950453_1 (e : Evidence) :
    review check_0c7313950453_1 e = .allSupported ↔ aligned check_0c7313950453_1 e :=
  allSupported_iff check_0c7313950453_1 e
example : tests check_0c7313950453_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第一条（节选）　为了规范房屋安全管理，保障房屋使用安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b4bde82e44b_1 : Rule :=
  ⟨"规范房屋安全管理", "保障房屋使用安全", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2b4bde82e44b_1 (e : Evidence) :
    review check_2b4bde82e44b_1 e = .allSupported ↔ aligned check_2b4bde82e44b_1 e :=
  allSupported_iff check_2b4bde82e44b_1 e
example : tests check_2b4bde82e44b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第一条（节选）　为加强城镇国有土地管理，保护和合理利用土地，促进城市建设和社会经济发展，根据有关法律、法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7efacf4f037_1 : Rule :=
  ⟨"加强城镇国有土地管理", "保护和合理利用土地", ["促进城市建设和社会经济发展"], (some "根据有关法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_a7efacf4f037_1 (e : Evidence) :
    review check_a7efacf4f037_1 e = .allSupported ↔ aligned check_a7efacf4f037_1 e :=
  allSupported_iff check_a7efacf4f037_1 e
example : tests check_a7efacf4f037_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第一条（节选）　为了加强工业遗产的保护与利用，传承和弘扬吉林市老工业基地的工业文化和工业文明，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a215fae0fbd1_1 : Rule :=
  ⟨"加强工业遗产的保护与利用", "传承和弘扬吉林市老工业基地的工业文化和工业文明", [], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_a215fae0fbd1_1 (e : Evidence) :
    review check_a215fae0fbd1_1 e = .allSupported ↔ aligned check_a215fae0fbd1_1 e :=
  allSupported_iff check_a215fae0fbd1_1 e
example : tests check_a215fae0fbd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第一条（节选）　为加强城市市政设施管理，保证市政设施的完好并充分发挥其功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ecadfda04d0_1 : Rule :=
  ⟨"加强城市市政设施管理", "保证市政设施的完好并充分发挥其功能", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0ecadfda04d0_1 (e : Evidence) :
    review check_0ecadfda04d0_1 e = .allSupported ↔ aligned check_0ecadfda04d0_1 e :=
  allSupported_iff check_0ecadfda04d0_1 e
example : tests check_0ecadfda04d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第一条（节选）　为了加强房屋权属管理，规范房屋权属登记行为,保障房屋权利人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb81c31c59b4_1 : Rule :=
  ⟨"加强房屋权属管理", "规范房屋权属登记行为,保障房屋权利人的合法权益", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_eb81c31c59b4_1 (e : Evidence) :
    review check_eb81c31c59b4_1 e = .allSupported ↔ aligned check_eb81c31c59b4_1 e :=
  allSupported_iff check_eb81c31c59b4_1 e
example : tests check_eb81c31c59b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第一条（节选）　为有效保护和合理开发、利用旅游资源，规范旅游市场，维护旅游者和旅游经营者的合法权益，促进旅游业的健康有序发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef06595ad1cd_1 : Rule :=
  ⟨"有效保护和合理开发、利用旅游资源", "规范旅游市场", ["维护旅游者和旅游经营者的合法权益", "促进旅游业的健康有序发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ef06595ad1cd_1 (e : Evidence) :
    review check_ef06595ad1cd_1 e = .allSupported ↔ aligned check_ef06595ad1cd_1 e :=
  allSupported_iff check_ef06595ad1cd_1 e
example : tests check_ef06595ad1cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第一条（节选）　为加强森林资源管理，充分发挥森林效益，维护生态平衡，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccb04b3dc651_1 : Rule :=
  ⟨"加强森林资源管理", "充分发挥森林效益", ["维护生态平衡"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ccb04b3dc651_1 (e : Evidence) :
    review check_ccb04b3dc651_1 e = .allSupported ↔ aligned check_ccb04b3dc651_1 e :=
  allSupported_iff check_ccb04b3dc651_1 e
example : tests check_ccb04b3dc651_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2db5647f2741_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_2db5647f2741_1 (e : Evidence) :
    review check_2db5647f2741_1 e = .allSupported ↔ aligned check_2db5647f2741_1 e :=
  allSupported_iff check_2db5647f2741_1 e
example : tests check_2db5647f2741_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第一条（节选）　为促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3f4c0a03ef0_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校和受教育者的合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a3f4c0a03ef0_1 (e : Evidence) :
    review check_a3f4c0a03ef0_1 e = .allSupported ↔ aligned check_a3f4c0a03ef0_1 e :=
  allSupported_iff check_a3f4c0a03ef0_1 e
example : tests check_a3f4c0a03ef0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第一条（节选）　为防御气象灾害，保障人民生命和财产安全，促进我市经济和社会发展，根据《中华人民共和国气象法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc61d3ffe012_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命和财产安全", ["促进我市经济和社会发展"], (some "根据《中华人民共和国气象法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bc61d3ffe012_1 (e : Evidence) :
    review check_bc61d3ffe012_1 e = .allSupported ↔ aligned check_bc61d3ffe012_1 e :=
  allSupported_iff check_bc61d3ffe012_1 e
example : tests check_bc61d3ffe012_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第一条（节选）　为了加强河道管理，保障人民生命财产安全，发挥河道环境、生态等综合效益，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1730cf77969b_1 : Rule :=
  ⟨"加强河道管理", "保障人民生命财产安全", ["发挥河道环境、生态等综合效益"], (some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1730cf77969b_1 (e : Evidence) :
    review check_1730cf77969b_1 e = .allSupported ↔ aligned check_1730cf77969b_1 e :=
  allSupported_iff check_1730cf77969b_1 e
example : tests check_1730cf77969b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第一条（节选）　为加强烟草专卖管理，规范烟草专卖秩序，维护消费者利益，保证国家和地方财政收入，根据《中华人民共和国烟草专卖法》和《中华人民共和国烟草专卖法实施条例》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6625d9a90b9b_1 : Rule :=
  ⟨"加强烟草专卖管理", "规范烟草专卖秩序", ["维护消费者利益", "保证国家和地方财政收入"], (some "根据《中华人民共和国烟草专卖法》和《中华人民共和国烟草专卖法实施条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6625d9a90b9b_1 (e : Evidence) :
    review check_6625d9a90b9b_1 e = .allSupported ↔ aligned check_6625d9a90b9b_1 e :=
  allSupported_iff check_6625d9a90b9b_1 e
example : tests check_6625d9a90b9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第一条（节选）　为规范物业管理活动，维护业主和物业服务企业的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb7a7c354e0f_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eb7a7c354e0f_1 (e : Evidence) :
    review check_eb7a7c354e0f_1 e = .allSupported ↔ aligned check_eb7a7c354e0f_1 e :=
  allSupported_iff check_eb7a7c354e0f_1 e
example : tests check_eb7a7c354e0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_757531087719_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_757531087719_1 (e : Evidence) :
    review check_757531087719_1 e = .allSupported ↔ aligned check_757531087719_1 e :=
  allSupported_iff check_757531087719_1 e
example : tests check_757531087719_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第一条（节选）　为实施科教兴市战略，保障各级科学技术协会(以下简称科协)依法开展活动，发挥科协在社会主义现代化建设中的作用，根据有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f03ad9ae78d_1 : Rule :=
  ⟨"实施科教兴市战略", "保障各级科学技术协会(以下简称科协)依法开展活动", ["发挥科协在社会主义现代化建设中的作用"], (some "根据有关法律、法规"), (some "结合我市实际")⟩
theorem rule_5f03ad9ae78d_1 (e : Evidence) :
    review check_5f03ad9ae78d_1 e = .allSupported ↔ aligned check_5f03ad9ae78d_1 e :=
  allSupported_iff check_5f03ad9ae78d_1 e
example : tests check_5f03ad9ae78d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第一条（节选）　为促进科学技术进步，发挥科学技术是第一生产力的作用，增强自主创新能力，建设创新型城市，保障科教兴市战略顺利实施，根据《中华人民共和国科学技术进步法》、《吉林省科学技术进步条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_86bf61c1e355_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术是第一生产力的作用", ["增强自主创新能力", "建设创新型城市", "保障科教兴市战略顺利实施"], (some "根据《中华人民共和国科学技术进步法》、《吉林省科学技术进步条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_86bf61c1e355_1 (e : Evidence) :
    review check_86bf61c1e355_1 e = .allSupported ↔ aligned check_86bf61c1e355_1 e :=
  allSupported_iff check_86bf61c1e355_1 e
example : tests check_86bf61c1e355_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第一条（节选）　为保证我市城乡绿化事业持续发展，加快国土绿化步伐，保护绿色植被，提高生态环境质量，维护生态平衡，促进经济和社会发展，根据《中华人民共和国森林法》、《城市绿化条例》、《吉林省绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97a3e3e7b107_1 : Rule :=
  ⟨"保证我市城乡绿化事业持续发展", "加快国土绿化步伐", ["保护绿色植被", "提高生态环境质量", "维护生态平衡", "促进经济和社会发展"], (some "根据《中华人民共和国森林法》、《城市绿化条例》、《吉林省绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_97a3e3e7b107_1 (e : Evidence) :
    review check_97a3e3e7b107_1 e = .allSupported ↔ aligned check_97a3e3e7b107_1 e :=
  allSupported_iff check_97a3e3e7b107_1 e
example : tests check_97a3e3e7b107_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第一条（节选）　为加强餐厨垃圾管理，维护城市市容环境卫生，保障食品安全和人民群众身体健康，根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd1d8ebdf679_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "维护城市市容环境卫生", ["保障食品安全和人民群众身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dd1d8ebdf679_1 (e : Evidence) :
    review check_dd1d8ebdf679_1 e = .allSupported ↔ aligned check_dd1d8ebdf679_1 e :=
  allSupported_iff check_dd1d8ebdf679_1 e
example : tests check_dd1d8ebdf679_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第一条（节选）　为加强对高危体育经营活动的管理，保护消费者的合法权益和人身安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d67817f844a9_1 : Rule :=
  ⟨"加强对高危体育经营活动的管理", "保护消费者的合法权益和人身安全", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d67817f844a9_1 (e : Evidence) :
    review check_d67817f844a9_1 e = .allSupported ↔ aligned check_d67817f844a9_1 e :=
  allSupported_iff check_d67817f844a9_1 e
example : tests check_d67817f844a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
