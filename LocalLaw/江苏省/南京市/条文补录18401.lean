import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十六条（节选）　违反本规定，应当报请市人大常委会审议并作出相应决议、决定的重大事项，
首项明确行为的履行义务
-/
def check_e6828a162da1_16 : Rule :=
  ⟨"违反本规定，", "本分句依上下文确定的适用主体", "", "报请市人大常委会审议并作出相应决议、决定的重大事项", .duty⟩
theorem rule_e6828a162da1_16 (e : Evidence) :
    review check_e6828a162da1_16 e = outcome check_e6828a162da1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6828a162da1_16.context = .yes ∧ e.party check_e6828a162da1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6828a162da1_16.action = .yes ∧ qualification check_e6828a162da1_16 e = .yes :=
  review_iff check_e6828a162da1_16 e
example : tests check_e6828a162da1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十三条（节选）　养老服务设施应当符合相关公共设施配套标准和设计规范，
首项明确行为的履行义务
-/
def check_bec7f38206cb_13 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施", "", "符合相关公共设施配套标准和设计规范", .duty⟩
theorem rule_bec7f38206cb_13 (e : Evidence) :
    review check_bec7f38206cb_13 e = outcome check_bec7f38206cb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bec7f38206cb_13.context = .yes ∧ e.party check_bec7f38206cb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bec7f38206cb_13.action = .yes ∧ qualification check_bec7f38206cb_13 e = .yes :=
  review_iff check_bec7f38206cb_13 e
example : tests check_bec7f38206cb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第三十五条（节选）　养老机构应当加强安全生产管理，
首项明确行为的履行义务
-/
def check_bec7f38206cb_35 : Rule :=
  ⟨"本条适用范围与共同条件", "养老机构", "", "加强安全生产管理", .duty⟩
theorem rule_bec7f38206cb_35 (e : Evidence) :
    review check_bec7f38206cb_35 e = outcome check_bec7f38206cb_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bec7f38206cb_35.context = .yes ∧ e.party check_bec7f38206cb_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bec7f38206cb_35.action = .yes ∧ qualification check_bec7f38206cb_35 e = .yes :=
  review_iff check_bec7f38206cb_35 e
example : tests check_bec7f38206cb_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第六十四条（节选）　金融监管、民政等行政主管部门应当加强养老服务领域非法集资、诈骗等违法行为的监测和分析，
首项明确行为的履行义务
-/
def check_bec7f38206cb_64 : Rule :=
  ⟨"本条适用范围与共同条件", "金融监管、民政等行政主管部门", "", "加强养老服务领域非法集资、诈骗等违法行为的监测和分析", .duty⟩
theorem rule_bec7f38206cb_64 (e : Evidence) :
    review check_bec7f38206cb_64 e = outcome check_bec7f38206cb_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_bec7f38206cb_64.context = .yes ∧ e.party check_bec7f38206cb_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bec7f38206cb_64.action = .yes ∧ qualification check_bec7f38206cb_64 e = .yes :=
  review_iff check_bec7f38206cb_64 e
example : tests check_bec7f38206cb_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十条（节选）　依照本条例第七条规定，应当进行考古调查、勘探的建设项目用地，
首项明确行为的履行义务
-/
def check_e5fb432bb24b_20 : Rule :=
  ⟨"依照本条例第七条规定，", "本分句依上下文确定的适用主体", "", "进行考古调查、勘探的建设项目用地", .duty⟩
theorem rule_e5fb432bb24b_20 (e : Evidence) :
    review check_e5fb432bb24b_20 e = outcome check_e5fb432bb24b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fb432bb24b_20.context = .yes ∧ e.party check_e5fb432bb24b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fb432bb24b_20.action = .yes ∧ qualification check_e5fb432bb24b_20 e = .yes :=
  review_iff check_e5fb432bb24b_20 e
example : tests check_e5fb432bb24b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第二十四条（节选）　需要在城市道路设施上通过履带车、超重车及其他有损路面的机具，应当向城市道路设施行政主管部门和公安交通管理部门提出申请，
首项明确行为的履行义务
-/
def check_bb4c8abab332_24 : Rule :=
  ⟨"需要在城市道路设施上通过履带车、超重车及其他有损路面的机具，", "本分句依上下文确定的适用主体", "", "向城市道路设施行政主管部门和公安交通管理部门提出申请", .duty⟩
theorem rule_bb4c8abab332_24 (e : Evidence) :
    review check_bb4c8abab332_24 e = outcome check_bb4c8abab332_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4c8abab332_24.context = .yes ∧ e.party check_bb4c8abab332_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4c8abab332_24.action = .yes ∧ qualification check_bb4c8abab332_24 e = .yes :=
  review_iff check_bb4c8abab332_24 e
example : tests check_bb4c8abab332_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十九条（节选）　地铁、公交、车站、机场、轮渡、地下停车场等人员聚集和流动的公共场所，应当建立对性骚扰的防范和干预机制，
首项明确行为的履行义务
-/
def check_b4f23f7b5c93_19 : Rule :=
  ⟨"地铁、公交、车站、机场、轮渡、地下停车场等人员聚集和流动的公共场所，", "本分句依上下文确定的适用主体", "", "建立对性骚扰的防范和干预机制", .duty⟩
