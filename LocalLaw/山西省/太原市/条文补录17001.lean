import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十一条（节选）　市急救中心应当根据人口规模、急救呼叫业务量，设置相应数量的专线电话线路，并配置专门的调度人员二十四小时接听急救呼叫电话，统一受理全市呼叫。
同一主体整组行为的履行义务
-/
def check_02613bc8e383_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市急救中心", "", "根据人口规模、急救呼叫业务量，设置相应数量的专线电话线路，并配置专门的调度人员二十四小时接听急救呼叫电话，统一受理全市呼叫", .duty⟩
theorem rule_02613bc8e383_21 (e : Evidence) :
    review check_02613bc8e383_21 e = outcome check_02613bc8e383_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_02613bc8e383_21.context = .yes ∧ e.party check_02613bc8e383_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02613bc8e383_21.action = .yes ∧ qualification check_02613bc8e383_21 e = .yes :=
  review_iff check_02613bc8e383_21 e
example : tests check_02613bc8e383_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十六条（节选）　公安机关交通管理部门应当保障执行急救任务的救护车优先通行，快速到达指定地点；
同一主体整组行为的履行义务
-/
def check_02613bc8e383_46 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "", "保障执行急救任务的救护车优先通行，快速到达指定地点", .duty⟩
theorem rule_02613bc8e383_46 (e : Evidence) :
    review check_02613bc8e383_46 e = outcome check_02613bc8e383_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_02613bc8e383_46.context = .yes ∧ e.party check_02613bc8e383_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02613bc8e383_46.action = .yes ∧ qualification check_02613bc8e383_46 e = .yes :=
  review_iff check_02613bc8e383_46 e
example : tests check_02613bc8e383_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十六条（节选）　市、县（市）市容环境卫生主管部门应当建立垃圾申报制度，并按照国家标准对生活垃圾、建筑垃圾和有毒有害的垃圾统一进行无害化处理或者综合利用，逐步实现垃圾分类收集和处理。
同一主体整组行为的履行义务
-/
def check_978e1ca95937_36 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）市容环境卫生主管部门", "", "建立垃圾申报制度，并按照国家标准对生活垃圾、建筑垃圾和有毒有害的垃圾统一进行无害化处理或者综合利用，逐步实现垃圾分类收集和处理", .duty⟩
theorem rule_978e1ca95937_36 (e : Evidence) :
    review check_978e1ca95937_36 e = outcome check_978e1ca95937_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_978e1ca95937_36.context = .yes ∧ e.party check_978e1ca95937_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_978e1ca95937_36.action = .yes ∧ qualification check_978e1ca95937_36 e = .yes :=
  review_iff check_978e1ca95937_36 e
example : tests check_978e1ca95937_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第七条（节选）　部队在战备、训练和国防施工中需要征收土地或者临时使用土地的，市、县（市、区）人民政府及其规划和自然资源部门应当依法优先予以办理。
同一主体整组行为的履行义务
-/
def check_7eeae4dcf4f9_7 : Rule :=
  ⟨"部队在战备、训练和国防施工中需要征收土地或者临时使用土地的", "市、县（市、区）人民政府及其规划和自然资源部门", "", "依法优先予以办理", .duty⟩
theorem rule_7eeae4dcf4f9_7 (e : Evidence) :
    review check_7eeae4dcf4f9_7 e = outcome check_7eeae4dcf4f9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_7.context = .yes ∧ e.party check_7eeae4dcf4f9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_7.action = .yes ∧ qualification check_7eeae4dcf4f9_7 e = .yes :=
  review_iff check_7eeae4dcf4f9_7 e
example : tests check_7eeae4dcf4f9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第三十六条（节选）　所在单位可以给上述人员购买相关保险。
同一主体整组行为的选择办理
-/
def check_dad72953b103_36 : Rule :=
  ⟨"本条适用范围与共同条件", "所在单位", "", "给上述人员购买相关保险", .choice⟩
theorem rule_dad72953b103_36 (e : Evidence) :
    review check_dad72953b103_36 e = outcome check_dad72953b103_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_dad72953b103_36.context = .yes ∧ e.party check_dad72953b103_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dad72953b103_36.action = .yes ∧ qualification check_dad72953b103_36 e = .yes :=
  review_iff check_dad72953b103_36 e
example : tests check_dad72953b103_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
