import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十九条（节选）　县级以上人民政府及有关部门应当针对新技术、新产业、新业态、新模式等分类制定和实行监管规则及措施，
首项明确行为的履行义务
-/
def check_fccf89162cd6_49 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及有关部门", "", "针对新技术、新产业、新业态、新模式等分类制定和实行监管规则及措施", .duty⟩
theorem rule_fccf89162cd6_49 (e : Evidence) :
    review check_fccf89162cd6_49 e = outcome check_fccf89162cd6_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_fccf89162cd6_49.context = .yes ∧ e.party check_fccf89162cd6_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fccf89162cd6_49.action = .yes ∧ qualification check_fccf89162cd6_49 e = .yes :=
  review_iff check_fccf89162cd6_49 e
example : tests check_fccf89162cd6_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三条（节选）　全面深化改革必须坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_48e33b1633c8_3 : Rule :=
  ⟨"全面深化改革", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_48e33b1633c8_3 (e : Evidence) :
    review check_48e33b1633c8_3 e = outcome check_48e33b1633c8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e33b1633c8_3.context = .yes ∧ e.party check_48e33b1633c8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e33b1633c8_3.action = .yes ∧ qualification check_48e33b1633c8_3 e = .yes :=
  review_iff check_48e33b1633c8_3 e
example : tests check_48e33b1633c8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十四条（节选）　县级以上人民政府卫生健康、医疗保障等部门应当加强基层医疗卫生机构服务能力建设，
首项明确行为的履行义务
-/
def check_1fe3565e0c3c_34 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府卫生健康、医疗保障等部门", "", "加强基层医疗卫生机构服务能力建设", .duty⟩
theorem rule_1fe3565e0c3c_34 (e : Evidence) :
    review check_1fe3565e0c3c_34 e = outcome check_1fe3565e0c3c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe3565e0c3c_34.context = .yes ∧ e.party check_1fe3565e0c3c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe3565e0c3c_34.action = .yes ∧ qualification check_1fe3565e0c3c_34 e = .yes :=
  review_iff check_1fe3565e0c3c_34 e
example : tests check_1fe3565e0c3c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三十二条（节选）　审计机关在审计中应当有效利用内部审计力量和内部审计成果，
首项明确行为的履行义务
-/
def check_2db6416b9e89_32 : Rule :=
  ⟨"审计机关在审计中", "本分句依上下文确定的适用主体", "", "有效利用内部审计力量和内部审计成果", .duty⟩
theorem rule_2db6416b9e89_32 (e : Evidence) :
    review check_2db6416b9e89_32 e = outcome check_2db6416b9e89_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2db6416b9e89_32.context = .yes ∧ e.party check_2db6416b9e89_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2db6416b9e89_32.action = .yes ∧ qualification check_2db6416b9e89_32 e = .yes :=
  review_iff check_2db6416b9e89_32 e
example : tests check_2db6416b9e89_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三十一条（节选）　县级以上人民政府相关部门和单位应当支持供养服务机构的建设和发展，
首项明确行为的履行义务
-/
def check_d1ef06c1e5ea_31 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府相关部门和单位", "", "支持供养服务机构的建设和发展", .duty⟩
theorem rule_d1ef06c1e5ea_31 (e : Evidence) :
    review check_d1ef06c1e5ea_31 e = outcome check_d1ef06c1e5ea_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1ef06c1e5ea_31.context = .yes ∧ e.party check_d1ef06c1e5ea_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1ef06c1e5ea_31.action = .yes ∧ qualification check_d1ef06c1e5ea_31 e = .yes :=
  review_iff check_d1ef06c1e5ea_31 e
example : tests check_d1ef06c1e5ea_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第十一条（节选）　省人民政府农业农村主管部门应当会同卫生健康、生态环境、野生动物保护等部门以及科研院所等单位，
首项明确行为的履行义务
-/
def check_9375f55d4569_11 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府农业农村主管部门", "", "会同卫生健康、生态环境、野生动物保护等部门以及科研院所等单位", .duty⟩
theorem rule_9375f55d4569_11 (e : Evidence) :
    review check_9375f55d4569_11 e = outcome check_9375f55d4569_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9375f55d4569_11.context = .yes ∧ e.party check_9375f55d4569_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9375f55d4569_11.action = .yes ∧ qualification check_9375f55d4569_11 e = .yes :=
  review_iff check_9375f55d4569_11 e