theorem rule_b4f23f7b5c93_19 (e : Evidence) :
    review check_b4f23f7b5c93_19 e = outcome check_b4f23f7b5c93_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_19.context = .yes ∧ e.party check_b4f23f7b5c93_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_19.action = .yes ∧ qualification check_b4f23f7b5c93_19 e = .yes :=
  review_iff check_b4f23f7b5c93_19 e
example : tests check_b4f23f7b5c93_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十七条（节选）　律师应当依法使用依照本条例第三十四条、第三十五条、第三十六条查询获取的信息，
首项明确行为的履行义务
-/
def check_b837f99564d0_37 : Rule :=
  ⟨"律师", "本分句依上下文确定的适用主体", "依法", "使用依照本条例第三十四条、第三十五条、第三十六条查询获取的信息", .duty⟩
theorem rule_b837f99564d0_37 (e : Evidence) :
    review check_b837f99564d0_37 e = outcome check_b837f99564d0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b837f99564d0_37.context = .yes ∧ e.party check_b837f99564d0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b837f99564d0_37.action = .yes ∧ qualification check_b837f99564d0_37 e = .yes :=
  review_iff check_b837f99564d0_37 e
example : tests check_b837f99564d0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十六条（节选）　消防安全区域联防互助组织应当建立完善区域联防制度和通信联络、应急响应机制，
首项明确行为的履行义务
-/
def check_46663b52e1c9_26 : Rule :=
  ⟨"本条适用范围与共同条件", "消防安全区域联防互助组织", "", "建立完善区域联防制度和通信联络、应急响应机制", .duty⟩
theorem rule_46663b52e1c9_26 (e : Evidence) :
    review check_46663b52e1c9_26 e = outcome check_46663b52e1c9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_26.context = .yes ∧ e.party check_46663b52e1c9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_26.action = .yes ∧ qualification check_46663b52e1c9_26 e = .yes :=
  review_iff check_46663b52e1c9_26 e
example : tests check_46663b52e1c9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十五条（节选）　储能电站运营者应当严格落实消防安全主体责任，
首项明确行为的履行义务
-/
def check_46663b52e1c9_45 : Rule :=
  ⟨"储能电站运营者", "本分句依上下文确定的适用主体", "严格", "落实消防安全主体责任", .duty⟩
theorem rule_46663b52e1c9_45 (e : Evidence) :
    review check_46663b52e1c9_45 e = outcome check_46663b52e1c9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_45.context = .yes ∧ e.party check_46663b52e1c9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_45.action = .yes ∧ qualification check_46663b52e1c9_45 e = .yes :=
  review_iff check_46663b52e1c9_45 e
example : tests check_46663b52e1c9_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十三条（节选）　公共安全保障应当坚持安全发展、预防为主、平战结合、公众参与的原则，
首项明确行为的履行义务
-/
def check_5567adcc145b_33 : Rule :=
  ⟨"公共安全保障", "本分句依上下文确定的适用主体", "", "坚持安全发展、预防为主、平战结合、公众参与的原则", .duty⟩
theorem rule_5567adcc145b_33 (e : Evidence) :
    review check_5567adcc145b_33 e = outcome check_5567adcc145b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_33.context = .yes ∧ e.party check_5567adcc145b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_33.action = .yes ∧ qualification check_5567adcc145b_33 e = .yes :=
  review_iff check_5567adcc145b_33 e
example : tests check_5567adcc145b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十条（节选）　市、区人民政府和江北新区管理机构应当利用红色文化资源，
首项明确行为的履行义务
-/
def check_95c5d8b0a110_30 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府和江北新区管理机构", "", "利用红色文化资源", .duty⟩
theorem rule_95c5d8b0a110_30 (e : Evidence) :
    review check_95c5d8b0a110_30 e = outcome check_95c5d8b0a110_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c5d8b0a110_30.context = .yes ∧ e.party check_95c5d8b0a110_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c5d8b0a110_30.action = .yes ∧ qualification check_95c5d8b0a110_30 e = .yes :=
  review_iff check_95c5d8b0a110_30 e
example : tests check_95c5d8b0a110_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二十三条（节选）　市急救中心应当设置与全市院前医疗急救呼叫量相适应的呼叫线路，
首项明确行为的履行义务
-/
def check_fffddb5d76b9_23 : Rule :=
  ⟨"市急救中心", "本分句依上下文确定的适用主体", "", "设置与全市院前医疗急救呼叫量相适应的呼叫线路", .duty⟩
theorem rule_fffddb5d76b9_23 (e : Evidence) :
    review check_fffddb5d76b9_23 e = outcome check_fffddb5d76b9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fffddb5d76b9_23.context = .yes ∧ e.party check_fffddb5d76b9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fffddb5d76b9_23.action = .yes ∧ qualification check_fffddb5d76b9_23 e = .yes :=
  review_iff check_fffddb5d76b9_23 e
example : tests check_fffddb5d76b9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十四条（节选）　公安机关交通管理部门应当向市急救中心提供道路交通实况信息，
首项明确行为的履行义务
-/
def check_fffddb5d76b9_34 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "", "向市急救中心提供道路交通实况信息", .duty⟩
theorem rule_fffddb5d76b9_34 (e : Evidence) :
    review check_fffddb5d76b9_34 e = outcome check_fffddb5d76b9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fffddb5d76b9_34.context = .yes ∧ e.party check_fffddb5d76b9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fffddb5d76b9_34.action = .yes ∧ qualification check_fffddb5d76b9_34 e = .yes :=
  review_iff check_fffddb5d76b9_34 e
example : tests check_fffddb5d76b9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
