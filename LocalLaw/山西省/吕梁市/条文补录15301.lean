import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十七条（节选）　停车设施确实无法满足需求的区域，在符合城市管理和道路交通安全畅通的条件下，城市管理部门应当会同公安机关交通管理部门按照规范要求设置路内停车泊位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0ab153d938a_17 : Rule :=
  ⟨"停车设施确实无法满足需求的区域，在符合城市管理和道路交通安全畅通的条件下", "城市管理部门", "", "会同公安机关交通管理部门按照规范要求设置路内停车泊位", .duty⟩
theorem rule_c0ab153d938a_17 (e : Evidence) :
    review check_c0ab153d938a_17 e = outcome check_c0ab153d938a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0ab153d938a_17.context = .yes ∧ e.party check_c0ab153d938a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0ab153d938a_17.action = .yes ∧ qualification check_c0ab153d938a_17 e = .yes :=
  review_iff check_c0ab153d938a_17 e
example : tests check_c0ab153d938a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十三条（节选）　特殊区域内的古树名木保护范围，可以由县（市、区）人民政府古树名木主管部门根据实际情况划定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1187f136563_23 : Rule :=
  ⟨"特殊区域内的古树名木保护范围，", "本分句依上下文确定的适用主体", "", "由县（市、区）人民政府古树名木主管部门根据实际情况划定", .choice⟩
theorem rule_b1187f136563_23 (e : Evidence) :
    review check_b1187f136563_23 e = outcome check_b1187f136563_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1187f136563_23.context = .yes ∧ e.party check_b1187f136563_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1187f136563_23.action = .yes ∧ qualification check_b1187f136563_23 e = .yes :=
  review_iff check_b1187f136563_23 e
example : tests check_b1187f136563_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第七条（节选）　市、县（市、区）人民政府应当依照国家、省有关规定对城市绿化中做出显著成绩的单位和个人给予表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7dab256e405_7 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "依照国家、省有关规定对城市绿化中做出显著成绩的单位和个人给予表彰和奖励", .duty⟩
theorem rule_a7dab256e405_7 (e : Evidence) :
    review check_a7dab256e405_7 e = outcome check_a7dab256e405_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7dab256e405_7.context = .yes ∧ e.party check_a7dab256e405_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7dab256e405_7.action = .yes ∧ qualification check_a7dab256e405_7 e = .yes :=
  review_iff check_a7dab256e405_7 e
example : tests check_a7dab256e405_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当设立犬只留检机构，收留流浪犬只、养犬人送交的犬只和没收的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc072e6bf9dd_24 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "设立犬只留检机构，收留流浪犬只、养犬人送交的犬只和没收的犬只", .duty⟩
theorem rule_bc072e6bf9dd_24 (e : Evidence) :
    review check_bc072e6bf9dd_24 e = outcome check_bc072e6bf9dd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc072e6bf9dd_24.context = .yes ∧ e.party check_bc072e6bf9dd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc072e6bf9dd_24.action = .yes ∧ qualification check_bc072e6bf9dd_24 e = .yes :=
  review_iff check_bc072e6bf9dd_24 e
example : tests check_bc072e6bf9dd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十六条（节选）　市、县（市、区）人民政府可以参照设施农业用地保障淤地坝建设用地，合理配置骨干坝、中型坝、小型坝等不同类型淤地坝。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c433522ff25f_26 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "参照设施农业用地保障淤地坝建设用地，合理配置骨干坝、中型坝、小型坝等不同类型淤地坝", .choice⟩
theorem rule_c433522ff25f_26 (e : Evidence) :
    review check_c433522ff25f_26 e = outcome check_c433522ff25f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c433522ff25f_26.context = .yes ∧ e.party check_c433522ff25f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c433522ff25f_26.action = .yes ∧ qualification check_c433522ff25f_26 e = .yes :=
  review_iff check_c433522ff25f_26 e
example : tests check_c433522ff25f_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十六条（节选）　报废矿井、钻井以及取水井应当实施封井或者回填。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9920f949fbf_16 : Rule :=
  ⟨"报废矿井、钻井以及取水井", "本分句依上下文确定的适用主体", "", "实施封井或者回填", .duty⟩
theorem rule_f9920f949fbf_16 (e : Evidence) :
    review check_f9920f949fbf_16 e = outcome check_f9920f949fbf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9920f949fbf_16.context = .yes ∧ e.party check_f9920f949fbf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9920f949fbf_16.action = .yes ∧ qualification check_f9920f949fbf_16 e = .yes :=
  review_iff check_f9920f949fbf_16 e
example : tests check_f9920f949fbf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第二十九条（节选）　电动自行车在道路上发生交通事故，驾驶人应当立即停车，保护现场；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5576143d476_29 : Rule :=
  ⟨"电动自行车在道路上发生交通事故，驾驶人", "本分句依上下文确定的适用主体", "立即", "停车，保护现场", .duty⟩
theorem rule_a5576143d476_29 (e : Evidence) :
    review check_a5576143d476_29 e = outcome check_a5576143d476_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5576143d476_29.context = .yes ∧ e.party check_a5576143d476_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5576143d476_29.action = .yes ∧ qualification check_a5576143d476_29 e = .yes :=
  review_iff check_a5576143d476_29 e
example : tests check_a5576143d476_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