example : tests check_9375f55d4569_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十条（节选）　县级以上人民政府交通运输、农业农村、商务、市场监督管理等部门应当加强对食用动物产品冷链运输、冷库贮藏、批发、零售等的全程管理，
首项明确行为的履行义务
-/
def check_9375f55d4569_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府交通运输、农业农村、商务、市场监督管理等部门", "", "加强对食用动物产品冷链运输、冷库贮藏、批发、零售等的全程管理", .duty⟩
theorem rule_9375f55d4569_30 (e : Evidence) :
    review check_9375f55d4569_30 e = outcome check_9375f55d4569_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9375f55d4569_30.context = .yes ∧ e.party check_9375f55d4569_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9375f55d4569_30.action = .yes ∧ qualification check_9375f55d4569_30 e = .yes :=
  review_iff check_9375f55d4569_30 e
example : tests check_9375f55d4569_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第七条（节选）　华侨可以凭本人的中华人民共和国护照依法办理金融、教育、医疗、交通、电信、社会保险、财产登记以及投资创业、税务、住宿登记、机动车驾驶证申领等事务，
首项明确行为的选择办理
-/
def check_e4b29cf23f13_7 : Rule :=
  ⟨"华侨", "本分句依上下文确定的适用主体", "", "凭本人的中华人民共和国护照依法办理金融、教育、医疗、交通、电信、社会保险、财产登记以及投资创业、税务、住宿登记、机动车驾驶证申领等事务", .choice⟩
theorem rule_e4b29cf23f13_7 (e : Evidence) :
    review check_e4b29cf23f13_7 e = outcome check_e4b29cf23f13_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4b29cf23f13_7.context = .yes ∧ e.party check_e4b29cf23f13_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4b29cf23f13_7.action = .yes ∧ qualification check_e4b29cf23f13_7 e = .yes :=
  review_iff check_e4b29cf23f13_7 e
example : tests check_e4b29cf23f13_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第九条（节选）　华侨要求定居本省的，可以向拟定居地县级以上人民政府侨务部门提出申请，
首项明确行为的选择办理
-/
def check_e4b29cf23f13_9 : Rule :=
  ⟨"华侨要求定居本省的，", "本分句依上下文确定的适用主体", "", "向拟定居地县级以上人民政府侨务部门提出申请", .choice⟩
theorem rule_e4b29cf23f13_9 (e : Evidence) :
    review check_e4b29cf23f13_9 e = outcome check_e4b29cf23f13_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4b29cf23f13_9.context = .yes ∧ e.party check_e4b29cf23f13_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4b29cf23f13_9.action = .yes ∧ qualification check_e4b29cf23f13_9 e = .yes :=
  review_iff check_e4b29cf23f13_9 e
example : tests check_e4b29cf23f13_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第二十三条（节选）　公安机关、村（居）民委员会应当在告诫书送达之日起定期回访加害人、受害人，
首项明确行为的履行义务
-/
def check_6a402c77fa88_23 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、村（居）民委员会", "", "在告诫书送达之日起定期回访加害人、受害人", .duty⟩
theorem rule_6a402c77fa88_23 (e : Evidence) :
    review check_6a402c77fa88_23 e = outcome check_6a402c77fa88_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_23.context = .yes ∧ e.party check_6a402c77fa88_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_23.action = .yes ∧ qualification check_6a402c77fa88_23 e = .yes :=
  review_iff check_6a402c77fa88_23 e
example : tests check_6a402c77fa88_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十条（节选）　在宗教活动场所内新建或者改建建筑物，应当由该宗教活动场所向所在地县级以上宗教事务部门提出申请，
首项明确行为的履行义务
-/
def check_eb60720ae008_20 : Rule :=
  ⟨"在宗教活动场所内新建或者改建建筑物，", "本分句依上下文确定的适用主体", "", "由该宗教活动场所向所在地县级以上宗教事务部门提出申请", .duty⟩
theorem rule_eb60720ae008_20 (e : Evidence) :
    review check_eb60720ae008_20 e = outcome check_eb60720ae008_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb60720ae008_20.context = .yes ∧ e.party check_eb60720ae008_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb60720ae008_20.action = .yes ∧ qualification check_eb60720ae008_20 e = .yes :=
  review_iff check_eb60720ae008_20 e
