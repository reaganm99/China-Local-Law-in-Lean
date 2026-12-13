import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第三十一条（节选）　本市县（区）人大常委会开展执法检查，可以参照本办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a497df2b440f_31 : Rule :=
  ⟨"本市县（区）人大常委会开展执法检查，", "本分句依上下文确定的适用主体", "", "参照本办法", .choice⟩
theorem rule_a497df2b440f_31 (e : Evidence) :
    review check_a497df2b440f_31 e = outcome check_a497df2b440f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a497df2b440f_31.context = .yes ∧ e.party check_a497df2b440f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a497df2b440f_31.action = .yes ∧ qualification check_a497df2b440f_31 e = .yes :=
  review_iff check_a497df2b440f_31 e
example : tests check_a497df2b440f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第九条（节选）　城市公园绿化，应当科学合理配置植物，优先选用乡土和适生植物，注重植物多样性发展和保护，建设复层植物群落，提升生态和景观效应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59fb2faa2dd2_9 : Rule :=
  ⟨"城市公园绿化，", "本分句依上下文确定的适用主体", "", "科学合理配置植物，优先选用乡土和适生植物，注重植物多样性发展和保护，建设复层植物群落，提升生态和景观效应", .duty⟩
theorem rule_59fb2faa2dd2_9 (e : Evidence) :
    review check_59fb2faa2dd2_9 e = outcome check_59fb2faa2dd2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_59fb2faa2dd2_9.context = .yes ∧ e.party check_59fb2faa2dd2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59fb2faa2dd2_9.action = .yes ∧ qualification check_59fb2faa2dd2_9 e = .yes :=
  review_iff check_59fb2faa2dd2_9 e
example : tests check_59fb2faa2dd2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第五十三条（节选）　非机动车未在规定地点停放或者停放妨碍其他车辆和行人通行的，城市管理主管部门可以指出违法行为，并予以口头警告，令其立即驶离。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dd3474418d0_53 : Rule :=
  ⟨"非机动车未在规定地点停放或者停放妨碍其他车辆和行人通行的", "城市管理主管部门", "", "指出违法行为，并予以口头警告，令其立即驶离", .choice⟩
theorem rule_1dd3474418d0_53 (e : Evidence) :
    review check_1dd3474418d0_53 e = outcome check_1dd3474418d0_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd3474418d0_53.context = .yes ∧ e.party check_1dd3474418d0_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd3474418d0_53.action = .yes ∧ qualification check_1dd3474418d0_53 e = .yes :=
  review_iff check_1dd3474418d0_53 e
example : tests check_1dd3474418d0_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十九条（节选）　从事抢险和巡查的专用车辆在公安机关交通管理部门登记为工程抢修车的，应当喷涂统一颜色，安装警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_923ae85274b8_29 : Rule :=
  ⟨"从事抢险和巡查的专用车辆在公安机关交通管理部门登记为工程抢修车的，", "本分句依上下文确定的适用主体", "", "喷涂统一颜色，安装警示标志", .duty⟩
theorem rule_923ae85274b8_29 (e : Evidence) :
    review check_923ae85274b8_29 e = outcome check_923ae85274b8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_923ae85274b8_29.context = .yes ∧ e.party check_923ae85274b8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_923ae85274b8_29.action = .yes ∧ qualification check_923ae85274b8_29 e = .yes :=
  review_iff check_923ae85274b8_29 e
example : tests check_923ae85274b8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