example : tests check_eb60720ae008_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十七条（节选）　法律、法规实施主管机关根据常务委员会的执法检查安排，可以在本系统内先行组织自查，
首项明确行为的选择办理
-/
def check_7398f4c8ec8c_27 : Rule :=
  ⟨"法律、法规实施主管机关根据常务委员会的执法检查安排，", "本分句依上下文确定的适用主体", "", "在本系统内先行组织自查", .choice⟩
theorem rule_7398f4c8ec8c_27 (e : Evidence) :
    review check_7398f4c8ec8c_27 e = outcome check_7398f4c8ec8c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7398f4c8ec8c_27.context = .yes ∧ e.party check_7398f4c8ec8c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7398f4c8ec8c_27.action = .yes ∧ qualification check_7398f4c8ec8c_27 e = .yes :=
  review_iff check_7398f4c8ec8c_27 e
example : tests check_7398f4c8ec8c_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十一条（节选）　在依法取得的房地产开发用地上建成房屋的，在取得商品房竣工验收证明之日起三个月内，房地产开发企业应当凭土地使用权证书及有关文件向所在地的市、县房产管理部门申请登记，
首项明确行为的履行义务
-/
def check_fda55aeaff0f_31 : Rule :=
  ⟨"在依法取得的房地产开发用地上建成房屋的，在取得商品房竣工验收证明之日起三个月内", "房地产开发企业", "", "凭土地使用权证书及有关文件向所在地的市、县房产管理部门申请登记", .duty⟩
theorem rule_fda55aeaff0f_31 (e : Evidence) :
    review check_fda55aeaff0f_31 e = outcome check_fda55aeaff0f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fda55aeaff0f_31.context = .yes ∧ e.party check_fda55aeaff0f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fda55aeaff0f_31.action = .yes ∧ qualification check_fda55aeaff0f_31 e = .yes :=
  review_iff check_fda55aeaff0f_31 e
example : tests check_fda55aeaff0f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十二条（节选）　安全生产监督管理部门的矿山安全监察人员依照《矿山安全法》及本办法的规定行使监督职责，有权进入现场检查，
首项明确行为的行使权利
-/
def check_1b9e4bea41df_22 : Rule :=
  ⟨"安全生产监督管理部门的矿山安全监察人员依照《矿山安全法》及本办法的规定行使监督职责，", "本分句依上下文确定的适用主体", "", "进入现场检查", .right⟩
theorem rule_1b9e4bea41df_22 (e : Evidence) :
    review check_1b9e4bea41df_22 e = outcome check_1b9e4bea41df_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b9e4bea41df_22.context = .yes ∧ e.party check_1b9e4bea41df_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b9e4bea41df_22.action = .yes ∧ qualification check_1b9e4bea41df_22 e = .yes :=
  review_iff check_1b9e4bea41df_22 e
example : tests check_1b9e4bea41df_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十一条（节选）　未造成人身伤亡且直接财产损失较小的交通事故，当事人可以直接向保险公司报告和申请定损，
首项明确行为的选择办理
-/
def check_c95c89e21102_51 : Rule :=
  ⟨"未造成人身伤亡且直接财产损失较小的交通事故", "当事人", "直接", "向保险公司报告和申请定损", .choice⟩
theorem rule_c95c89e21102_51 (e : Evidence) :
    review check_c95c89e21102_51 e = outcome check_c95c89e21102_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_51.context = .yes ∧ e.party check_c95c89e21102_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_51.action = .yes ∧ qualification check_c95c89e21102_51 e = .yes :=
  review_iff check_c95c89e21102_51 e
example : tests check_c95c89e21102_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第七条（节选）　征用和占用林地，必须依法办理审批手续，
首项明确行为的履行义务
-/
def check_f689939c800a_7 : Rule :=
  ⟨"征用和占用林地，", "本分句依上下文确定的适用主体", "依法", "办理审批手续", .duty⟩
theorem rule_f689939c800a_7 (e : Evidence) :
    review check_f689939c800a_7 e = outcome check_f689939c800a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f689939c800a_7.context = .yes ∧ e.party check_f689939c800a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f689939c800a_7.action = .yes ∧ qualification check_f689939c800a_7 e = .yes :=
  review_iff check_f689939c800a_7 e
example : tests check_f689939c800a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第七条（节选）　省建设主管部门应当制定、公布建筑节能新技术、新工艺、新设备、新产品和新材料推广目录，
首项明确行为的履行义务
-/
def check_eb0208c26ead_7 : Rule :=
  ⟨"本条适用范围与共同条件", "省建设主管部门", "", "制定、公布建筑节能新技术、新工艺、新设备、新产品和新材料推广目录", .duty⟩
theorem rule_eb0208c26ead_7 (e : Evidence) :
    review check_eb0208c26ead_7 e = outcome check_eb0208c26ead_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb0208c26ead_7.context = .yes ∧ e.party check_eb0208c26ead_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb0208c26ead_7.action = .yes ∧ qualification check_eb0208c26ead_7 e = .yes :=
  review_iff check_eb0208c26ead_7 e
example : tests check_eb0208c26ead_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十九条（节选）　汉江流域县级以上人民政府应当制定饮用水水源突发事件应急预案，
首项明确行为的履行义务
-/
def check_c678db679fa1_39 : Rule :=
  ⟨"本条适用范围与共同条件", "汉江流域县级以上人民政府", "", "制定饮用水水源突发事件应急预案", .duty⟩
theorem rule_c678db679fa1_39 (e : Evidence) :
    review check_c678db679fa1_39 e = outcome check_c678db679fa1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c678db679fa1_39.context = .yes ∧ e.party check_c678db679fa1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c678db679fa1_39.action = .yes ∧ qualification check_c678db679fa1_39 e = .yes :=
  review_iff check_c678db679fa1_39 e
example : tests check_c678db679fa1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五十一条（节选）　消防救援机构和公安派出所进行消防监督检查时，有权调阅有关消防工作的文件、记录，
首项明确行为的行使权利
-/
def check_0292a1a33743_51 : Rule :=
  ⟨"消防救援机构和公安派出所进行消防监督检查时，", "本分句依上下文确定的适用主体", "", "调阅有关消防工作的文件、记录", .right⟩
theorem rule_0292a1a33743_51 (e : Evidence) :
    review check_0292a1a33743_51 e = outcome check_0292a1a33743_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_51.context = .yes ∧ e.party check_0292a1a33743_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_51.action = .yes ∧ qualification check_0292a1a33743_51 e = .yes :=
  review_iff check_0292a1a33743_51 e
example : tests check_0292a1a33743_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十条（节选）　施工单位在建筑施工、运输过程中应当妥善收集、处理渣土、垃圾、粪便和污水，
首项明确行为的履行义务
-/
def check_9b9720f8ac2b_20 : Rule :=
  ⟨"施工单位在建筑施工、运输过程中", "本分句依上下文确定的适用主体", "", "妥善收集、处理渣土、垃圾、粪便和污水", .duty⟩
theorem rule_9b9720f8ac2b_20 (e : Evidence) :
    review check_9b9720f8ac2b_20 e = outcome check_9b9720f8ac2b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b9720f8ac2b_20.context = .yes ∧ e.party check_9b9720f8ac2b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b9720f8ac2b_20.action = .yes ∧ qualification check_9b9720f8ac2b_20 e = .yes :=
  review_iff check_9b9720f8ac2b_20 e
example : tests check_9b9720f8ac2b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二十五条（节选）　公众有权就药品疗效、价格进行咨询，
首项明确行为的行使权利
-/
def check_85d358200c7f_25 : Rule :=
  ⟨"公众", "本分句依上下文确定的适用主体", "", "就药品疗效、价格进行咨询", .right⟩
theorem rule_85d358200c7f_25 (e : Evidence) :
    review check_85d358200c7f_25 e = outcome check_85d358200c7f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_25.context = .yes ∧ e.party check_85d358200c7f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_25.action = .yes ∧ qualification check_85d358200c7f_25 e = .yes :=
  review_iff check_85d358200c7f_25 e
example : tests check_85d358200c7f_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第九条（节选）　其项目的立项、可行性研究、工程设计和工程建设均应当有资源综合利用内容，
首项明确行为的履行义务
-/
def check_1e422418cc69_9 : Rule :=
  ⟨"其项目的立项、可行性研究、工程设计和工程建设均", "本分句依上下文确定的适用主体", "", "有资源综合利用内容", .duty⟩
theorem rule_1e422418cc69_9 (e : Evidence) :
    review check_1e422418cc69_9 e = outcome check_1e422418cc69_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e422418cc69_9.context = .yes ∧ e.party check_1e422418cc69_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e422418cc69_9.action = .yes ∧ qualification check_1e422418cc69_9 e = .yes :=
  review_iff check_1e422418cc69_9 e
example : tests check_1e422418cc69_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十七条（节选）　当事人对行政处罚不服的，可以依法申请复议或提起诉讼，
首项明确行为的选择办理
-/
def check_1e422418cc69_27 : Rule :=
  ⟨"当事人对行政处罚不服的，", "本分句依上下文确定的适用主体", "依法", "申请复议或提起诉讼", .choice⟩
theorem rule_1e422418cc69_27 (e : Evidence) :
    review check_1e422418cc69_27 e = outcome check_1e422418cc69_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e422418cc69_27.context = .yes ∧ e.party check_1e422418cc69_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e422418cc69_27.action = .yes ∧ qualification check_1e422418cc69_27 e = .yes :=
  review_iff check_1e422418cc69_27 e
example : tests check_1e422418cc69_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十八条（节选）　国际航线船舶应当按照规定采取有效措施，
首项明确行为的履行义务
-/
def check_5dcb054b2bcb_28 : Rule :=
  ⟨"国际航线船舶", "本分句依上下文确定的适用主体", "", "按照规定采取有效措施", .duty⟩
theorem rule_5dcb054b2bcb_28 (e : Evidence) :
    review check_5dcb054b2bcb_28 e = outcome check_5dcb054b2bcb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcb054b2bcb_28.context = .yes ∧ e.party check_5dcb054b2bcb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcb054b2bcb_28.action = .yes ∧ qualification check_5dcb054b2bcb_28 e = .yes :=
  review_iff check_5dcb054b2bcb_28 e
example : tests check_5dcb054b2bcb_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十四条（节选）　公安机关、人民检察院、人民法院应当建立健全办理未成年人案件人才储备和培养机制，
首项明确行为的履行义务
-/
def check_cfc90dae5a2f_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、人民检察院、人民法院", "", "建立健全办理未成年人案件人才储备和培养机制", .duty⟩
theorem rule_cfc90dae5a2f_14 (e : Evidence) :
    review check_cfc90dae5a2f_14 e = outcome check_cfc90dae5a2f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_14.context = .yes ∧ e.party check_cfc90dae5a2f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_14.action = .yes ∧ qualification check_cfc90dae5a2f_14 e = .yes :=
  review_iff check_cfc90dae5a2f_14 e
example : tests check_cfc90dae5a2f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十三条（节选）　公安机关、司法行政部门、人民检察院、人民法院应当采取有效措施依法封存未成年人接受专门教育、专门矫治教育的记录，
首项明确行为的履行义务
-/
def check_cfc90dae5a2f_53 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门、人民检察院、人民法院", "", "采取有效措施依法封存未成年人接受专门教育、专门矫治教育的记录", .duty⟩
theorem rule_cfc90dae5a2f_53 (e : Evidence) :
    review check_cfc90dae5a2f_53 e = outcome check_cfc90dae5a2f_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc90dae5a2f_53.context = .yes ∧ e.party check_cfc90dae5a2f_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc90dae5a2f_53.action = .yes ∧ qualification check_cfc90dae5a2f_53 e = .yes :=
  review_iff check_cfc90dae5a2f_53 e
example : tests check_cfc90dae5a2f_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十九条（节选）　学校食堂应当建立严格的食品安全岗位责任制度，
首项明确行为的履行义务
-/
def check_73230c315ebb_19 : Rule :=
  ⟨"学校食堂", "本分句依上下文确定的适用主体", "", "建立严格的食品安全岗位责任制度", .duty⟩
theorem rule_73230c315ebb_19 (e : Evidence) :
    review check_73230c315ebb_19 e = outcome check_73230c315ebb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_73230c315ebb_19.context = .yes ∧ e.party check_73230c315ebb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73230c315ebb_19.action = .yes ∧ qualification check_73230c315ebb_19 e = .yes :=
  review_iff check_73230c315ebb_19 e
example : tests check_73230c315ebb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
